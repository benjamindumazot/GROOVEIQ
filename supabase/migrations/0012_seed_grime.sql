-- ============================================================
-- GrooveIQ — Grime scene (seeded from the story of 'Pulse X')
-- Source: Rob McCallum, "How Youngstar's 'Pulse X' shaped the sound of grime", DJ Mag, 26 Nov 2026
-- https://djmag.com/features/how-youngstars-pulse-x-shaped-sound-of-grime
-- ============================================================

-- Scene
insert into scenes (slug, name, city, era_start, era_end, anchor_venue, key_figures, order_index, overview, dj_culture, dance_styles) values
(
  'grime',
  'Grime',
  'London',
  2001,
  null,
  'London pirate radio / Eskimo Dance / Sidewinder',
  'Youngstar, Wiley, Dizzee Rascal, Slimzee, Skepta',
  6,
  'Grime grew out of UK garage around 2001, as the genre splintered into darker, sparser sounds and young London MCs needed beats built for them. Producers like Wiley, Dizzee Rascal, Jon E Cash and Youngstar stripped tracks down to distorted, often square-wave basslines and bare drums. Before it was called grime, its strands had names like Wiley''s "eskibeat", Jon E Cash''s "sub low", "nu shape" and "8-bar". So Solid Crew''s ''Dilema'' (2000), Sticky''s ''Booo!'' (2001) and Pay As U Go''s ''Know We'' (2001) pointed the way. Musical Mob''s ''Pulse X'' (recorded 2001, released 2002), produced by Youngstar, became the 8-bar blueprint: two repeating eight-bar sections of distorted bass, claps and hi-hat. It is still played through three generations of grime.',
  'Grime was built on pirate radio and dubplates. Producers had exclusive acetates cut at places like Music House in Holloway and handed them to DJs such as Slimzee, DJ EZ and Heartless Crew. A hot dub could be on several stations at the same moment. Tracks were structured for MCs passing the mic fast, so an eight-bar switch-up was a cue for the next MC. Raves like Eskimo Dance and Sidewinder were recorded and sold as tape packs, which spread new beats and new MCs across the country.',
  'A rave and radio culture centred on the MC: crowds reacting to bars and calling for rewinds of big dubs, at nights like Eskimo Dance at Area in Watford and Sidewinder in Milton Keynes.'
);

