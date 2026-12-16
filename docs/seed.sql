USE farm_data;

-- 1. 栏舍
INSERT INTO pens (name, pen_type, capacity, remark) VALUES
('A区-01', '配种舍', 10, '种公猪和待配母猪'),
('A区-02', '妊娠舍', 20, NULL),
('B区-01', '分娩舍', 8,  '产房'),
('C区-01', '保育舍', 30, NULL),
('D区-01', '育肥舍', 40, NULL);

-- 2. 种猪（没有父母记录，sire_id 和 dam_id 先留空）
INSERT INTO pigs (ear_tag, breed, sex, birth_date, pig_type, status, pen_id, remark) VALUES
('TW2301001', '杜洛克', '公', '2023-03-10', '种公猪', '在场', (SELECT id FROM pens WHERE name='A区-01'), NULL),
('TW2301002', '长白',   '母', '2023-02-18', '种母猪', '在场', (SELECT id FROM pens WHERE name='A区-02'), NULL),
('TW2301003', '大白',   '母', '2023-02-25', '种母猪', '在场', (SELECT id FROM pens WHERE name='A区-02'), '第三胎'),
('TW2301004', '长白',   '母', '2023-04-02', '后备猪', '在场', (SELECT id FROM pens WHERE name='A区-01'), NULL);

-- 3. 后代（用耳标号查出父母的 id）
INSERT INTO pigs (ear_tag, breed, sex, birth_date, pig_type, status, pen_id, sire_id, dam_id) VALUES
('TW2406001', '杜长大', '公', '2024-06-15', '育肥猪', '在场',
  (SELECT id FROM pens WHERE name='D区-01'),
  (SELECT id FROM pigs p WHERE p.ear_tag='TW2301001'),
  (SELECT id FROM pigs p WHERE p.ear_tag='TW2301002')),
('TW2406002', '杜长大', '母', '2024-06-15', '育肥猪', '在场',
  (SELECT id FROM pens WHERE name='D区-01'),
  (SELECT id FROM pigs p WHERE p.ear_tag='TW2301001'),
  (SELECT id FROM pigs p WHERE p.ear_tag='TW2301002')),
('TW2406003', '杜大',   '公', '2024-06-20', '仔猪', '已出栏',
  (SELECT id FROM pens WHERE name='C区-01'),
  (SELECT id FROM pigs p WHERE p.ear_tag='TW2301001'),
  (SELECT id FROM pigs p WHERE p.ear_tag='TW2301003'));