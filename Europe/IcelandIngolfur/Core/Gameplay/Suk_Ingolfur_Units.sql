--==========================================================================================================================
-- UNITS
--==========================================================================================================================
	-- Types
	-----------------------------------------------------------------------------------
		INSERT INTO Types
				(Type,							Kind)
		VALUES	('UNIT_SUK_LAWSPEAKER',			'KIND_UNIT');
	-----------------------------------------------------------------------------------
	-- Units
	-----------------------------------------------------------------------------------
		INSERT INTO Units
				(
					UnitType,
					Name,
					Description,

					TraitType,
					Cost,

					BaseSightRange,
					BaseMoves,
					ZoneOfControl,

					Domain,
					FormationClass,

					CanCapture,
					CanRetreatWhenCaptured,
					CanTrain
				)
		SELECT
					'UNIT_SUK_LAWSPEAKER',
					'LOC_UNIT_SUK_LAWSPEAKER_NAME',
					'LOC_UNIT_SUK_LAWSPEAKER_DESCRIPTION',

					'TRAIT_CIVILIZATION_UNIT_SUK_LAWSPEAKER',
					Cost,

					BaseSightRange,
					BaseMoves,
					ZoneOfControl,

					Domain,
					FormationClass,

					CanCapture,
					CanRetreatWhenCaptured,
					CanTrain

		FROM Units WHERE UnitType = 'UNIT_GREAT_WRITER';
	-----------------------------------------------------------------------------------
	-- UnitAiInfos
	-----------------------------------------------------------------------------------
		INSERT INTO UnitAiInfos
					(UnitType,						AiType)
		VALUES 		('UNIT_SUK_LAWSPEAKER',			'UNITTYPE_CIVILIAN');
	-----------------------------------------------------------------------------------
	-- TypeTags
	-----------------------------------------------------------------------------------
		INSERT INTO TypeTags
					(Type,							Tag)
		VALUES		('UNIT_SUK_LAWSPEAKER',			'CLASS_LANDCIVILIAN'),
					('UNIT_SUK_LAWSPEAKER',			'CLASS_ALL_ERAS');
	-------------------------------------
	-- MomentIllustrations
	-------------------------------------
		INSERT INTO MomentIllustrations
				(MomentIllustrationType, 					MomentDataType,				GameDataType,				Texture)
		VALUES	('MOMENT_ILLUSTRATION_UNIQUE_UNIT', 		'MOMENT_DATA_UNIT',			'UNIT_SUK_LAWSPEAKER',		'Moment_UniqueUnit_Suk_Iceland');
