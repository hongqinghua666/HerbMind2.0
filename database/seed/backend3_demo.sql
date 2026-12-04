-- backend3 演示数据：3 本书、章节、原文单元、方剂、药味、医案
BEGIN;

INSERT INTO book (id, name, author, dynasty, edition, status) VALUES
 ('b1','伤寒论','张仲景','汉','宋本','已入库'),
 ('b2','温病学','吴鞠通','清','合编','已入库'),
 ('b3','金匮要略','张仲景','汉','邓珍本','已入库')
ON CONFLICT (id) DO NOTHING;

INSERT INTO chapter (id, book_id, parent_id, name, level, seq) VALUES
 ('c1','b1',NULL,'第二章 太阳病',1,1),
 ('c2','b1','c1','第一节 太阳伤寒',2,1),
 ('c3','b1','c1','第二节 太阳中风',2,2),
 ('c4','b2',NULL,'上焦篇',1,1),
 ('c5','b3',NULL,'脏腑经络先后病脉证第一',1,1)
ON CONFLICT (id) DO NOTHING;

INSERT INTO content_unit (id, book_id, chapter_id, seq, display_text, norm_text, norm_version, source_nature, clause_no, criteria_complete) VALUES
 ('u1','b1','c2',1,'太阳病，头痛发热，身疼腰痛，骨节疼痛，恶风，无汗而喘者，麻黄汤主之。','太阳病 头痛发热 身疼腰痛 骨节疼痛 恶风 无汗而喘 麻黄汤','v1','典籍原文','35',true),
 ('u2','b1','c3',1,'太阳中风，阳浮而阴弱，啬啬恶寒，淅淅恶风，翕翕发热，鼻鸣干呕者，桂枝汤主之。','太阳中风 阳浮阴弱 恶寒 恶风 发热 鼻鸣干呕 桂枝汤','v1','典籍原文','12',true),
 ('u3','b1','c2',2,'张某，男，32 岁。恶寒发热，无汗，身痛，咳喘，脉浮紧。投麻黄汤一剂，汗出而解。','张某 恶寒发热 无汗 身痛 咳喘 脉浮紧 麻黄汤','v1','医案',NULL,true),
 ('u4','b2','c4',1,'温病初起，发热微恶风寒，无汗或少汗，头痛口渴，咳嗽咽痛，舌边尖红，脉浮数，银翘散主之。','温病初起 发热 恶风寒 头痛 口渴 咳嗽 咽痛 脉浮数 银翘散','v1','典籍原文',NULL,true),
 ('u5','b3','c5',1,'问曰：上工治未病，何也？师曰：夫治未病者，见肝之病，知肝传脾，当先实脾。','上工治未病 见肝之病 知肝传脾 当先实脾','v1','典籍原文',NULL,true)
ON CONFLICT (id) DO NOTHING;

INSERT INTO formula (id, book_id, name, norm_name) VALUES
 ('f1','b1','桂枝汤','桂枝汤'),
 ('f2','b1','麻黄汤','麻黄汤'),
 ('f3','b2','银翘散','银翘散')
ON CONFLICT (id) DO NOTHING;

INSERT INTO herb (id, name, norm_name) VALUES
 ('h1','桂枝','桂枝'), ('h2','芍药','芍药'), ('h3','生姜','生姜'),
 ('h4','大枣','大枣'), ('h5','甘草','甘草'), ('h6','麻黄','麻黄'),
 ('h7','杏仁','杏仁'), ('h8','连翘','连翘'), ('h9','金银花','金银花')
ON CONFLICT (id) DO NOTHING;

INSERT INTO formula_herb (id, formula_id, herb_id, dosage_text, seq) VALUES
 ('fh1','f1','h1','三两',1), ('fh2','f1','h2','三两',2), ('fh3','f1','h3','三两',3),
 ('fh4','f1','h4','十二枚',4), ('fh5','f1','h5','二两',5),
 ('fh6','f2','h6','三两',1), ('fh7','f2','h1','二两',2), ('fh8','f2','h7','七十个',3), ('fh9','f2','h5','一两',4),
 ('fh10','f3','h8','一两',1), ('fh11','f3','h9','一两',2)
ON CONFLICT (id) DO NOTHING;

INSERT INTO mention (id, unit_id, formula_id, is_primary) VALUES
 ('m1','u1','f2',true),
 ('m2','u2','f1',true),
 ('m3','u4','f3',true)
ON CONFLICT (id) DO NOTHING;

INSERT INTO case_record (id, unit_id) VALUES ('cr1','u3')
ON CONFLICT (id) DO NOTHING;

INSERT INTO case_formula (id, case_id, formula_id) VALUES ('cf1','cr1','f2')
ON CONFLICT (id) DO NOTHING;

COMMIT;
