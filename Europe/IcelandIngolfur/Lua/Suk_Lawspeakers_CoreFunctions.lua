--==========================================================================================================================
-- Author: Sukritact
--==========================================================================================================================
-- Defines
--===========================================================================
	g_Suk_LawspeakerPlayersMap = nil;
	g_Suk_LawspeakerPlayersNum = nil;

	g_Suk_LawspeakerAbility	= "TRAIT_CIVILIZATION_UNIT_SUK_LAWSPEAKER"
	g_Suk_LawspeakersLoc	= "Suk_LawspeakersLocation"
	g_Suk_LawspeakersList	= "Suk_LawspeakerList"
	g_Suk_GovTierKey		= "Suk_LawspeakerTier"

	g_Suk_LawspeakerPersonClass		= GameInfo.GreatPersonClasses["GREAT_PERSON_CLASS_SUK_LAWSPEAKER"].Index
	g_Suk_LawspeakerPersonClassHash	= GameInfo.GreatPersonClasses["GREAT_PERSON_CLASS_SUK_LAWSPEAKER"].Hash

	g_WriterPersonClass			= GameInfo.GreatPersonClasses["GREAT_PERSON_CLASS_WRITER"].Index
	g_WriterPersonClassHash		= GameInfo.GreatPersonClasses["GREAT_PERSON_CLASS_WRITER"].Hash
	g_GreatWriterRewardTurns	= 5

	g_GameSpeedMod = (GameInfo.GameSpeeds[GameConfiguration.GetGameSpeedType()].CostMultiplier)/100

	g_GovernmentTiers = {NoTier = 0}
	for tTier in GameInfo.GovernmentTiers() do
		g_GovernmentTiers[tTier.TierType] = tTier.Sorting
	end

	g_GenericLawspeakerModifiers	= {
		SUK_GREATPERSON_LAWSPEAKER_AMPHITHEATER_DUMMY= {
			{"SUK_LAWSPEAKER_GRANT_FREE_BUILDING_AMPHITHEATER", "SUK_LAWSPEAKER_GRANT_SLOTS_BUILDING_AMPHITHEATER"},
			{"SUK_LAWSPEAKER_WRITING_YIELD_BONUS_BUILDING_AMPHITHEATER"},
			GameInfo.Buildings.BUILDING_AMPHITHEATER.Index,
		},
		SUK_GREATPERSON_LAWSPEAKER_LIBRARY_DUMMY= {
			{"SUK_LAWSPEAKER_GRANT_FREE_BUILDING_LIBRARY", "SUK_LAWSPEAKER_GRANT_SLOTS_BUILDING_LIBRARY"},
			{"SUK_LAWSPEAKER_WRITING_YIELD_BONUS_BUILDING_LIBRARY"},
			GameInfo.Buildings.BUILDING_LIBRARY.Index,
		},
		SUK_GREATPERSON_LAWSPEAKER_MARKET_DUMMY= {
			{"SUK_LAWSPEAKER_GRANT_FREE_BUILDING_MARKET", "SUK_LAWSPEAKER_GRANT_SLOTS_BUILDING_MARKET"},
			{"SUK_LAWSPEAKER_WRITING_YIELD_BONUS_BUILDING_MARKET"},
			GameInfo.Buildings.BUILDING_MARKET.Index,
		},
		SUK_GREATPERSON_LAWSPEAKER_SHRINE_DUMMY= {
			{"SUK_LAWSPEAKER_GRANT_FREE_BUILDING_SHRINE", "SUK_LAWSPEAKER_GRANT_SLOTS_BUILDING_SHRINE"},
			{"SUK_LAWSPEAKER_WRITING_YIELD_BONUS_BUILDING_SHRINE"},
			GameInfo.Buildings.BUILDING_SHRINE.Index,
		},
	}
	g_GenericLawspeakers			= {}
	for tRow in GameInfo.GreatPersonIndividualActionModifiers() do
		local sAbility		= tRow.ModifierId
		local sIndividual	= tRow.GreatPersonIndividualType

		if g_GenericLawspeakerModifiers[sAbility] then
			local iIndividual	= GameInfo.GreatPersonIndividuals[sIndividual].Index
			g_GenericLawspeakers[iIndividual] = sAbility
			--print(sIndividual, sAbility)
		end
	end

	g_RecruitMessage	= "LOC_ABILITY_SUK_LAWSPEAKER_RECRUIT_WRITER_MESSAGE"
	g_RecruitSubMessage	= "LOC_ABILITY_SUK_LAWSPEAKER_RECRUIT_WRITER_SUBMESSAGE"
