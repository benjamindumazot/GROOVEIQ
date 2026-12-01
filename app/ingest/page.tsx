"use client";

import { useState } from "react";

const SCENES = [
  { slug: "", label: "Auto-detect" },
  { slug: "disco-roots", label: "Disco Roots" },
  { slug: "ny-garage", label: "NY Garage" },
  { slug: "chicago-house", label: "Chicago House" },
  { slug: "detroit-techno", label: "Detroit Techno" },
  { slug: "berlin-techno", label: "Berlin Techno" },
  { slug: "electroclash", label: "Electroclash" },
  { slug: "grime", label: "Grime" },
];

type Extracted = {
  artists: any[];
  venues: any[];
  events: any[];
  labels: any[];
  sample_links: any[];
  quiz_questions: any[];
  knowledge_summary: string;
};

export default function IngestPage() {
  const [text, setText] = useState("");
  const [sourceTitle, setSourceTitle] = useState("");
  const [sceneSlug, setSceneSlug] = useState("");
  const [adminKey, setAdminKey] = useState("");
  const [loading, setLoading] = useState(false);
  const [result, setResult] = useState<{ extracted: Extracted; sql: string } | null>(null);
  const [error, setError] = useState("");
  const [copied, setCopied] = useState(false);

  async function extract() {
    if (!text.trim()) return;
    setLoading(true);
    setError("");
    setResult(null);

    const res = await fetch("/api/extract", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        "x-admin-key": adminKey,
      },
      body: JSON.stringify({ text, source_title: sourceTitle, scene_slug: sceneSlug }),
    });

    const data = await res.json();
    setLoading(false);

    if (!res.ok || data.error) {
      setError(data.error || "Something went wrong");
      return;
    }

    setResult(data);
  }

  function copySQL() {
    if (!result?.sql) return;
    navigator.clipboard.writeText(result.sql);
    setCopied(true);
    setTimeout(() => setCopied(false), 2000);
  }

  const e = result?.extracted;

  return (
    <div className="px-6 py-14 max-w-3xl mx-auto">
      <p className="text-xs font-mono tracking-[0.3em] text-indigo-400 uppercase mb-3">Content Pipeline</p>
      <h1 className="text-3xl font-black tracking-tight mb-2">Knowledge Ingestion</h1>
      <p className="text-zinc-500 text-sm mb-8">Paste a book chapter, article, or interview. Claude will extract artists, venues, labels, and quiz questions — then generate SQL you can run in Supabase.</p>

      {/* Admin key */}
      <div className="mb-4">
        <label className="block text-xs font-mono text-zinc-500 uppercase tracking-wider mb-1.5">Admin Key</label>
        <input
          type="password"
          value={adminKey}
          onChange={e => setAdminKey(e.target.value)}
          placeholder="••••••••"
          className="w-full rounded-xl border border-zinc-800 bg-zinc-900 px-4 py-2.5 text-sm text-white placeholder-zinc-600 focus:outline-none focus:border-indigo-500"
        />
      </div>

      <div className="flex gap-4 mb-4">
        {/* Source title */}
        <div className="flex-1">
          <label className="block text-xs font-mono text-zinc-500 uppercase tracking-wider mb-1.5">Source title</label>
          <input
            value={sourceTitle}
            onChange={e => setSourceTitle(e.target.value)}
            placeholder="e.g. Last Night a DJ Saved My Life — Ch. 3"
            className="w-full rounded-xl border border-zinc-800 bg-zinc-900 px-4 py-2.5 text-sm text-white placeholder-zinc-600 focus:outline-none focus:border-indigo-500"
          />
        </div>

        {/* Scene */}
        <div className="w-44">
          <label className="block text-xs font-mono text-zinc-500 uppercase tracking-wider mb-1.5">Scene</label>
          <select
            value={sceneSlug}
            onChange={e => setSceneSlug(e.target.value)}
            className="w-full rounded-xl border border-zinc-800 bg-zinc-900 px-4 py-2.5 text-sm text-white focus:outline-none focus:border-indigo-500"
          >
            {SCENES.map(s => (
              <option key={s.slug} value={s.slug}>{s.label}</option>
            ))}
          </select>
        </div>
      </div>

      {/* Text input */}
      <div className="mb-4">
        <label className="block text-xs font-mono text-zinc-500 uppercase tracking-wider mb-1.5">
          Source text <span className="text-zinc-700 normal-case">(paste chapter, article, interview…)</span>
        </label>
        <textarea
          value={text}
          onChange={e => setText(e.target.value)}
          rows={12}
          placeholder="Paste your source text here…"
          className="w-full rounded-xl border border-zinc-800 bg-zinc-900 px-4 py-3 text-sm text-zinc-300 placeholder-zinc-600 focus:outline-none focus:border-indigo-500 resize-none font-mono leading-relaxed"
        />
        <p className="text-xs text-zinc-700 mt-1">{text.length.toLocaleString()} characters · first 12,000 sent to Claude</p>
      </div>

      <button
        onClick={extract}
        disabled={loading || !text.trim() || !adminKey}
        className="w-full rounded-xl bg-indigo-600 hover:bg-indigo-500 disabled:bg-zinc-800 disabled:text-zinc-600 text-white font-bold py-3 text-sm transition-all mb-8"
      >
        {loading ? "Extracting knowledge…" : "Extract & Generate SQL →"}
      </button>

      {error && (
        <div className="rounded-xl bg-red-950/30 border border-red-900 px-4 py-3 text-sm text-red-400 mb-6">{error}</div>
      )}

      {result && e && (
        <div className="space-y-6">
          {/* Summary */}
          {e.knowledge_summary && (
            <div className="rounded-xl bg-zinc-900 border border-zinc-800 p-5">
              <p className="text-xs font-mono text-zinc-500 uppercase tracking-wider mb-2">Summary</p>
              <p className="text-sm text-zinc-300 leading-relaxed">{e.knowledge_summary}</p>
            </div>
          )}

          {/* Counts */}
          <div className="grid grid-cols-2 sm:grid-cols-5 gap-3">
            {[
              { label: "Artists", count: e.artists?.length ?? 0, emoji: "🎧" },
              { label: "Venues", count: e.venues?.length ?? 0, emoji: "🏠" },
              { label: "Labels", count: e.labels?.length ?? 0, emoji: "💿" },
              { label: "Samples", count: e.sample_links?.length ?? 0, emoji: "🎵" },
              { label: "Quiz Qs", count: e.quiz_questions?.length ?? 0, emoji: "❓" },
            ].map(({ label, count, emoji }) => (
              <div key={label} className="rounded-xl bg-zinc-900 border border-zinc-800 p-4 text-center">
                <div className="text-2xl mb-1">{emoji}</div>
                <div className="text-2xl font-black text-white">{count}</div>
                <div className="text-xs text-zinc-500">{label}</div>
              </div>
            ))}
          </div>

          {/* Artists */}
          {(e.artists?.length ?? 0) > 0 && (
            <div className="rounded-xl bg-zinc-900 border border-zinc-800 p-5">
              <p className="text-xs font-mono text-zinc-500 uppercase tracking-wider mb-3">Artists extracted</p>
              <div className="space-y-3">
                {e.artists.map((a: any, i: number) => (
                  <div key={i} className="border-b border-zinc-800 pb-3 last:border-0 last:pb-0">
                    <p className="text-sm font-bold text-white">{a.name} <span className="text-zinc-600 font-normal font-mono text-xs">{a.slug}</span></p>
                    {a.bio && <p className="text-xs text-zinc-400 mt-0.5 leading-relaxed">{a.bio}</p>}
                    <div className="flex gap-3 mt-1">
                      {a.birth_year && <span className="text-xs text-zinc-600">b. {a.birth_year}</span>}
                      {a.active_years && <span className="text-xs text-zinc-600">{a.active_years}</span>}
                      {a.scene_slug && <span className="text-xs text-indigo-400">{a.scene_slug}</span>}
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}

          {/* Venues */}
          {(e.venues?.length ?? 0) > 0 && (
            <div className="rounded-xl bg-zinc-900 border border-zinc-800 p-5">
              <p className="text-xs font-mono text-zinc-500 uppercase tracking-wider mb-3">Venues extracted</p>
              <div className="space-y-3">
                {e.venues.map((v: any, i: number) => (
                  <div key={i} className="border-b border-zinc-800 pb-3 last:border-0 last:pb-0">
                    <p className="text-sm font-bold text-white">{v.name} <span className="text-zinc-600 font-normal text-xs">{v.city}</span></p>
                    {v.description && <p className="text-xs text-zinc-400 mt-0.5 leading-relaxed">{v.description}</p>}
                  </div>
                ))}
              </div>
            </div>
          )}

          {/* Sample links */}
          {(e.sample_links?.length ?? 0) > 0 && (
            <div className="rounded-xl bg-zinc-900 border border-zinc-800 p-5">
              <p className="text-xs font-mono text-zinc-500 uppercase tracking-wider mb-3">Sample lineages</p>
              <div className="space-y-4">
                {e.sample_links.map((s: any, i: number) => (
                  <div key={i} className="border-b border-zinc-800 pb-4 last:border-0 last:pb-0">
                    <div className="flex items-start gap-3">
                      <div className="flex-1">
                        <p className="text-sm font-bold text-white">{s.sampling_track_title}</p>
                        <p className="text-xs text-zinc-400">{s.sampling_artist_name}{s.sampling_year ? ` · ${s.sampling_year}` : ""}</p>
                      </div>
                      <div className="text-zinc-600 text-xs font-mono px-2 py-1 rounded bg-zinc-800">
                        {s.sample_type ?? "sample"}
                      </div>
                      <div className="flex-1 text-right">
                        <p className="text-sm font-bold text-indigo-300">{s.source_track_title}</p>
                        <p className="text-xs text-zinc-400">{s.source_artist_name}{s.source_year ? ` · ${s.source_year}` : ""}{s.source_label ? ` · ${s.source_label}` : ""}</p>
                      </div>
                    </div>
                    {s.description && <p className="text-xs text-zinc-500 mt-2 leading-relaxed italic">{s.description}</p>}
                  </div>
                ))}
              </div>
            </div>
          )}

          {/* Quiz questions */}
          {(e.quiz_questions?.length ?? 0) > 0 && (
            <div className="rounded-xl bg-zinc-900 border border-zinc-800 p-5">
              <p className="text-xs font-mono text-zinc-500 uppercase tracking-wider mb-3">Quiz questions</p>
              <div className="space-y-4">
                {e.quiz_questions.map((q: any, i: number) => (
                  <div key={i} className="border-b border-zinc-800 pb-4 last:border-0 last:pb-0">
                    <div className="flex items-center gap-2 mb-2">
                      <span className={`text-[10px] font-bold uppercase px-2 py-0.5 rounded-full ${
                        q.difficulty === "hard" ? "bg-red-950/50 text-red-400 border border-red-900" :
                        q.difficulty === "easy" ? "bg-emerald-950/50 text-emerald-400 border border-emerald-900" :
                        "bg-amber-950/50 text-amber-400 border border-amber-900"
                      }`}>{q.difficulty}</span>
                      {q.scene_slug && <span className="text-xs text-indigo-400 font-mono">{q.scene_slug}</span>}
                    </div>
                    <p className="text-sm font-bold text-white mb-2">{q.question}</p>
                    <div className="space-y-1 mb-2">
                      {q.options?.map((opt: string, idx: number) => (
                        <p key={idx} className={`text-xs px-3 py-1.5 rounded-lg ${idx === q.correct_index ? "bg-emerald-950/30 text-emerald-400 border border-emerald-900" : "text-zinc-500"}`}>
                          {String.fromCharCode(65 + idx)}. {opt}
                        </p>
                      ))}
                    </div>
                    {q.explanation && <p className="text-xs text-zinc-500 italic leading-relaxed">{q.explanation}</p>}
                  </div>
                ))}
              </div>
            </div>
          )}

          {/* SQL */}
          <div className="rounded-xl bg-zinc-950 border border-zinc-800 p-5">
            <div className="flex items-center justify-between mb-3">
              <p className="text-xs font-mono text-zinc-500 uppercase tracking-wider">Generated SQL</p>
              <button
                onClick={copySQL}
                className="rounded-full bg-indigo-600 hover:bg-indigo-500 text-white text-xs font-bold px-4 py-1.5 transition-all"
              >
                {copied ? "Copied ✓" : "Copy SQL"}
              </button>
            </div>
            <pre className="text-xs text-zinc-400 overflow-x-auto leading-relaxed whitespace-pre-wrap">{result.sql}</pre>
          </div>

          <p className="text-xs text-zinc-600 text-center">Review the SQL above, then paste it into Supabase SQL Editor and run.</p>
        </div>
      )}
    </div>
  );
}
