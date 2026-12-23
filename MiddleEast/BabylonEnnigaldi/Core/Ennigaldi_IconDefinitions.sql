--==========================================================================================================================
-- ICONS
--==========================================================================================================================
-- IconTextureAtlases
----------------------------------------------------------------------------------------------------------------------------	
INSERT INTO IconTextureAtlases	
		(Name,												IconSize,	IconsPerRow,	IconsPerColumn,		Filename)
VALUES  ('ICON_ATLAS_ENNIGALDI',						256,	 	1,				1,					'MER_ENNIGALDI_256.dds'),
		('ICON_ATLAS_ENNIGALDI',						80,	 		1,				1,					'MER_ENNIGALDI_80.dds'),
		('ICON_ATLAS_ENNIGALDI',						64,	 		1,				1,					'MER_ENNIGALDI_64.dds'),
		('ICON_ATLAS_ENNIGALDI',						55,	 		1,				1,					'MER_ENNIGALDI_55.dds'),
		('ICON_ATLAS_ENNIGALDI',						50,	 		1,				1,					'MER_ENNIGALDI_50.dds'),
		('ICON_ATLAS_ENNIGALDI',						48,	 		1,				1,					'MER_ENNIGALDI_48.dds'),
		('ICON_ATLAS_ENNIGALDI',						45,	 		1,				1,					'MER_ENNIGALDI_45.dds'),
		('ICON_ATLAS_ENNIGALDI',						32,	 		1,				1,					'MER_ENNIGALDI_32.dds');
----------------------------------------------------------------------------------------------------------------------------
-- IconDefinitions
----------------------------------------------------------------------------------------------------------------------------	
INSERT INTO IconDefinitions	
		(Name,															Atlas, 												'Index')
VALUES  ('ICON_LEADER_MER_ENNIGALDI',									'ICON_ATLAS_ENNIGALDI',							0);
--==========================================================================================================================
--==========================================================================================================================