--==========================================================================================================================
-- GREAT PERSON
--==========================================================================================================================
	-- Prep
	------------------------------------------------------------------------------------------------------------------------
		CREATE TEMPORARY TABLE "Suk_Lawspeaker_Buildings"(
			"BuildingType"			TEXT,
			"DistrictType"			TEXT,
			"Description" 			TEXT,

			"YieldType"				TEXT,
			"Amount"				INTEGER
		);

		INSERT INTO Suk_Lawspeaker_Buildings
				(
					BuildingType,
					DistrictType,
					Description,

					YieldType,
					Amount
				)
			SELECT
				----
					BuildingType,
					PrereqDistrict,
					CASE BuildingType
						WHEN 'BUILDING_LIBRARY'			THEN 'LOC_GREATPERSON_LAWSPEAKER_LIBRARY_DUMMY'
						WHEN 'BUILDING_AMPHITHEATER'	THEN 'LOC_GREATPERSON_LAWSPEAKER_AMPHITHEATER_DUMMY'
						WHEN 'BUILDING_MARKET'			THEN 'LOC_GREATPERSON_LAWSPEAKER_MARKET_DUMMY'
						WHEN 'BUILDING_SHRINE'			THEN 'LOC_GREATPERSON_LAWSPEAKER_SHRINE_DUMMY'
						ELSE NULL
						END Description,
					CASE BuildingType
						WHEN 'BUILDING_LIBRARY'			THEN 'YIELD_SCIENCE'
						WHEN 'BUILDING_AMPHITHEATER'	THEN 'YIELD_CULTURE'
						WHEN 'BUILDING_MARKET'			THEN 'YIELD_GOLD'
						WHEN 'BUILDING_SHRINE'			THEN 'YIELD_FAITH'
						ELSE NULL
						END YieldType,
					CASE BuildingType
						WHEN 'BUILDING_LIBRARY'			THEN 60
						WHEN 'BUILDING_AMPHITHEATER'	THEN 60
						WHEN 'BUILDING_MARKET'			THEN 120
						WHEN 'BUILDING_SHRINE'			THEN 90
						ELSE NULL
						END Amount
				----
			FROM Buildings WHERE BuildingType IN (
				'BUILDING_LIBRARY',
				'BUILDING_AMPHITHEATER',
				'BUILDING_MARKET',
				'BUILDING_SHRINE'
			);
	-------------------------------------
	-- Types
	-------------------------------------
		INSERT INTO Types
				(Type,												Kind)
		VALUES	('GREAT_PERSON_CLASS_SUK_LAWSPEAKER',				'KIND_GREAT_PERSON_CLASS');

		INSERT INTO Types
				(Type,												Kind)
		SELECT	'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_'||Tag,	'KIND_GREAT_PERSON_INDIVIDUAL'
		FROM Suk_Lawspeaker;
	-------------------------------------
	-- GreatPersonClasses
	-------------------------------------
	INSERT INTO GreatPersonClasses
		(
			GreatPersonClassType,
			Name,
			UnitType,
			DistrictType,

			AvailableInTimeline,
			GenerateDuplicateIndividuals,

			PseudoYieldType,
			IconString,
			ActionIcon
		)
	VALUES
		(
			'GREAT_PERSON_CLASS_SUK_LAWSPEAKER',
			'LOC_UNIT_SUK_LAWSPEAKER_NAME',
			'UNIT_SUK_LAWSPEAKER',
			'DISTRICT_CITY_CENTER',

			0,
			1,

			'PSEUDOYIELD_GPP_WRITER',
			'[ICON_GreatWriter]',
			'ICON_UNITOPERATION_WRITER_ACTION'
		);
	-------------------------------------
	-- GreatPersonIndividuals
	-------------------------------------
		INSERT INTO GreatPersonIndividuals
			(
				GreatPersonIndividualType,
				GreatPersonClassType,

				Name,
				Gender,
				EraType,

				ActionRequiresCompletedDistrictType,
				ActionCharges
			)
		SELECT
				'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_'||Tag,
				'GREAT_PERSON_CLASS_SUK_LAWSPEAKER',

				'LOC_GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_'||Tag||'_NAME',
				'M',
				'ERA_ANCIENT',

				IFNULL(DistrictType, 'DISTRICT_CITY_CENTER'),
				1
		FROM Suk_Lawspeaker LEFT JOIN Suk_Lawspeaker_Buildings ON Suk_Lawspeaker_Buildings.Description = Suk_Lawspeaker.Description;
--==========================================================================================================================
-- Generic GP -- Dummy Modifiers
--==========================================================================================================================
	-- Modifiers
	-------------------------------------
		INSERT INTO Modifiers
			(
				ModifierId,
				ModifierType
			)
		VALUES
			(
				'SUK_GREATPERSON_LAWSPEAKER_AMPHITHEATER_DUMMY',
				'MODIFIER_ALLIANCE_DO_NOTHING'
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_LIBRARY_DUMMY',
				'MODIFIER_ALLIANCE_DO_NOTHING'
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_SHRINE_DUMMY',
				'MODIFIER_ALLIANCE_DO_NOTHING'
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_MARKET_DUMMY',
				'MODIFIER_ALLIANCE_DO_NOTHING'
			);
	-------------------------------------
	-- ModifierArguments
	-------------------------------------
		INSERT INTO ModifierArguments
			(
				ModifierId,
				Name,
				Value,
				Type
			)
		SELECT
				'SUK_GREATPERSON_LAWSPEAKER_'||REPLACE(BuildingType, 'BUILDING_', '')||'_DUMMY',
				'Amount',
				Amount,
				'ScaleByGameSpeed'
		FROM Suk_Lawspeaker_Buildings;
	-------------------------------------
	-- ModifierStrings
	-------------------------------------
		INSERT INTO ModifierStrings
			(
				ModifierId,
				Context,
				'Text'
			)
		VALUES
			(
				'SUK_GREATPERSON_LAWSPEAKER_AMPHITHEATER_DUMMY',
				'Summary',
				'LOC_GREATPERSON_LAWSPEAKER_AMPHITHEATER_DUMMY'
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_LIBRARY_DUMMY',
				'Summary',
				'LOC_GREATPERSON_LAWSPEAKER_LIBRARY_DUMMY'
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_MARKET_DUMMY',
				'Summary',
				'LOC_GREATPERSON_LAWSPEAKER_MARKET_DUMMY'
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_SHRINE_DUMMY',
				'Summary',
				'LOC_GREATPERSON_LAWSPEAKER_SHRINE_DUMMY'
			);
	-------------------------------------
	-- GreatPersonIndividualActionModifiers
	-------------------------------------
		INSERT INTO GreatPersonIndividualActionModifiers
			(
				GreatPersonIndividualType,
				ModifierId,
				AttachmentTargetType
			)
		SELECT
				'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_'||Tag,
				REPLACE(Description, 'LOC', 'SUK'),
				'GREAT_PERSON_ACTION_ATTACHMENT_TARGET_CITY'
		FROM Suk_Lawspeaker WHERE Description IN (SELECT Description FROM Suk_Lawspeaker_Buildings);
