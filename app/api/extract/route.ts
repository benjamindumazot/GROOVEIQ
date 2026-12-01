import { NextRequest, NextResponse } from "next/server";
import Anthropic from "@anthropic-ai/sdk";

export const maxDuration = 120;

const anthropic = new Anthropic({ apiKey: process.env.ANTHROPIC_API_KEY });

export async function POST(req: NextRequest) {
  const adminKey = req.headers.get("x-admin-key");
  if (adminKey !== process.env.ADMIN_KEY) {
    return NextResponse.json({ error: "Unauthorized" }, { status: 401 });
  }

  const { text, scene_slug, source_title } = await req.json();

  if (!text) {
    return NextResponse.json({ error: "Provide text." }, { status: 400 });
  }

  const prompt = `You are a music history knowledge extractor for GrooveIQ, an EDM education app covering the history of electronic and dance music.

Read the following source text and extract structured knowledge from it. Return a JSON object with these fields:

{
  "artists": [
    {
      "name": "...",
      "slug": "...",  // lowercase-hyphenated
      "bio": "...",   // 2-3 sentence biography from the text
      "birth_year": null or number,
      "active_years": "...",  // e.g. "1970s–1990s"
      "scene_slug": "..."  // which scene they belong to (e.g. "chicago-house", "ny-garage", "detroit-techno", "berlin-techno", "disco-roots", "electroclash", "grime")
    }
  ],
  "venues": [
    {
      "name": "...",
      "slug": "...",
      "city": "...",
      "scene_slug": "...",
      "years_active": "...",
      "description": "..."
    }
  ],
  "events": [
    {
      "name": "...",
      "year": number or null,
      "description": "...",
      "scene_slug": "..."
    }
  ],
  "labels": [
    {
      "name": "...",
      "slug": "...",
      "city": "...",
      "founding_story": "...",
      "founded_year": null or number,
      "scene_slug": "..."
    }
  ],
  "sample_links": [
    {
      "sampling_track_title": "...",      // the record that contains the sample
      "sampling_artist_name": "...",
      "sampling_year": null or number,
      "source_track_title": "...",        // the original record being sampled
      "source_artist_name": "...",
      "source_year": null or number,
      "source_label": "...",             // label the original was on
      "sample_type": "loop" | "break" | "interpolation" | "replay" | "chop" | "bassline" | "vocal" | "other",
      "description": "...",              // the story — why this sample matters culturally
      "scene_slug": "..."
    }
  ],
  "quiz_questions": [
    {
      "question": "...",
      "options": ["A", "B", "C", "D"],  // exactly 4 options
      "correct_index": 0,  // 0-3
      "explanation": "...",  // the story behind the answer, 2-3 sentences
      "difficulty": "easy" | "medium" | "hard",
      "scene_slug": "...",
      "category": "history" | "sampling" | "gear" | "culture" | "labels"
    }
  ],
  "knowledge_summary": "..."  // 3-5 sentence summary of the key historical facts in this text
}

Rules:
- Only extract facts that are clearly stated in the text — do not invent or hallucinate
- For quiz questions: write questions that teach something meaningful about history, culture, or music — not trivia for its own sake
- For sampling questions use templates like: "Which record did X sample in Y?", "What drum break appears in Z?", "Who originally recorded the bassline used in X?"
- Aim for 3-8 quiz questions per passage, including sampling questions where relevant
- If a field is unknown, use null
- scene_slug must be one of: disco-roots, ny-garage, chicago-house, detroit-techno, berlin-techno, electroclash, grime (or null if unclear)
${scene_slug ? `- The primary scene for this text is: ${scene_slug}` : ""}

Source title: ${source_title || "Untitled"}

SOURCE TEXT:
${text.slice(0, 12000)}

Return only valid JSON. No markdown, no explanation.`;

  const message = await anthropic.messages.create({
    model: "claude-sonnet-4-6",
    max_tokens: 4000,
    messages: [{ role: "user", content: prompt }],
  });

  const raw = message.content[0].type === "text" ? message.content[0].text : "";

  let extracted;
  try {
    extracted = JSON.parse(raw);
  } catch {
    return NextResponse.json({ error: "Failed to parse Claude response", raw }, { status: 500 });
  }

  // Generate SQL from extracted data
  const sql = generateSQL(extracted, source_title);

  return NextResponse.json({ ok: true, extracted, sql });
}

function slugify(name: string): string {
  return name.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
}

