ACTION A_TCP_STATE:
	CASE tcpState OF
		TCPSTATE_OPEN_SOCKET:
			// Bind server socket to all network interfaces; allow immediate port reuse after restart
			tcpOpen.enable  := TRUE;
			tcpOpen.pIfAddr := 0;
			tcpOpen.port    := 54321;
			tcpOpen.options := tcpOPT_REUSEADDR;
			tcpOpen();
			IF (tcpOpen.status = ERR_OK) THEN
				tcpOpen(enable := FALSE);
				tcpState := TCPSTATE_WAIT4CONNECTION;
			END_IF

		TCPSTATE_WAIT4CONNECTION:
			// Listen for a single client connection (PuTTY)
			tcpServer.enable  := TRUE;
			tcpServer.ident   := tcpOpen.ident;
			tcpServer.backlog := 1;
			tcpServer();
			IF (tcpServer.status = ERR_OK) THEN
				tcpServer(enable := FALSE);	
				// Send welcome banner and kick off the timed intro sequence
				A_banner;
				introStep := 1;
				tcpState := TCPSTATE_SEND;
			END_IF
			
		TCPSTATE_INTRO:
			// Pace intro animation frames so the terminal renders them step by step
			introTimer(IN := TRUE, PT := T#180ms);
			IF introTimer.Q THEN
				introTimer(IN := FALSE);
				A_FakeIntro;
				IF introStep >= 13 THEN
					introStep := 0; // Sequence done; next send transitions to receive
				ELSE
					introStep := introStep + 1;
				END_IF
				tcpState := TCPSTATE_SEND;
			END_IF

		TCPSTATE_RECEIVE:
			// Reserve last byte for null-terminator
			tcpRecv.enable  := TRUE;
			tcpRecv.ident   := tcpServer.identclnt;
			tcpRecv.pData   := ADR(msgRecv);
			tcpRecv.datamax := SIZEOF(msgRecv) - 1;
			tcpRecv();
			IF (tcpRecv.status = ERR_OK) THEN
				// Strip trailing carriage return sent by PuTTY
				posCR := FIND(msgRecv, '$R');
				IF posCR > 0 THEN
					msgRecv := LEFT(msgRecv, posCR - 1);
				END_IF

				// Route input based on current game phase; QUIT always falls through to menu handling
				IF (mainState = PVE) AND DonePlacing AND (msgRecv <> 'QUIT') THEN
					// Format: "X Y DIR" (0=Horizontal/Right, 1=Vertical/Down)
					placeX   := DINT_TO_INT(brsatoi(ADR(msgRecv)));
					placeY   := DINT_TO_INT(brsatoi(ADR(msgRecv) + 2));
					placeDir := DINT_TO_INT(brsatoi(ADR(msgRecv) + 4));
					cmdPlace := TRUE; // Response is built and sent by the game logic
					brsmemset(ADR(msgRecv), 0, SIZEOF(msgRecv));
					tcpRecv(enable := FALSE);
				ELSIF (mainState = SHOOTING) AND (msgRecv <> 'QUIT') THEN
					// Format: "X Y"
					shootX   := DINT_TO_INT(brsatoi(ADR(msgRecv)));
					shootY   := DINT_TO_INT(brsatoi(ADR(msgRecv) + 2));
					cmdShoot := TRUE; // Response is built and sent by the game logic
					brsmemset(ADR(msgRecv), 0, SIZEOF(msgRecv));
					tcpRecv(enable := FALSE);
				ELSE
					A_MenuChoice;
					brsmemset(ADR(msgRecv), 0, SIZEOF(msgRecv));
					tcpRecv(enable := FALSE);
					tcpState := TCPSTATE_SEND;
				END_IF
			END_IF
			
		TCPSTATE_SEND:
			tcpSend.enable  := TRUE;
			tcpSend.ident   := tcpServer.identclnt;
			tcpSend.pData   := ADR(msgSend);
			tcpSend.datalen := brsstrlen(ADR(msgSend));
			tcpSend();
			IF (tcpSend.status = ERR_OK) THEN
				tcpSend(enable := FALSE);
				// Decide next phase after transmission completes
				IF cmdQUIT THEN
					cmdQUIT  := FALSE;
					tcpState := TCPSTATE_CLOSE;
				ELSIF introStep > 0 THEN
					tcpState := TCPSTATE_INTRO;
				ELSE
					tcpState := TCPSTATE_RECEIVE;
				END_IF
			END_IF

		TCPSTATE_CLOSE:
			// Drop current client and return to listening for a new connection
			tcpCloseClnt.enable := TRUE;
			tcpCloseClnt.ident  := tcpServer.identclnt;
			tcpCloseClnt();
			IF (tcpCloseClnt.status = ERR_OK) THEN
				tcpCloseClnt(enable := FALSE);
				tcpState := TCPSTATE_WAIT4CONNECTION;
			END_IF
	END_CASE
END_ACTION
