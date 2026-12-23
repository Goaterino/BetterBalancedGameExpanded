--==========================================================================================================================
-- TRAITS
-- Book of Settlements
--==========================================================================================================================
	-- Types
	-------------------------------------
	INSERT OR REPLACE INTO Types
			(Type,															Kind)
	VALUES	('TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS',						'KIND_TRAIT');
	-------------------------------------
	-- Traits
	-------------------------------------
		INSERT INTO Traits
			(
				TraitType,
				Name,
				Description
			)
		VALUES
			(
				'TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS',
				'LOC_TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS_NAME',
				'LOC_TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS_XP2_DESCRIPTION'
			);
	--==========================================================================================================================
	-- Settlers and Recon units receive +1 [ICON_Movement] Movement
	----------------------------------------------------------------------------------------------------------------------------
		-- ABILITIES
		------------------------------------------------------------------------------------------------------------------------
			-- Types
			-------------------------------------
				INSERT INTO Types
						(Type,									Kind)
				VALUES	('ABILITY_SUK_BOOK_OF_SETTLEMENTS',		'KIND_ABILITY');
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
						'ABILITY_SUK_BOOK_OF_SETTLEMENTS',
						'LOC_TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS_NAME',
						'LOC_UNIT_SUK_BOOK_OF_SETTLEMENTS_DESCRIPTION',

						1
					);
			-------------------------------------
			-- Tags
			-------------------------------------
				INSERT OR REPLACE INTO Tags
							(Tag,					Vocabulary)
				VALUES		('CLASS_SETTLER',		'ABILITY_CLASS');
			-------------------------------------
			-- TypeTags
			-------------------------------------
				INSERT OR REPLACE INTO TypeTags
							(Type,									Tag)
				VALUES		('UNIT_SETTLER',						'CLASS_SETTLER'),
							('ABILITY_SUK_BOOK_OF_SETTLEMENTS',		'CLASS_SETTLER'),
							('ABILITY_SUK_BOOK_OF_SETTLEMENTS',		'CLASS_RECON');
		------------------------------------------------------------------------------------------------------------------------
		-- MODIFIERS
		------------------------------------------------------------------------------------------------------------------------
			-- TraitModifiers / UnitAbilityModifiers
			-------------------------------------
				INSERT INTO TraitModifiers
						(TraitType,										ModifierId)
				VALUES	('TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS', 		'SUK_BOOK_OF_SETTLEMENTS_UNIT_ABILITY');

				INSERT INTO UnitAbilityModifiers
						(UnitAbilityType,								ModifierId)
				VALUES	('ABILITY_SUK_BOOK_OF_SETTLEMENTS',				'SUK_BOOK_OF_SETTLEMENTS_MOVEMENT'),
						('ABILITY_SUK_BOOK_OF_SETTLEMENTS',				'SUK_BOOK_OF_SETTLEMENTS_SIGHT');
			-------------------------------------
			-- Modifiers
			-------------------------------------
				INSERT INTO Modifiers
						(ModifierId,									ModifierType)
				VALUES	('SUK_BOOK_OF_SETTLEMENTS_UNIT_ABILITY',		'MODIFIER_PLAYER_UNITS_GRANT_ABILITY'),

						('SUK_BOOK_OF_SETTLEMENTS_MOVEMENT',			'MODIFIER_PLAYER_UNIT_ADJUST_MOVEMENT'),
						('SUK_BOOK_OF_SETTLEMENTS_SIGHT',				'MODIFIER_PLAYER_UNIT_ADJUST_SIGHT');
			-------------------------------------
			-- ModifierArguments
			-------------------------------------
				INSERT INTO ModifierArguments
						(ModifierId,												Name,							Value)
				VALUES	('SUK_BOOK_OF_SETTLEMENTS_UNIT_ABILITY',					'AbilityType',					'ABILITY_SUK_BOOK_OF_SETTLEMENTS'),
						('SUK_BOOK_OF_SETTLEMENTS_MOVEMENT',						'Amount',						1),
						('SUK_BOOK_OF_SETTLEMENTS_SIGHT',							'Amount',						1);
	--==========================================================================================================================
	-- Prep - Appeal Reqs
	----------------------------------------------------------------------------------------------------------------------------
		CREATE TEMPORARY TABLE "Suk_Ingolfur_Appeal"(
			"Appeal" 			INT
		);

		INSERT INTO Suk_Ingolfur_Appeal
				(Appeal)
		VALUES	(2), (3), (4), (5), (6), (7), (8), (9), (10), (11), (12);

		CREATE TEMPORARY TABLE "Suk_Ingolfur_DistrictYield"(
			"DistrictType" 			TEXT,
			"YieldType" 			TEXT
		);

		INSERT INTO Suk_Ingolfur_DistrictYield
				(DistrictType,					YieldType)
		VALUES	('DISTRICT_CAMPUS',				'YIELD_SCIENCE'),
				('DISTRICT_THEATER',			'YIELD_CULTURE'),
				('DISTRICT_COMMERCIAL_HUB',		'YIELD_GOLD'),
				('DISTRICT_HOLY_SITE',			'YIELD_FAITH');
		------------------------------------------------------------------------------------------------------------------------
		-- REQUIREMENTS
		------------------------------------------------------------------------------------------------------------------------
			-- RequirementSets
			-------------------------------------
				INSERT INTO RequirementSets
						(RequirementSetId,											RequirementSetType)
				SELECT	'SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||Appeal,					'REQUIREMENTSET_TEST_ALL'
				FROM Suk_Ingolfur_Appeal;

				INSERT INTO RequirementSets
						(RequirementSetId,											RequirementSetType)
				SELECT	'SUK_BOOK_OF_SETTLEMENTS_HAS_FLIGHT_APPEAL_'||Appeal,		'REQUIREMENTSET_TEST_ALL'
				FROM Suk_Ingolfur_Appeal;
			-------------------------------------
			-- RequirementSetRequirements
			-------------------------------------
				INSERT INTO RequirementSetRequirements
						(RequirementSetId,											RequirementId)
				SELECT	'SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||Appeal,					'REQUIRES_SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||Appeal
				FROM Suk_Ingolfur_Appeal;

				INSERT INTO RequirementSetRequirements
						(RequirementSetId,											RequirementId)
				SELECT	'SUK_BOOK_OF_SETTLEMENTS_HAS_FLIGHT_APPEAL_'||Appeal,		'REQUIRES_SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||Appeal
				FROM Suk_Ingolfur_Appeal;

				INSERT INTO RequirementSetRequirements
						(RequirementSetId,											RequirementId)
				SELECT	'SUK_BOOK_OF_SETTLEMENTS_HAS_FLIGHT_APPEAL_'||Appeal,		'REQUIRES_PLAYER_HAS_FLIGHT'
				FROM Suk_Ingolfur_Appeal;

				INSERT INTO RequirementSetRequirements
						(RequirementSetId,											RequirementId)
				SELECT	'SUK_BOOK_OF_SETTLEMENTS_HAS_FLIGHT_APPEAL_'||Appeal,		'REQUIRES_DISTRICT_IS_CITY_CENTER'
				FROM Suk_Ingolfur_Appeal;
			---------------------------------------
			---- Requirements
			---------------------------------------
				INSERT INTO Requirements
						(RequirementId, 											RequirementType)
				SELECT	'REQUIRES_SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||Appeal,			'REQUIREMENT_PLOT_IS_APPEAL_BETWEEN'
				FROM Suk_Ingolfur_Appeal;
			---------------------------------------
			---- RequirementArguments
			---------------------------------------
				INSERT INTO RequirementArguments
						(RequirementId, 											Name,							Value)
				SELECT	'REQUIRES_SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||Appeal,			'MinimumAppeal',				Appeal
				FROM Suk_Ingolfur_Appeal;

				INSERT INTO RequirementArguments
						(RequirementId, 											Name,							Value)
				SELECT	'REQUIRES_SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||Appeal,			'MaximumAppeal',				Appeal
				FROM Suk_Ingolfur_Appeal WHERE Appeal != (SELECT MAX(Appeal) FROM Suk_Ingolfur_Appeal);
	--==========================================================================================================================
	-- Cities on tiles with Charming or better Appeal receive Loyalty equal to the tile’s Appeal
	----------------------------------------------------------------------------------------------------------------------------
		-- MODIFIERS
		------------------------------------------------------------------------------------------------------------------------
			-- TraitModifiers
			-------------------------------------
				INSERT INTO TraitModifiers
						(TraitType,										ModifierId)
				SELECT	'TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS', 		'SUK_BOOK_OF_SETTLEMENTS_APPEAL_LOYALTY_'||Appeal
				FROM Suk_Ingolfur_Appeal;
			-------------------------------------
			-- Modifiers
			-------------------------------------
				INSERT INTO Modifiers
					(
						ModifierId,
						ModifierType,
						SubjectRequirementSetId
					)
				SELECT
						'SUK_BOOK_OF_SETTLEMENTS_APPEAL_LOYALTY_'||Appeal,
						'MODIFIER_PLAYER_CITIES_ADJUST_IDENTITY_PER_TURN',
						'SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||Appeal
				FROM Suk_Ingolfur_Appeal;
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
						'SUK_BOOK_OF_SETTLEMENTS_APPEAL_LOYALTY_'||Appeal,
						'Amount',
						Appeal
				FROM Suk_Ingolfur_Appeal;
	--==========================================================================================================================
	-- Campuses, Commercial Hubs, Holy Sites, and Theater Square districts on tiles with Charming or better Appeal
	-- gain additional yields equal to half the appeal of their tiles.
	----------------------------------------------------------------------------------------------------------------------------
		-- MODIFIERS
		------------------------------------------------------------------------------------------------------------------------
			-- TraitModifiers
			-------------------------------------
			-- 	INSERT INTO TraitModifiers
			-- 			(TraitType,										ModifierId)
			-- 	SELECT	'TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS', 		'SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||Appeal||'_'||DistrictType
			-- 	FROM Suk_Ingolfur_DistrictYield CROSS JOIN Suk_Ingolfur_Appeal WHERE (Appeal % 2 = 0);
			-- -------------------------------------
			-- -- Modifiers
			-- -------------------------------------
			-- 	INSERT INTO Modifiers
			-- 		(
			-- 			ModifierId,
			-- 			ModifierType,
			-- 			SubjectRequirementSetId
			-- 		)
			-- 	SELECT
			-- 			'SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||Appeal||'_'||DistrictType,
			-- 			'MODIFIER_PLAYER_DISTRICTS_ADJUST_YIELD_BASED_ON_APPEAL',
			-- 			'PLOT_CHARMING_APPEAL'
			-- 	FROM Suk_Ingolfur_DistrictYield CROSS JOIN Suk_Ingolfur_Appeal WHERE (Appeal % 2 = 0);
			-- -------------------------------------
			-- -- ModifierArguments
			-- -------------------------------------
			-- 	INSERT INTO ModifierArguments
			-- 		(
			-- 			ModifierId,
			-- 			Name,
			-- 			Value
			-- 		)
			-- 	SELECT
			-- 			'SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||Appeal||'_'||DistrictType,
			-- 			'YieldType',
			-- 			YieldType
			-- 	FROM Suk_Ingolfur_DistrictYield CROSS JOIN Suk_Ingolfur_Appeal WHERE (Appeal % 2 = 0);

			-- 	INSERT INTO ModifierArguments
			-- 		(
			-- 			ModifierId,
			-- 			Name,
			-- 			Value
			-- 		)
			-- 	SELECT
			-- 			'SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||Appeal||'_'||DistrictType,
			-- 			'YieldChange',
			-- 			1
			-- 	FROM Suk_Ingolfur_DistrictYield CROSS JOIN Suk_Ingolfur_Appeal WHERE (Appeal % 2 = 0);

			-- 	INSERT INTO ModifierArguments
			-- 		(
			-- 			ModifierId,
			-- 			Name,
			-- 			Value
			-- 		)
			-- 	SELECT
			-- 			'SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||Appeal||'_'||DistrictType,
			-- 			'Description',
			-- 			'LOC_SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||DistrictType
			-- 	FROM Suk_Ingolfur_DistrictYield CROSS JOIN Suk_Ingolfur_Appeal WHERE (Appeal % 2 = 0);

			-- 	INSERT INTO ModifierArguments
			-- 		(
			-- 			ModifierId,
			-- 			Name,
			-- 			Value
			-- 		)
			-- 	SELECT
			-- 			'SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||Appeal||'_'||DistrictType,
			-- 			'DistrictType',
			-- 			DistrictType
			-- 	FROM Suk_Ingolfur_DistrictYield CROSS JOIN Suk_Ingolfur_Appeal WHERE (Appeal % 2 = 0);

			-- 	INSERT INTO ModifierArguments
			-- 		(
			-- 			ModifierId,
			-- 			Name,
			-- 			Value
			-- 		)
			-- 	SELECT
			-- 			'SUK_BOOK_OF_SETTLEMENTS_APPEAL_'||Appeal||'_'||DistrictType,
			-- 			'RequiredAppeal',
			-- 			Appeal
			-- 	FROM Suk_Ingolfur_DistrictYield CROSS JOIN Suk_Ingolfur_Appeal WHERE (Appeal % 2 = 0);
--==========================================================================================================================
--==========================================================================================================================