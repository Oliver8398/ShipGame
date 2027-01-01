PROGRAM _INIT
	//Restets the starting vaules, so program runs propperly
	ShipIndex   := 0;
	Spawning    := TRUE;
	DonePlacing := FALSE;
	tcpState    := TCPSTATE_OPEN_SOCKET;
	mainState := MENU;
	
END_PROGRAM

PROGRAM _CYCLIC
	
	A_TCP_STATE; 
	
	CASE mainState OF //Main flow of the logic.	
		MENU:
			A_MENU; //Allows for diffrent gamemodes to be swinted, and help
		PVE:
			A_PVE; //Player vs bot, bot shoots randome
		SHOOTING:
			A_Shooting;
		PVP:
			//TODO: Reuse A_Shooting, add if mainState PVP.
		SCORE:
			//TODO: Add Display of score, also restets mainstate for new game start

	END_CASE
	
			
	
END_PROGRAM

PROGRAM _EXIT
	tcpCloseServ.enable := TRUE; //Closes the server
	tcpCloseServ.ident  := tcpOpen.ident;
	tcpCloseServ();
END_PROGRAM
