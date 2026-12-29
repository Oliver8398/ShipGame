
TYPE
	MAINSTATE : 
		(
		Menu,
		Placer_skib_spiller_1,
		Placer_skib_spiller_2,
		Spiller_1_skyd,
		Spiller_2_skyd,
		Vis_vinder
		);
	dir : 	STRUCT 
	END_STRUCT;
	BF_State : 
		( (*Battlefield state, assigns elements in the array. (Used to create the playing-board, where ships will be placed, shots will be missed and ships will be hit)*)
		SHIP, (*This spot contains a ship*)
		EMPTY, (*This spot is empty*)
		HIT, (*A ship has been hit here*)
		MISS (*An empty spot was shot at, resulting in a miss. *)
		);
	TCPSTATE : 
		(
		TCPSTATE_OPEN_SOCKET,
		TCPSTATE_WAIT4CONNECTION,
		TCPSTATE_RECEIVE,
		TCPSTATE_SEND,
		TCPSTATE_CLOSE,
		TCPSTATE_INTRO
		);
END_TYPE