-- Artists
insert into artists (slug, name, bio, birth_year, active_years) values
(
  'youngstar',
  'Youngstar',
  'Youngstar (Daryl Nurse) is a producer from Hendon, North-West London. He grew up on jungle and drum & bass (Ray Keith, Roni Size, DJ Krust, Shy FX, V Recordings) and started making beats at 15. Aged 18, as part of Musical Mob, he made ''Pulse X'' in a single 2001 session in his parents'' garage studio, using Propellerhead ReBirth. It became the 8-bar blueprint for grime. In 2002 he started his own label, DDJs Productions, releasing ''Revival'', ''Bongo'', ''The Formula'', ''Bongcat'', ''Formula 2'' and ''Shotta Riddim''. He also produced Dizzee Rascal''s ''Stand Up Tall''.',
  null,
  '1998–present'
),
(
  'musical-mob',
  'Musical Mob',
  'Musical Mob was a North-West London production collective: Youngstar with Dynamic M, LMG, J Wing, Rugrat, Untouchable and MC DizzMan. They turned down an offer from EMI to release ''Pulse X'' themselves in early 2002, and sold over 6,000 copies within weeks. Their label Musical Mob Royale followed it with ''The Understanding'', ''Raw 2 Da Floor'' and ''Salsa''.',
  null,
  '2000–2002'
),
(
  'wiley',
  'Wiley',
  'Wiley was one of the key producers and MCs of grime''s first wave. He called his productions "eskibeat", built on sliding square-wave synth melodies. He spat over ''Pulse X'' on tape packs in 2001 and over ''Pulse X (VIP)'' with Dizzee Rascal at Sidewinder.',
  null,
  '1990s–present'
),
(
  'dizzee-rascal',
  'Dizzee Rascal',
  'Dizzee Rascal was among the first-wave producers and MCs making minimal, square-wave grime. He appeared on 2001 tape packs over ''Pulse X''. Youngstar produced ''Stand Up Tall'', the chart-topping lead single from Dizzee''s second album ''Showtime''.',
  null,
  '2000s–present'
),
(
  'slimzee',
  'Slimzee',
  'Slimzee was one of the pirate radio DJs who made ''Pulse X'' inescapable in summer 2001. He hammered the VIP version that became the B-side of the second pressing. He later made ''Pulse Breaks'' with AS.IF Kid as E3 Breaks.',
  null,
  '1990s–present'
),
(
  'heartless-crew',
  'Heartless Crew',
  'Heartless Crew were a London DJ and MC crew. Youngstar gave the first ''Pulse X'' dubplate to their DJ Fonti, and the crew''s plays in Ayia Napa set off the demand for it. They later freestyled over it at Alexandra Palace.',
  null,
  '1990s–2000s'
),
(
  'so-solid-crew',
  'So Solid Crew',
  'So Solid Crew were a large South London collective who stripped garage beats right back to make room for MCs. ''Dilema'' (circulating as a dubplate before its 2000 release) used an alternating 16-bar/8-bar structure that gave MCs a frame to flow over. It was a key step towards grime.',
  null,
  '1998–present'
),
(
  'skepta',
  'Skepta',
  'Skepta is a grime MC and producer. His ''Pulse Eskimo'' combined the sound of ''Pulse X'' and ''Pulse Y'' with Wiley''s sliding eski melodies. In 2015 he delivered his ''That''s Not Me'' bars over ''Pulse X'' with Boy Better Know on MistaJam''s BBC Radio 1Xtra show.',
  null,
  '2000s–present'
),
(
  'jme',
  'JME',
  'JME is a grime MC and producer. ''Pulse 8'', the opening track of his 2015 album ''Integrity'', has a Mystry instrumental inspired by ''Pulse X''.',
  null,
  '2000s–present'
);

-- Labels
insert into labels (slug, name, founding_story, founded_year, city) values
('inspired-sounds', 'Inspired Sounds Records', 'Musical Mob''s own label, started after they turned down EMI so they could release ''Pulse X'' themselves in early 2002. It launched as Inspiration Records and was quickly renamed Inspired Sounds; ''Pulse X'' was its only release. The first 100 one-sided white labels sold out at £10 each, twice the usual 12-inch price. Two runs of 3,000 with the VIP mix followed, both selling out fast.', 2002, 'London'),
('musical-mob-royale', 'Musical Mob Royale', 'The Musical Mob label that followed ''Pulse X'' with ''The Understanding'', ''Raw 2 Da Floor'' and ''Salsa''.', 2002, 'London'),
('ddjs-productions', 'DDJs Productions', 'The label Youngstar started in 2002 after leaving Musical Mob. It released ''Revival'', ''Bongo'', ''The Formula'', ''Bongcat'', ''Formula 2'' and ''Shotta Riddim''.', 2002, 'London'),
('white-peach', 'White Peach Records', 'A London label run by Zha. It repressed ''Pulse X'' for a second time in 2026, calling it a "generational grime instrumental".', null, 'London'),
('kenyon-sound', 'Kenyon Sound', 'A new-generation grime label that has released tracks themed on ''Pulse X''.', null, null);

insert into label_scenes (label_id, scene_id)
select l.id, s.id from labels l, scenes s
where s.slug = 'grime'
  and l.slug in ('inspired-sounds', 'musical-mob-royale', 'ddjs-productions', 'white-peach', 'kenyon-sound');

