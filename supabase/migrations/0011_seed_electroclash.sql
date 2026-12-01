-- ============================================================
-- GrooveIQ — Electroclash scene
-- Source: Ben Murphy, "A brief history of electroclash", DJ Mag, 12 Nov 2026
-- https://djmag.com/features/brief-history-of-electroclash
-- ============================================================

-- Scene
insert into scenes (slug, name, city, era_start, era_end, anchor_venue, key_figures, order_index, overview, dj_culture, dance_styles) values
(
  'electroclash',
  'Electroclash',
  'Munich / New York / London',
  1996,
  2004,
  'Nag Nag Nag at Ghetto, London',
  'DJ Hell, The Hacker, Kittin, Peaches, Larry Tee, Fischerspooner',
  5,
  'Electroclash came out of the late-90s underground and peaked around 2001. It welded Detroit electro, 80s synth-pop and new wave, post-punk, disco and hi-NRG into a brash club hybrid with deadpan, ironic or explicit vocals. It was a reaction to two things: techno that had become anonymous and over-serious, and the superclub world of trance and handbag house. The sound grew around DJ Hell''s Munich label International Deejay Gigolo, with Dopplereffekt''s ''Pornoactress'' (1996) often named as the first real electroclash track. For years it was just called "electro" or "the Gigolo style". The name stuck after Larry Tee''s Electroclash Festival in New York in 2001, headlined by Peaches, Fischerspooner and Detroit Grand Pubahs. London''s Nag Nag Nag made it a queer, fashion-led club phenomenon. By 2004 the original wave had faded, but its DNA runs through electro-house, blog house, DFA disco-punk, Ed Banger, nu-rave, indie sleaze and the hyperpop of SOPHIE and Charli XCX.',
  'DJs played omnivorous, genre-clashing sets. At Nag Nag Nag a night ran from electronica through the new electro sound, punk rock and 80s synth-pop B-sides into techno at the end. DJ Hell''s sets and Gigolo curation defined the sound in Munich. Live performance mattered as much as DJing: Fischerspooner''s 20-person ensemble shows and Peaches'' confrontational gigs turned club tracks into theatre. Mash-ups were part of the language too, through 2ManyDJs'' ''As Heard On Radio Soulwax Pt. 2'' and bootlegs like Girls On Top''s Kraftwerk-meets-Whitney Houston ''I Wanna Dance With Numbers''.',
  'Dressing up was half the point. Fashion and performance art collided on the dancefloor, with anything from fur coats with nothing underneath to a lampshade on the head. Nag Nag Nag was a queer night drawing artists, designers and celebrities like Kate Moss, Alexander McQueen and Björk. The roots were cabaret, disco and hi-NRG, and women and queer artists such as Peaches, Chicks On Speed, Le Tigre and Kittin were at the front.'
);

