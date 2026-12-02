-- Synthetic showcase dataset. Execute ONLY through scripts/seed-demo.ts after explicit opt-in.
-- All identities use reserved .invalid email addresses and deterministic UUIDs.
BEGIN;

INSERT INTO interests(slug,name_en,name_ar) VALUES
('travel','Travel','السفر'),('photography','Photography','التصوير'),('reading','Reading','القراءة'),
('cooking','Cooking','الطبخ'),('movies','Movies','الأفلام'),('sports','Sports','الرياضة'),
('music','Music','الموسيقى'),('gaming','Gaming','الألعاب'),('coffee','Coffee','القهوة'),
('technology','Technology','التكنولوجيا'),('fitness','Fitness','اللياقة'),('art','Art','الفنون')
ON CONFLICT (slug) DO NOTHING;

INSERT INTO users(id,email,email_verified_at,role,status,is_demo,display_name,birthdate,gender,bio,country_code,lat_cell,lon_cell,demo_avatar_url,last_seen_at)
VALUES
('d0000000-0000-4000-8000-000000000001','demo.sara@demo.nearme.invalid',now(),'customer','active',true,'Sara', '1998-04-12','female','Love coffee, photography and discovering new places.','EG',30.0444,31.2357,'https://i.pravatar.cc/600?img=47',now()-interval '4 minutes'),
('d0000000-0000-4000-8000-000000000002','demo.omar@demo.nearme.invalid',now(),'customer','active',true,'Omar', '1996-09-21','male','Tech enthusiast, football fan and weekend traveler.','EG',30.0500,31.2400,'https://i.pravatar.cc/600?img=12',now()-interval '8 minutes'),
('d0000000-0000-4000-8000-000000000003','demo.nour@demo.nearme.invalid',now(),'customer','active',true,'Nour', '2000-01-08','female','Books, art, music and long walks.','EG',30.0600,31.2200,'https://i.pravatar.cc/600?img=44',now()-interval '12 minutes'),
('d0000000-0000-4000-8000-000000000004','demo.youssef@demo.nearme.invalid',now(),'customer','active',true,'Youssef', '1997-06-17','male','Gym, gaming and trying new restaurants.','EG',30.0550,31.2300,'https://i.pravatar.cc/600?img=13',now()-interval '15 minutes'),
('d0000000-0000-4000-8000-000000000005','demo.mariam@demo.nearme.invalid',now(),'customer','active',true,'Mariam', '1999-11-03','female','A little bit of everything: travel, movies and food.','EG',30.0350,31.2500,'https://i.pravatar.cc/600?img=49',now()-interval '20 minutes'),
('d0000000-0000-4000-8000-000000000006','demo.karim@demo.nearme.invalid',now(),'customer','active',true,'Karim', '1995-02-25','male','Music lover, coffee person and amateur photographer.','EG',30.0400,31.2450,'https://i.pravatar.cc/600?img=14',now()-interval '25 minutes'),
('d0000000-0000-4000-8000-000000000007','demo.layla@demo.nearme.invalid',now(),'customer','active',true,'Layla', '2001-03-19','female','Fitness, nature and spontaneous adventures.','EG',30.0700,31.2100,'https://i.pravatar.cc/600?img=45',now()-interval '30 minutes'),
('d0000000-0000-4000-8000-000000000008','demo.adam@demo.nearme.invalid',now(),'customer','active',true,'Adam', '1998-07-14','male','Movies, technology and exploring the city.','EG',30.0750,31.2150,'https://i.pravatar.cc/600?img=15',now()-interval '35 minutes'),
('d0000000-0000-4000-8000-000000000009','demo.hana@demo.nearme.invalid',now(),'customer','active',true,'Hana', '1997-12-02','female','Cooking, reading and cozy cafe corners.','EG',30.0250,31.2600,'https://i.pravatar.cc/600?img=48',now()-interval '40 minutes'),
('d0000000-0000-4000-8000-000000000010','demo.zeyad@demo.nearme.invalid',now(),'customer','active',true,'Zeyad', '1996-05-30','male','Sports, gaming and learning new languages.','EG',30.0200,31.2550,'https://i.pravatar.cc/600?img=16',now()-interval '45 minutes'),
('d0000000-0000-4000-8000-000000000011','demo.malak@demo.nearme.invalid',now(),'customer','active',true,'Malak', '2000-08-26','female','Art, music and weekend road trips.','EG',30.0850,31.2000,'https://i.pravatar.cc/600?img=46',now()-interval '50 minutes'),
('d0000000-0000-4000-8000-000000000012','demo.ali@demo.nearme.invalid',now(),'customer','active',true,'Ali', '1999-10-11','male','Coffee, football and meaningful conversations.','EG',30.0900,31.2050,'https://i.pravatar.cc/600?img=17',now()-interval '55 minutes')
ON CONFLICT (id) DO UPDATE SET is_demo=true, display_name=EXCLUDED.display_name, bio=EXCLUDED.bio,
  demo_avatar_url=EXCLUDED.demo_avatar_url, status='active';

