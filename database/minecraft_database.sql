-- Verwijder database minecraft_schematics
DROP DATABASE IF EXISTS minecraft;

-- Maak de database minecraft_schematics
CREATE DATABASE minecraft;

-- Gebruik de database minecraft_schematics
USE minecraft;


-- Maak de tabel minecraft_schematics
CREATE TABLE minecraft_schematics
(
    Id                 SMALLINT     UNSIGNED NOT NULL AUTO_INCREMENT
    ,Built_name        VARCHAR(50)           NOT NULL                
    ,Author            VARCHAR(50)           NOT NULL                
    ,Description       VARCHAR(255)              NULL DEFAULT NULL     
    ,DateUploaded      DATETIME(6)           NOT NULL DEFAULT NOW(6) 
    ,SchematicData     LONGBLOB                  NULL                
    ,CONSTRAINT        PK_minecraft_schematics_Id   PRIMARY KEY (Id)
) ENGINE=InnoDB;

-- Vul de tabel
INSERT INTO minecraft_schematics
(
    Built_name
    ,Author
    ,Description
    ,DateUploaded
    ,SchematicData
)
VALUES
 ('airplane', 'fabian', 'mooie vlieger', '2026-01-05', NULL)
,('airship', 'ximena', 'magical flying airship', '2026-02-10', NULL)
,('boat', 'jens', 'luxe yacht', '2026-03-15', NULL)
,('stone generator', 'jared', 'ik ben stoned', '2026-04-20', NULL)
,('meg', 'goldenscult', 'SAND', '2026-05-25', NULL);