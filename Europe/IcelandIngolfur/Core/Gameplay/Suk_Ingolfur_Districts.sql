--==========================================================================================================================
-- Districts
--==========================================================================================================================
	-- Types
	-----------------------------------------------------------------------------------
		INSERT INTO Types
				(Type,								Kind)
		VALUES	('DISTRICT_SUK_TORFBAEIR',			'KIND_DISTRICT');
	-----------------------------------------------------------------------------------
	-- Districts
	-----------------------------------------------------------------------------------
		INSERT INTO Districts
			(
				DistrictType,
				Name,
				Description,

				Cost,
				CostProgressionModel,
				CostProgressionParam1,

				TraitType,
				PrereqTech,
				PrereqCivic,

				Appeal,
				Housing,
				Aqueduct,

				MilitaryDomain,
				ZOC,

				CaptureRemovesDistrict,
				CaptureRemovesBuildings,
				CaptureRemovesCityDefenses,
				CityStrengthModifier,
				PlunderType,
				PlunderAmount,

				AdvisorType,

				RequiresPlacement,
				RequiresPopulation,
				NoAdjacentCity,
				InternalOnly
			)
		SELECT
				'DISTRICT_SUK_TORFBAEIR',
				'LOC_DISTRICT_SUK_TORFBAEIR_NAME',
				'LOC_DISTRICT_SUK_TORFBAEIR_DESCRIPTION',

				Cost,
				CostProgressionModel,
				CostProgressionParam1,

				'TRAIT_CIVILIZATION_DISTRICT_SUK_TORFBAEIR',
				PrereqTech,
				PrereqCivic,

				1,
				3,
				0,

				MilitaryDomain,
				ZOC,

				1,
				CaptureRemovesBuildings,
				CaptureRemovesCityDefenses,
				CityStrengthModifier,
				PlunderType,
				PlunderAmount,

				AdvisorType,

				RequiresPlacement,
				RequiresPopulation,
				NoAdjacentCity,
				InternalOnly
		FROM Districts WHERE DistrictType = 'DISTRICT_BATH';
	-----------------------------------------------------------------------------------
	-- DistrictReplaces
	-----------------------------------------------------------------------------------
		INSERT INTO DistrictReplaces
					(CivUniqueDistrictType,					ReplacesDistrictType)
		VALUES		('DISTRICT_SUK_TORFBAEIR',				'DISTRICT_AQUEDUCT');
	-----------------------------------------------------------------------------------
	-- District_ValidTerrains
	-----------------------------------------------------------------------------------
		INSERT INTO District_ValidTerrains
					(DistrictType,								TerrainType)
		VALUES 		('DISTRICT_SUK_TORFBAEIR',					'TERRAIN_PLAINS'),
					('DISTRICT_SUK_TORFBAEIR',					'TERRAIN_PLAINS_HILLS'),
					('DISTRICT_SUK_TORFBAEIR',					'TERRAIN_GRASS'),
					('DISTRICT_SUK_TORFBAEIR',					'TERRAIN_GRASS_HILLS'),
					('DISTRICT_SUK_TORFBAEIR',					'TERRAIN_TUNDRA'),
					('DISTRICT_SUK_TORFBAEIR',					'TERRAIN_TUNDRA_HILLS'),
					('DISTRICT_SUK_TORFBAEIR',					'TERRAIN_SNOW'),
					('DISTRICT_SUK_TORFBAEIR',					'TERRAIN_SNOW_HILLS');
	-----------------------------------------------------------------------------------
	-- AppealHousingChanges
	-----------------------------------------------------------------------------------
		INSERT INTO AppealHousingChanges
				(DistrictType,							MinimumValue,	AppealChange,	Description)
		VALUES	('DISTRICT_SUK_TORFBAEIR',				4,				2,				'LOC_DISTRICT_SUK_TORFBAEIR_APPEAL_HOUSING_BREATHTAKING'),
				('DISTRICT_SUK_TORFBAEIR',				2,				1,				'LOC_DISTRICT_SUK_TORFBAEIR_APPEAL_HOUSING_CHARMING'),
				('DISTRICT_SUK_TORFBAEIR',				-100,			0,				'LOC_DISTRICT_SUK_TORFBAEIR_APPEAL_HOUSING_BASE');
	-----------------------------------------------------------------------------------
	-- DistrictModifiers
	-----------------------------------------------------------------------------------
		INSERT INTO DistrictModifiers
					(DistrictType,							ModifierId)
		SELECT 		'DISTRICT_SUK_TORFBAEIR',			ModifierId
		FROM DistrictModifiers WHERE DistrictType = 'DISTRICT_AQUEDUCT';
	-------------------------------------
	-- MomentIllustrations
	-------------------------------------
		INSERT INTO MomentIllustrations
				(MomentIllustrationType, 						MomentDataType,					GameDataType,					Texture)
		VALUES	('MOMENT_ILLUSTRATION_UNIQUE_DISTRICT', 		'MOMENT_DATA_DISTRICT',			'DISTRICT_SUK_TORFBAEIR',		'Moment_Infrastructure_Suk_Iceland.dds');
