--======================================================================
--	COLORS
--======================================================================
--	Colors
-------------------------------------
INSERT OR REPLACE INTO Colors
		(Type,								Color)
VALUES
		("COLOR_PLAYER_MER_ENNIGALDI_1",	"0,58,18,255"),	--#003A12
		("COLOR_PLAYER_MER_ENNIGALDI_2",	"10,48,22,255"),	--#0A3016
		("COLOR_PLAYER_MER_ENNIGALDI_3",	"81,135,81,255"),	--#518751
		("COLOR_PLAYER_MER_ENNIGALDI_4",	"27,0,85,255");	--#1B0055
-------------------------------------
--	PlayerColors
-------------------------------------
INSERT OR REPLACE INTO PlayerColors
		(
			Type,
			Usage,

			PrimaryColor,
			SecondaryColor,

			Alt1PrimaryColor,
			Alt1SecondaryColor,

			Alt2PrimaryColor,
			Alt2SecondaryColor,

			Alt3PrimaryColor,
			Alt3SecondaryColor
		)
VALUES
		(
			"LEADER_MER_ENNIGALDI",
			"Unique",

			"COLOR_PLAYER_MER_ENNIGALDI_3",
			"COLOR_PLAYER_MER_ENNIGALDI_4",

			"COLOR_STANDARD_BLUE_LT",
			"COLOR_PLAYER_MER_ENNIGALDI_2",

			"COLOR_STANDARD_AQUA_DK",
			"COLOR_STANDARD_AQUA_LT",

			"COLOR_STANDARD_ORANGE_MD",
			"COLOR_PLAYER_MER_ENNIGALDI_1"
		);
--======================================================================
--======================================================================
