-- Suk_BookOfSettlesments_CoreFunctions
-- Author: Sukritact
-- DateCreated: 8/29/2021 1:19:42 AM
--==========================================================================================================================
-- Defines
--===========================================================================
	g_Suk_IngolfurPlayersMap	= nil;
	g_Suk_IngolfurPlayersNum	= nil;
	g_Suk_IngolfurAbility		= "TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS"

	g_BreathtakingAppeal		= 4
	g_ProductionModifier		= 0.33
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
-- OnSukIceland_BookOfSettlements
--===========================================================================
	function OnSukIceland_BookOfSettlements(_, tData)
		local iPlayer, iCity, iDistrict, iX, iY, iCost = unpack(tData.Args)

		local pPlot = Map.GetPlot(iX, iY)
		if not pPlot then return end

		local iAppeal = pPlot:GetAppeal()
		if iAppeal < g_BreathtakingAppeal then return end

		local pCity = CityManager.GetCity(iPlayer, iCity)
		local pDistrict = pCity:GetDistricts():GetDistrictByID(iDistrict)

		if not pDistrict:GetProperty(g_Suk_IngolfurAbility) then
			local iReward		= math.floor(iCost * g_ProductionModifier + 0.5)
			local tMessageData	= {
				MessageType = 0;
				MessageText = Locale.Lookup("LOC_TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS_MESSAGE", iReward);
				PlotX = iX;
				PlotY = iY;
				Visibility = RevealedState.VISIBLE;
			}

			pCity:GetBuildQueue():AddProgress(iReward)
			Game.AddWorldViewText(tMessageData)
			pDistrict:SetProperty(g_Suk_IngolfurAbility, true)
		end
	end
--===========================================================================
-- Initialise
--===========================================================================
	function Initialise()
		g_Suk_IngolfurPlayersMap, g_Suk_IngolfurPlayersNum = GetPlayersWithTrait(g_Suk_IngolfurAbility)
		if (g_Suk_IngolfurPlayersNum < 1) then return end

		GameEvents.SukIceland_BookOfSettlements.Add(OnSukIceland_BookOfSettlements)
		print("Suk_BookOfSettlesments_CoreFunctions - Initialised")
	end
	Initialise()
--==========================================================================================================================
--==========================================================================================================================