--==========================================================================================================================
-- Generic GP -- Free Building, Great Work Slots
--==========================================================================================================================
	-- Modifiers
	-------------------------------------
		INSERT INTO Modifiers
			(
				ModifierId,
				ModifierType,

				RunOnce,
				Permanent
			)
		SELECT
				'SUK_LAWSPEAKER_GRANT_FREE_'||BuildingType,
				'MODIFIER_SINGLE_CITY_GRANT_BUILDING_IN_CITY_IGNORE',

				1,
				1
		FROM Suk_Lawspeaker_Buildings;

		INSERT INTO Modifiers
			(
				ModifierId,
				ModifierType,

				RunOnce,
				Permanent
			)
		SELECT
				'SUK_LAWSPEAKER_GRANT_SLOTS_'||BuildingType,
				'MODIFIER_SINGLE_CITY_ADJUST_EXTRA_GREAT_WORK_SLOTS',

				1,
				1
		FROM Suk_Lawspeaker_Buildings;
	-------------------------------------
	-- ModifierArguments
	-------------------------------------
		INSERT INTO ModifierArguments
			(
				ModifierId,
				Name,
				Value
			)
		SELECT
				'SUK_LAWSPEAKER_GRANT_FREE_'||BuildingType,
				'BuildingType',
				BuildingType
		FROM Suk_Lawspeaker_Buildings;

		INSERT INTO ModifierArguments
			(
				ModifierId,
				Name,
				Value
			)
		SELECT
				'SUK_LAWSPEAKER_GRANT_SLOTS_'||BuildingType,
				'BuildingType',
				BuildingType
		FROM Suk_Lawspeaker_Buildings;

		INSERT INTO ModifierArguments
			(
				ModifierId,
				Name,
				Value
			)
		SELECT
				'SUK_LAWSPEAKER_GRANT_SLOTS_'||BuildingType,
				'GreatWorkSlotType',
				'GREATWORKSLOT_WRITING'
		FROM Suk_Lawspeaker_Buildings;

		INSERT INTO ModifierArguments
			(
				ModifierId,
				Name,
				Value
			)
		SELECT
				'SUK_LAWSPEAKER_GRANT_SLOTS_'||BuildingType,
				'Amount',
				2
		FROM Suk_Lawspeaker_Buildings;
--==========================================================================================================================
-- Generic GP -- Yield From Great Works
--==========================================================================================================================
	-- Modifiers
	-------------------------------------
		INSERT INTO Modifiers
			(
				ModifierId,
				ModifierType,

				RunOnce,
				Permanent
			)
		SELECT
				'SUK_LAWSPEAKER_WRITING_YIELD_BONUS_'||BuildingType,
				'MODIFIER_SINGLE_CITY_GRANT_YIELD_PER_GREAT_WORK',

				1,
				1
		FROM Suk_Lawspeaker_Buildings;
	-------------------------------------
	-- ModifierArguments
	-------------------------------------
		INSERT INTO ModifierArguments
			(
				ModifierId,
				Name,
				Value
			)
		SELECT
				'SUK_LAWSPEAKER_WRITING_YIELD_BONUS_'||BuildingType,
				'YieldType',
				YieldType
		FROM Suk_Lawspeaker_Buildings;

		INSERT INTO ModifierArguments
			(
				ModifierId,
				Name,
				Value,
				Type
			)
		SELECT
				'SUK_LAWSPEAKER_WRITING_YIELD_BONUS_'||BuildingType,
				'Amount',
				Amount,
				'ScaleByGameSpeed'
		FROM Suk_Lawspeaker_Buildings;

		INSERT INTO ModifierArguments
			(
				ModifierId,
				Name,
				Value
			)
		SELECT
				'SUK_LAWSPEAKER_WRITING_YIELD_BONUS_'||BuildingType,
				'GreatWorkObjectType',
				'GREATWORKOBJECT_WRITING'
		FROM Suk_Lawspeaker_Buildings;
