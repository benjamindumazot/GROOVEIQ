import type { WatchItem } from "@/lib/watch";

export default function WatchCard({ item, compact = false }: { item: WatchItem; compact?: boolean }) {
  const meta = [
    item.year,
    item.director,
    item.runtime_minutes ? `${item.runtime_minutes} min` : null,
  ].filter(Boolean).join(" · ");

  return (
    <div className="rounded-2xl border border-zinc-800 bg-zinc-900/50 p-5 hover:border-zinc-700 transition-all">
      <div className="flex items-start justify-between gap-3 mb-1">
        <h3 className="font-black tracking-tight text-white leading-snug">{item.title}</h3>
        <span className="text-[10px] font-mono uppercase tracking-wider text-zinc-500 bg-zinc-800 px-2 py-0.5 rounded-md shrink-0">
          {item.kind}
        </span>
      </div>
      {meta && <p className="text-xs font-mono text-zinc-500 mb-3">{meta}</p>}
      {item.why_watch && <p className="text-sm text-indigo-300 mb-2">{item.why_watch}</p>}
      {!compact && item.summary && (
        <p className="text-sm text-zinc-400 leading-relaxed">{item.summary}</p>
      )}
      <div className="mt-4">
        {item.watch_url ? (
          <a
            href={item.watch_url}
            target="_blank"
            rel="noopener noreferrer"
            className="inline-block text-xs font-semibold text-white bg-indigo-600 hover:bg-indigo-500 px-3 py-1.5 rounded-lg transition-all"
          >
            {item.is_available ? `Watch · ${item.watch_label ?? "Link"}` : `Not streaming yet · ${item.watch_label ?? "Info"}`}
          </a>
        ) : (
          <span className="text-xs text-zinc-600">No link yet</span>
        )}
      </div>
    </div>
  );
}
