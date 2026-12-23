--==========================================================================================================================
-- LEADERS
--==========================================================================================================================
-- Types
----------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Types	
		(Type,									Kind)
VALUES	('LEADER_MER_ENNIGALDI',				'KIND_LEADER'),
		('TRAIT_LEADER_MER_ENNIGALDI_ABILITY',	'KIND_TRAIT'		);	
----------------------------------------------------------------------------------------------------------------------------
-- Leaders
----------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Leaders	
		(LeaderType,				Name,								InheritFrom,		SceneLayers)
VALUES	('LEADER_MER_ENNIGALDI',		'LOC_LEADER_MER_ENNIGALDI_NAME',	'LEADER_DEFAULT',	4);
----------------------------------------------------------------------------------------------------------------------------
-- LeaderQuotes
----------------------------------------------------------------------------------------------------------------------------	
INSERT INTO LeaderQuotes	
		(LeaderType,				Quote)
VALUES	('LEADER_MER_ENNIGALDI',		'LOC_PEDIA_LEADERS_PAGE_LEADER_MER_ENNIGALDI_QUOTE');
----------------------------------------------------------------------------------------------------------------------------
-- HistoricalAgendas
----------------------------------------------------------------------------------------------------------------------------	
INSERT INTO HistoricalAgendas	
		(LeaderType,				AgendaType)
VALUES	('LEADER_MER_ENNIGALDI',		'AGENDA_MER_ENTU');
----------------------------------------------------------------------------------------------------------------------------
-- LeaderTraits
----------------------------------------------------------------------------------------------------------------------------	
INSERT INTO LeaderTraits	
		(LeaderType,				TraitType)
VALUES	('LEADER_MER_ENNIGALDI',		'TRAIT_LEADER_MER_ENNIGALDI_ABILITY');
----------------------------------------------------------------------------------------------------------------------------
-- FavoredReligions
----------------------------------------------------------------------------------------------------------------------------	

--==========================================================================================================================
-- LEADERS: AI
--==========================================================================================================================
-- AiListTypes
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO AiListTypes	
		(ListType)
VALUES	('ENNIGALDI_Buildings'),
		('ENNIGALDI_Civics'),
		('ENNIGALDI_Units'),
		('ENNIGALDI_Tech');
--------------------------------------------------------------------------------------------------------------------------
-- AiLists
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO AiLists	
		(ListType,						LeaderType,									System)
