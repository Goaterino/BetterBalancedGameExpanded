--========================================================================================================================
-- LocalizedText
--========================================================================================================================
INSERT OR REPLACE INTO BaseGameText
		(Tag,					Text)
VALUES
--========================================================================================================================
-- Iceland
--========================================================================================================================
		("LOC_CIVILIZATION_SUK_ICELAND_NAME",
		"Iceland"),
		("LOC_CIVILIZATION_SUK_ICELAND_DESCRIPTION",
		"Icelandic Empire"),
		("LOC_CIVILIZATION_SUK_ICELAND_ADJECTIVE",
		"Icelandic"),
		-- RWF
		("LOC_CIVILIZATION_SUK_ICELAND_DESCRIPTION_JFD_CIVILIZATION",
		"Icelandic Civilization"),
	--------------------------------------------------------------------
	-- UA
	--------------------------------------------------------------------
		("LOC_TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS_NAME",
		"Sagas of the Icelanders"	),
		("LOC_TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS_DESCRIPTION",
		"Historic Moments also provide [ICON_GreatWriter] Great Writer Points. Campuses, Theater Squares, and Commercial Hubs gain a Major adjacency bonus from Natural Wonders."),
		("LOC_TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS_DESCRIPTION_XP2",
		"Historic Moments provide [ICON_GreatWriter] Great Writer Points. Natural Wonders, Volcanoes, and Geothermal Fissures provide +1 Appeal to adjacent tiles, and these features each provide +1 [ICON_Amenities] Amenity if at least one is present in the city."),

		-----------

		("LOC_TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS_SCIENCE",
		"+{1_num} [ICON_Science] Science from the adjacent natural {1_Num : plural 1?wonder; other?wonders;}."),
		("LOC_TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS_CULTURE",
		"+{1_num} [ICON_Culture] Culture from the adjacent natural {1_Num : plural 1?wonder; other?wonders;}."),
		("LOC_TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS_GOLD",
		"+{1_num} [ICON_Gold] Gold from the adjacent natural {1_Num : plural 1?wonder; other?wonders;}."),

		("LOC_TRAIT_CIVILIZATION_SUK_SAGAS_OF_THE_ICELANDERS_NOTIFICATION",
		"{1} has written a saga to commemorate a Historic Moment, granting you +{2} [ICON_GreatWriter] Great Writer Points."),