--==========================================================================================================================
-- Food and Production
--==========================================================================================================================
	-- District_Adjacencies
	-----------------------------------------------------------------------------------
		INSERT INTO District_Adjacencies
				(DistrictType,					YieldChangeId)
		VALUES	('DISTRICT_SUK_TORFBAEIR',		'Torfbaeir_Base_Food'),
				('DISTRICT_SUK_TORFBAEIR',		'Torfbaeir_Base_Production');
	-----------------------------------------------------------------------------------
	-- Adjacency_YieldChanges
	-----------------------------------------------------------------------------------
		INSERT OR REPLACE INTO Adjacency_YieldChanges
			(
				ID,
				Description,

				YieldType,
				YieldChange,

				Self
			)
		VALUES
			(
				'Torfbaeir_Base_Food',
				'LOC_DISTRICT_SUK_TORFBAEIR_BASE_FOOD',

				'YIELD_FOOD',
				1,

				1
			),
			(
				'Torfbaeir_Base_Production',
				'LOC_DISTRICT_SUK_TORFBAEIR_BASE_PRODUCTION',

				'YIELD_PRODUCTION',
				1,

				1
			);
	-------------------------------------
	-- DistrictModifiers/TraitModifiers
	-------------------------------------
		INSERT INTO TraitModifiers
				(TraitType,												ModifierId)
		VALUES	('TRAIT_CIVILIZATION_DISTRICT_SUK_TORFBAEIR', 			'DISTRICT_SUK_TORFBAEIR_CHARMING_FOOD'),
				('TRAIT_CIVILIZATION_DISTRICT_SUK_TORFBAEIR', 			'DISTRICT_SUK_TORFBAEIR_CHARMING_PROD'),

				('TRAIT_CIVILIZATION_DISTRICT_SUK_TORFBAEIR', 			'DISTRICT_SUK_TORFBAEIR_BREATHTAKING_FOOD'),
				('TRAIT_CIVILIZATION_DISTRICT_SUK_TORFBAEIR', 			'DISTRICT_SUK_TORFBAEIR_BREATHTAKING_PROD');
	-------------------------------------
	-- Modifiers
	-------------------------------------
		INSERT INTO Modifiers
				(ModifierId,											ModifierType,															SubjectRequirementSetId)
		VALUES	('DISTRICT_SUK_TORFBAEIR_CHARMING_FOOD',				'MODIFIER_PLAYER_DISTRICTS_ADJUST_YIELD_BASED_ON_APPEAL',				NULL),
				('DISTRICT_SUK_TORFBAEIR_CHARMING_PROD',				'MODIFIER_PLAYER_DISTRICTS_ADJUST_YIELD_BASED_ON_APPEAL',				NULL),

				('DISTRICT_SUK_TORFBAEIR_BREATHTAKING_FOOD',			'MODIFIER_PLAYER_DISTRICTS_ADJUST_YIELD_BASED_ON_APPEAL',				NULL),
				('DISTRICT_SUK_TORFBAEIR_BREATHTAKING_PROD',			'MODIFIER_PLAYER_DISTRICTS_ADJUST_YIELD_BASED_ON_APPEAL',				NULL);
	-------------------------------------
	-- ModifierArguments
	-------------------------------------
		INSERT INTO ModifierArguments
				(ModifierId,										Name,							Value)
		VALUES	('DISTRICT_SUK_TORFBAEIR_CHARMING_FOOD',			'YieldType',					'YIELD_FOOD'),
				('DISTRICT_SUK_TORFBAEIR_CHARMING_FOOD',			'YieldChange',					1),
				('DISTRICT_SUK_TORFBAEIR_CHARMING_FOOD',			'Description',					'LOC_DISTRICT_SUK_TORFBAEIR_APPEAL_FOOD'),
				('DISTRICT_SUK_TORFBAEIR_CHARMING_FOOD',			'DistrictType',					'DISTRICT_SUK_TORFBAEIR'),
				('DISTRICT_SUK_TORFBAEIR_CHARMING_FOOD',			'RequiredAppeal',				2),

				('DISTRICT_SUK_TORFBAEIR_CHARMING_PROD',			'YieldType',					'YIELD_PRODUCTION'),
				('DISTRICT_SUK_TORFBAEIR_CHARMING_PROD',			'YieldChange',					1),
				('DISTRICT_SUK_TORFBAEIR_CHARMING_PROD',			'Description',					'LOC_DISTRICT_APPEAL_PRODUCTION'),
				('DISTRICT_SUK_TORFBAEIR_CHARMING_PROD',			'DistrictType',					'DISTRICT_SUK_TORFBAEIR'),
				('DISTRICT_SUK_TORFBAEIR_CHARMING_PROD',			'RequiredAppeal',				2),

				('DISTRICT_SUK_TORFBAEIR_BREATHTAKING_FOOD',		'YieldType',					'YIELD_FOOD'),
				('DISTRICT_SUK_TORFBAEIR_BREATHTAKING_FOOD',		'YieldChange',					1),
				('DISTRICT_SUK_TORFBAEIR_BREATHTAKING_FOOD',		'Description',					'LOC_DISTRICT_SUK_TORFBAEIR_APPEAL_FOOD'),
				('DISTRICT_SUK_TORFBAEIR_BREATHTAKING_FOOD',		'DistrictType',					'DISTRICT_SUK_TORFBAEIR'),
				('DISTRICT_SUK_TORFBAEIR_BREATHTAKING_FOOD',		'RequiredAppeal',				4),

				('DISTRICT_SUK_TORFBAEIR_BREATHTAKING_PROD',		'YieldType',					'YIELD_PRODUCTION'),
				('DISTRICT_SUK_TORFBAEIR_BREATHTAKING_PROD',		'YieldChange',					1),
				('DISTRICT_SUK_TORFBAEIR_BREATHTAKING_PROD',		'Description',					'LOC_DISTRICT_APPEAL_PRODUCTION'),
				('DISTRICT_SUK_TORFBAEIR_BREATHTAKING_PROD',		'DistrictType',					'DISTRICT_SUK_TORFBAEIR'),
				('DISTRICT_SUK_TORFBAEIR_BREATHTAKING_PROD',		'RequiredAppeal',				4);
--==========================================================================================================================
--==========================================================================================================================