import type { SupabaseClient } from "@supabase/supabase-js";

export type WatchItem = {
  slug: string;
  title: string;
  kind: string;
  year: number | null;
  director: string | null;
  runtime_minutes: number | null;
  summary: string | null;
  why_watch: string | null;
  topics: string[];
  watch_url: string | null;
  watch_label: string | null;
  is_available: boolean;
};

export const WATCH_FIELDS =
  "slug, title, kind, year, director, runtime_minutes, summary, why_watch, topics, watch_url, watch_label, is_available";

// Rank watch items by how many of their topic keywords (or title words) appear in the question.
export function matchWatchItems<T extends WatchItem>(question: string, items: T[], limit = 3): T[] {
  const q = ` ${question.toLowerCase().replace(/[^a-z0-9&\s]/g, " ").replace(/\s+/g, " ")} `;
  return items
    .map((item) => {
      const hits = item.topics.filter((t) => q.includes(` ${t} `) || q.includes(` ${t}s `)).length;
      const titleHit = q.includes(` ${item.title.toLowerCase().replace(/[^a-z0-9&\s]/g, " ").replace(/\s+/g, " ").trim()} `) ? 3 : 0;
      return { item, score: hits + titleHit };
    })
    .filter((r) => r.score > 0)
    .sort((a, b) => b.score - a.score)
    .slice(0, limit)
    .map((r) => r.item);
}

export async function recommendWatch(supabase: SupabaseClient, question: string, limit = 3) {
  const { data } = await supabase.from("watch_items").select(WATCH_FIELDS);
  return matchWatchItems(question, (data as WatchItem[]) ?? [], limit);
}