--========================================================================================================================
-- Unique Unit
--========================================================================================================================
		("LOC_UNIT_SUK_LAWSPEAKER_NAME",
		"Lawspeaker"	),
		("LOC_UNIT_SUK_LAWSPEAKER_DESCRIPTION",
		"A special type of Great Person only available to Iceland. Their abilities augment your [ICON_GreatWork_Writing] Great Works of Writing. Earn a Lawspeaker on constructing the Government Plaza or any of its buildings; adopting a Government from a new tier for the first time; and when you are first to adopt a Government from any tier."),
		("LOC_PEDIA_UNITS_PAGE_UNIT_SUK_LAWSPEAKER_CHAPTER_HISTORY_PARA_1",
		"The Lawspeaker (lögsögumadur) was the highest official of Althing. The Lawspeaker's role was to recite the laws of Iceland at Althing, in the days before Iceland had a written language. He recited the laws of parliamentary procedure, chaired court sessions, and settled disputes. The Lawspeaker is believed to have addressed the assembly from the Law Rock, which was where verdicts were announced, important speeches made, and where the assembly was formally opened and dissolved. Much remains unclear about the assembly and the role of the Lawspeaker, as the Old Commonwealth was a time of change in Icelandic society, and disputes over power and religion made their mark on society and on the work of Althing."),

		("LOC_GREATPERSON_LAWSPEAKER_AMPHITHEATER_DUMMY",
		"If this City does not have a Amphitheatre containing [ICON_GreatWork_Writing] Great Works, constructs a Amphitheatre and grants it 2 additional [ICON_GreatWork_Writing] Great Works of Writing slots. Otherwise, gain {Amount} [ICON_Culture] Culture for every [ICON_GreatWork_Writing] Great Work of Writing in this City."	),
		("LOC_GREATPERSON_LAWSPEAKER_LIBRARY_DUMMY",
		"If this City does not have a Libary containing [ICON_GreatWork_Writing] Great Works, constructs a Libary and grants it 2 additional [ICON_GreatWork_Writing] Great Works of Writing slots. Otherwise, gain {Amount} [ICON_Science] Science for every [ICON_GreatWork_Writing] Great Work of Writing in this City."	),
		("LOC_GREATPERSON_LAWSPEAKER_SHRINE_DUMMY",
		"If this City does not have a Shrine containing [ICON_GreatWork_Writing] Great Works, constructs a Shrine and grants it 2 additional [ICON_GreatWork_Writing] Great Works of Writing slots. Otherwise, gain {Amount} [ICON_Faith] Faith for every [ICON_GreatWork_Writing] Great Work of Writing in this City."	),
		("LOC_GREATPERSON_LAWSPEAKER_MARKET_DUMMY",
		"If this City does not have a Market containing [ICON_GreatWork_Writing] Great Works, constructs a Market and grants it 2 additional [ICON_GreatWork_Writing] Great Works of Writing slots. Otherwise, gain {Amount} [ICON_Gold] Gold for every [ICON_GreatWork_Writing] Great Work of Writing in this City."	),

		("LOC_GREATPERSON_LAWSPEAKER_SNORRI_STURLUSON_ACTIVE",
		"Earn [ICON_Culture] Culture whenever you recruit a [ICON_GreatWriter] Great Writer. +50% [ICON_Culture] Culture from [ICON_GreatWork_Writing] Great Works of Writing."	),
		("LOC_GREATPERSON_LAWSPEAKER_ULFLJOTR_ACTIVE",
		"Torfbæir on tiles with Breathtaking Appeal provide +2 [ICON_Culture] Culture and +1 [ICON_GreatWriter] Great Writer Points."	),
		("LOC_GREATPERSON_LAWSPEAKER_HRAFN_HAENGSSON_ACTIVE",
		"This Theater Square's [ICON_Culture] Culture adjacency bonus is doubled. Gain {Amount} [ICON_Culture] Culture for every [ICON_GreatWork_Writing] Great Work of Writing in this City."	),
		("LOC_GREATPERSON_LAWSPEAKER_THORGEIR_LJOSVETNINGAGODI_ACTIVE",
		"Earn [ICON_Faith]Faith whenever you recruit a [ICON_GreatWriter] Great Writer. Gain {Amount} [ICON_Faith] Faith for every [ICON_GreatWork_Writing] Great Work of Writing in this City."	),
		("LOC_GREATPERSON_LAWSPEAKER_SKAFTI_THORODDSSON_ACTIVE",
		"Lawspeakers and Great Writers provide +4 Loyalty per turn when garrisoned in a City Center."	),
		("LOC_GREATPERSON_LAWSPEAKER_OLAFR_THORTHARSON_ACTIVE",
		"This Theater Square's [ICON_Culture] Culture adjacency bonus provides [ICON_Science] Science as well. Gain {Amount} [ICON_Science] Science for every [ICON_GreatWork_Writing] Great Work of Writing in this City."	),
		("LOC_GREATPERSON_LAWSPEAKER_MARKUS_SKEGGJASON_ACTIVE",
		"Earn [ICON_Gold] Gold whenever you recruit a [ICON_GreatWriter] Great Writer. Gain {Amount} [ICON_Gold] Gold for every [ICON_GreatWork_Writing] Great Work of Writing in this City."	),

		("LOC_ABILITY_SUK_LAWSPEAKER_LOYALTY_DESCRIPTION",
		"Provides +4 Loyalty per turn when garrisoned in a City Center. (Skafti Þóroddsson)"	),
		("LOC_ABILITY_SUK_LAWSPEAKER_RECRUIT_WRITER_MESSAGE",
		"{1_Bonus} for recruiting the [ICON_GreatWriter] Great Writer—{2_WriterName}"	),
		('LOC_ABILITY_SUK_LAWSPEAKER_RECRUIT_WRITER_SUBMESSAGE',
		'{3_Color}+{1_num} {2_FontIcon}[ENDCOLOR]'),
