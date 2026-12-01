-- ============================================================
-- GrooveIQ — Watch list (documentaries and films)
-- Items link to scenes and carry topic keywords so Ask can
-- recommend them from a question.
-- First batch: DJ Mag, "10 essential '90s rave documentaries to watch online now"
-- (Daniel Dylan Wray, 17 Nov 2026), plus details from festival, press and broadcast listings.
-- ============================================================

create table watch_items (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  title text not null,
  kind text not null default 'documentary' check (kind in ('documentary', 'film', 'tv', 'mix', 'talk')),
  year smallint,
  director text,
  runtime_minutes smallint,
  summary text,                 -- what it is about, in our words
  why_watch text,               -- one line on why it matters
  topics text[] not null default '{}',  -- lowercase keywords matched against Ask questions
  watch_url text,               -- where to stream, when known
  watch_label text,             -- e.g. "Apple TV", "Search YouTube"
  is_available boolean not null default true,
  source_url text,              -- where we found it
  created_at timestamptz not null default now()
);

create table watch_item_scenes (
  watch_item_id uuid references watch_items(id) on delete cascade,
  scene_id uuid references scenes(id) on delete cascade,
  primary key (watch_item_id, scene_id)
);

create index idx_watch_items_topics on watch_items using gin (topics);
create index idx_watch_item_scenes_scene on watch_item_scenes(scene_id);

alter table watch_items enable row level security;
alter table watch_item_scenes enable row level security;
create policy "public read" on watch_items for select using (true);
create policy "public read" on watch_item_scenes for select using (true);

-- ============ Seed: '90s rave documentaries ============