insert into label_genealogy (parent_label_id, child_label_id, relationship)
select p.id, c.id, v.rel
from (values
  ('inspired-sounds', 'musical-mob-royale', 'followed by (same collective)'),
  ('musical-mob-royale', 'ddjs-productions', 'founded by alumni of')
) as v(parent_slug, child_slug, rel)
join labels p on p.slug = v.parent_slug
join labels c on c.slug = v.child_slug;

insert into label_artists (label_id, artist_id, notes)
select l.id, a.id, v.notes
from (values
  ('inspired-sounds',    'musical-mob', '''Pulse X'', 2002 (only release)'),
  ('inspired-sounds',    'youngstar',   'Producer of ''Pulse X'''),
  ('musical-mob-royale', 'musical-mob', '''The Understanding'', ''Raw 2 Da Floor'', ''Salsa'''),
  ('ddjs-productions',   'youngstar',   'Founder; ''Revival'', ''Bongo'', ''The Formula'', ''Shotta Riddim'''),
  ('white-peach',        'youngstar',   '''Pulse X'' repress, 2026')
) as v(label_slug, artist_slug, notes)
join labels l on l.slug = v.label_slug
join artists a on a.slug = v.artist_slug;

-- Gear
insert into gear (slug, name, category, release_year, manufacturer, description) values
('propellerhead-rebirth', 'Propellerhead ReBirth RB-338', 'software synth / drum machine', null, 'Propellerhead', 'A software emulation of Roland''s TB-303 and TR-808/909. Youngstar made ''Pulse X'' with it in 2001, sequenced in Voyetra''s Digital Orchestrator Pro, ending the long-running rumour that the track was made on PlayStation''s Music 2000.')
on conflict (slug) do nothing;

insert into gear_scenes (gear_id, scene_id)
select g.id, s.id from gear g, scenes s
where s.slug = 'grime' and g.slug = 'propellerhead-rebirth';

-- Venues
insert into venues (slug, name, city, years_active, description) values
(
  'eskimo-dance',
  'Eskimo Dance (Area, Watford)',
  'Watford',
  '2000s–present',
  'Wiley''s rave series. Its early nights at Area Club in Watford were one of the places ''Pulse X'' was heard in autumn 2001. Tape packs from these raves spread new beats and MCs nationwide.'
),
(
  'sidewinder-milton-keynes',
  'Sidewinder',
  'Milton Keynes',
  '2000s',
  'A garage and grime rave where ''Pulse X'' was played in 2001. Famous recordings include Roll Deep over ''Pulse X'', and Wiley and Dizzee Rascal over ''Pulse X (VIP)''.'
),
(
  'music-house-holloway',
  'Music House',
  'London',
  '1990s–2000s',
  'A dubplate-cutting studio in Holloway at the heart of London''s 2000s dub culture. Youngstar cut the first ''Pulse X'' dubplate here before giving it to DJ Fonti of Heartless Crew.'
);

update venues set scene_id = (select id from scenes where slug = 'grime')
where slug in ('eskimo-dance', 'sidewinder-milton-keynes', 'music-house-holloway');

-- Link artists to scene
insert into artist_scenes (artist_id, scene_id, influence_rating, role)
select a.id, s.id, v.rating, v.role
from (values
  ('youngstar',     10, 'Producer'),
  ('musical-mob',    8, 'Production collective'),
  ('wiley',         10, 'Producer / MC'),
  ('dizzee-rascal',  9, 'Producer / MC'),
  ('slimzee',        8, 'DJ'),
  ('heartless-crew', 6, 'DJ / MC crew'),
  ('so-solid-crew',  7, 'Collective'),
  ('skepta',         8, 'MC / Producer'),
  ('jme',            7, 'MC / Producer')
) as v(artist_slug, rating, role)
join artists a on a.slug = v.artist_slug
cross join (select id from scenes where slug = 'grime') s;

-- Influence edges
insert into artist_influences (from_artist_id, to_artist_id, weight, note)
select f.id, t.id, v.weight, v.note
from (values
  ('so-solid-crew', 'youngstar', 6, '''Dilema''''s stripped-back 16-bar/8-bar structure for MCs came before the 8-bar sound of ''Pulse X'''),
  ('youngstar',     'skepta',    7, 'Skepta''s ''Pulse Eskimo'' is built on the sound of ''Pulse X'' and ''Pulse Y'''),
  ('wiley',         'skepta',    7, '''Pulse Eskimo'' borrows the sliding square-wave melodies of Wiley''s eski sound'),
  ('youngstar',     'jme',       5, 'JME''s ''Pulse 8'' (2015) uses a Mystry instrumental inspired by ''Pulse X''')
) as v(from_slug, to_slug, weight, note)
join artists f on f.slug = v.from_slug
join artists t on t.slug = v.to_slug
on conflict (from_artist_id, to_artist_id) do nothing;