--========================================================================================================================
-- Unique Infrastructure
--========================================================================================================================
		("LOC_DISTRICT_SUK_TORFBAEIR_NAME",
		"Torfbæir"	),
		("LOC_DISTRICT_SUK_TORFBAEIR_DESCRIPTION",
		"A district unique to Iceland for city growth. Replaces the Aqueduct district.[NEWLINE][NEWLINE]Instead of the Aqueduct's usual restrictions and bonuses, Torfbæir provide +3 [ICON_Housing] Housing, +1 [ICON_Food] Food, +1 [ICON_Production] Production. Increases to +4 [ICON_Housing], +2 [ICON_Food], +2 [ICON_Production], on Charming tiles, or to +5 [ICON_Housing], +3 [ICON_Food], +3 [ICON_Production] on Breathtaking tiles. Cannot be built on Desert tiles."),
		("LOC_DISTRICT_SUK_TORFBAEIR_XP2_DESCRIPTION",
		"A district unique to Iceland for city growth. Replaces the Aqueduct district.[NEWLINE][NEWLINE]Instead of the Aqueduct's usual restrictions and bonuses, Torfbæir provide +3 [ICON_Housing] Housing, +1 [ICON_Food] Food, +1 [ICON_Production] Production. Increases to +4 [ICON_Housing], +2 [ICON_Food], +2 [ICON_Production], on Charming tiles, or to +5 [ICON_Housing], +3 [ICON_Food], +3 [ICON_Production] on Breathtaking tiles. No adjacency bonus to Industrial Zones.[NEWLINE][NEWLINE]If built adjacent to a Geothermal Fissure +1 [ICON_Amenities] Amenity. Prevents [ICON_Food] Food loss during Drought. Cannot be built on Desert tiles."),
		("LOC_DISTRICT_SUK_TORFBAEIR_XP2_FRONTEND_DESCRIPTION",
		"A district unique to Iceland for city growth. Replaces the Aqueduct district.[NEWLINE][NEWLINE]Instead of the usual restrictions and bonuses, Torfbæir provide +3 [ICON_Housing] Housing, +1 [ICON_Food] Food, +1 [ICON_Production] Production. Increases to +4 [ICON_Housing], +2 [ICON_Food], +2 [ICON_Production], on Charming tiles, or to +5 [ICON_Housing], +3 [ICON_Food], +3 [ICON_Production] on Breathtaking tiles. Cannot be built on Desert tiles."),
		("LOC_PEDIA_DISTRICTS_PAGE_DISTRICT_SUK_TORFBAEIR_CHAPTER_HISTORY_PARA_1",
		"When looking at pictures from Iceland, small and cute looking turf houses (Torfbæir) are bound to come up. Due to lack of trees in Iceland, building out of turf was a popular building material and thick turf walls were useful to ward off the cold. This technique of building with turf first appeared with the arrival of Norse and British settlers during the 9th through 11th centuries at the height of the Viking Age in Europe. Historic records suggest that up to 50 percent of Icelandic dwellings were partially comprised of turf until the late 19th century, though this number began declining in the 20th century. By 1960 there were 234 inhabited turf homes in Iceland, most of which were deserted in the next decade."),

		("LOC_DISTRICT_SUK_TORFBAEIR_BASE_FOOD",
		"+{1_num} [ICON_Food] Food."),
		("LOC_DISTRICT_SUK_TORFBAEIR_BASE_PRODUCTION",
		"+{1_num} [ICON_Production] Production."),
		("LOC_DISTRICT_SUK_TORFBAEIR_APPEAL_FOOD",
		"+{1_num} [ICON_Food] Food from the tile's Appeal."),
		("LOC_DISTRICT_SUK_TORFBAEIR_APPEAL_CULTURE",
		"+{1_num} [ICON_Culture] Culture from the tile's Appeal."),

		("LOC_DISTRICT_SUK_TORFBAEIR_APPEAL_HOUSING_BASE",
		"Average or less"	),
		("LOC_DISTRICT_SUK_TORFBAEIR_APPEAL_HOUSING_CHARMING",
		"Charming"	),
		("LOC_DISTRICT_SUK_TORFBAEIR_APPEAL_HOUSING_BREATHTAKING",
		"Breathtaking"	),
