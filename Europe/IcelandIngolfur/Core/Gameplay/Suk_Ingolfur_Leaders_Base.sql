--==========================================================================================================================
-- LOADING INFO
--==========================================================================================================================
	-- LoadingInfo
	-------------------------------------
		INSERT INTO LoadingInfo
				(LeaderType,					ForegroundImage,					BackgroundImage,						PlayDawnOfManAudio)
		VALUES	('LEADER_SUK_INGOLFUR',			'LEADER_SUK_INGOLFUR_NEUTRAL',		'LEADER_SUK_INGOLFUR_BACKGROUND',		0);
--==========================================================================================================================
-- LEADERS
--==========================================================================================================================
	-- Types
	-------------------------------------
		INSERT INTO Types
				(Type,						Kind)
		VALUES	('LEADER_SUK_INGOLFUR',		'KIND_LEADER');
	-------------------------------------
	-- Leaders
	-------------------------------------
		INSERT INTO Leaders
				(LeaderType,				Name,								InheritFrom,		SceneLayers)
		VALUES	('LEADER_SUK_INGOLFUR',		'LOC_LEADER_SUK_INGOLFUR_NAME',		'LEADER_DEFAULT',	4);
	-------------------------------------
	-- LeaderQuotes
	-------------------------------------
		INSERT INTO LeaderQuotes
				(LeaderType,				Quote)
		VALUES	('LEADER_SUK_INGOLFUR',		'LOC_PEDIA_LEADERS_PAGE_SUK_INGOLFUR_QUOTE');
	-------------------------------------
	-- LeaderTraits
	-------------------------------------
		INSERT INTO LeaderTraits
				(LeaderType,					TraitType)
		VALUES	('LEADER_SUK_INGOLFUR',			'TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS');
	---------------------------------------
	---- FavoredReligions
	---------------------------------------
		INSERT OR REPLACE INTO FavoredReligions
				(LeaderType,					ReligionType)
		VALUES	('LEADER_SUK_INGOLFUR',			'RELIGION_PROTESTANTISM');

		UPDATE FavoredReligions
		SET ReligionType = 'RELIGION_FORN_SIDR'
		WHERE LeaderType = 'LEADER_SUK_INGOLFUR'
		AND EXISTS (SELECT * FROM Religions WHERE ReligionType = 'RELIGION_FORN_SIDR');