insert into watch_items (slug, title, kind, year, director, runtime_minutes, summary, why_watch, topics, watch_url, watch_label, is_available, source_url) values
(
  'free-party-a-folk-history',
  'Free Party: A Folk History',
  'documentary', 2023, 'Aaron Trinder', 104,
  'The UK free party and traveller movement, told largely through footage shot by the sound system crews and travellers themselves. It runs from early Glastonbury through crews like DiY and Smokescreen to the 1992 Castlemorton rave, a week-long gathering of an estimated 30,000+ people, and the Criminal Justice Act of 1994 that followed. Contributors include Spiral Tribe, Bedlam, Colin Dale and DiY affiliates.',
  'The most detailed on-the-ground history of free parties, from people who were usually camera-shy.',
  array['free party','free parties','travellers','new age travellers','sound system','spiral tribe','diy','castlemorton','criminal justice act','glastonbury','uk rave','illegal rave','90s rave'],
  'https://freepartydoc.info/', 'freepartydoc.info', true,
  'https://djmag.com/features/10-essential-90s-rave-documentaries-watch-online-now'
),
(
  'dancing-on-narrow-ground',
  'Dancing on Narrow Ground: Youth & Dance in Ulster',
  'documentary', null, 'Desmond Bell', null,
  'Rave in Northern Ireland before the Good Friday Agreement. It follows two groups of young people, one from Protestant East Belfast and one from the Catholic Falls Road, mostly away from the dancefloor, and asks whether raving could bring them together. The answer is mixed: the rave offered a brief non-sectarian space, but the divisions returned once people left. Made for the BBC but never broadcast; sources date it between 1993 and 1995.',
  'A bleak, honest test of the idea that the dancefloor unites people.',
  array['northern ireland','belfast','ulster','sectarian','troubles','unity','youth','uk rave','90s rave','ireland'],
  'https://www.youtube.com/results?search_query=Dancing+on+Narrow+Ground+Youth+Dance+in+Ulster', 'Search YouTube', true,
  'https://djmag.com/features/10-essential-90s-rave-documentaries-watch-online-now'
),
(
  'generation-of-sound',
  'Generation of Sound',
  'documentary', 1993, null, null,
  'A homemade camcorder documentary shot in 1992–93, while the early US rave scene was happening. It visits DJs, artists and promoters including Frankie Bones and Ron D. Core in LA, San Diego, Houston, New York and Las Vegas.',
  'One of the few rave documentaries filmed at the time rather than looking back.',
  array['us rave','american rave','frankie bones','ron d core','storm raves','new york','los angeles','las vegas','houston','san diego','90s rave','plur'],
  'https://www.youtube.com/results?search_query=Generation+of+Sound+rave+documentary+1993', 'Search YouTube', true,
  'https://djmag.com/features/10-essential-90s-rave-documentaries-watch-online-now'
),
(
  'paraiso',
  'Paraíso',
  'documentary', 2025, 'Daniel Mota', 78,
  'Portugal''s thriving 90s dance scene: clubs, warehouse parties and raves in castles, including a 1994 castle rave at Santa Maria da Feira with Danny Tenaglia and Jaydee. It is built from previously unseen VHS archive and first-hand testimony, and includes primetime TV news coverage of the underground. Produced by João Ervedosa and DJ and label boss Maria Guedes. It premiered at IndieLisboa in May 2025.',
  'Shows a country nobody counted as a rave hub was going off.',
  array['portugal','lisbon','porto','castle rave','90s rave','danny tenaglia','european rave'],
  'https://discosparaiso.com/en/movie/', 'Film website', false,
  'https://djmag.com/features/10-essential-90s-rave-documentaries-watch-online-now'
),
(
  'close-up-north-rave',
  'Close Up North: Rave',
  'tv', 1993, null, null,
  'A BBC North news-style report following the build-up to, running of and aftermath of a rare large legal rave on the outskirts of Newcastle upon Tyne. It explains DJing to a general audience with turntable demonstrations, and has surprisingly balanced input from police alongside ravers, DJs, environment officers, security and a disapproving local reverend.',
  'A time capsule of how mainstream TV saw rave, and what happened when a rave was allowed to go ahead legally.',
  array['newcastle','north east','legal rave','police','uk rave','90s rave','bbc'],
  'https://www.youtube.com/results?search_query=Close+Up+North+Rave+1993+BBC', 'Search YouTube', true,
  'https://djmag.com/features/10-essential-90s-rave-documentaries-watch-online-now'
),
(
  'lola-da-musica-drum-and-bass',
  'Lola Da Musica: Drum & Bass',
  'tv', 1996, null, 25,
  'A short Dutch TV documentary on the UK drum & bass scene in 1996, featuring Squarepusher, Photek and Source Direct. Artists walk through their home studio set-ups and working methods, with clips of live shows. Part of the Lola Da Musica series, which also made an episode on gabber.',
  'Rare footage of how 90s drum & bass producers actually worked.',
  array['drum & bass','drum and bass','dnb','jungle','photek','source direct','squarepusher','studio','production','90s'],
  'https://www.youtube.com/results?search_query=Lola+Da+Musica+drum+and+bass+1996', 'Search YouTube', true,
  'https://djmag.com/features/10-essential-90s-rave-documentaries-watch-online-now'
),
(
  'between-the-beats',
  'Between the Beats',
  'documentary', 2024, 'Martin O''Brien', 89,
  'The rise of rave in San Francisco and the Bay Area, roughly 1989 to 1999. Interviewees include DJ Harvey, DJ Dan, Doc Martin, Sharon Virtue and Brian Behlendorf, who helped put the Bay Area scene on the map through online communities including the influential IDM mailing list. It is built from archive gathered from 90+ sources (camcorder footage, flyers, interviews) and traces the links between UK acid house and the West Coast scene, setting the scene among San Francisco''s DIY countercultures before Big Tech.',
  'The most polished film on the West Coast rave story.',
  array['san francisco','bay area','west coast','us rave','american rave','dj harvey','doc martin','dj dan','idm','internet','acid house','90s rave'],
  'https://tv.apple.com/us/movie/between-the-beats/umc.cmc.uaemjh6vnrv1zghzzmlj23qo', 'Apple TV', true,
  'https://djmag.com/features/10-essential-90s-rave-documentaries-watch-online-now'
),
(
  'rotterdam-rave-culture',
  'Rotterdam Rave Culture: 30 Years of Heritage',
  'documentary', 2025, 'Dennis van Rijswijk', 45,
  'Rotterdam''s rave history from the 90s gabber boom to today, produced with journalist Holly Dicker (author of ''Dance or Die: A History of Hardcore'') and presented by Van Rijswijk''s rave archive Holy Ravers. It covers the Fast Forward Dance Parade, which drew hundreds of thousands from 1997, and puts at its centre a fatal shooting at a beach party that changed the scene''s fortunes. Interviewees include DJ Panic. It premiered at International Film Festival Rotterdam in January 2025.',
  'The story of gabber''s home city, told by the people who kept its archive.',
  array['rotterdam','netherlands','dutch','gabber','hardcore','fast forward dance parade','ffwd','90s rave','european rave'],
  'https://www.youtube.com/results?search_query=Rotterdam+Rave+Culture+30+Years+of+Heritage', 'Search YouTube', true,
  'https://djmag.com/features/10-essential-90s-rave-documentaries-watch-online-now'
),
(
  'e-is-for-ecstasy',
  'E is for Ecstasy',
  'tv', 1992, null, null,
  'An episode of the BBC series Everyman, first shown on BBC One in May 1992, about the ecstasy boom behind UK rave. Users speak candidly alongside medical experts, with footage of clubs in full swing. Despite the tabloid panic of the time, it is even-handed: it covers the dangers but also tries to understand why young people wanted to gather, take drugs and dance. DJ Mag and Vice identify the narrator as Steve Coogan.',
  'A rare calm look at ecstasy at the height of the moral panic.',
  array['ecstasy','mdma','drugs','moral panic','media','uk rave','acid house','90s rave','bbc'],
  'https://www.youtube.com/results?search_query=E+is+for+Ecstasy+1992+BBC+Everyman', 'Search YouTube', true,
  'https://djmag.com/features/10-essential-90s-rave-documentaries-watch-online-now'
),
(
  'everybody-in-the-place',
  'Everybody in the Place: An Incomplete History of Britain 1984–1992',
  'documentary', 2019, 'Jeremy Deller', 61,
  'Artist Jeremy Deller teaches a class of A-Level politics students about acid house and rave using rare archive footage. He ties them to the miners'' strike, the Traveller convoys, British-Caribbean sound system culture, Thatcher-era politics and Chicago''s gay clubs, where house music began. It covers the Second Summer of Love, the media hysteria and the decline, arguing that rave did not come from nowhere. It premiered at Frieze in 2018 and aired on BBC Four in 2019.',
  'The best film on why rave happened, not just what happened.',
  array['acid house','second summer of love','uk rave','thatcher','miners strike','travellers','sound system','chicago','house music','gay clubs','politics','class','shoom','1988'],
  'https://www.youtube.com/results?search_query=Everybody+in+the+Place+Jeremy+Deller', 'Search YouTube', true,
  'https://djmag.com/features/10-essential-90s-rave-documentaries-watch-online-now'
);

-- Link to existing scenes where the subject overlaps
insert into watch_item_scenes (watch_item_id, scene_id)
select w.id, s.id
from (values
  ('everybody-in-the-place', 'chicago-house')
) as v(item_slug, scene_slug)
join watch_items w on w.slug = v.item_slug
join scenes s on s.slug = v.scene_slug;