-- Key tracks
insert into tracks (title, artist_id, scene_id, label_id, release_year, notes)
select v.title, a.id, s.id, l.id, v.yr, v.notes
from (values
  ('Dilema',             'so-solid-crew', null,               2000, 'Alternating 16-bar/8-bar structure stripped back for MCs; a step towards grime'),
  ('Pulse X',            'musical-mob',   'inspired-sounds',  2002, 'Produced by Youngstar in 2001 on Propellerhead ReBirth. Two eight-bar sections of distorted bass, claps and hi-hat: the 8-bar blueprint'),
  ('Pulse X (VIP Mix)',  'musical-mob',   'inspired-sounds',  2002, 'B-side of the second pressing; the version Slimzee hammered on pirate radio'),
  ('Pulse Y',            'youngstar',     null,               null, 'One of Youngstar''s own follow-ups, alongside ''Pulse XYZ'', ''Pulse 44'' and ''Pulse Xtra'''),
  ('Shotta Riddim',      'youngstar',     'ddjs-productions', null, 'One of the defining grime cuts on Youngstar''s DDJs Productions label'),
  ('Stand Up Tall',      'dizzee-rascal', null,               null, 'Produced by Youngstar; lead single from Dizzee''s second album ''Showtime'''),
  ('Pulse Eskimo',       'skepta',        null,               null, 'Combines the sound of ''Pulse X'' and ''Pulse Y'' with Wiley''s sliding eski melodies'),
  ('Pulse 8',            'jme',           null,               2015, 'Opening track of ''Integrity''; Mystry instrumental inspired by ''Pulse X''')
) as v(title, artist_slug, label_slug, yr, notes)
join artists a on a.slug = v.artist_slug
cross join (select id from scenes where slug = 'grime') s
left join labels l on l.slug = v.label_slug;

-- Sample lineage
insert into sample_links (sampling_track_id, sampling_track_title, sampling_artist_name, sampling_year, source_track_title, source_artist_name, source_year, source_label, sample_type, description, scene_id)
select t.id, v.sampling_title, v.sampling_artist, v.sampling_year, 'Pulse X', 'Musical Mob (prod. Youngstar)', 2002, 'Inspired Sounds Records', v.sample_type, v.description, s.id
from (values
  ('One Take',     'Rude Kid', null::smallint, 'bassline',      'Rude Kid lifted the ''Pulse X'' bassline for his ''One Take'' instrumental.'),
  ('Pulse Eskimo', 'Skepta',   null::smallint, 'interpolation', 'Takes the sound of ''Pulse X'' and ''Pulse Y'' and fuses it with Wiley''s eski-style square-wave melodies.'),
  ('Pulse 8',      'JME',      2015::smallint, 'interpolation', 'Mystry''s instrumental for JME''s ''Integrity'' opener is modelled on ''Pulse X''.')
) as v(sampling_title, sampling_artist, sampling_year, sample_type, description)
cross join (select id from scenes where slug = 'grime') s
left join tracks t on t.title = v.sampling_title and t.scene_id = s.id;