--===========================================================================
-- Utility Functions
--===========================================================================
	-- GetPlayersWithTrait
	-----------------------------------------
		function GetPlayersWithTrait(sTrait)
			local tValid = {}
			iLength = 0

			for _, iPlayer in pairs(PlayerManager.GetWasEverAliveIDs()) do
				local leaderType = PlayerConfigurations[iPlayer]:GetLeaderTypeName()
				for trait in GameInfo.LeaderTraits() do
					if trait.LeaderType == leaderType and trait.TraitType == sTrait then
						tValid[iPlayer] = Players[iPlayer]
						iLength = iLength + 1
					end
				end
				if not tValid[iPlayer] then
					local civType = PlayerConfigurations[iPlayer]:GetCivilizationTypeName()
					for trait in GameInfo.CivilizationTraits() do
						if trait.CivilizationType == civType and trait.TraitType == sTrait then
							tValid[iPlayer] = Players[iPlayer]
							iLength = iLength + 1
						end
					end
				end
			end
			return tValid, iLength
		end
--===========================================================================
-- GrantLawspeaker
--===========================================================================
function InitLawspeakers()
	local tLawspeakers = {}
	for tRow in GameInfo.GreatPersonIndividuals() do
		if tRow.GreatPersonClassType == "GREAT_PERSON_CLASS_SUK_LAWSPEAKER" then
			table.insert(tLawspeakers, tRow.Index)
		end
	end

	for iPlayer, pPlayer in pairs(g_Suk_LawspeakerPlayersMap) do
		local tList = pPlayer:GetProperty(g_Suk_LawspeakersList)
		if (not tList) or (#tList < 1) then
			pPlayer:SetProperty(g_Suk_LawspeakersList, tLawspeakers)
		end
	end
end

function GrantLawspeaker(iPlayer)
	local pPlayer	= Players[iPlayer]
	local tList		= pPlayer:GetProperty(g_Suk_LawspeakersList)
	if #tList < 1 then
		-- Reset the list if the player has run out of Lawspeakers somehow
		InitLawspeakers()
		tList		= pPlayer:GetProperty(g_Suk_LawspeakersList)
	end

	iRandom = Game.GetRandNum(#tList, "Random Lawspeaker for Player " .. iPlayer) + 1

	local iEra		= Game.GetEras():GetCurrentEra()

	Game.GetGreatPeople():GrantPerson(tList[iRandom], g_Suk_LawspeakerPersonClass, iEra, 0, iPlayer, false);

	table.remove(tList, iRandom)
	pPlayer:SetProperty(g_Suk_LawspeakersList, tList)
end
--===========================================================================
-- OnGreatPersonActivated
--===========================================================================
	function OnGreatPersonActivated(iPlayer, iUnit, iIndividual, iGreatPersonClass)

		if iGreatPersonClass ~= g_Suk_LawspeakerPersonClass then return end

		-- Generic Great Person
		if g_GenericLawspeakers[iIndividual] then

			local pPlayer = Players[iPlayer]
			local pUnit = pPlayer:GetUnits():FindID(iUnit);
			if not pUnit then return end

			local iPlotIndex = Map.GetPlotIndex(pUnit:GetX(), pUnit:GetY())
			if iPlotIndex < 0 then return end
			local pPlot = Map.GetPlotByIndex(iPlotIndex)

			local iDistrict = pPlot:GetDistrictID()
			if iDistrict < 0 then return end
			local pDistrict = pPlayer:GetDistricts():FindID(iDistrict)
			local pCity = pDistrict:GetCity()

			if pCity then
				local sDummyModifier	= g_GenericLawspeakers[iIndividual]
				local iBuildingType		= g_GenericLawspeakerModifiers[sDummyModifier][3]
				local tGreatWorks		= pCity:GetProperty("Suk_LawspeakerGreatWorks")
				local iIndex			= 1

				if tGreatWorks and tGreatWorks[iBuildingType] and tGreatWorks[iBuildingType] > 0 then
					iIndex = 2
				end

				for _, sModifier in pairs(g_GenericLawspeakerModifiers[sDummyModifier][iIndex]) do
					pCity:AttachModifierByID(sModifier)
				end
			end
		end
	end
--===========================================================================
-- OnSukIceland_GreatWorksUpdated
--===========================================================================
	function OnSukIceland_GreatWorksUpdated(iPlayer, tData)
		local pCity = CityManager.GetCity(iPlayer, tData.CityID)
		pCity:SetProperty("Suk_LawspeakerGreatWorks", tData.NumGreatWorks)
	end
--===========================================================================
-- OnGovernmentChanged
--===========================================================================
	function OnGovernmentChanged(iPlayer, iGovernmentType)
		local sTierType			= GameInfo.Governments[iGovernmentType].Tier or "NoTier"
		local iTier				= g_GovernmentTiers[sTierType]
		local bNewGlobalTier	= false

		-- Check and update the global government tier
		if Game:GetProperty(g_Suk_GovTierKey) < iTier then
			Game:SetProperty(g_Suk_GovTierKey, iTier)
			bNewGlobalTier = true
		end

		-- If the player is Icelandic, then check if they should get a Lawspeaker!
		if g_Suk_LawspeakerPlayersMap[iPlayer] then
			local pPlayer			= Players[iPlayer]
			local bNewPlayerTier	= false

			if pPlayer:GetProperty(g_Suk_GovTierKey) < iTier then
				pPlayer:SetProperty(g_Suk_GovTierKey, iTier)
				bNewPlayerTier = true
			end

			if not bNewPlayerTier then return end

			local pCity = pPlayer:GetCities():GetCapitalCity()
			if pCity then
				GrantLawspeaker(iPlayer)
				if bNewGlobalTier then
					GrantLawspeaker(iPlayer)
				end
			end

		end
	end
--===========================================================================
-- OnBuildingConstructed
--===========================================================================
	function OnBuildingConstructed(iPlayer, iCity, iBuildingType, iPlot, bOriginalConstruction)
		local pPlayer = g_Suk_LawspeakerPlayersMap[iPlayer]
		if not pPlayer then return end -- Must be Icelandic

		local tBuilding = GameInfo.Buildings[iBuildingType]
		if not tBuilding then return end
		if tBuilding.PrereqDistrict == "DISTRICT_GOVERNMENT" then
			GrantLawspeaker(iPlayer)
		end
	end
--===========================================================================
-- OnDistrictConstructed
--===========================================================================
	function OnDistrictConstructed(iPlayer, iDistrictType, iX, iY)
		local pPlayer = g_Suk_LawspeakerPlayersMap[iPlayer]
		if not pPlayer then return end -- Must be Icelandic

		local sDistrict = GameInfo.Districts[iDistrictType].DistrictType
		if sDistrict == "DISTRICT_GOVERNMENT" then
			GrantLawspeaker(iPlayer)
		end
	end
--===========================================================================
-- OnUnitGreatPersonCreated
--===========================================================================
	function OnUnitGreatPersonCreated(iPlayer, iUnit, iGreatPersonClass, iIndividual)
		local pPlayer = g_Suk_LawspeakerPlayersMap[iPlayer]
		if not pPlayer then return end -- Must be Icelandic

		if g_WriterPersonClass ~= iGreatPersonClass then return end -- Must be a Great Writer

		local bCulture	= pPlayer:GetProperty("SUK_LAWSPEAKER_WRITER_RECRUIT_CULTURE")
		local bGold		= pPlayer:GetProperty("SUK_LAWSPEAKER_WRITER_RECRUIT_GOLD")
		local bFaith	= pPlayer:GetProperty("SUK_LAWSPEAKER_WRITER_RECRUIT_FAITH")

		bCulture	= bCulture and bCulture > 0
		bGold		= bGold and bGold > 0
		bFaith		= bFaith and bFaith > 0

		if bCulture or bGold or bFaith then
			local pGreatPeople = Game.GetGreatPeople()
			local tTimeline		= pGreatPeople:GetTimeline()
			local iReward	= -1
			for _, tEntry in pairs(tTimeline) do
				if tEntry.Class == g_WriterPersonClass then
					iReward = pGreatPeople:GetPatronizeCost(iPlayer, tEntry.Individual, YieldTypes.GOLD)
					break
				end
			end

			if (not iReward) or (iReward < 0) then
				iReward = pPlayer:GetProperty("SUK_LAWSPEAKER_WRITER_RECRUIT_MAX")
				if not iReward then iReward = math.ceil(1100 * g_GameSpeedMod) end
			end
			pPlayer:SetProperty("SUK_LAWSPEAKER_WRITER_RECRUIT_MAX", iReward)

			iReward = math.ceil(iReward * 0.05)
			local tRewards = {}


			if bGold then
				pPlayer:GetTreasury():ChangeGoldBalance(iReward)
				local sMessage = Locale.Lookup(g_RecruitSubMessage, iReward, "[ICON_Gold]", "[COLOR_FLOAT_GOLD]")
				table.insert(tRewards, sMessage)
			end
			if bFaith then
				local iFaithReward = math.ceil(iReward * 0.66)
				pPlayer:GetReligion():ChangeFaithBalance(math.ceil(iReward * 0.66))
				local sMessage = Locale.Lookup(g_RecruitSubMessage, iFaithReward, "[ICON_Faith]", "[COLOR_FLOAT_FAITH]")
				table.insert(tRewards, sMessage)
			end
			if bCulture then
				local iCultureReward = math.ceil(iReward * 0.5)
				pPlayer:GetCulture():ChangeCurrentCulturalProgress(math.ceil(iReward * 0.5))
				local sMessage = Locale.Lookup(g_RecruitSubMessage, iCultureReward, "[ICON_Culture]", "[COLOR_FLOAT_CULTURE]")
				table.insert(tRewards, sMessage)
			end

			if (iPlayer == Game.GetLocalPlayer()) and (#tRewards > 0) then
				local sIndividual = Locale.Lookup(GameInfo.GreatPersonIndividuals[iIndividual].Name)
				local sMessage = Locale.Lookup(g_RecruitMessage, table.concat(tRewards, ", "), sIndividual)
				Game.AddWorldViewText(ReportingStatusTypes.DEFAULT, sMessage, -1, -1, -1)
			end
		end
	end
--===========================================================================
-- Initialise
--===========================================================================
	function Initialise()
		print("Suk_Lawspeakers_CoreFunctions - Loaded")
		g_Suk_LawspeakerPlayersMap, g_Suk_LawspeakerPlayersNum = GetPlayersWithTrait(g_Suk_LawspeakerAbility)
		if (g_Suk_LawspeakerPlayersNum < 1) then return end
		-----------------------------------------
		-- Set Initial Tiers if not already done
		-----------------------------------------
		if not Game:GetProperty(g_Suk_GovTierKey) then

			local iGlobalTier = -1

			for iPlayer, pPlayer in pairs(Players) do
				if pPlayer:IsMajor() and pPlayer:GetCulture() then
					local iPlayerTier = -1

					for tRow in GameInfo.Governments() do
						local iGovernmentType	= tRow.Index
						local sTierType			= tRow.Tier or "NoTier"
						local iTier				= g_GovernmentTiers[sTierType]

						if pPlayer:GetCulture():IsGovernmentUnlocked(iGovernmentType) then
							if iPlayerTier < iTier then iPlayerTier = iTier end
							if iGlobalTier < iTier then iGlobalTier = iTier end
						end
					end

					pPlayer:SetProperty(g_Suk_GovTierKey, iPlayerTier)
				end
			end

			Game:SetProperty(g_Suk_GovTierKey, iGlobalTier)
		end
		-----------------------------------------
		-- Cache Lawspeakers for Icelandic Players
		-----------------------------------------
		InitLawspeakers()
		-----------------------------------------
		-----------------------------------------
		Events.GovernmentChanged.Add(OnGovernmentChanged)
		GameEvents.BuildingConstructed.Add(OnBuildingConstructed)
		GameEvents.OnDistrictConstructed.Add(OnDistrictConstructed)

		GameEvents.SukIceland_GreatWorksUpdated.Add(OnSukIceland_GreatWorksUpdated)
		GameEvents.OnGreatPersonActivated.Add(OnGreatPersonActivated)
		Events.UnitGreatPersonCreated.Add(OnUnitGreatPersonCreated)
		-----------------------------------------
		-----------------------------------------
		print("Suk_Lawspeakers_CoreFunctions - Initialised")
	end
	Initialise()
--===========================================================================
--===========================================================================