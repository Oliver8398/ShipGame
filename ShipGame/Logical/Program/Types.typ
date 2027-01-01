
TYPE
	Coordinate : 	STRUCT
		X : USINT;
		Y : USINT;
	END_STRUCT;
	FIELDSTATE : 
		(
		FIELDSTATE_SHIP,
		FIELDSTATE_EMPTY,
		FIELDSTATE_HIT,
		FIELDSTATE_MISS
		);
	MAINSTATE : 
		(
		MENU,
		PVE,
		Placer_skib_spiller_1,
		Placer_skib_spiller_2,
		SHOOTING,
		SCORE,
		PVP
		);
	PlayerData : 	STRUCT 
		board : ARRAY[0..9,0..9]OF FIELDSTATE;
		lastHit : Coordinate;
		ships : ARRAY[0..4]OF Ship;
	END_STRUCT;
	Ship : 	STRUCT 
		Position : Coordinate;
		Length : USINT;
		Vertical : BOOL;
		Dead : BOOL;
	END_STRUCT;
	TCPSTATE : 
		(
		TCPSTATE_OPEN_SOCKET,
		TCPSTATE_WAIT4CONNECTION,
		TCPSTATE_INTRO,
		TCPSTATE_RECEIVE,
		TCPSTATE_SEND,
		TCPSTATE_CLOSE
		);
END_TYPE