-- Artists
insert into artists (slug, name, bio, birth_year, active_years) values
(
  'dj-hell',
  'DJ Hell',
  'DJ Hell (Helmut Geier) is a Munich DJ and producer. He first broke through with the moody 1992 single ''My Definition Of House Music''. He founded International Deejay Gigolo Records, and in the late 90s his DJ sets and the label''s curation of electro, Italo, Chicago house, EBM, new wave and disco shaped what became electroclash. He asked The Hacker for "something with a hook", which led to ''1982''. He also covered the obscure 1981 punk track ''Suicide Commando'' by No More on Disko B. In 2025 he released the album ''NEOCLASH''.',
  null,
  '1980s–present'
),
(
  'the-hacker',
  'The Hacker',
  'The Hacker (Michel Amato) grew up in Grenoble, France, loving synth-pop. Around 1990, UK acid house by S''Express and Bomb The Bass pulled him into rave and techno. He met Kittin in 1992. By the late 90s he was bored with techno and set out to fuse rave techno with the electropop of Depeche Mode, Kraftwerk, Yazoo and Visage. He calls Dopplereffekt''s ''Pornoactress'' the first real electroclash track. With Kittin he made the ''Champagne! EP'' (1997) and ''First Album'' (2001). He now releases on Rekids, including a project with Swedish vocalist Rein.',
  null,
  '1990s–present'
),
(
  'kittin',
  'Kittin',
  'Kittin (Caroline Hervé, formerly Miss Kittin) is a French DJ, producer and vocalist. Her deadpan, celebrity-mocking vocals on ''Frank Sinatra'' (1997, with The Hacker) set one of electroclash''s defining traits. She became an underground star through ''First Album'' with The Hacker and her vocals on Felix da Housecat''s ''Silver Screen, Shower Scene'' and ''Madame Hollywood'' (2001). She has said that at the time they simply called it "electro", rooted in Aux 88 and Drexciya. She recently dropped "Miss" from her name.',
  null,
  '1990s–present'
),
(
  'peaches',
  'Peaches',
  'Peaches (Merrill Nisker) is a Canadian musician and vocalist from Toronto. She was in the folk group Mermaid Cafe and the rock band The Shit, and worked as a teacher. Her debut single ''Lovertits'' came out on Berlin''s Kitty-Yo in 2000. It was followed by ''Fuck The Pain Away'', ''Set It Off'' and the album ''The Teaches Of Peaches''. Her raw electronic punk, explicit lyrics and confrontational live shows made her an icon of the scene, and she headlined the first Electroclash Festival. She argues that club culture is queer, trans and POC culture, running from disco to house to electroclash. Her 2026 album is ''No Lube So Rude''.',
  null,
  '2000–present'
),
(
  'larry-tee',
  'Larry Tee',
  'Larry Tee is a New York DJ, producer and promoter. In 2001 he launched the Electroclash Festival with photographer Conrad Ventur, who was his partner. They funded it themselves, fly-posted New York by hand and lost all their money. Headlined by Peaches, Fischerspooner and Detroit Grand Pubahs, it made the word "electroclash" stick. Tee saw it as the rock''n''roll of electronic music, and a rebuke to the progressive house, handbag house and trance of the time. He is now making an electroclash documentary with Ventur.',
  null,
  '1990s–present'
),
(
  'dopplereffekt',
  'Dopplereffekt',
  'Dopplereffekt is the Detroit electro project of Gerald Donald (of Drexciya) with Michaela To-Nhan Bertel. Their 1996 ''Infophysix'' EP includes ''Infophysix'', ''Speak & Spell'' and ''Pornoactress''. It paired 4/4 beats and a metallic sheen with vocal hooks and a deliberate 80s look, mixing early Detroit, Kraftwerk and synth-pop. The Hacker names ''Pornoactress'' as the first real electroclash track.',
  null,
  '1995–present'
),
(
  'anthony-rother',
  'Anthony Rother',
  'Anthony Rother is a German electro artist. His ''Sex With The Machines'' EP (Kanzleramt, 1997) had robotic vocals and Kraftwerk-like melodies, and is a proto-electroclash landmark. DJ Hell played his records. Rother says that before the genre had a name it was simply "the Gigolo style".',
  null,
  '1990s–present'
),
(
  'i-f',
  'I-F',
  'I-F is a Dutch producer from The Hague. ''Space Invaders Are Smoking Grass'' (Interdimensional Transmissions, 1998) is a lo-fi, 8-bit update of Italo disco and hi-NRG with an arpeggio bassline and treated vocals. It is widely counted as an early electroclash classic, though I-F rejected the label. His mix ''Mixed Up In The Hague Vol. 1'' (2000) collected the 80s dance records that inspired him. He also released the album ''Fucking Consumer'' on Disko B.',
  null,
  '1990s–present'
),
(
  'chicks-on-speed',
  'Chicks On Speed',
  'Chicks On Speed are a feminist art and music collective formed in Munich, and one of the most important acts in electroclash. ''Euro Trash Girl'' (1998) set Melissa E. Logan''s detached spoken vocal, about a disastrous, funny trip around Europe, over a skippy minimal house beat.',
  null,
  '1997–present'
),
(
  'fischerspooner',
  'Fischerspooner',
  'Fischerspooner are a New York electronic duo from a performance art and musical theatre background. They were known for elaborate 20-person live shows. ''Emerge'' (2001), with throbbing synth arpeggios and earworm vocals, was self-released, then put out on Gigolo. After a bidding war it was signed to Ministry Of Sound for a reported $1 million, but only scraped into the charts. They co-headlined the first Electroclash Festival.',
  null,
  '1998–present'
),
(
  'felix-da-housecat',
  'Felix da Housecat',
  'Felix da Housecat is a Chicago house producer who crossed into electroclash in 2001. ''Silver Screen, Shower Scene'' featured Miss Kittin and a synth sample from The Flirts'' hi-NRG classic ''Passion''. It and ''Madame Hollywood'', from the album ''Kittenz and Thee Glitz'', satirised fame and the media''s scrutiny of women''s bodies.',
  null,
  '1980s–present'
),
(
  'tiga',
  'Tiga',
  'Tiga is a Canadian DJ and producer. His 2001 electro remake of Corey Hart''s ''Sunglasses At Night'', with Zyntherius, was a hit and gave its name to a London club night. He is one of the artists who carried electroclash into the pop charts. Decades later he collaborated with Fcukers on ''Silk Scarf''.',
  null,
  '1990s–present'
),
(
  'jonny-slut',
  'Jonny Slut',
  'Jonny Slut is a London DJ and promoter. After hearing Fischerspooner''s ''Emerge'' and ADULT.''s ''Hand To Phone'' on Pete Tong''s Radio 1 show in 2001, he started Nag Nag Nag with Fil OK and JoJo De Freq. With Fil OK he recorded ''Hooked On Radiation'' as Atomizer on Gigolo, co-written with Jimmy Cauty of The KLF and best known in its Pet Shop Boys remix. In 2025 he compiled the five-CD box set ''When The 2000s Clashed: Machine Music For A New Millennium''.',
  null,
  '1980s–present'
);

