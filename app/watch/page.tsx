import { getServiceClient } from "@/lib/supabase";
import { WATCH_FIELDS, matchWatchItems, type WatchItem } from "@/lib/watch";
import WatchCard from "./WatchCard";

export const revalidate = 0;

const TOPIC_FILTERS = [
  "uk rave",
  "us rave",
  "free party",
  "acid house",
  "drum & bass",
  "gabber",
  "ecstasy",
  "european rave",
];

export default async function WatchPage({
  searchParams,
}: {
  searchParams: Promise<{ topic?: string; q?: string }>;
}) {
  const { topic, q } = await searchParams;
  const supabase = getServiceClient();
  const { data } = await supabase
    .from("watch_items")
    .select(`${WATCH_FIELDS}, watch_item_scenes(scenes(slug, name))`)
    .order("year", { ascending: true, nullsFirst: false });

  const all = (data as (WatchItem & { watch_item_scenes: any[] })[]) ?? [];
  let items = all;
  if (topic) items = all.filter((i) => i.topics.includes(topic));
  if (q) items = matchWatchItems(q, items, 50);

  return (
    <div className="px-6 py-14 max-w-5xl mx-auto">
      <div className="mb-8">
        <p className="text-xs font-mono tracking-[0.3em] text-indigo-400 uppercase mb-3">Screen</p>
        <h1 className="text-4xl font-black tracking-tight">Watch</h1>
        <p className="text-zinc-500 mt-2 text-sm">Documentaries and films that put you on the dancefloor.</p>
      </div>

      <form className="mb-4">
        <input
          name="q"
          defaultValue={q ?? ""}
          placeholder="Search by subject — e.g. gabber, free parties, San Francisco…"
          className="w-full rounded-2xl border border-zinc-800 bg-zinc-900 px-5 py-3 text-sm text-white placeholder-zinc-600 focus:outline-none focus:border-indigo-500"
        />
      </form>

      <div className="flex flex-wrap gap-2 mb-8">
        <a
          href="/watch"
          className={`rounded-full border px-3 py-1 text-xs ${!topic && !q ? "border-indigo-500 text-white" : "border-zinc-800 text-zinc-400 hover:text-white"}`}
        >
          All
        </a>
        {TOPIC_FILTERS.map((t) => (
          <a
            key={t}
            href={`/watch?topic=${encodeURIComponent(t)}`}
            className={`rounded-full border px-3 py-1 text-xs ${topic === t ? "border-indigo-500 text-white" : "border-zinc-800 text-zinc-400 hover:text-white"}`}
          >
            {t}
          </a>
        ))}
      </div>

      <div className="grid gap-4 sm:grid-cols-2">
        {items.map((item) => (
          <div key={item.slug}>
            <WatchCard item={item} />
            {item.watch_item_scenes?.length > 0 && (
              <div className="flex gap-2 flex-wrap mt-2 px-1">
                {item.watch_item_scenes.map((ws: any) => ws.scenes && (
                  <a
                    key={ws.scenes.slug}
                    href={`/scenes/${ws.scenes.slug}`}
                    className="text-[11px] font-semibold text-indigo-400 bg-indigo-950/50 border border-indigo-900 px-2 py-0.5 rounded-full"
                  >
                    {ws.scenes.name}
                  </a>
                ))}
              </div>
            )}
          </div>
        ))}
        {!items.length && <p className="text-zinc-600 text-sm">Nothing matches yet.</p>}
      </div>
    </div>
  );
}