INSERT INTO preferences(user_id,min_age,max_age,language,push_enabled)
SELECT id,18,99,CASE WHEN id IN ('d0000000-0000-4000-8000-000000000001','d0000000-0000-4000-8000-000000000003','d0000000-0000-4000-8000-000000000005','d0000000-0000-4000-8000-000000000007','d0000000-0000-4000-8000-000000000009','d0000000-0000-4000-8000-000000000011') THEN 'ar' ELSE 'en' END,true
FROM users WHERE is_demo=true ON CONFLICT (user_id) DO NOTHING;

INSERT INTO user_interests(user_id,interest_id)
SELECT x.user_id,i.id FROM (VALUES
('d0000000-0000-4000-8000-000000000001','coffee'),('d0000000-0000-4000-8000-000000000001','photography'),('d0000000-0000-4000-8000-000000000001','travel'),
('d0000000-0000-4000-8000-000000000002','technology'),('d0000000-0000-4000-8000-000000000002','sports'),('d0000000-0000-4000-8000-000000000002','travel'),
('d0000000-0000-4000-8000-000000000003','reading'),('d0000000-0000-4000-8000-000000000003','art'),('d0000000-0000-4000-8000-000000000003','music'),
('d0000000-0000-4000-8000-000000000004','gaming'),('d0000000-0000-4000-8000-000000000004','fitness'),('d0000000-0000-4000-8000-000000000004','movies'),
('d0000000-0000-4000-8000-000000000005','travel'),('d0000000-0000-4000-8000-000000000005','movies'),('d0000000-0000-4000-8000-000000000005','cooking'),
('d0000000-0000-4000-8000-000000000006','music'),('d0000000-0000-4000-8000-000000000006','coffee'),('d0000000-0000-4000-8000-000000000006','photography'),
('d0000000-0000-4000-8000-000000000007','fitness'),('d0000000-0000-4000-8000-000000000007','travel'),('d0000000-0000-4000-8000-000000000007','sports'),
('d0000000-0000-4000-8000-000000000008','movies'),('d0000000-0000-4000-8000-000000000008','technology'),('d0000000-0000-4000-8000-000000000008','gaming'),
('d0000000-0000-4000-8000-000000000009','cooking'),('d0000000-0000-4000-8000-000000000009','reading'),('d0000000-0000-4000-8000-000000000009','coffee'),
('d0000000-0000-4000-8000-000000000010','sports'),('d0000000-0000-4000-8000-000000000010','gaming'),('d0000000-0000-4000-8000-000000000010','technology'),
('d0000000-0000-4000-8000-000000000011','art'),('d0000000-0000-4000-8000-000000000011','music'),('d0000000-0000-4000-8000-000000000011','travel'),
('d0000000-0000-4000-8000-000000000012','coffee'),('d0000000-0000-4000-8000-000000000012','sports'),('d0000000-0000-4000-8000-000000000012','reading')
) AS x(user_id,slug) JOIN interests i ON i.slug=x.slug
ON CONFLICT DO NOTHING;

