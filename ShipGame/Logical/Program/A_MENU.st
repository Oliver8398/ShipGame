ACTION A_MENU:
	// Initialize a fresh PVE match against the bot
	IF cmdPVE THEN
		cmdPVE      := FALSE;
		ClearBoard(ADR(P1));
		ClearBoard(ADR(P2));
		ShipIndex   := 0;
		Spawning    := TRUE;  // Triggers random bot ship placement before player placement
		DonePlacing := FALSE;
		mainState   := PVE;
		// Initialize a fresh PVP match starting with Player 1
	ELSIF cmdPVP THEN
		cmdPVP      := FALSE;
		ClearBoard(ADR(P1));
		ClearBoard(ADR(P2));
		ShipIndex   := 0;
		DonePlacing := FALSE;
		mainState   := Placer_skib_spiller_1;
		// Clear one-shot info commands (responses were already queued by A_MenuChoice)
	ELSIF cmdHELP THEN
		cmdHELP     := FALSE;
	ELSIF cmdINFO THEN
		cmdINFO     := FALSE;
	END_IF
END_ACTION