--========================================================================================================================
-- Oson
--========================================================================================================================
		("LOC_LEADER_SUK_INGOLFUR_NAME",
		"Ingólfur Arnarson"	),
	--------------------------------------------------------------------
	-- ULA
	--------------------------------------------------------------------
		("LOC_TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS_NAME",
		"Landnámabók"	),
		("LOC_TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS_DESCRIPTION",
		"Settlers and Recon units receive +1 [ICON_Movement] Movement, +1 Sight. Cities on tiles with Charming Appeal or better receive Loyalty equal to the tile’s Appeal, and [ICON_Tourism] Tourism equal to double the tile's Appeal after unlocking Flight."),
		("LOC_TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS_XP2_DESCRIPTION",
		"Settlers and Recon units receive +1 [ICON_Movement] Movement, +1 Sight. Cities on tiles with Charming Appeal or better receive Loyalty equal to the tile’s Appeal. When placing a district on a tile with Breathtaking Appeal, receive a burst of [ICON_Production] Production towards that district."),

		('LOC_TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS_MESSAGE',
		'[COLOR_FLOAT_PRODUCTION]+{1_num} [ICON_Production][ENDCOLOR]'),
		("LOC_UNIT_SUK_BOOK_OF_SETTLEMENTS_DESCRIPTION",
		"+1 [ICON_Movement] Movement, +1 Sight ({LOC_TRAIT_LEADER_SUK_BOOK_OF_SETTLEMENTS_NAME})"),

		("LOC_SUK_BOOK_OF_SETTLEMENTS_APPEAL_DISTRICT_CAMPUS",
		"+{1_num} [ICON_Science] Science from the tile's Appeal."),
		("LOC_SUK_BOOK_OF_SETTLEMENTS_APPEAL_DISTRICT_THEATER",
		"+{1_num} [ICON_Culture] Culture from the tile's Appeal."),
		("LOC_SUK_BOOK_OF_SETTLEMENTS_APPEAL_DISTRICT_COMMERCIAL_HUB",
		"+{1_num} [ICON_Gold] Gold from the tile's Appeal."),
		("LOC_SUK_BOOK_OF_SETTLEMENTS_APPEAL_DISTRICT_HOLY_SITE",
		"+{1_num} [ICON_Faith] Faith from the tile's Appeal."),
	--------------------------------------------------------------------
	-- Agenda
	--------------------------------------------------------------------
		("LOC_AGENDA_SUK_BAY_OF_SMOKE_NAME",
		"Bay of Smoke"	),
		("LOC_AGENDA_SUK_BAY_OF_SMOKE_DESCRIPTION",
		"Likes civilizations that explore the map and have settled near Natural Wonders. Dislikes civilizations that have no interest in exploring."	),

		("LOC_DIPLO_KUDO_LEADER_SUK_INGOLFUR_REASON_ANY",
		"(You own natural wonders and are exploring the map.)"	),
		("LOC_DIPLO_MODIFIER_SUK_BAY_OF_SMOKE_KUDO",
		"Ingólfur admires your natural wonders and adventurous spirit"	),

		("LOC_DIPLO_WARNING_LEADER_SUK_INGOLFUR_REASON_ANY",
		"(You aren't exploring the map.)"	),
		("LOC_DIPLO_MODIFIER_SUK_BAY_OF_SMOKE_WARNING",
		"Ingólfur is disappointed by your lack of interest in exploration"	);
--========================================================================================================================
--========================================================================================================================