INSERT INTO conversations(id,user_a,user_b,kind,intro_status,initiator)
VALUES
('e0000000-0000-4000-8000-000000000001','d0000000-0000-4000-8000-000000000001','d0000000-0000-4000-8000-000000000002','match','accepted','d0000000-0000-4000-8000-000000000001'),
('e0000000-0000-4000-8000-000000000002','d0000000-0000-4000-8000-000000000003','d0000000-0000-4000-8000-000000000004','match','accepted','d0000000-0000-4000-8000-000000000003'),
('e0000000-0000-4000-8000-000000000003','d0000000-0000-4000-8000-000000000005','d0000000-0000-4000-8000-000000000006','match','accepted','d0000000-0000-4000-8000-000000000005'),
('e0000000-0000-4000-8000-000000000004','d0000000-0000-4000-8000-000000000007','d0000000-0000-4000-8000-000000000008','match','accepted','d0000000-0000-4000-8000-000000000007'),
('e0000000-0000-4000-8000-000000000005','d0000000-0000-4000-8000-000000000009','d0000000-0000-4000-8000-000000000010','match','accepted','d0000000-0000-4000-8000-000000000009'),
('e0000000-0000-4000-8000-000000000006','d0000000-0000-4000-8000-000000000011','d0000000-0000-4000-8000-000000000012','match','accepted','d0000000-0000-4000-8000-000000000011')
ON CONFLICT (id) DO NOTHING;

INSERT INTO matches(id,user_a,user_b,compat_score)
VALUES
('c0000000-0000-4000-8000-000000000001','d0000000-0000-4000-8000-000000000001','d0000000-0000-4000-8000-000000000002',94),
('c0000000-0000-4000-8000-000000000002','d0000000-0000-4000-8000-000000000003','d0000000-0000-4000-8000-000000000004',91),
('c0000000-0000-4000-8000-000000000003','d0000000-0000-4000-8000-000000000005','d0000000-0000-4000-8000-000000000006',88),
('c0000000-0000-4000-8000-000000000004','d0000000-0000-4000-8000-000000000007','d0000000-0000-4000-8000-000000000008',90),
('c0000000-0000-4000-8000-000000000005','d0000000-0000-4000-8000-000000000009','d0000000-0000-4000-8000-000000000010',86),
('c0000000-0000-4000-8000-000000000006','d0000000-0000-4000-8000-000000000011','d0000000-0000-4000-8000-000000000012',93)
ON CONFLICT (id) DO NOTHING;