-- Labels
insert into labels (slug, name, founding_story, founded_year, city) values
('international-deejay-gigolo', 'International Deejay Gigolo', 'DJ Hell''s Munich label was the engine of electroclash. Releases included Miss Kittin & The Hacker''s ''Champagne! EP'', Zombie Nation''s Commodore 64-sampling ''Kernkraft 400'', Vitalic''s ''Poney'' and ''La Rock 01'', Fischerspooner''s ''Emerge'' and Atomizer''s ''Hooked On Radiation''. Its blend of electro, Italo, Chicago house, EBM, new wave and disco was so distinctive that before the word electroclash existed, people called it "the Gigolo style". Gigolo artists soundtracked fashion shows in London, Paris and Milan.', null, 'Munich'),
('disko-b', 'Disko B', 'The Munich label that was originally Gigolo''s parent. It released Dakar & Grinser''s sleazy electro version of the Stooges'' ''I Wanna Be Your Dog'', I-F''s album ''Fucking Consumer'' and DJ Hell''s cover of No More''s ''Suicide Commando'', which underlined electroclash''s punk connection.', null, 'Munich'),
('kitty-yo', 'Kitty-Yo', 'A Berlin label that started as an outlet for post-rock electronica. It released Peaches'' debut single ''Lovertits'' in 2000.', null, 'Berlin'),
('kanzleramt', 'Kanzleramt', 'A German techno and electro label that released Anthony Rother''s proto-electroclash ''Sex With The Machines'' EP in 1997.', null, null),
('interdimensional-transmissions', 'Interdimensional Transmissions', 'A Detroit label that released I-F''s ''Space Invaders Are Smoking Grass'' in 1998.', null, 'Detroit');

insert into label_scenes (label_id, scene_id)
select l.id, s.id from labels l, scenes s
where s.slug = 'electroclash'
  and l.slug in ('international-deejay-gigolo', 'disko-b', 'kitty-yo', 'kanzleramt', 'interdimensional-transmissions');

insert into label_genealogy (parent_label_id, child_label_id, relationship)
select p.id, c.id, 'parent label'
from labels p, labels c
where p.slug = 'disko-b' and c.slug = 'international-deejay-gigolo';

