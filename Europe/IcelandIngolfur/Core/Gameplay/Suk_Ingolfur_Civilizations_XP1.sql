--==========================================================================================================================
-- CIVILIZATIONS
--==========================================================================================================================
	-- StartBiasTerrains
	-------------------------------------
		INSERT INTO StartBiasTerrains
				(CivilizationType,							TerrainType,		Tier)
		VALUES	('CIVILIZATION_SUK_ICELAND',				'TERRAIN_COAST',	3);
	-------------------------------------
	-- StartBiasFeatures
	-------------------------------------
		INSERT INTO StartBiasFeatures
				(CivilizationType,							FeatureType,		Tier)
		SELECT	'CIVILIZATION_SUK_ICELAND',					FeatureType,		1
		FROM Features WHERE NaturalWonder = 1;
--==========================================================================================================================
-- TRAITS
--==========================================================================================================================
	-- Types
	-------------------------------------
		INSERT INTO Types
				(Type,														Kind)
		VALUES	('TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS',			'KIND_TRAIT');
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
				'TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS',
				'LOC_TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS_NAME',
				'LOC_TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS_DESCRIPTION'
			);
	-------------------------------------
	-- CivilizationTraits
	-------------------------------------
		INSERT INTO CivilizationTraits
				(TraitType,													CivilizationType)
		VALUES	('TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS',			'CIVILIZATION_SUK_ICELAND');
	-------------------------------------
	-- TraitModifiers
	-------------------------------------
		INSERT INTO TraitModifiers
				(TraitType,												ModifierId)
		SELECT	'TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS',		'SUK_SAGAS_OF_THE_ICELANDERS_' || Districts.DistrictType || '_' || Features.FeatureType
		FROM Districts CROSS JOIN Features
		WHERE Districts.DistrictType IN ("DISTRICT_CAMPUS", "DISTRICT_THEATER", "DISTRICT_COMMERCIAL_HUB") AND Features.NaturalWonder = 1;
--==========================================================================================================================
-- MODIFIERS
--==========================================================================================================================
	-- Modifiers
	-------------------------------------
		INSERT INTO Modifiers
			(
				ModifierId,
				ModifierType
			)
		SELECT
			'SUK_SAGAS_OF_THE_ICELANDERS_' || Districts.DistrictType || '_' || Features.FeatureType,
			'MODIFIER_PLAYER_CITIES_FEATURE_ADJACENCY'
		FROM Districts CROSS JOIN Features
		WHERE Districts.DistrictType IN ("DISTRICT_CAMPUS", "DISTRICT_THEATER", "DISTRICT_COMMERCIAL_HUB") AND Features.NaturalWonder = 1;
	-------------------------------------
	-- ModifierArguments
	-------------------------------------
		INSERT INTO ModifierArguments
				(ModifierId,																							Name,				Value)
		SELECT	'SUK_SAGAS_OF_THE_ICELANDERS_' || Districts.DistrictType || '_' || Features.FeatureType,				'DistrictType',		Districts.DistrictType
		FROM Districts CROSS JOIN Features
		WHERE Districts.DistrictType IN ("DISTRICT_CAMPUS", "DISTRICT_THEATER", "DISTRICT_COMMERCIAL_HUB") AND Features.NaturalWonder = 1;

		INSERT INTO ModifierArguments
				(ModifierId,																							Name,				Value)
		SELECT	'SUK_SAGAS_OF_THE_ICELANDERS_' || Districts.DistrictType || '_' || Features.FeatureType,				'FeatureType',		Features.FeatureType
		FROM Districts CROSS JOIN Features
		WHERE Districts.DistrictType IN ("DISTRICT_CAMPUS", "DISTRICT_THEATER", "DISTRICT_COMMERCIAL_HUB") AND Features.NaturalWonder = 1;

		INSERT INTO ModifierArguments
				(ModifierId,																							Name,				Value)
		SELECT	'SUK_SAGAS_OF_THE_ICELANDERS_' || Districts.DistrictType || '_' || Features.FeatureType,				'Amount',			2
		FROM Districts CROSS JOIN Features
		WHERE Districts.DistrictType IN ("DISTRICT_CAMPUS", "DISTRICT_THEATER", "DISTRICT_COMMERCIAL_HUB") AND Features.NaturalWonder = 1;

		INSERT INTO ModifierArguments
				(ModifierId,																							Name,				Value)
		SELECT	'SUK_SAGAS_OF_THE_ICELANDERS_' || Districts.DistrictType || '_' || Features.FeatureType,				'YieldType',		CASE
			WHEN Districts.DistrictType = 'DISTRICT_CAMPUS' THEN 'YIELD_SCIENCE'
			WHEN Districts.DistrictType = 'DISTRICT_THEATER' THEN 'YIELD_CULTURE'
			WHEN Districts.DistrictType = 'DISTRICT_COMMERCIAL_HUB' THEN 'YIELD_GOLD'
			ELSE 'YIELD_CULTURE' END AS YieldType
		FROM Districts CROSS JOIN Features
		WHERE Districts.DistrictType IN ("DISTRICT_CAMPUS", "DISTRICT_THEATER", "DISTRICT_COMMERCIAL_HUB") AND Features.NaturalWonder = 1;

		INSERT INTO ModifierArguments
				(ModifierId,																							Name,				Value)
		SELECT	'SUK_SAGAS_OF_THE_ICELANDERS_' || Districts.DistrictType || '_' || Features.FeatureType,				'Description',		CASE
			WHEN Districts.DistrictType = 'DISTRICT_CAMPUS' THEN 'LOC_TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS_SCIENCE'
			WHEN Districts.DistrictType = 'DISTRICT_THEATER' THEN 'LOC_TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS_CULTURE'
			WHEN Districts.DistrictType = 'DISTRICT_COMMERCIAL_HUB' THEN 'LOC_TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS_GOLD'
			ELSE 'LOC_TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS_CULTURE' END AS YieldType
		FROM Districts CROSS JOIN Features
		WHERE Districts.DistrictType IN ("DISTRICT_CAMPUS", "DISTRICT_THEATER", "DISTRICT_COMMERCIAL_HUB") AND Features.NaturalWonder = 1;
--==========================================================================================================================
--==========================================================================================================================