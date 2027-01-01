ACTION A_MenuChoice: 
	// Match exact menu commands and flag the corresponding state transition or response
	IF msgRecv = 'START PVP' THEN
		cmdPVP  := TRUE;
		msgSend := 'Switching to PVP$R$N';
	ELSIF msgRecv = 'START PVE' THEN
		cmdPVE  := TRUE;
		msgSend := 'Switching to PVE$R$N';
	ELSIF msgRecv = 'INFO' THEN
		cmdINFO := TRUE;
		msgSend := 'Battleship 10x10$R$N> ';
	ELSIF msgRecv = 'HELP' THEN
		cmdHELP := TRUE;
		msgSend := 'Commands: START PVP, START PVE, INFO, HELP, QUIT$R$N> ';
		// Reset to menu and trigger socket close in TCP state machine
	ELSIF msgRecv = 'QUIT' THEN
		cmdQUIT   := TRUE;
		mainState := MENU;
		msgSend   := 'Quitting...$R$N';
		// Fallback parser for shot coordinates if routed here during active gameplay
	ELSIF mainState = SHOOTING THEN
		// Offset +2 skips the first digit and the space separator (expects single-digit "X Y")
		shootX   := DINT_TO_INT(brsatoi(ADR(msgRecv)));
		shootY   := DINT_TO_INT(brsatoi(ADR(msgRecv) + 2));
		cmdShoot := TRUE;
	ELSE
		msgSend := 'Unknown command. Try HELP$R$N> ';
	END_IF
END_ACTION
