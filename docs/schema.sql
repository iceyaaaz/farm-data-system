USE farm_data;

-- 栏舍表：栏舍信息只存这一处
CREATE TABLE pens (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name        VARCHAR(30) NOT NULL UNIQUE COMMENT '栏舍名，如 A区-03',
  pen_type    ENUM('配种舍','妊娠舍','分娩舍','保育舍','育肥舍') NOT NULL,
  capacity    SMALLINT UNSIGNED COMMENT '容量（头）',
  remark      VARCHAR(200),
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 猪只档案表
CREATE TABLE pigs (
  id          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  ear_tag     VARCHAR(20) NOT NULL UNIQUE COMMENT '耳标号，业务上的唯一标识',
  breed       VARCHAR(30) COMMENT '品种，如 长白、大白、杜洛克',
  sex         ENUM('公','母') NOT NULL,
  birth_date  DATE,
  pig_type    ENUM('种公猪','种母猪','后备猪','仔猪','育肥猪') NOT NULL,
  status      ENUM('在场','已出栏','死亡','淘汰') NOT NULL DEFAULT '在场',
  pen_id      INT UNSIGNED COMMENT '当前所在栏舍',
  sire_id     BIGINT UNSIGNED COMMENT '父本',
  dam_id      BIGINT UNSIGNED COMMENT '母本',
  remark      VARCHAR(200),
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (pen_id)  REFERENCES pens(id),
  FOREIGN KEY (sire_id) REFERENCES pigs(id),
  FOREIGN KEY (dam_id)  REFERENCES pigs(id),
  INDEX idx_pen (pen_id),
  INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;