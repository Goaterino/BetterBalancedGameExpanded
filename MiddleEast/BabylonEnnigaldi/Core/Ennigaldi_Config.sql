--==========================================================================================================================
-- CONFIG DATA
--==========================================================================================================================
-- Players
-------------------------------------
INSERT INTO Players	
		(
		CivilizationType,
		Portrait,
		PortraitBackground,

		LeaderType,
		LeaderName,
		LeaderIcon,
		LeaderAbilityName,
		LeaderAbilityDescription,
		LeaderAbilityIcon,

		CivilizationName,
		CivilizationIcon,
		CivilizationAbilityName,
		CivilizationAbilityDescription,
		CivilizationAbilityIcon,

		Domain)
SELECT	
		'CIVILIZATION_BABYLON_STK',
		'LEADER_MER_ENNIGALDI_NEUTRAL',
		'LEADER_DEFAULT_BACKGROUND',

		'LEADER_MER_ENNIGALDI',
		'LOC_LEADER_MER_ENNIGALDI_NAME',
		'ICON_LEADER_MER_ENNIGALDI',
		'LOC_TRAIT_LEADER_MER_ENNIGALDI_ABILITY_NAME',
		'LOC_TRAIT_LEADER_MER_ENNIGALDI_ABILITY_DESCRIPTION',
		'ICON_LEADER_MER_ENNIGALDI',

		CivilizationName,
		CivilizationIcon,
		CivilizationAbilityName,
		CivilizationAbilityDescription,
		CivilizationAbilityIcon,

		Domain
FROM Players WHERE CivilizationType = 'CIVILIZATION_BABYLON_STK' AND LeaderType = 'LEADER_HAMMURABI'
AND Domain NOT IN ('Players:Expansion1_Players', 'Players:StandardPlayers')
AND Domain NOT IN (SELECT RulesetDomainOverrides.Domain FROM RulesetDomainOverrides WHERE RulesetDomainOverrides.ParameterId = 'PlayerLeader' AND RulesetDomainOverrides.Ruleset IN (SELECT RuleSetType FROM RuleSets WHERE IsScenario = 1));
-------------------------------------
-- PlayerItems
-------------------------------------
INSERT INTO PlayerItems	
		(CivilizationType,			LeaderType,					Type, Icon, Name, Description, SortIndex, Domain)
SELECT	'CIVILIZATION_BABYLON_STK',		'LEADER_MER_ENNIGALDI',	Type, Icon, Name, Description, SortIndex, Domain
FROM PlayerItems WHERE CivilizationType = 'CIVILIZATION_BABYLON_STK' AND LeaderType = 'LEADER_HAMMURABI';
--==========================================================================================================================
--==========================================================================================================================