insert into label_artists (label_id, artist_id, notes)
select l.id, a.id, v.notes
from (values
  ('international-deejay-gigolo', 'dj-hell',        'Founder'),
  ('international-deejay-gigolo', 'the-hacker',     '''Champagne! EP'' with Miss Kittin, 1997'),
  ('international-deejay-gigolo', 'kittin',         '''Champagne! EP'' with The Hacker, 1997'),
  ('international-deejay-gigolo', 'fischerspooner', '''Emerge'', 2001'),
  ('international-deejay-gigolo', 'jonny-slut',     '''Hooked On Radiation'' as Atomizer'),
  ('disko-b',                     'i-f',            '''Fucking Consumer'' album'),
  ('disko-b',                     'dj-hell',        'Cover of No More''s ''Suicide Commando'''),
  ('kitty-yo',                    'peaches',        '''Lovertits'', 2000'),
  ('kanzleramt',                  'anthony-rother', '''Sex With The Machines'' EP, 1997'),
  ('interdimensional-transmissions', 'i-f',         '''Space Invaders Are Smoking Grass'', 1998')
) as v(label_slug, artist_slug, notes)
join labels l on l.slug = v.label_slug
join artists a on a.slug = v.artist_slug;

-- Venues
insert into venues (slug, name, city, years_active, description) values
(
  'ghetto-soho',
  'Ghetto (Nag Nag Nag)',
  'London',
  '2001–2008',
  'Simon Hobart''s Soho club behind The Astoria, home of Nag Nag Nag. The night was started in 2001 by Jonny Slut, Fil OK and JoJo De Freq, and named after a Cabaret Voltaire track. It began at a run-down Soho venue, then moved to Ghetto and had queues round the block within weeks. It was a queer night that printed "electroclash" on its flyers and drew Kate Moss, Alexander McQueen and Björk. It closed in 2008 and has since returned as a bi-monthly event in Hoxton with Dark Room.'
),
(
  'the-end-london',
  'The End (Trash)',
  'London',
  '2000s',
  'Erol Alkan''s night Trash at The End mixed indie kids and electro heads with an omnivorous, Nag Nag Nag-style music policy, bridging electroclash and the indie-dance era that followed.'
);

update venues set scene_id = (select id from scenes where slug = 'electroclash')
where slug in ('ghetto-soho', 'the-end-london');

-- Link artists to scene
insert into artist_scenes (artist_id, scene_id, influence_rating, role)
select a.id, s.id, v.rating, v.role
from (values
  ('dj-hell',           10, 'DJ / Label founder'),
  ('the-hacker',        10, 'Producer'),
  ('kittin',            10, 'DJ / Producer / Vocalist'),
  ('peaches',            9, 'Artist / Performer'),
  ('larry-tee',          8, 'DJ / Promoter'),
  ('dopplereffekt',      8, 'Producer'),
  ('anthony-rother',     7, 'Producer'),
  ('i-f',                7, 'Producer'),
  ('chicks-on-speed',    8, 'Group'),
  ('fischerspooner',     9, 'Live act'),
  ('felix-da-housecat',  8, 'Producer'),
  ('tiga',               7, 'DJ / Producer'),
  ('jonny-slut',         7, 'DJ / Promoter')
) as v(artist_slug, rating, role)
join artists a on a.slug = v.artist_slug
cross join (select id from scenes where slug = 'electroclash') s;

-- Influence edges
insert into artist_influences (from_artist_id, to_artist_id, weight, note)
select f.id, t.id, v.weight, v.note
from (values
  ('dopplereffekt', 'the-hacker', 9, 'The Hacker calls ''Pornoactress'' (1996) the first real electroclash track and a game-changer for him and Kittin'),
  ('dopplereffekt', 'kittin',     8, 'Kittin and The Hacker heard ''Pornoactress'' as the way forward'),
  ('dj-hell',       'the-hacker', 8, 'Hell asked The Hacker for "something with a hook", which led to ''1982'''),
  ('dj-hell',       'anthony-rother', 6, 'Hell played Rother''s records; Rother saw the early sound as "the Gigolo style"'),
  ('fischerspooner', 'jonny-slut', 7, 'Hearing ''Emerge'' on Radio 1 in 2001 inspired Jonny Slut to start Nag Nag Nag'),
  ('kittin',        'felix-da-housecat', 6, 'Kittin''s vocals defined Felix da Housecat''s electroclash crossover ''Silver Screen, Shower Scene''')
) as v(from_slug, to_slug, weight, note)
join artists f on f.slug = v.from_slug
join artists t on t.slug = v.to_slug
on conflict (from_artist_id, to_artist_id) do nothing;

-- Key tracks
insert into tracks (title, artist_id, scene_id, label_id, release_year, notes)
select v.title, a.id, s.id, l.id, v.yr, v.notes
from (values
  ('Pornoactress',                      'dopplereffekt',     null,                              1996, 'From the ''Infophysix'' EP; The Hacker calls it the first real electroclash track'),
  ('Sex With The Machines',             'anthony-rother',    'kanzleramt',                      1997, 'Proto-electroclash EP with robotic vocals and Kraftwerk-like melodies'),
  ('Frank Sinatra',                     'the-hacker',        'international-deejay-gigolo',     1997, 'Miss Kittin & The Hacker, ''Champagne! EP''. Deadpan celebrity parody that set the genre''s vocal style'),
  ('1982',                              'the-hacker',        'international-deejay-gigolo',     1997, 'Miss Kittin & The Hacker. A tribute to 80s synth-pop, written in one afternoon after DJ Hell asked for a hook'),
  ('Space Invaders Are Smoking Grass',  'i-f',               'interdimensional-transmissions',  1998, 'Lo-fi 8-bit take on Italo and hi-NRG; an early classic its creator disowned as electroclash'),
  ('Euro Trash Girl',                   'chicks-on-speed',   null,                              1998, 'Deadpan spoken-word tale of a disastrous European trip'),
  ('Lovertits',                         'peaches',           'kitty-yo',                        2000, 'Peaches'' debut single: raw lo-fi beat, dark synth bass, explicit lyrics'),
  ('Emerge',                            'fischerspooner',    'international-deejay-gigolo',     2001, 'Genre anthem; signed to Ministry Of Sound for a reported $1 million'),
  ('Silver Screen, Shower Scene',       'felix-da-housecat', null,                              2001, 'Feat. Miss Kittin; built on a synth sample from The Flirts'' ''Passion'''),
  ('Sunglasses At Night',               'tiga',              null,                              2001, 'Tiga & Zyntherius'' electro remake of Corey Hart; named a London club night'),
  ('Hooked On Radiation',               'jonny-slut',        'international-deejay-gigolo',     null, 'As Atomizer with Fil OK, co-written with Jimmy Cauty of The KLF; best known in its Pet Shop Boys remix')
) as v(title, artist_slug, label_slug, yr, notes)
join artists a on a.slug = v.artist_slug
cross join (select id from scenes where slug = 'electroclash') s
left join labels l on l.slug = v.label_slug;

-- Sample lineage
insert into sample_links (sampling_track_id, sampling_track_title, sampling_artist_name, sampling_year, source_track_title, source_artist_name, source_year, source_label, sample_type, description, scene_id)
select t.id, 'Silver Screen, Shower Scene', 'Felix da Housecat feat. Miss Kittin', 2001, 'Passion', 'The Flirts', null, null, 'other',
  'An in-your-face synth sample from The Flirts'' hi-NRG classic drives the track, drawing a direct line between one of electroclash''s inspirations and the genre itself.',
  t.scene_id
from tracks t where t.title = 'Silver Screen, Shower Scene' and t.scene_id = (select id from scenes where slug = 'electroclash');

-- Primary source
insert into primary_sources (scene_id, kind, title, source_name, source_url, attribution)
select id, 'article', 'A brief history of electroclash', 'DJ Mag', 'https://djmag.com/features/brief-history-of-electroclash', 'Ben Murphy, 12 November 2026'
from scenes where slug = 'electroclash';

-- Quiz questions
with s as (select id from scenes where slug = 'electroclash')
insert into quiz_questions (question, options, correct_index, explanation, scene_id, difficulty, category)
values
(
  'Which 1996 track does The Hacker call "the first real electroclash track"?',
  '["Dopplereffekt – Pornoactress", "Kraftwerk – The Model", "Cybotron – Clear", "Drexciya – Bubble Metropolis"]'::jsonb,
  0,
  'Dopplereffekt, Gerald Donald of Drexciya with Michaela To-Nhan Bertel, released ''Pornoactress'' on the ''Infophysix'' EP in 1996. The Hacker says it showed him and Kittin the way forward.',
  (select id from s), 'medium', 'history'
),
(
  'Before it had a name, what did people often call the electroclash sound?',
  '["Synthwave", "The Gigolo style", "Minimal wave", "Electro-funk"]'::jsonb,
  1,
  'Anthony Rother remembers it simply as "the Gigolo style", after DJ Hell''s Munich label International Deejay Gigolo. Journalists also tried names like "synthcore" before "electroclash" stuck.',
  (select id from s), 'medium', 'labels'
),
(
  'Who launched the Electroclash Festival in New York in 2001?',
  '["Jonny Slut", "Erol Alkan", "Larry Tee", "DJ Hell"]'::jsonb,
  2,
  'Larry Tee put on the first festival with photographer Conrad Ventur. They funded it themselves and lost every cent, but it made the word "electroclash" stick. Peaches, Fischerspooner and Detroit Grand Pubahs headlined.',
  (select id from s), 'easy', 'history'
),
(
  'Which London club night printed "electroclash" on its flyers and drew Kate Moss, Alexander McQueen and Björk?',
  '["Trash", "Nag Nag Nag", "Trailer Trash", "Sunglasses At Night"]'::jsonb,
  1,
  'Nag Nag Nag was started in 2001 by Jonny Slut, Fil OK and JoJo De Freq, and named after a Cabaret Voltaire track. Its home was Ghetto in Soho, where it had queues round the block within weeks.',
  (select id from s), 'easy', 'culture'
),
(
  'Miss Kittin & The Hacker''s ''1982'' is a tribute to which kind of music?',
  '["Chicago acid house", "Italo disco", "80s synth-pop like Yazoo, New Order and Depeche Mode", "Detroit techno"]'::jsonb,
  2,
  'The lyrics name-check Yazoo''s ''Don''t Go'', New Order''s ''Blue Monday'' and Depeche Mode''s ''Just Can''t Get Enough''. In 1997, 80s sounds were deeply unfashionable, while French Touch was looking back to 70s disco instead.',
  (select id from s), 'medium', 'artists'
),
(
  'Fischerspooner''s ''Emerge'' was reportedly signed to Ministry Of Sound for how much?',
  '["$100,000", "$250,000", "$1 million", "$5 million"]'::jsonb,
  2,
  'After a bidding war, ''Emerge'' went to Ministry Of Sound for a reported $1 million. Despite that, it only scraped into the pop charts.',
  (select id from s), 'hard', 'history'
),
(
  'Felix da Housecat''s ''Silver Screen, Shower Scene'' is built on a synth sample from which hi-NRG classic?',
  '["The Flirts – Passion", "Divine – You Think You''re A Man", "Hazell Dean – Searchin''", "Bronski Beat – Hit That Perfect Beat"]'::jsonb,
  0,
  'The Flirts'' ''Passion'' supplies the synth hook, linking electroclash directly to the hi-NRG records that inspired it. Miss Kittin''s vocal both celebrates and mocks the glamour of fame.',
  (select id from s), 'hard', 'artists'
),
(
  'Which Berlin label released Peaches'' debut single ''Lovertits'' in 2000?',
  '["Tresor", "Kitty-Yo", "Kanzleramt", "Disko B"]'::jsonb,
  1,
  'Kitty-Yo started as an outlet for post-rock electronica before releasing ''Lovertits''. Peaches, a former teacher from Toronto, followed it with ''Fuck The Pain Away'' and ''The Teaches Of Peaches''.',
  (select id from s), 'medium', 'labels'
);