--==========================================================================================================================
-- AGENDAS
-- Bay of Smoke
--==========================================================================================================================
	-- HistoricalAgendas
	-------------------------------------
	INSERT INTO HistoricalAgendas
			(LeaderType,						AgendaType)
	VALUES	('LEADER_SUK_INGOLFUR',				'AGENDA_SUK_BAY_OF_SMOKE');
	-------------------------------------
	-- Agendas
	-------------------------------------
		INSERT INTO Agendas
				(AgendaType,					Name,									Description)
		VALUES	('AGENDA_SUK_BAY_OF_SMOKE',		'LOC_AGENDA_SUK_BAY_OF_SMOKE_NAME',		'LOC_AGENDA_SUK_BAY_OF_SMOKE_DESCRIPTION');
	-------------------------------------
	-- ExclusiveAgendas
	-------------------------------------
		INSERT INTO ExclusiveAgendas
				(AgendaOne,						AgendaTwo)
		VALUES	('AGENDA_SUK_BAY_OF_SMOKE',		'AGENDA_EXPLORER');
	-------------------------------------
	-- AgendaTraits
	-------------------------------------
		INSERT INTO AgendaTraits
				(AgendaType,					TraitType)
		VALUES	('AGENDA_SUK_BAY_OF_SMOKE',		'TRAIT_AGENDA_SUK_BAY_OF_SMOKE');
	-------------------------------------
	-- Types
	-------------------------------------
		INSERT INTO Types
				(Type,									Kind)
		VALUES	('TRAIT_AGENDA_SUK_BAY_OF_SMOKE',		'KIND_TRAIT');
	-------------------------------------
	-- Traits
	-------------------------------------
		INSERT INTO Traits
				(TraitType,								Name,										Description)
		VALUES	('TRAIT_AGENDA_SUK_BAY_OF_SMOKE',		'LOC_AGENDA_SUK_BAY_OF_SMOKE_NAME',			'LOC_AGENDA_SUK_BAY_OF_SMOKE_DESCRIPTION');
	-------------------------------------
	-- TraitModifiers
	-------------------------------------
		INSERT INTO TraitModifiers
				(TraitType,								ModifierId)
		VALUES	('TRAIT_AGENDA_SUK_BAY_OF_SMOKE', 		'AGENDA_SUK_BAY_OF_SMOKE_KUDOS'),
				('TRAIT_AGENDA_SUK_BAY_OF_SMOKE', 		'AGENDA_SUK_BAY_OF_SMOKE_WARNING');
	----------------------------------------------------------------------------------------------------------------------------
	-- MODIFIERS
	----------------------------------------------------------------------------------------------------------------------------
		-- Modifiers
		-------------------------------------
			INSERT INTO Modifiers
					(ModifierId,							ModifierType,									SubjectRequirementSetId)
			VALUES	('AGENDA_SUK_BAY_OF_SMOKE_KUDOS',		'MODIFIER_PLAYER_DIPLOMACY_SIMPLE_MODIFIER',	'SUK_BAY_OF_SMOKE_KUDOS'),
					('AGENDA_SUK_BAY_OF_SMOKE_WARNING',		'MODIFIER_PLAYER_DIPLOMACY_SIMPLE_MODIFIER',	'SUK_BAY_OF_SMOKE_WARNING');
		-------------------------------------
		-- ModifierArguments
		-------------------------------------
			INSERT INTO ModifierArguments
					(ModifierId,							Name,							Value)
			VALUES	('AGENDA_SUK_BAY_OF_SMOKE_KUDOS',		'InitialValue',					8),
					('AGENDA_SUK_BAY_OF_SMOKE_KUDOS',		'StatementKey',					'LOC_DIPLO_KUDO_LEADER_SUK_INGOLFUR_REASON_ANY'),
					('AGENDA_SUK_BAY_OF_SMOKE_KUDOS',		'SimpleModifierDescription',	'LOC_DIPLO_MODIFIER_SUK_BAY_OF_SMOKE_KUDOS'),

					('AGENDA_SUK_BAY_OF_SMOKE_WARNING',		'InitialValue',					-12),
					('AGENDA_SUK_BAY_OF_SMOKE_WARNING',		'StatementKey',					'LOC_DIPLO_WARNING_LEADER_SUK_INGOLFUR_REASON_ANY'),
					('AGENDA_SUK_BAY_OF_SMOKE_WARNING',		'SimpleModifierDescription',	'LOC_DIPLO_MODIFIER_SUK_BAY_OF_SMOKE_WARNING');
		-------------------------------------
		-- ModifierStrings
		-------------------------------------
			INSERT INTO ModifierStrings
					(ModifierId,									Context,                        'Text')
			VALUES	('AGENDA_SUK_BAY_OF_SMOKE_KUDOS',				'Sample',						'LOC_TOOLTIP_SAMPLE_DIPLOMACY_ALL'),
					('AGENDA_SUK_BAY_OF_SMOKE_WARNING',				'Sample',						'LOC_TOOLTIP_SAMPLE_DIPLOMACY_ALL');
	----------------------------------------------------------------------------------------------------------------------------
	-- REQUIREMENTS
	----------------------------------------------------------------------------------------------------------------------------
		-- RequirementSets
		-------------------------------------
		INSERT INTO RequirementSets
				(RequirementSetId,								RequirementSetType)
		VALUES	('SUK_BAY_OF_SMOKE_KUDOS',						'REQUIREMENTSET_TEST_ALL'),
				('SUK_BAY_OF_SMOKE_WARNING',					'REQUIREMENTSET_TEST_ALL'),

				('SUK_BAY_OF_SMOKE_OWNS_NATURAL_WONDERS',		'REQUIREMENTSET_TEST_ANY');
		-------------------------------------
		-- RequirementSetRequirements
		-------------------------------------
			INSERT INTO RequirementSetRequirements
					(RequirementSetId,						RequirementId)
			VALUES	('SUK_BAY_OF_SMOKE_KUDOS',				'REQUIRES_HAS_HIGH_EXPLORATION'),
					('SUK_BAY_OF_SMOKE_KUDOS',				'REQUIRES_BAY_OF_SMOKE_OWNS_NATURAL_WONDERS'),
					('SUK_BAY_OF_SMOKE_KUDOS',				'REQUIRES_MAJOR_CIV_OPPONENT'),
					('SUK_BAY_OF_SMOKE_KUDOS',				'REQUIRES_MET_10_TURNS_AGO'),

					('SUK_BAY_OF_SMOKE_WARNING',			'REQUIRES_HAS_LOW_EXPLORATION'),
					('SUK_BAY_OF_SMOKE_WARNING',			'REQUIRES_MAJOR_CIV_OPPONENT'),
					('SUK_BAY_OF_SMOKE_WARNING',			'REQUIRES_MET_10_TURNS_AGO');

			INSERT INTO RequirementSetRequirements
					(RequirementSetId,										RequirementId)
			SELECT	'SUK_BAY_OF_SMOKE_OWNS_NATURAL_WONDERS',				'SUK_BAY_OF_SMOKE_OWNS_' || FeatureType
			FROM Features WHERE NaturalWonder = 1;
		-- -------------------------------------
		-- -- Requirements
		-- -------------------------------------
			INSERT INTO Requirements
					(RequirementId, 										RequirementType)
			VALUES	('REQUIRES_BAY_OF_SMOKE_OWNS_NATURAL_WONDERS',			'REQUIREMENT_REQUIREMENTSET_IS_MET');

			INSERT INTO Requirements
					(RequirementId, 										RequirementType)
			SELECT	'SUK_BAY_OF_SMOKE_OWNS_' || FeatureType,				'REQUIREMENT_PLAYER_HAS_FEATURE'
			FROM Features WHERE NaturalWonder = 1;
		-- -------------------------------------
		-- -- RequirementArguments
		-- -------------------------------------
			INSERT INTO RequirementArguments
					(RequirementId, 											Name,							Value)
			VALUES	('REQUIRES_BAY_OF_SMOKE_OWNS_NATURAL_WONDERS', 				'RequirementSetId',				'SUK_BAY_OF_SMOKE_OWNS_NATURAL_WONDERS');

			INSERT INTO RequirementArguments
					(RequirementId, 											Name,							Value)
			SELECT	'SUK_BAY_OF_SMOKE_OWNS_' || FeatureType,					'FeatureType',					FeatureType
			FROM Features WHERE NaturalWonder = 1;
