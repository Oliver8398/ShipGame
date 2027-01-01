
ACTION A_Shooting:
	
	// Shootings phae (Plyer and Bot take turns)
	IF (mainState = SHOOTING) THEN
		//- PLAYER TURN -
		IF (NOT botTurn) AND cmdShoot THEN
			cmdShoot := FALSE;

			IF ShootAt(ADR(P2.board), INT_TO_USINT(shootX), INT_TO_USINT(shootY)) THEN
				IF CheckPlayerState(ADR(P2)) = 31 THEN
					msgSend   := 'ALL ENEMY SHIPS SUNK! YOU WIN!$R$N';
					mainState := MENU;
					botTurn   := FALSE;
					GAME_TO_STRING(ADR(P1.board), ADR(P2.board), ADR(boardStr));
					brsstrcat(ADR(msgSend), ADR(boardStr));
					tcpState  := TCPSTATE_SEND;
				ELSE
					// Hand turn over to the bot (do NOT send yet, bot fires right below)
					botTurn := TRUE;
				END_IF
			ELSE
				msgSend := 'Invalid or already shot! Try again (X Y):$R$N';
				GAME_TO_STRING(ADR(P1.board), ADR(P2.board), ADR(boardStr));
				brsstrcat(ADR(msgSend), ADR(boardStr));
				tcpState := TCPSTATE_SEND;
			END_IF
		END_IF

		// - BOT TURN -
		IF botTurn THEN
			REPEAT
				randGen(MaxValue := 9);
				botX := UINT_TO_USINT(randGen.Value);
				randGen(MaxValue := 9);
				botY := UINT_TO_USINT(randGen.Value);
			UNTIL ShootAt(ADR(P1.board), botX, botY) END_REPEAT;

			IF CheckPlayerState(ADR(P1)) = 31 THEN
				msgSend   := 'ALL YOUR SHIPS SUNK! BOT WINS!$R$N';
				mainState := MENU;
			ELSE
				msgSend   := 'Turn complete! Your turn to shoot (X Y):$R$N';
			END_IF

			botTurn := FALSE;
			GAME_TO_STRING(ADR(P1.board), ADR(P2.board), ADR(boardStr));
			brsstrcat(ADR(msgSend), ADR(boardStr));
			tcpState := TCPSTATE_SEND;
		END_IF
	END_IF

END_ACTION