-- Primary source
insert into primary_sources (scene_id, kind, title, source_name, source_url, attribution)
select id, 'article', 'How Youngstar''s ''Pulse X'' shaped the sound of grime', 'DJ Mag', 'https://djmag.com/features/how-youngstars-pulse-x-shaped-sound-of-grime', 'Rob McCallum, 26 November 2026'
from scenes where slug = 'grime';

-- Quiz questions
with s as (select id from scenes where slug = 'grime')
insert into quiz_questions (question, options, correct_index, explanation, scene_id, difficulty, category)
values
(
  'What software did Youngstar actually use to make ''Pulse X''?',
  '["PlayStation Music 2000", "Propellerhead ReBirth", "FruityLoops", "Cubase VST"]'::jsonb,
  1,
  'The track was long rumoured to be a Music 2000 production. Youngstar says it was made on Propellerhead ReBirth, sequenced with Voyetra''s Digital Orchestrator Pro, in one session in his parents'' garage studio.',
  (select id from s), 'medium', 'gear'
),
(
  'The structure of ''Pulse X'' became the blueprint for which early grime style?',
  '["Nu shape", "Sub low", "8-bar", "Eskibeat"]'::jsonb,
  2,
  'Two repeating eight-bar sections gave MCs a clear frame for passing the mic quickly on pirate radio. Youngstar says the structure was "just an accident".',
  (select id from s), 'easy', 'history'
),
(
  'What did Wiley call his own productions before the word "grime" was coined?',
  '["Eskibeat", "Sub low", "Dark garage", "Bassline"]'::jsonb,
  0,
  'Wiley called his sound eskibeat. Jon E Cash called his "sub low", and "nu shape" described more intricate tracks built from 16- and 32-bar sections.',
  (select id from s), 'medium', 'history'
),
(
  'Whose plays in Ayia Napa first set off demand for the ''Pulse X'' dubplate?',
  '["So Solid Crew", "Roll Deep", "Heartless Crew", "Pay As U Go"]'::jsonb,
  2,
  'Youngstar cut the dub at Music House in Holloway and gave it to DJ Fonti of Heartless Crew. After their Ayia Napa sets, everyone was asking for the track.',
  (select id from s), 'hard', 'culture'
),
(
  'How much did the first 100 one-sided white labels of ''Pulse X'' sell for in London shops?',
  '["£5", "£7", "£10", "£20"]'::jsonb,
  2,
  'Black Market and Uptown Records took all 100 and sold them at £10 each, twice the usual 12-inch price. Two runs of 3,000 followed, and more than 6,000 sold within weeks.',
  (select id from s), 'hard', 'history'
),
(
  'Which pirate radio DJ hammered the ''Pulse X'' VIP mix that became the B-side of the second pressing?',
  '["DJ EZ", "Slimzee", "Martin Larner", "DJ Karnage"]'::jsonb,
  1,
  'All of them played the dub in summer 2001, but the VIP variation was the one Slimzee pushed towards the end of the year. It went on the flip of the 3,000-copy second pressing.',
  (select id from s), 'medium', 'artists'
),
(
  'Which So Solid Crew track, circulating as a dub before its 2000 release, used an alternating 16-bar/8-bar structure for MCs?',
  '["21 Seconds", "Oh No", "Dilema", "Haters"]'::jsonb,
  2,
  '''Dilema'' stripped the beat back to give MCs room to flow. It was one of the garage-era steps that led to grime''s MC-first structures.',
  (select id from s), 'hard', 'history'
),
(
  'Youngstar produced which Dizzee Rascal single, the lead single from ''Showtime''?',
  '["I Luv U", "Fix Up, Look Sharp", "Stand Up Tall", "Dance Wiv Me"]'::jsonb,
  2,
  'After leaving Musical Mob and starting DDJs Productions, Youngstar produced ''Stand Up Tall'', which led Dizzee''s second album ''Showtime''.',
  (select id from s), 'medium', 'artists'
);
