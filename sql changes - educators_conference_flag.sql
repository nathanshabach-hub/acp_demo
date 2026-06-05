ALTER TABLE `conventions`
ADD COLUMN `is_educators_conference` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '1=Educators Conference, 0=Student/Other' AFTER `convention_type`,
ADD INDEX `idx_is_educators_conference` (`is_educators_conference`);

-- Initial backfill: legacy conference records were stored as convention_type=1.
UPDATE `conventions`
SET `is_educators_conference` = 1
WHERE `convention_type` = 1;

-- Explicit correction: Online Student Convention should not appear in educators conference portal.
UPDATE `conventions`
SET `is_educators_conference` = 0
WHERE LOWER(`name`) LIKE '%online student convention%'
   OR LOWER(`slug`) LIKE '%online-student-convention%';
