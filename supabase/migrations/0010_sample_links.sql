-- Sample lineage graph
-- Records which tracks sample which source records, with context.

create table sample_links (
  id uuid primary key default gen_random_uuid(),

  -- The record that contains the sample
  sampling_track_id uuid references tracks(id) on delete cascade,
  sampling_track_title text not null,     -- denormalised for easy display
  sampling_artist_name text not null,
  sampling_year smallint,

  -- The source being sampled
  source_track_title text not null,
  source_artist_name text not null,
  source_year smallint,
  source_label text,

  -- Context
  sample_type text check (sample_type in (
    'loop',         -- whole loop lifted
    'break',        -- drum break
    'interpolation',-- melody rewritten, not directly lifted
    'replay',       -- re-recorded in studio
    'chop',         -- sliced and rearranged
    'bassline',     -- bass pattern
    'vocal',        -- vocal lifted
    'other'
  )),
  description text,           -- the story — why this sample matters
  scene_id uuid references scenes(id) on delete set null,

  created_at timestamptz not null default now()
);

create index idx_sample_links_sampling_track on sample_links(sampling_track_id);
create index idx_sample_links_scene on sample_links(scene_id);

alter table sample_links enable row level security;
create policy "public read" on sample_links for select using (true);
create policy "service insert" on sample_links for insert with check (true);
