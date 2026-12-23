--========================================================================================
-- Sukritact's Iceland Civilization UI Scripts
--========================================================================================
-- Defines
--===================================
	g_IcelandSagasPlayersMap	= nil;
	g_IcelandSagasPlayersNum	= nil;
	g_Suk_IcelandCivAbility		= "TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS"

	g_Suk_IngolfurPlayersMap	= nil;
	g_Suk_IngolfurPlayersNum	= nil;
	g_Suk_IngolfurAbility		= "TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS"

	g_IsGatheringStorm			= GameConfiguration.GetRuleSet() == "RULESET_EXPANSION_2"

	g_GenericLawspeakerBuildings = {
		GameInfo.Buildings.BUILDING_LIBRARY.Index,
		GameInfo.Buildings.BUILDING_AMPHITHEATER.Index,
		GameInfo.Buildings.BUILDING_SHRINE.Index,
		GameInfo.Buildings.BUILDING_MARKET.Index,
	}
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
	-----------------------------------------
	-- DoLimitCall
	-- Try and prevent multiple redundant calls if in multiplayer.
	-----------------------------------------
		function DoLimitCall(iPlayer)
			if (GameConfiguration.IsNetworkMultiplayer()) then
				local bIsLocal	= (iPlayer == Game.GetLocalPlayer())
				local bIsHost	= (iPlayer == Network.GetGameHostPlayerID())
				local bIsAI		= not (Players[iPlayer]:IsHuman())

				if not(bIsLocal or (bIsHost and bIsAI)) then return true end
			end
		end
	-----------------------------------------
	-- GetDistrictAtLocation
	-- FFS why is this method script only????
	-----------------------------------------
		function GetDistrictAtLocation(pCity, iX, iY)
			local pDistrict = nil
			for _, pLoopDistrict in pCity:GetDistricts():Members() do
				local iX2 = pLoopDistrict:GetX()
				local iY2 = pLoopDistrict:GetY()

				if (iX == iX2) and (iY == iY2) then
					pDistrict = pLoopDistrict
					break
				end
			end
			return pDistrict
		end
--===========================================================================
-- GreatWorkCreated / GreatWorkMoved
--===========================================================================
	function OnGreatWorkUpdated(iPlayer, iCity)
		if not g_IcelandSagasPlayersMap[iPlayer] then return end
		if DoLimitCall(iPlayer) then return end

		local pCity				= CityManager.GetCity(iPlayer, iCity)
		local pCityBldgs		= pCity:GetBuildings()
		local tGreatWorks		= {}

		for _, iBuilding in pairs(g_GenericLawspeakerBuildings) do

			tGreatWorks[iBuilding] = 0

			if(pCityBldgs:HasBuilding(iBuilding)) then
				local iSlots = pCityBldgs:GetNumGreatWorkSlots(iBuilding)
				if (iSlots ~= nil and iSlots > 0) then
					for iSlot=0, iSlots-1 do
						if pCityBldgs:GetGreatWorkInSlot(iBuilding, iSlot) ~= -1 then
							tGreatWorks[iBuilding] = tGreatWorks[iBuilding] + 1
						end
					end
				end
			end
		end

		UI.RequestPlayerOperation(iPlayer, PlayerOperations.EXECUTE_SCRIPT,
			{
				OnStart			="SukIceland_GreatWorksUpdated",
				CityID			= iCity,
				NumGreatWorks	= tGreatWorks,
			}
		)
	end
--===========================================================================
-- OnCityProductionChanged
--===========================================================================
	function OnCityProductionChanged(iPlayer, iCity, iOrderType, iOrderSubtype, bCanceled, iTypeModifier)
		if not g_Suk_IngolfurPlayersMap[iPlayer] then return end
		if DoLimitCall(iPlayer) then return end

		local pCity = CityManager.GetCity(iPlayer, iCity)
		if not pCity then return end

		local tBuildEntry = pCity:GetBuildQueue():GetAt(0)
		if not tBuildEntry then return end
		if not tBuildEntry.DistrictType then return end

		local iX = tBuildEntry.Location.x
		local iY = tBuildEntry.Location.y
		local pDistrict = GetDistrictAtLocation(pCity, iX, iY)
		if not pDistrict then return end

		local iDistrict = pDistrict:GetID()
		local iCost = pCity:GetBuildQueue():GetDistrictCost(iOrderSubtype)

		UI.RequestPlayerOperation(iPlayer, PlayerOperations.EXECUTE_SCRIPT,
			{
				OnStart			= "SukIceland_BookOfSettlements",
				Args			= {iPlayer, iCity, iDistrict, iX, iY, iCost}
			}
		)
	end
--===========================================================================
--===========================================================================
	function OnInit()
		g_IcelandSagasPlayersMap, g_IcelandSagasPlayersNum = GetPlayersWithTrait(g_Suk_IcelandCivAbility)
		g_Suk_IngolfurPlayersMap, g_Suk_IngolfurPlayersNum = GetPlayersWithTrait(g_Suk_IngolfurAbility)
		if (g_IcelandSagasPlayersNum + g_Suk_IngolfurPlayersNum < 1) then return end
		-----------------------------------------
		ExposedMembers.Suk_Ingolfur_Utils = {
			Era = Game.GetEras
		}
		-----------------------------------------
		-- Great Work Stuff
		-----------------------------------------
		Events.GreatWorkCreated.Add(function(iPlayer, iUnit, iX, iY, iBuilding, iGreatWork)
			local pCity = CityManager.GetCityAt(iX, iY)
			local iCity = pCity:GetID()

			OnGreatWorkUpdated(iPlayer, iCity)
		end)

		Events.GreatWorkMoved.Add(function(iOriginPlayer, iOriginCity, iTargetPlayer, iTargetCity, iBuilding, iGreatWork)
			OnGreatWorkUpdated(iOriginPlayer, iOriginCity)
			OnGreatWorkUpdated(iTargetPlayer, iTargetCity)
		end)
		-----------------------------------------
		-- OnCityProductionChanged
		-----------------------------------------
		if g_Suk_IngolfurPlayersNum > 0 and g_IsGatheringStorm then
			Events.CityProductionChanged.Add(OnCityProductionChanged)
		end

		print("Suk_IngolfurUtils - Initialised")
	end
------------------------------------------------------------------------------
--	OnShutdown
------------------------------------------------------------------------------
	function OnShutdown()
		ExposedMembers.Suk_Ingolfur_Utils = nil
	end
------------------------------------------------------------------------------
------------------------------------------------------------------------------
	function Initialize()
		ContextPtr:SetInitHandler(OnInit)
		ContextPtr:SetShutdown(OnShutdown)
		--ContextPtr:SetPostInit(PostInit)
		ContextPtr:SetHide(false)
		print("Suk_IngolfurUtils - Loaded")
	end
	Initialize()
--========================================================================================
--========================================================================================