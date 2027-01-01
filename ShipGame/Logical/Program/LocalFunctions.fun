
{REDUND_OK} FUNCTION_BLOCK Random (*Generates pseudo-random numbers*)
	VAR_INPUT
		Seed : {REDUND_UNREPLICABLE} UINT;
		MaxValue : UINT;
	END_VAR
	VAR_OUTPUT
		Value : UINT;
	END_VAR
	VAR
		A : UINT := 338;
		C : UINT := 213;
		M : UINT := 1453;
	END_VAR
END_FUNCTION_BLOCK

FUNCTION ClearBoard : BOOL (*Clears the board*)
	VAR_INPUT
		player : REFERENCE TO PlayerData;
	END_VAR
	VAR
		i : USINT;
		j : USINT;
	END_VAR
END_FUNCTION

FUNCTION PlaceShip : BOOL (*Places ships, when given cords and if path is clear*)
	VAR_INPUT
		player : REFERENCE TO PlayerData;
		vertical : BOOL;
		posX : USINT;
		posY : USINT;
		length : USINT;
	END_VAR
	VAR
		i : USINT;
	END_VAR
END_FUNCTION

FUNCTION ShootAt : BOOL (*Shoots at cords, unless same place has allready ben shoot at*)
	VAR_INPUT
		board : REFERENCE TO ARRAY[0..9,0..9] OF FIELDSTATE;
		posX : USINT;
		posY : USINT;
	END_VAR
END_FUNCTION

{REDUND_OK} FUNCTION BOARD_TO_STRING : BOOL (*TODO: shorten current explanation*)
	VAR_INPUT
		IN : REFERENCE TO ARRAY[0..9,0..9] OF FIELDSTATE;
		OUT : REFERENCE TO STRING[2000];
	END_VAR
	VAR
		i : USINT;
		j : USINT;
		rowStr : STRING[4];
	END_VAR
END_FUNCTION

FUNCTION PlaceShipRandom : BOOL (*Places ships for the bot*)
	VAR_INPUT
		player : REFERENCE TO PlayerData;
		randGenerator : REFERENCE TO Random;
		length : USINT;
	END_VAR
	VAR
		X : USINT;
		Y : USINT;
		Vertical : BOOL;
	END_VAR
END_FUNCTION

FUNCTION GAME_TO_STRING : BOOL (*Formats a single 10x10 board. TODO FINISH COLLORS*)
	VAR_INPUT
		ownBoard : REFERENCE TO ARRAY[0..9,0..9] OF FIELDSTATE;
		enemyBoard : REFERENCE TO ARRAY[0..9,0..9] OF FIELDSTATE;
		string : REFERENCE TO STRING[700];
	END_VAR
	VAR
		i : USINT;
		j : USINT;
		rowStr : STRING[4];
	END_VAR
END_FUNCTION

FUNCTION CheckPlayerState : USINT (*Counts hits on each active ship*)
	VAR_INPUT
		player : REFERENCE TO PlayerData;
	END_VAR
	VAR
		i : USINT;
		j : USINT;
		hits : USINT;
	END_VAR
END_FUNCTION
