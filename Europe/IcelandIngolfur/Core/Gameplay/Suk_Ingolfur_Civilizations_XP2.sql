--==========================================================================================================================
-- CIVILIZATIONS
--==========================================================================================================================
	-- StartBiasFeatures
	-------------------------------------
		INSERT INTO StartBiasFeatures
				(CivilizationType,						FeatureType,						Tier)
		VALUES	('CIVILIZATION_SUK_ICELAND',			'FEATURE_VOLCANO',					2),
				('CIVILIZATION_SUK_ICELAND',			'FEATURE_GEOTHERMAL_FISSURE',		2),
				('CIVILIZATION_SUK_ICELAND',			'FEATURE_FOREST',					3);
	-------------------------------------
	-- StartBiasTerrains
	-------------------------------------
		INSERT INTO StartBiasTerrains
				(CivilizationType,						TerrainType,						Tier)
		VALUES	('CIVILIZATION_SUK_ICELAND',			'TERRAIN_COAST',					3);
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
				'LOC_TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS_DESCRIPTION_XP2'
			);
	-------------------------------------
	-- CivilizationTraits
	-------------------------------------
		INSERT INTO CivilizationTraits
				(TraitType,													CivilizationType)
		VALUES	('TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS',			'CIVILIZATION_SUK_ICELAND');
--========================================================================================================================
-- +2 Appeal from Natural Wonders, Volcanoes, and Geothermal Fissures.
--------------------------------------------------------------------------------------------------------------------------
	-- TraitModifiers
	-------------------------------------
		INSERT INTO TraitModifiers
				(TraitType,												ModifierId)
		VALUES	('TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS', 		'SUK_SAGAS_OF_THE_ICELANDERS_APPEAL_FEATURE_VOLCANO'),
				('TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS', 		'SUK_SAGAS_OF_THE_ICELANDERS_APPEAL_FEATURE_GEOTHERMAL_FISSURE');

		INSERT INTO TraitModifiers
				(TraitType,												ModifierId)
		SELECT	'TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS',		'SUK_SAGAS_OF_THE_ICELANDERS_APPEAL_'|| Features.FeatureType
		FROM Features WHERE Features.NaturalWonder = 1;
	-------------------------------------
	-- Modifiers
	-------------------------------------
		INSERT INTO Modifiers
				(ModifierId,															ModifierType)
		VALUES	('SUK_SAGAS_OF_THE_ICELANDERS_APPEAL_FEATURE_VOLCANO',					'MODIFIER_PLAYER_CITIES_ADJUST_FEATURE_APPEAL_MODIFIER'),
				('SUK_SAGAS_OF_THE_ICELANDERS_APPEAL_FEATURE_GEOTHERMAL_FISSURE',		'MODIFIER_PLAYER_CITIES_ADJUST_FEATURE_APPEAL_MODIFIER');

		INSERT INTO Modifiers
			(
				ModifierId,
				ModifierType
			)
		SELECT
				'SUK_SAGAS_OF_THE_ICELANDERS_APPEAL_'|| Features.FeatureType,
				'MODIFIER_PLAYER_CITIES_ADJUST_FEATURE_APPEAL_MODIFIER'
		FROM Features WHERE Features.NaturalWonder = 1;
	-------------------------------------
	-- ModifierArguments
	-------------------------------------
		INSERT INTO ModifierArguments
				(ModifierId,															Name,							Value)
		VALUES	('SUK_SAGAS_OF_THE_ICELANDERS_APPEAL_FEATURE_VOLCANO',					'FeatureType',					'FEATURE_VOLCANO'),
				('SUK_SAGAS_OF_THE_ICELANDERS_APPEAL_FEATURE_VOLCANO',					'Amount',						1),

				('SUK_SAGAS_OF_THE_ICELANDERS_APPEAL_FEATURE_GEOTHERMAL_FISSURE',		'FeatureType',					'FEATURE_GEOTHERMAL_FISSURE'),
				('SUK_SAGAS_OF_THE_ICELANDERS_APPEAL_FEATURE_GEOTHERMAL_FISSURE',		'Amount',						1);

		---------------------------

		INSERT INTO ModifierArguments
			(
				ModifierId,
				Name,
				Value
			)
		SELECT
				'SUK_SAGAS_OF_THE_ICELANDERS_APPEAL_'|| Features.FeatureType,
				'FeatureType',
				FeatureType
		FROM Features WHERE Features.NaturalWonder = 1;

		INSERT INTO ModifierArguments
			(
				ModifierId,
				Name,
				Value
			)
		SELECT
				'SUK_SAGAS_OF_THE_ICELANDERS_APPEAL_'|| Features.FeatureType,
				'Amount',
				1
		FROM Features WHERE Features.NaturalWonder = 1;
