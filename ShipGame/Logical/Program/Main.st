PROGRAM _INIT
	
	ShipIndex   := 0;
	Spawning    := TRUE;
	DonePlacing := FALSE;
	tcpState    := TCPSTATE_OPEN_SOCKET;
	mainState := Menu;
	
END_PROGRAM

PROGRAM _CYCLIC
	
	A_TCP_STATE;
	CASE mainState OF
		
		Menu:
			A_MENU;
		PVE:
			A_PVE;
		
	
	
	END_CASE
	
			
	
END_PROGRAM

PROGRAM _EXIT
	tcpCloseServ.enable := TRUE;
	tcpCloseServ.ident  := tcpOpen.ident;
	tcpCloseServ();
END_PROGRAM