--==========================================================================================================================
-- CivilizationLeaders
--==========================================================================================================================
	INSERT INTO CivilizationLeaders
			(LeaderType, 				CivilizationType,				CapitalName)
	VALUES  ('LEADER_SUK_INGOLFUR',		'CIVILIZATION_SUK_ICELAND',		'LOC_CITY_NAME_SUK_ICELAND_REYKJAVIK');
--==========================================================================================================================
-- TSL
--==========================================================================================================================
	CREATE TABLE IF NOT EXISTS StartPosition
		(MapName TEXT,
		Civilization TEXT,
		Leader TEXT,
		X INT default 0,
		Y INT default 0);

	INSERT INTO StartPosition
			(Civilization,						Leader,						MapName,				X,		Y)
	VALUES	('CIVILIZATION_SUK_ICELAND',		'LEADER_SUK_INGOLFUR',		'GiantEarth',			1,		84),
			('CIVILIZATION_SUK_ICELAND',		'LEADER_SUK_INGOLFUR',		'GreatestEarthMap',		31,		62),
			('CIVILIZATION_SUK_ICELAND',		'LEADER_SUK_INGOLFUR',		'PlayEuropeAgain',		9,		89),
			('CIVILIZATION_SUK_ICELAND',		'LEADER_SUK_INGOLFUR',		'LargeEurope',			9,		70);
--==========================================================================================================================
--==========================================================================================================================