--========================================================================================================================
-- +2 Appeal from Natural Wonders, Volcanoes, and Geothermal Fissures.
--------------------------------------------------------------------------------------------------------------------------
	-- MODIFIERS
	----------------------------------------------------------------------------------------------------------------------------
		-- TraitModifiers
		-------------------------------------
			INSERT INTO TraitModifiers
					(TraitType,												ModifierId)
			VALUES	('TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS', 		'SUK_ICELAND_SAGAS_AMENITY_VOLCANO'),
					('TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS', 		'SUK_ICELAND_SAGAS_AMENITY_GEOTHERMAL_FISSURE'),
					('TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS', 		'SUK_ICELAND_SAGAS_AMENITY_NATURAL_WONDER');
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
					'SUK_ICELAND_SAGAS_AMENITY_VOLCANO',
					'MODIFIER_PLAYER_CITIES_ADJUST_TRAIT_AMENITY',
					'SUK_ICELAND_SAGAS_CITY_HAS_VOLCANO'
				),
				(
					'SUK_ICELAND_SAGAS_AMENITY_GEOTHERMAL_FISSURE',
					'MODIFIER_PLAYER_CITIES_ADJUST_TRAIT_AMENITY',
					'SUK_ICELAND_SAGAS_CITY_HAS_GEOTHERMAL_FISSURE'
				),
				(
					'SUK_ICELAND_SAGAS_AMENITY_NATURAL_WONDER',
					'MODIFIER_PLAYER_CITIES_ADJUST_TRAIT_AMENITY',
					'SUK_ICELAND_SAGAS_CITY_HAS_NATURAL_WONDER'
				);
		-------------------------------------
		-- ModifierArguments
		-------------------------------------
			INSERT INTO ModifierArguments
					(ModifierId,													Name,						Value)
			VALUES	('SUK_ICELAND_SAGAS_AMENITY_VOLCANO',					'Amount',					1),
					('SUK_ICELAND_SAGAS_AMENITY_GEOTHERMAL_FISSURE',		'Amount',					1),
					('SUK_ICELAND_SAGAS_AMENITY_NATURAL_WONDER',			'Amount',					1);
	----------------------------------------------------------------------------------------------------------------------------
	-- REQUIREMENTS
	----------------------------------------------------------------------------------------------------------------------------
		-- RequirementSets
		-------------------------------------
			INSERT INTO RequirementSets
					(RequirementSetId,										RequirementSetType)
			VALUES	('SUK_ICELAND_SAGAS_CITY_HAS_VOLCANO',					'REQUIREMENTSET_TEST_ALL'),
					('SUK_ICELAND_SAGAS_CITY_HAS_GEOTHERMAL_FISSURE',		'REQUIREMENTSET_TEST_ALL'),
					('SUK_ICELAND_SAGAS_CITY_HAS_NATURAL_WONDER',			'REQUIREMENTSET_TEST_ANY');
		-------------------------------------
		-- RequirementSetRequirements
		-------------------------------------
			INSERT INTO RequirementSetRequirements
					(RequirementSetId,										RequirementId)
			VALUES	('SUK_ICELAND_SAGAS_CITY_HAS_VOLCANO',					'REQUIRES_SUK_ICELAND_SAGAS_CITY_HAS_VOLCANO'),
					('SUK_ICELAND_SAGAS_CITY_HAS_GEOTHERMAL_FISSURE',		'REQUIRES_SUK_ICELAND_SAGAS_CITY_HAS_GEOTHERMAL_FISSURE');

			INSERT INTO RequirementSetRequirements
					(RequirementSetId, 										RequirementId)
			SELECT	'SUK_ICELAND_SAGAS_CITY_HAS_NATURAL_WONDER',			'REQUIRES_SUK_ICELAND_SAGAS_CITY_HAS_'||FeatureType
			FROM Features WHERE Features.NaturalWonder = 1;
		-------------------------------------
		-- Requirements
		-------------------------------------
			INSERT INTO Requirements
					(RequirementId, 											RequirementType)
			VALUES	('REQUIRES_SUK_ICELAND_SAGAS_CITY_HAS_VOLCANO',				'REQUIREMENT_CITY_HAS_FEATURE'),
					('REQUIRES_SUK_ICELAND_SAGAS_CITY_HAS_GEOTHERMAL_FISSURE',	'REQUIREMENT_CITY_HAS_FEATURE');

			INSERT INTO Requirements
					(RequirementId, 											RequirementType)
			SELECT	'REQUIRES_SUK_ICELAND_SAGAS_CITY_HAS_'||FeatureType,		'REQUIREMENT_CITY_HAS_FEATURE'
			FROM Features WHERE Features.NaturalWonder = 1;
		-------------------------------------
		-- RequirementArguments
		-------------------------------------
			INSERT INTO RequirementArguments
					(RequirementId, 											Name,					Value)
			VALUES	('REQUIRES_SUK_ICELAND_SAGAS_CITY_HAS_VOLCANO',				'FeatureType',			'FEATURE_VOLCANO'),
					('REQUIRES_SUK_ICELAND_SAGAS_CITY_HAS_GEOTHERMAL_FISSURE',	'FeatureType',			'FEATURE_GEOTHERMAL_FISSURE');

			INSERT INTO RequirementArguments
					(RequirementId, 											Name,					Value)
			SELECT	'REQUIRES_SUK_ICELAND_SAGAS_CITY_HAS_'||FeatureType,		'FeatureType',			FeatureType
			FROM Features WHERE Features.NaturalWonder = 1;
--==========================================================================================================================
--==========================================================================================================================