VALUES	('ENNIGALDI_Buildings',		'TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'Buildings'),
		('ENNIGALDI_Units',		'TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'Units'),
		('ENNIGALDI_Civics',		'TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'Civics'),
		('ENNIGALDI_Tech',		'TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'Technologies');			
--------------------------------------------------------------------------------------------------------------------------		
-- AiFavoredItems
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO AiFavoredItems	
		(ListType,						Favored,	Value,							Item)
VALUES	('ENNIGALDI_Buildings',		1,			1,								'BUILDING_AMPHITHEATER'), 
		('ENNIGALDI_Buildings',		1,			10,								'BUILDING_MUSEUM_ART'), 
		('ENNIGALDI_Units',			1,			10,								'UNIT_ARCHAEOLOGIST'), 
		('ENNIGALDI_Civics',		1,			1,								'CIVIC_RECORDED_HISTORY'), 
		('ENNIGALDI_Civics',		1,			10,								'CIVIC_NATURAL_HISTORY'), 
		('ENNIGALDI_Civics',		1,			1,								'CIVIC_CULTURAL_HERITAGE'), 
		('ENNIGALDI_Civics',		1,			1,								'CIVIC_DRAMA_POETRY'), 
		('ENNIGALDI_Tech',		1,			1,								'TECH_ASTROLOGY'),
		('ENNIGALDI_Tech',		1,			1,								'TECH_WRITING'),
		('ENNIGALDI_Tech',		1,			1,								'TECH_ASTRONOMY'),
		('ENNIGALDI_Tech',		1,			1,								'TECH_COMPUTERS');
--==========================================================================================================================
-- LEADERS: AGENDAS
--==========================================================================================================================
-- Types
----------------------------------------------------------------------------------------------------------------------------	
INSERT INTO Types	
		(Type,													Kind)
VALUES	('TRAIT_AGENDA_MER_ENTU',					'KIND_TRAIT');			
----------------------------------------------------------------------------------------------------------------------------					
-- Agendas			
----------------------------------------------------------------------------------------------------------------------------						
INSERT INTO Agendas					
		(AgendaType,											Name,												Description)
VALUES	('AGENDA_MER_ENTU',							'LOC_AGENDA_MER_ENTU_NAME',				'LOC_AGENDA_MER_ENTU_DESCRIPTION');	
----------------------------------------------------------------------------------------------------------------------------					
-- Traits			
----------------------------------------------------------------------------------------------------------------------------						
INSERT INTO Traits				
		(TraitType,												Name,												Description)
VALUES	('TRAIT_AGENDA_MER_ENTU',					'LOC_PLACEHOLDER',									'LOC_PLACEHOLDER');
----------------------------------------------------------------------------------------------------------------------------					
-- AgendaTraits			
----------------------------------------------------------------------------------------------------------------------------						
INSERT INTO AgendaTraits				
		(AgendaType,											TraitType)
VALUES	('AGENDA_MER_ENTU',							'TRAIT_AGENDA_MER_ENTU');	
----------------------------------------------------------------------------------------------------------------------------		
-- TraitModifiers		
----------------------------------------------------------------------------------------------------------------------------			
INSERT INTO TraitModifiers			
		(TraitType,												ModifierId)
VALUES	('TRAIT_AGENDA_MER_ENTU',					'MER_ENTU_MODIFIER_WONDERS_WORKS_TOURISM'),
		('TRAIT_AGENDA_MER_ENTU',					'MER_ENTU_MODIFIER_LOW_WONDERS_WORKS_TOURISM');	
--------------------------------------------------------------------------------------------------------------------------
-- Modifiers
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO Modifiers		
		(ModifierId,											ModifierType,										SubjectRequirementSetId)
VALUES	('MER_ENTU_MODIFIER_WONDERS_WORKS_TOURISM',				'MODIFIER_PLAYER_DIPLOMACY_SIMPLE_MODIFIER',		'MER_MER_ENTU_MODIFIER_WONDERS_WORKS_TOURISM_REQSET'),
		('MER_ENTU_MODIFIER_LOW_WONDERS_WORKS_TOURISM',		'MODIFIER_PLAYER_DIPLOMACY_SIMPLE_MODIFIER',			'MER_MER_ENTU_MODIFIER_LOW_WONDERS_WORKS_TOURISM_REQSET');
--------------------------------------------------------------------------------------------------------------------------
-- ModifierArguments
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO ModifierArguments
		(ModifierId,											Name,												Value)
VALUES	('MER_ENTU_MODIFIER_WONDERS_WORKS_TOURISM',			'InitialValue',										10),
		('MER_ENTU_MODIFIER_WONDERS_WORKS_TOURISM',			'StatementKey',										'LOC_DIPLO_KUDOS_LEADER_MER_ENNIGALDI_REASON_MER_ENNIGALDI_ABILITY'),
		('MER_ENTU_MODIFIER_WONDERS_WORKS_TOURISM',			'SimpleModifierDescription',						'LOC_DIPLO_MODIFIER_AGENDA_MER_ENTU_MER_ENNIGALDI_ABILITY'),
		('MER_ENTU_MODIFIER_LOW_WONDERS_WORKS_TOURISM',		'InitialValue',										-10),
		('MER_ENTU_MODIFIER_LOW_WONDERS_WORKS_TOURISM',		'StatementKey',										'LOC_DIPLO_WARNING_LEADER_MER_ENNIGALDI_REASON_LOW_WONDERS_WORKS_TOURISM'),
		('MER_ENTU_MODIFIER_LOW_WONDERS_WORKS_TOURISM',		'SimpleModifierDescription',						'LOC_DIPLO_MODIFIER_AGENDA_MER_ENTU_LOW_WONDERS_WORKS_TOURISM');
--------------------------------------------------------------------------------------------------------------------------		
-- ModifierStrings		
--------------------------------------------------------------------------------------------------------------------------			
INSERT INTO ModifierStrings			
		(ModifierId,											Context,											Text)
VALUES	('MER_ENTU_MODIFIER_WONDERS_WORKS_TOURISM',			'Sample',											'LOC_TOOLTIP_SAMPLE_DIPLOMACY_ALL'),
		('MER_ENTU_MODIFIER_LOW_WONDERS_WORKS_TOURISM',		'Sample',											'LOC_TOOLTIP_SAMPLE_DIPLOMACY_ALL');

-----------------------------------------------
-- RequirementSets
-----------------------------------------------

INSERT INTO RequirementSets
		(RequirementSetId,											RequirementSetType				)
VALUES	('MER_MER_ENTU_MODIFIER_WONDERS_WORKS_TOURISM_REQSET',		'REQUIREMENTSET_TEST_ALL'		),
		('MER_MER_ENTU_MODIFIER_LOW_WONDERS_WORKS_TOURISM_REQSET',	'REQUIREMENTSET_TEST_ALL'		);

--------------------------------------------------------------------------------------------------------------------------
-- RequirementSetRequirements
--------------------------------------------------------------------------------------------------------------------------
INSERT INTO RequirementSetRequirements
		(RequirementSetId,											RequirementId)
VALUES	('MER_MER_ENTU_MODIFIER_WONDERS_WORKS_TOURISM_REQSET',		'REQUIRES_HAS_HIGH_TOURISM'),
		('MER_MER_ENTU_MODIFIER_WONDERS_WORKS_TOURISM_REQSET',		'REQUIRES_HAS_HIGH_CULTURE'),
		('MER_MER_ENTU_MODIFIER_WONDERS_WORKS_TOURISM_REQSET',		'REQUIRES_LEADS_WONDERS'),
		('MER_MER_ENTU_MODIFIER_WONDERS_WORKS_TOURISM_REQSET',		'REQUIRES_MET_30_TURNS_AGO'),
		('MER_MER_ENTU_MODIFIER_WONDERS_WORKS_TOURISM_REQSET',		'REQUIRES_MAJOR_CIV_OPPONENT'),

		('MER_MER_ENTU_MODIFIER_LOW_WONDERS_WORKS_TOURISM_REQSET',		'REQUIRES_LAGS_WONDERS'),
		('MER_MER_ENTU_MODIFIER_LOW_WONDERS_WORKS_TOURISM_REQSET',		'REQUIRES_HAS_LOW_CULTURE'),
		('MER_MER_ENTU_MODIFIER_LOW_WONDERS_WORKS_TOURISM_REQSET',		'REQUIRES_HAS_LOW_TOURISM'),
		('MER_MER_ENTU_MODIFIER_LOW_WONDERS_WORKS_TOURISM_REQSET',		'REQUIRES_MET_30_TURNS_AGO'),
		('MER_MER_ENTU_MODIFIER_LOW_WONDERS_WORKS_TOURISM_REQSET',		'REQUIRES_MAJOR_CIV_OPPONENT');			
--==========================================================================================================================
-- LEADERS: LOADING INFO
--==========================================================================================================================
-- LoadingInfo
--------------------------------------------------------------------------------------------------------------------------	
INSERT INTO LoadingInfo	
		(LeaderType,					BackgroundImage, 					ForegroundImage,					PlayDawnOfManAudio)
VALUES	('LEADER_MER_ENNIGALDI',		'LEADER_DEFAULT_BACKGROUND',	'LEADER_MER_ENNIGALDI_NEUTRAL',		0);	
--==========================================================================================================================
-- TRAITS
--==========================================================================================================================
--------------------------------------------------------------------------------------------------------------------------			
-- Traits			
--------------------------------------------------------------------------------------------------------------------------				
INSERT INTO Traits				
		(TraitType,										Name,													Description)
VALUES	('TRAIT_LEADER_MER_ENNIGALDI_ABILITY',			'LOC_TRAIT_LEADER_MER_ENNIGALDI_ABILITY_NAME',			'LOC_TRAIT_LEADER_MER_ENNIGALDI_ABILITY_DESCRIPTION');

-----------------------------------------------
-- TraitModifiers
-----------------------------------------------

INSERT INTO	TraitModifiers	
		(TraitType,									ModifierId									)
VALUES	('TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'MODIFIER_MER_ENNIGALDI_ANTIQUITY_SITES'	),
		('TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'MODIFIER_MER_ENNIGALDI_REVEAL_ANTIQUITY_SITES'	),
		('TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'MODIFIER_MER_ENNIGALDI_PALACE_ARTIFACTS'	),
		('TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'MODIFIER_MER_ENNIGALDI_ANTIQUITY_INFLUENCE'	),
		('TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'MODIFIER_MER_ENNIGALDI_ANTIQUITY_TOURISM'	);

INSERT INTO	TraitModifiers	
		(TraitType,									ModifierId									)
VALUES	('TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'MODIFIER_MER_ENNIGALDI_CLASSICAL_ANCIENT_BOOST'	),
		('TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'MODIFIER_MER_ENNIGALDI_MEDIEVAL_CLASSICAL_BOOST'	),
		('TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'MODIFIER_MER_ENNIGALDI_RENAISSANCE_MEDIEVAL_BOOST'	),
		('TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'MODIFIER_MER_ENNIGALDI_INDUSTRIAL_RENAISSANCE_BOOST'),
		('TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'MODIFIER_MER_ENNIGALDI_MODERN_INDUSTRIAL_BOOST'	),
		('TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'MODIFIER_MER_ENNIGALDI_ATOMIC_MODERN_BOOST_BOOST'	),
		('TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'MODIFIER_MER_ENNIGALDI_INFORMATION_ATOMIC_BOOST'	),
		('TRAIT_LEADER_MER_ENNIGALDI_ABILITY',		'MODIFIER_MER_ENNIGALDI_FUTURE_INFORMATION_BOOST'	);

-----------------------------------------------
-- BBG Expanded: "has any technology of era X" requirement sets
-- The original mod used the PLAYER_HAS_*_TECH sets of the Great Builders DLC (Sejong),
-- which broke the database for players who do not own it.
-----------------------------------------------

INSERT INTO RequirementSets
		(RequirementSetId, RequirementSetType)
SELECT	'REQSET_ENNIGALDI_HAS_' || REPLACE(EraType, 'ERA_', '') || '_TECH', 'REQUIREMENTSET_TEST_ANY'
FROM Eras WHERE EraType IN ('ERA_CLASSICAL', 'ERA_MEDIEVAL', 'ERA_RENAISSANCE', 'ERA_INDUSTRIAL', 'ERA_MODERN', 'ERA_ATOMIC', 'ERA_INFORMATION', 'ERA_FUTURE');

INSERT INTO Requirements
		(RequirementId, RequirementType)
SELECT	'REQ_ENNIGALDI_HAS_' || TechnologyType, 'REQUIREMENT_PLAYER_HAS_TECHNOLOGY'
FROM Technologies WHERE EraType IN ('ERA_CLASSICAL', 'ERA_MEDIEVAL', 'ERA_RENAISSANCE', 'ERA_INDUSTRIAL', 'ERA_MODERN', 'ERA_ATOMIC', 'ERA_INFORMATION', 'ERA_FUTURE');

INSERT INTO RequirementArguments
		(RequirementId, Name, Value)
SELECT	'REQ_ENNIGALDI_HAS_' || TechnologyType, 'TechnologyType', TechnologyType
FROM Technologies WHERE EraType IN ('ERA_CLASSICAL', 'ERA_MEDIEVAL', 'ERA_RENAISSANCE', 'ERA_INDUSTRIAL', 'ERA_MODERN', 'ERA_ATOMIC', 'ERA_INFORMATION', 'ERA_FUTURE');

INSERT INTO RequirementSetRequirements
		(RequirementSetId, RequirementId)
SELECT	'REQSET_ENNIGALDI_HAS_' || REPLACE(EraType, 'ERA_', '') || '_TECH', 'REQ_ENNIGALDI_HAS_' || TechnologyType
FROM Technologies WHERE EraType IN ('ERA_CLASSICAL', 'ERA_MEDIEVAL', 'ERA_RENAISSANCE', 'ERA_INDUSTRIAL', 'ERA_MODERN', 'ERA_ATOMIC', 'ERA_INFORMATION', 'ERA_FUTURE');

-----------------------------------------------
-- Modifiers
-----------------------------------------------

INSERT INTO	Modifiers
		(ModifierId,										ModifierType,												SubjectRequirementSetId						)
VALUES	('MODIFIER_MER_ENNIGALDI_ANTIQUITY_SITES',			'MODIFIER_GAME_TRIGGER_MECHANIC',							'REQSET_ENNIGALDI_RECORDED_HISTORY'			),
		('MODIFIER_MER_ENNIGALDI_REVEAL_ANTIQUITY_SITES',	'MODIFIER_PLAYER_GRANT_FREE_RESOURCE_VISIBILITY',			'REQSET_ENNIGALDI_RECORDED_HISTORY'			),
		('MODIFIER_MER_ENNIGALDI_PALACE_ARTIFACTS',			'MODIFIER_PLAYER_CITIES_ADJUST_EXTRA_GREAT_WORK_SLOTS',		null			),
		('MODIFIER_MER_ENNIGALDI_ANTIQUITY_INFLUENCE',		'MODIFIER_PLAYER_ADJUST_PLOT_YIELD',						'REQSET_ENNIGALDI_PLOT_ANTIQUITY'			),
		('MODIFIER_MER_ENNIGALDI_ANTIQUITY_TOURISM',		'MODIFIER_PLAYER_CITIES_ADJUST_TOURISM',					null			);

INSERT INTO	Modifiers
		(ModifierId,										ModifierType,												SubjectRequirementSetId						)
VALUES	('MODIFIER_MER_ENNIGALDI_CLASSICAL_ANCIENT_BOOST',	'MODIFIER_PLAYER_GRANT_RANDOM_TECHNOLOGY_BOOST_BY_ERA',		'REQSET_ENNIGALDI_HAS_CLASSICAL_TECH'			),
		('MODIFIER_MER_ENNIGALDI_MEDIEVAL_CLASSICAL_BOOST',	'MODIFIER_PLAYER_GRANT_RANDOM_TECHNOLOGY_BOOST_BY_ERA',		'REQSET_ENNIGALDI_HAS_MEDIEVAL_TECH'			),
		('MODIFIER_MER_ENNIGALDI_RENAISSANCE_MEDIEVAL_BOOST',	'MODIFIER_PLAYER_GRANT_RANDOM_TECHNOLOGY_BOOST_BY_ERA',		'REQSET_ENNIGALDI_HAS_RENAISSANCE_TECH'			),
		('MODIFIER_MER_ENNIGALDI_INDUSTRIAL_RENAISSANCE_BOOST',	'MODIFIER_PLAYER_GRANT_RANDOM_TECHNOLOGY_BOOST_BY_ERA',		'REQSET_ENNIGALDI_HAS_INDUSTRIAL_TECH'			),
		('MODIFIER_MER_ENNIGALDI_MODERN_INDUSTRIAL_BOOST',	'MODIFIER_PLAYER_GRANT_RANDOM_TECHNOLOGY_BOOST_BY_ERA',		'REQSET_ENNIGALDI_HAS_MODERN_TECH'			),
		('MODIFIER_MER_ENNIGALDI_ATOMIC_MODERN_BOOST_BOOST',	'MODIFIER_PLAYER_GRANT_RANDOM_TECHNOLOGY_BOOST_BY_ERA',		'REQSET_ENNIGALDI_HAS_ATOMIC_TECH'			),
		('MODIFIER_MER_ENNIGALDI_INFORMATION_ATOMIC_BOOST',	'MODIFIER_PLAYER_GRANT_RANDOM_TECHNOLOGY_BOOST_BY_ERA',		'REQSET_ENNIGALDI_HAS_INFORMATION_TECH'			),
		('MODIFIER_MER_ENNIGALDI_FUTURE_INFORMATION_BOOST',	'MODIFIER_PLAYER_GRANT_RANDOM_TECHNOLOGY_BOOST_BY_ERA',		'REQSET_ENNIGALDI_HAS_FUTURE_TECH'			);
-----------------------------------------------
-- ModifierArguments
-----------------------------------------------

INSERT INTO ModifierArguments
		(ModifierId,										Name,					Value	)
VALUES	('MODIFIER_MER_ENNIGALDI_ANTIQUITY_SITES',			'MechanicName',			'GenerateLandAntiquities'		),
		('MODIFIER_MER_ENNIGALDI_REVEAL_ANTIQUITY_SITES',	'ResourceType',			'RESOURCE_ANTIQUITY_SITE'		),
		('MODIFIER_MER_ENNIGALDI_ANTIQUITY_INFLUENCE',		'YieldType',			'YIELD_CULTURE'		),
		('MODIFIER_MER_ENNIGALDI_ANTIQUITY_INFLUENCE',		'Amount',				3		),

		('MODIFIER_MER_ENNIGALDI_PALACE_ARTIFACTS',			'BuildingType',			'BUILDING_PALACE'		),
		('MODIFIER_MER_ENNIGALDI_PALACE_ARTIFACTS',		'GreatWorkSlotType',	'GREATWORKSLOT_PALACE'		),
		('MODIFIER_MER_ENNIGALDI_PALACE_ARTIFACTS',		'Amount',				2		),

		('MODIFIER_MER_ENNIGALDI_ANTIQUITY_TOURISM',				'GreatWorkObjectType',	'GREATWORKOBJECT_ARTIFACT'		),
		('MODIFIER_MER_ENNIGALDI_ANTIQUITY_TOURISM',				'Amount',				200		);

INSERT INTO ModifierArguments
		(ModifierId,										Name,					Value	)
VALUES	('MODIFIER_MER_ENNIGALDI_CLASSICAL_ANCIENT_BOOST',	'StartEraType',			'ERA_ANCIENT'		),
		('MODIFIER_MER_ENNIGALDI_CLASSICAL_ANCIENT_BOOST',	'EndEraType',			'ERA_ANCIENT'		),
		('MODIFIER_MER_ENNIGALDI_CLASSICAL_ANCIENT_BOOST',	'Amount',				1		),

		('MODIFIER_MER_ENNIGALDI_MEDIEVAL_CLASSICAL_BOOST',	'StartEraType',			'ERA_CLASSICAL'		),
		('MODIFIER_MER_ENNIGALDI_MEDIEVAL_CLASSICAL_BOOST',	'EndEraType',			'ERA_CLASSICAL'		),
		('MODIFIER_MER_ENNIGALDI_MEDIEVAL_CLASSICAL_BOOST',	'Amount',				1		),

		('MODIFIER_MER_ENNIGALDI_RENAISSANCE_MEDIEVAL_BOOST',	'StartEraType',			'ERA_MEDIEVAL'		),
		('MODIFIER_MER_ENNIGALDI_RENAISSANCE_MEDIEVAL_BOOST',	'EndEraType',			'ERA_MEDIEVAL'		),
		('MODIFIER_MER_ENNIGALDI_RENAISSANCE_MEDIEVAL_BOOST',	'Amount',				1		),

		('MODIFIER_MER_ENNIGALDI_INDUSTRIAL_RENAISSANCE_BOOST',	'StartEraType',			'ERA_RENAISSANCE'		),
		('MODIFIER_MER_ENNIGALDI_INDUSTRIAL_RENAISSANCE_BOOST',	'EndEraType',			'ERA_RENAISSANCE'		),
		('MODIFIER_MER_ENNIGALDI_INDUSTRIAL_RENAISSANCE_BOOST',	'Amount',				1		),

		('MODIFIER_MER_ENNIGALDI_MODERN_INDUSTRIAL_BOOST',	'StartEraType',			'ERA_INDUSTRIAL'		),
		('MODIFIER_MER_ENNIGALDI_MODERN_INDUSTRIAL_BOOST',	'EndEraType',			'ERA_INDUSTRIAL'		),
		('MODIFIER_MER_ENNIGALDI_MODERN_INDUSTRIAL_BOOST',	'Amount',				1		),

		('MODIFIER_MER_ENNIGALDI_ATOMIC_MODERN_BOOST_BOOST',	'StartEraType',			'ERA_MODERN'		),
		('MODIFIER_MER_ENNIGALDI_ATOMIC_MODERN_BOOST_BOOST',	'EndEraType',			'ERA_MODERN'		),
		('MODIFIER_MER_ENNIGALDI_ATOMIC_MODERN_BOOST_BOOST',	'Amount',				1		),

		('MODIFIER_MER_ENNIGALDI_INFORMATION_ATOMIC_BOOST',	'StartEraType',			'ERA_ATOMIC'		),
		('MODIFIER_MER_ENNIGALDI_INFORMATION_ATOMIC_BOOST',	'EndEraType',			'ERA_ATOMIC'		),
		('MODIFIER_MER_ENNIGALDI_INFORMATION_ATOMIC_BOOST',	'Amount',				1		),

		('MODIFIER_MER_ENNIGALDI_FUTURE_INFORMATION_BOOST',	'StartEraType',			'ERA_INFORMATION'		),
		('MODIFIER_MER_ENNIGALDI_FUTURE_INFORMATION_BOOST',	'EndEraType',			'ERA_INFORMATION'		),
		('MODIFIER_MER_ENNIGALDI_FUTURE_INFORMATION_BOOST',	'Amount',				1		);


-----------------------------------------------
-- RequirementSetRequirements
-----------------------------------------------

INSERT INTO RequirementSetRequirements
		(RequirementSetId,										RequirementId				)
VALUES	('REQSET_ENNIGALDI_RECORDED_HISTORY',					'REQ_ENNIGALDI_RECORDED_HISTORY'	),
		('REQSET_ENNIGALDI_PLOT_ANTIQUITY',						'REQ_ENNIGALDI_PLOT_ANTIQUITY'	);
-----------------------------------------------
-- RequirementSets
-----------------------------------------------

INSERT INTO RequirementSets
		(RequirementSetId,										RequirementSetType			)
VALUES	('REQSET_ENNIGALDI_RECORDED_HISTORY',					'REQUIREMENTSET_TEST_ALL'	),
		('REQSET_ENNIGALDI_PLOT_ANTIQUITY',						'REQUIREMENTSET_TEST_ALL'	);

-----------------------------------------------
-- Requirements
-----------------------------------------------

INSERT INTO Requirements
		(RequirementId,										RequirementType,									Inverse)
VALUES	('REQ_ENNIGALDI_RECORDED_HISTORY',					'REQUIREMENT_PLAYER_HAS_CIVIC',						0	),
		('REQ_ENNIGALDI_PLOT_ANTIQUITY',					'REQUIREMENT_PLOT_RESOURCE_TYPE_MATCHES',			0	);
-----------------------------------------------
-- RequirementArguments
-----------------------------------------------
		
INSERT INTO RequirementArguments
		(RequirementId,									Name,					Value							)
VALUES	('REQ_ENNIGALDI_RECORDED_HISTORY',				'CivicType',			'CIVIC_RECORDED_HISTORY'	),
		('REQ_ENNIGALDI_PLOT_ANTIQUITY',				'ResourceType',			'RESOURCE_ANTIQUITY_SITE'	);
--==========================================================================================================================
-- CIVILIZATIONS
--==========================================================================================================================
-- CivilizationLeaders
----------------------------------------------------------------------------------------------------------------------------	
INSERT INTO CivilizationLeaders	
		(CivilizationType,			LeaderType,					CapitalName)
VALUES	('CIVILIZATION_BABYLON_STK',		'LEADER_MER_ENNIGALDI',	'LOC_CITY_NAME_UR');