--==========================================================================================================================
-- Unique GPs
--==========================================================================================================================
		UPDATE GreatPersonIndividuals
		SET ActionRequiresCityGreatWorkObjectType = 'GREATWORKOBJECT_WRITING'
		WHERE GreatPersonIndividualType IN (
			'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_HRAFN_HAENGSSON',
			'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_THORGEIR_LJOSVETNINGAGODI',
			'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_OLAFR_THORTHARSON',
			'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_MARKUS_SKEGGJASON'
		);

		UPDATE GreatPersonIndividuals
		SET ActionRequiresCompletedDistrictType = 'DISTRICT_THEATER'
		WHERE GreatPersonIndividualType IN (
			'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_HRAFN_HAENGSSON',
			'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_OLAFR_THORTHARSON'
		);
	-------------------------------------
	-- GreatPersonIndividualActionModifiers
	-------------------------------------
		INSERT INTO GreatPersonIndividualActionModifiers
			(
				GreatPersonIndividualType,
				ModifierId,
				AttachmentTargetType
			)
		VALUES
			(
				'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_SNORRI_STURLUSON',
				'SUK_GREATPERSON_LAWSPEAKER_SNORRI_STURLUSON_GREAT_WRITER_RECRUIT_CULTURE',
				'GREAT_PERSON_ACTION_ATTACHMENT_TARGET_PLAYER'
			),
			(
				'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_SNORRI_STURLUSON',
				'SUK_GREATPERSON_LAWSPEAKER_SNORRI_STURLUSON_EXTRA_WRITING_CULTURE',
				'GREAT_PERSON_ACTION_ATTACHMENT_TARGET_PLAYER'
			),
			(
				'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_ULFLJOTR',
				'SUK_GREATPERSON_LAWSPEAKER_ULFLJOTR_TORFBAEIR_CULTURE',
				'GREAT_PERSON_ACTION_ATTACHMENT_TARGET_PLAYER'
			),
			(
				'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_ULFLJOTR',
				'SUK_GREATPERSON_LAWSPEAKER_ULFLJOTR_TORFBAEIR_WRITING',
				'GREAT_PERSON_ACTION_ATTACHMENT_TARGET_PLAYER'
			),
			(
				'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_HRAFN_HAENGSSON',
				'SUK_GREATPERSON_LAWSPEAKER_HRAFN_HAENGSSON_DISTRICT_CULTURE',
				'GREAT_PERSON_ACTION_ATTACHMENT_TARGET_CITY'
			),
			(
				'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_HRAFN_HAENGSSON',
				'SUK_GREATPERSON_LAWSPEAKER_HRAFN_HAENGSSON_BURST_CULTURE',
				'GREAT_PERSON_ACTION_ATTACHMENT_TARGET_CITY'
			),
			(
				'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_THORGEIR_LJOSVETNINGAGODI',
				'SUK_GREATPERSON_LAWSPEAKER_THORGEIR_LJOSVETNINGAGODI_GREAT_WRITER_RECRUIT_FAITH',
				'GREAT_PERSON_ACTION_ATTACHMENT_TARGET_PLAYER'
			),
			(
				'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_THORGEIR_LJOSVETNINGAGODI',
				'SUK_GREATPERSON_LAWSPEAKER_THORGEIR_LJOSVETNINGAGODI_BURST_FAITH',
				'GREAT_PERSON_ACTION_ATTACHMENT_TARGET_CITY'
			),
			(
				'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_SKAFTI_THORODDSSON',
				'SUK_GREATPERSON_LAWSPEAKER_SKAFTI_THORODDSSON_GARRISON_LOYALTY',
				'GREAT_PERSON_ACTION_ATTACHMENT_TARGET_PLAYER'
			),
			(
				'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_OLAFR_THORTHARSON',
				'SUK_GREATPERSON_LAWSPEAKER_OLAFR_THORTHARSON_DISTRICT_SCIENCE',
				'GREAT_PERSON_ACTION_ATTACHMENT_TARGET_DISTRICT_IN_TILE'
			),
			(
				'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_OLAFR_THORTHARSON',
				'SUK_GREATPERSON_LAWSPEAKER_OLAFR_THORTHARSON_BURST_SCIENCE',
				'GREAT_PERSON_ACTION_ATTACHMENT_TARGET_CITY'
			),
			(
				'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_MARKUS_SKEGGJASON',
				'SUK_GREATPERSON_LAWSPEAKER_MARKUS_SKEGGJASON_GREAT_WRITER_RECRUIT_GOLD',
				'GREAT_PERSON_ACTION_ATTACHMENT_TARGET_PLAYER'
			),
			(
				'GREAT_PERSON_INDIVIDUAL_SUK_LAWSPEAKER_MARKUS_SKEGGJASON',
				'SUK_GREATPERSON_LAWSPEAKER_MARKUS_SKEGGJASON_BURST_GOLD',
				'GREAT_PERSON_ACTION_ATTACHMENT_TARGET_CITY'
			);
	-------------------------------------
	-- ModifierStrings
	-------------------------------------
		INSERT INTO ModifierStrings
			(
				ModifierId,
				Context,
				'Text'
			)
		VALUES
			(
				'SUK_GREATPERSON_LAWSPEAKER_SNORRI_STURLUSON_GREAT_WRITER_RECRUIT_CULTURE',
				'Summary',
				'LOC_GREATPERSON_LAWSPEAKER_SNORRI_STURLUSON_ACTIVE'
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_ULFLJOTR_TORFBAEIR_CULTURE',
				'Summary',
				'LOC_GREATPERSON_LAWSPEAKER_ULFLJOTR_ACTIVE'
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_HRAFN_HAENGSSON_BURST_CULTURE',
				'Summary',
				'LOC_GREATPERSON_LAWSPEAKER_HRAFN_HAENGSSON_ACTIVE'
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_THORGEIR_LJOSVETNINGAGODI_BURST_FAITH',
				'Summary',
				'LOC_GREATPERSON_LAWSPEAKER_THORGEIR_LJOSVETNINGAGODI_ACTIVE'
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_SKAFTI_THORODDSSON_GARRISON_LOYALTY',
				'Summary',
				'LOC_GREATPERSON_LAWSPEAKER_SKAFTI_THORODDSSON_ACTIVE'
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_OLAFR_THORTHARSON_BURST_SCIENCE',
				'Summary',
				'LOC_GREATPERSON_LAWSPEAKER_OLAFR_THORTHARSON_ACTIVE'
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_MARKUS_SKEGGJASON_BURST_GOLD',
				'Summary',
				'LOC_GREATPERSON_LAWSPEAKER_MARKUS_SKEGGJASON_ACTIVE'
			);
	-------------------------------------
	-- Modifiers
	-------------------------------------
		INSERT INTO Modifiers
			(
				ModifierId,
				ModifierType,

				SubjectRequirementSetId,
				RunOnce,
				Permanent
			)
		VALUES
			(
				'SUK_GREATPERSON_LAWSPEAKER_SNORRI_STURLUSON_GREAT_WRITER_RECRUIT_CULTURE',
				'MODIFIER_PLAYER_ADJUST_PROPERTY',
				NULL,
				1,
				1
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_SNORRI_STURLUSON_EXTRA_WRITING_CULTURE',
				'MODIFIER_PLAYER_CITIES_ADJUST_GREATWORK_YIELD',
				NULL,
				0,
				1
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_ULFLJOTR_TORFBAEIR_CULTURE',
				'MODIFIER_PLAYER_DISTRICTS_ADJUST_YIELD_BASED_ON_APPEAL',
				NULL,
				0,
				1
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_ULFLJOTR_TORFBAEIR_WRITING',
				'MODIFIER_PLAYER_DISTRICTS_ADJUST_GREAT_PERSON_POINTS',
				'SUK_IS_BREATHTAKING_TORFBAEIR',
				0,
				1
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_HRAFN_HAENGSSON_DISTRICT_CULTURE',
				'MODIFIER_CITY_DISTRICTS_ADJUST_YIELD_MODIFIER',
				'DISTRICT_IS_THEATER',
				0,
				1
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_HRAFN_HAENGSSON_BURST_CULTURE',
				'MODIFIER_SINGLE_CITY_GRANT_YIELD_PER_GREAT_WORK',
				NULL,
				1,
				1
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_THORGEIR_LJOSVETNINGAGODI_GREAT_WRITER_RECRUIT_FAITH',
				'MODIFIER_PLAYER_ADJUST_PROPERTY',
				NULL,
				1,
				1
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_THORGEIR_LJOSVETNINGAGODI_BURST_FAITH',
				'MODIFIER_SINGLE_CITY_GRANT_YIELD_PER_GREAT_WORK',
				NULL,
				1,
				1
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_SKAFTI_THORODDSSON_GARRISON_LOYALTY',
				'MODIFIER_PLAYER_UNITS_GRANT_ABILITY',
				NULL,
				0,
				1
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_OLAFR_THORTHARSON_DISTRICT_SCIENCE',
				'MODIFIER_PLAYER_DISTRICT_ADJUST_YIELD_BASED_ON_ADJACENCY_BONUS',
				NULL,
				0,
				1
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_OLAFR_THORTHARSON_BURST_SCIENCE',
				'MODIFIER_SINGLE_CITY_GRANT_YIELD_PER_GREAT_WORK',
				NULL,
				1,
				1
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_MARKUS_SKEGGJASON_GREAT_WRITER_RECRUIT_GOLD',
				'MODIFIER_PLAYER_ADJUST_PROPERTY',
				NULL,
				1,
				1
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_MARKUS_SKEGGJASON_BURST_GOLD',
				'MODIFIER_SINGLE_CITY_GRANT_YIELD_PER_GREAT_WORK',
				NULL,
				1,
				1
			);
	-------------------------------------
	-- ModifierArguments
	-------------------------------------
		INSERT INTO ModifierArguments
			(
				ModifierId,
				Name,
				Value
			)
		VALUES
			-----------------------------
				(
					'SUK_GREATPERSON_LAWSPEAKER_SNORRI_STURLUSON_GREAT_WRITER_RECRUIT_CULTURE',
					'Key',
					'SUK_LAWSPEAKER_WRITER_RECRUIT_CULTURE'
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_SNORRI_STURLUSON_GREAT_WRITER_RECRUIT_CULTURE',
					'Amount',
					1
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_SNORRI_STURLUSON_EXTRA_WRITING_CULTURE',
					'GreatWorkObjectType',
					'GREATWORKOBJECT_WRITING'
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_SNORRI_STURLUSON_EXTRA_WRITING_CULTURE',
					'YieldType',
					'YIELD_CULTURE'
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_SNORRI_STURLUSON_EXTRA_WRITING_CULTURE',
					'ScalingFactor',
					150
				),
			-----------------------------
				(
					'SUK_GREATPERSON_LAWSPEAKER_ULFLJOTR_TORFBAEIR_CULTURE',
					'YieldType',
					'YIELD_CULTURE'
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_ULFLJOTR_TORFBAEIR_CULTURE',
					'YieldChange',
					2
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_ULFLJOTR_TORFBAEIR_CULTURE',
					'DistrictType',
					'DISTRICT_SUK_TORFBAEIR'
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_ULFLJOTR_TORFBAEIR_CULTURE',
					'RequiredAppeal',
					4
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_ULFLJOTR_TORFBAEIR_CULTURE',
					'Description',
					'LOC_DISTRICT_SUK_TORFBAEIR_APPEAL_CULTURE'
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_ULFLJOTR_TORFBAEIR_WRITING',
					'GreatPersonClassType',
					'GREAT_PERSON_CLASS_WRITER'
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_ULFLJOTR_TORFBAEIR_WRITING',
					'Amount',
					1
				),
			-----------------------------
				(
					'SUK_GREATPERSON_LAWSPEAKER_HRAFN_HAENGSSON_DISTRICT_CULTURE',
					'YieldType',
					'YIELD_CULTURE'
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_HRAFN_HAENGSSON_DISTRICT_CULTURE',
					'Amount',
					100
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_HRAFN_HAENGSSON_BURST_CULTURE',
					'YieldType',
					'YIELD_CULTURE'
				),
			-----------------------------
				(
					'SUK_GREATPERSON_LAWSPEAKER_THORGEIR_LJOSVETNINGAGODI_GREAT_WRITER_RECRUIT_FAITH',
					'Key',
					'SUK_LAWSPEAKER_WRITER_RECRUIT_FAITH'
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_THORGEIR_LJOSVETNINGAGODI_GREAT_WRITER_RECRUIT_FAITH',
					'Amount',
					1
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_THORGEIR_LJOSVETNINGAGODI_BURST_FAITH',
					'GreatWorkObjectType',
					'GREATWORKOBJECT_WRITING'
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_THORGEIR_LJOSVETNINGAGODI_BURST_FAITH',
					'YieldType',
					'YIELD_FAITH'
				),
			-----------------------------
				(
					'SUK_GREATPERSON_LAWSPEAKER_SKAFTI_THORODDSSON_GARRISON_LOYALTY',
					'AbilityType',
					'ABILITY_SUK_LAWSPEAKER_LOYALTY'
				),
			-----------------------------
				(
					'SUK_GREATPERSON_LAWSPEAKER_OLAFR_THORTHARSON_DISTRICT_SCIENCE',
					'YieldTypeToMirror',
					'YIELD_CULTURE'
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_OLAFR_THORTHARSON_DISTRICT_SCIENCE',
					'YieldTypeToGrant',
					'YIELD_SCIENCE'
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_OLAFR_THORTHARSON_BURST_SCIENCE',
					'YieldType',
					'YIELD_SCIENCE'
				),
			-----------------------------
				(
					'SUK_GREATPERSON_LAWSPEAKER_MARKUS_SKEGGJASON_GREAT_WRITER_RECRUIT_GOLD',
					'Key',
					'SUK_LAWSPEAKER_WRITER_RECRUIT_GOLD'
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_MARKUS_SKEGGJASON_GREAT_WRITER_RECRUIT_GOLD',
					'Amount',
					1
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_MARKUS_SKEGGJASON_BURST_GOLD',
					'GreatWorkObjectType',
					'GREATWORKOBJECT_WRITING'
				),
				(
					'SUK_GREATPERSON_LAWSPEAKER_MARKUS_SKEGGJASON_BURST_GOLD',
					'YieldType',
					'YIELD_GOLD'
				);

		INSERT INTO ModifierArguments
			(
				ModifierId,
				Name,
				Value,
				Type
			)
		VALUES
			(
				'SUK_GREATPERSON_LAWSPEAKER_HRAFN_HAENGSSON_BURST_CULTURE',
				'Amount',
				60,
				'ScaleByGameSpeed'
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_THORGEIR_LJOSVETNINGAGODI_BURST_FAITH',
				'Amount',
				90,
				'ScaleByGameSpeed'
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_OLAFR_THORTHARSON_BURST_SCIENCE',
				'Amount',
				60,
				'ScaleByGameSpeed'
			),
			(
				'SUK_GREATPERSON_LAWSPEAKER_MARKUS_SKEGGJASON_BURST_GOLD',
				'Amount',
				120,
				'ScaleByGameSpeed'
			);
	-------------------------------------
	-- RequirementSets
	-------------------------------------
		INSERT INTO RequirementSets
				(RequirementSetId,							RequirementSetType)
		VALUES	('SUK_IS_BREATHTAKING_TORFBAEIR',			'REQUIREMENTSET_TEST_ALL');
	-------------------------------------
	-- RequirementSetRequirements
	-------------------------------------
		INSERT INTO RequirementSetRequirements
				(RequirementSetId,							RequirementId)
		VALUES	('SUK_IS_BREATHTAKING_TORFBAEIR',			'REQUIRES_PLOT_BREATHTAKING_APPEAL'),
				('SUK_IS_BREATHTAKING_TORFBAEIR',			'REQUIRES_DISTRICT_IS_AQUEDUCT');
	-------------------------------------
	-- Requirements
	-------------------------------------
		INSERT OR IGNORE INTO Requirements
				(RequirementId, 							RequirementType)
		VALUES	('REQUIRES_PLOT_BREATHTAKING_APPEAL',		'REQUIREMENT_PLOT_IS_APPEAL_BETWEEN');
	-------------------------------------
	-- RequirementArguments
	-------------------------------------
		INSERT OR IGNORE INTO RequirementArguments
				(RequirementId, 							Name,					Value)
		VALUES	('REQUIRES_PLOT_BREATHTAKING_APPEAL', 		'MinimumAppeal',		4);