INSERT INTO messages(id,conversation_id,sender_id,kind,body,sent_at,delivered_at,read_at)
VALUES
('f0000000-0000-4000-8000-000000000001','e0000000-0000-4000-8000-000000000001','d0000000-0000-4000-8000-000000000001','text','Hey Omar! What is your favorite coffee place? ☕',now()-interval '2 hours',now()-interval '2 hours',now()-interval '110 minutes'),
('f0000000-0000-4000-8000-000000000002','e0000000-0000-4000-8000-000000000001','d0000000-0000-4000-8000-000000000002','text','There is a nice one downtown. I can share it!',now()-interval '105 minutes',now()-interval '105 minutes',now()-interval '100 minutes'),
('f0000000-0000-4000-8000-000000000003','e0000000-0000-4000-8000-000000000001','d0000000-0000-4000-8000-000000000001','text','Sounds great! 😊',now()-interval '95 minutes',now()-interval '95 minutes',NULL),
('f0000000-0000-4000-8000-000000000004','e0000000-0000-4000-8000-000000000002','d0000000-0000-4000-8000-000000000003','text','أهلًا يوسف! بتحب تقرأ إيه؟ 📚',now()-interval '3 hours',now()-interval '3 hours',now()-interval '170 minutes'),
('f0000000-0000-4000-8000-000000000005','e0000000-0000-4000-8000-000000000002','d0000000-0000-4000-8000-000000000004','text','بحب الروايات والخيال العلمي جدًا.',now()-interval '165 minutes',now()-interval '165 minutes',now()-interval '160 minutes'),
('f0000000-0000-4000-8000-000000000006','e0000000-0000-4000-8000-000000000002','d0000000-0000-4000-8000-000000000003','text','جميل! لازم ترشحلي كتاب حلو.',now()-interval '155 minutes',now()-interval '155 minutes',NULL),
('f0000000-0000-4000-8000-000000000007','e0000000-0000-4000-8000-000000000003','d0000000-0000-4000-8000-000000000005','text','Hi Karim, do you enjoy live music?',now()-interval '4 hours',now()-interval '4 hours',now()-interval '230 minutes'),
('f0000000-0000-4000-8000-000000000008','e0000000-0000-4000-8000-000000000003','d0000000-0000-4000-8000-000000000006','text','Absolutely! Small gigs are the best.',now()-interval '225 minutes',now()-interval '225 minutes',NULL),
('f0000000-0000-4000-8000-000000000009','e0000000-0000-4000-8000-000000000004','d0000000-0000-4000-8000-000000000007','text','مساء الخير آدم! إيه أخبارك؟',now()-interval '1 day',now()-interval '1 day',now()-interval '23 hours'),
('f0000000-0000-4000-8000-000000000010','e0000000-0000-4000-8000-000000000004','d0000000-0000-4000-8000-000000000008','text','الحمد لله تمام، يومك كان عامل إيه؟',now()-interval '23 hours',now()-interval '23 hours',NULL),
('f0000000-0000-4000-8000-000000000011','e0000000-0000-4000-8000-000000000005','d0000000-0000-4000-8000-000000000009','text','I found a lovely new cafe this week.',now()-interval '5 hours',now()-interval '5 hours',now()-interval '290 minutes'),
('f0000000-0000-4000-8000-000000000012','e0000000-0000-4000-8000-000000000005','d0000000-0000-4000-8000-000000000010','text','Send me the name. I am always looking for good coffee!',now()-interval '285 minutes',now()-interval '285 minutes',NULL),
('f0000000-0000-4000-8000-000000000013','e0000000-0000-4000-8000-000000000006','d0000000-0000-4000-8000-000000000011','text','Hey Ali! Any good road trip ideas?',now()-interval '6 hours',now()-interval '6 hours',now()-interval '350 minutes'),
('f0000000-0000-4000-8000-000000000014','e0000000-0000-4000-8000-000000000006','d0000000-0000-4000-8000-000000000012','text','The coast is always a great choice 🌊',now()-interval '345 minutes',now()-interval '345 minutes',NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO notifications(id,user_id,kind,title,body,data,created_at)
VALUES
('a0000000-0000-4000-8000-000000000001','d0000000-0000-4000-8000-000000000001','new_message','رسالة جديدة','عمر بعتلك رسالة جديدة',jsonb_build_object('demo',true),now()-interval '1 hour'),
('a0000000-0000-4000-8000-000000000002','d0000000-0000-4000-8000-000000000003','new_message','New message','Youssef sent you a message',jsonb_build_object('demo',true),now()-interval '2 hours'),
('a0000000-0000-4000-8000-000000000003','d0000000-0000-4000-8000-000000000005','new_match','توافق جديد','عندك توافق جديد مع كريم',jsonb_build_object('demo',true),now()-interval '3 hours'),
('a0000000-0000-4000-8000-000000000004','d0000000-0000-4000-8000-000000000007','welcome','Welcome to Near Me','Your demo profile is ready to explore.',jsonb_build_object('demo',true),now()-interval '1 day'),
('a0000000-0000-4000-8000-000000000005','d0000000-0000-4000-8000-000000000009','new_message','رسالة جديدة','زياد بعتلك رسالة',jsonb_build_object('demo',true),now()-interval '30 minutes')
ON CONFLICT (id) DO NOTHING;

COMMIT;