function generateSQL(data: any, sourceTitle: string): string {
  const lines: string[] = [];
  const ts = new Date().toISOString();

  lines.push(`-- Extracted from: ${sourceTitle || "Untitled"}`);
  lines.push(`-- Generated: ${ts}`);
  lines.push(`-- Review before running!\n`);

  // Artists
  if (data.artists?.length) {
    lines.push("-- ARTISTS");
    for (const a of data.artists) {
      const slug = a.slug || slugify(a.name);
      lines.push(`INSERT INTO artists (slug, name, bio, birth_year, active_years)`);
      lines.push(`VALUES ('${slug}', '${esc(a.name)}', '${esc(a.bio)}', ${a.birth_year ?? "null"}, '${esc(a.active_years)}')`);
      lines.push(`ON CONFLICT (slug) DO NOTHING;\n`);

      if (a.scene_slug) {
        lines.push(`INSERT INTO artist_scenes (artist_id, scene_id)`);
        lines.push(`SELECT a.id, s.id FROM artists a, scenes s`);
        lines.push(`WHERE a.slug = '${slug}' AND s.slug = '${a.scene_slug}'`);
        lines.push(`ON CONFLICT DO NOTHING;\n`);
      }
    }
  }

  // Venues
  if (data.venues?.length) {
    lines.push("-- VENUES");
    for (const v of data.venues) {
      const slug = v.slug || slugify(v.name);
      lines.push(`INSERT INTO venues (slug, name, city, years_active, description, scene_id)`);
      lines.push(`SELECT '${slug}', '${esc(v.name)}', '${esc(v.city)}', '${esc(v.years_active)}', '${esc(v.description)}',`);
      lines.push(`  ${v.scene_slug ? `(SELECT id FROM scenes WHERE slug = '${v.scene_slug}')` : "null"}`);
      lines.push(`ON CONFLICT (slug) DO NOTHING;\n`);
    }
  }

  // Labels
  if (data.labels?.length) {
    lines.push("-- LABELS");
    for (const l of data.labels) {
      const slug = l.slug || slugify(l.name);
      lines.push(`INSERT INTO labels (slug, name, city, founding_story, founded_year)`);
      lines.push(`VALUES ('${slug}', '${esc(l.name)}', '${esc(l.city)}', '${esc(l.founding_story)}', ${l.founded_year ?? "null"})`);
      lines.push(`ON CONFLICT (slug) DO NOTHING;\n`);

      if (l.scene_slug) {
        lines.push(`INSERT INTO label_scenes (label_id, scene_id)`);
        lines.push(`SELECT l.id, s.id FROM labels l, scenes s`);
        lines.push(`WHERE l.slug = '${slug}' AND s.slug = '${l.scene_slug}'`);
        lines.push(`ON CONFLICT DO NOTHING;\n`);
      }
    }
  }

  // Sample links
  if (data.sample_links?.length) {
    lines.push("-- SAMPLE LINKS");
    for (const s of data.sample_links) {
      lines.push(`INSERT INTO sample_links (sampling_track_title, sampling_artist_name, sampling_year, source_track_title, source_artist_name, source_year, source_label, sample_type, description, scene_id)`);
      lines.push(`SELECT '${esc(s.sampling_track_title)}', '${esc(s.sampling_artist_name)}', ${s.sampling_year ?? "null"}, '${esc(s.source_track_title)}', '${esc(s.source_artist_name)}', ${s.source_year ?? "null"}, '${esc(s.source_label)}', '${s.sample_type ?? "other"}', '${esc(s.description)}',`);
      lines.push(`  ${s.scene_slug ? `(SELECT id FROM scenes WHERE slug = '${s.scene_slug}')` : "null"}`);
      lines.push(`;\n`);
    }
  }

  // Quiz questions
  if (data.quiz_questions?.length) {
    lines.push("-- QUIZ QUESTIONS");
    for (const q of data.quiz_questions) {
      const opts = JSON.stringify(q.options);
      const category = q.category || "history";
      lines.push(`INSERT INTO quiz_questions (question, options, correct_index, explanation, difficulty, scene_id, category)`);
      lines.push(`SELECT '${esc(q.question)}', '${opts}'::jsonb, ${q.correct_index}, '${esc(q.explanation)}', '${q.difficulty}',`);
      lines.push(`  ${q.scene_slug ? `(SELECT id FROM scenes WHERE slug = '${q.scene_slug}')` : "null"}, '${category}'`);
      lines.push(`;\n`);
    }
  }

  return lines.join("\n");
}

function esc(s: any): string {
  if (!s) return "";
  return String(s).replace(/'/g, "''");
}