--==========================================================================================================================
-- Abilities - Skapti Þóroddsson
--==========================================================================================================================
	-- TypeTags
	-----------------------------------------------------------------------------------
		INSERT INTO TypeTags
					(Type,								Tag)
		VALUES		('UNIT_GREAT_WRITER',				'CLASS_SUK_LAWSPEAKER'),
					('UNIT_SUK_LAWSPEAKER',				'CLASS_SUK_LAWSPEAKER'),
					('ABILITY_SUK_LAWSPEAKER_LOYALTY',	'CLASS_SUK_LAWSPEAKER');
	-----------------------------------------------------------------------------------
	-- Tags
	-----------------------------------------------------------------------------------
		INSERT INTO Tags
					(Tag,							Vocabulary)
		VALUES		('CLASS_SUK_LAWSPEAKER',		'ABILITY_CLASS');
	-----------------------------------------------------------------------------------
	-- Types
	-----------------------------------------------------------------------------------
		INSERT INTO Types
				(Type,											Kind)
		VALUES	('ABILITY_SUK_LAWSPEAKER_LOYALTY',				'KIND_ABILITY');
	-------------------------------------
	-- UnitAbilities
	-------------------------------------
		INSERT INTO UnitAbilities
				(
					UnitAbilityType,
					Name,
					Description,
					Inactive
				)
		VALUES
				(
					'ABILITY_SUK_LAWSPEAKER_LOYALTY',
					'LOC_ABILITY_SUK_LAWSPEAKER_LOYALTY_NAME',
					'LOC_ABILITY_SUK_LAWSPEAKER_LOYALTY_DESCRIPTION',
					1
				);
	-------------------------------------
	-- UnitAbilities
	-------------------------------------
		INSERT INTO UnitAbilityModifiers
				(UnitAbilityType,								ModifierId)
		VALUES	('ABILITY_SUK_LAWSPEAKER_LOYALTY',				'SUK_LAWSPEAKER_CITY_CENTER_LOYALTY');
	-------------------------------------
	-- Modifiers
	-------------------------------------
		INSERT INTO Modifiers
			(
				ModifierId,
				ModifierType,
				SubjectRequirementSetId
			)
		VALUES
			(
				'SUK_LAWSPEAKER_CITY_CENTER_LOYALTY',
				'MODIFIER_PLAYER_CITIES_ADJUST_IDENTITY_PER_TURN',
				'SUK_LAWSPEAKER_IS_IN_CITY'
			);
	-------------------------------------
	-- ModifierArguments
	-------------------------------------
		INSERT INTO ModifierArguments
				(ModifierId,								Name,							Value)
		VALUES	('SUK_LAWSPEAKER_CITY_CENTER_LOYALTY',		'Amount',						4);
	-------------------------------------
	-- RequirementSets
	-------------------------------------
		INSERT INTO RequirementSets
				(RequirementSetId,							RequirementSetType)
		VALUES	('SUK_LAWSPEAKER_IS_IN_CITY',				'REQUIREMENTSET_TEST_ALL');
	-------------------------------------
	-- RequirementSetRequirements
	-------------------------------------
		INSERT INTO RequirementSetRequirements
				(RequirementSetId,							RequirementId)
		VALUES	('SUK_LAWSPEAKER_IS_IN_CITY',				'SUK_LAWSPEAKER_IS_IN_CITY_REQUIREMENT');
	-------------------------------------
	-- Requirements
	-------------------------------------
		INSERT INTO Requirements
				(RequirementId, 							RequirementType)
		VALUES	('SUK_LAWSPEAKER_IS_IN_CITY_REQUIREMENT',	'REQUIREMENT_PLOT_ADJACENT_TO_OWNER');
	-------------------------------------
	-- RequirementArguments
	-------------------------------------
		INSERT INTO RequirementArguments
				(RequirementId, 							Name,						Value)
		VALUES	('SUK_LAWSPEAKER_IS_IN_CITY_REQUIREMENT', 	'MinDistance',				0),
				('SUK_LAWSPEAKER_IS_IN_CITY_REQUIREMENT', 	'MaxDistance',				0);
--==========================================================================================================================
--==========================================================================================================================