ACTION A_PVE:
	//Bot spawns 5 ships onto P2
	IF Spawning AND NOT DonePlacing THEN
		IF ShipIndex <= 4 THEN
			// Advance only on valid non-overlapping placement; otherwise retry next scan
			IF PlaceShipRandom(ADR(P2), ADR(randGen), ShipLenghts[ShipIndex]) THEN
				ShipIndex := ShipIndex + 1;
			END_IF
		ELSE
			// Hand off to player placement and show the empty board
			Spawning    := FALSE;
			DonePlacing := TRUE;
			ShipIndex   := 0;

			brsitoa(USINT_TO_DINT(ShipLenghts[ShipIndex]), ADR(RowNumStr));
			msgSend := 'Bot ready! Place a ship, current length ';
			brsstrcat(ADR(msgSend), ADR(RowNumStr));
			brsstrcat(ADR(msgSend), ADR('. Format: X Y DIR (0=Right, 1=Down)$R$N'));
			BOARD_TO_STRING(ADR(P1.board), ADR(boardStr));
			brsstrcat(ADR(msgSend), ADR(boardStr));
			tcpState := TCPSTATE_SEND;
		END_IF
	END_IF

	//Player places 5 ships onto P1
	IF DonePlacing THEN
		IF ShipIndex <= 4 THEN
			IF cmdPlace THEN
				cmdPlace := FALSE;

				IF PlaceShip(
					ADR(P1),
					(placeDir = 1),
					INT_TO_USINT(placeX),
					INT_TO_USINT(placeY),
					ShipLenghts[ShipIndex]
					) THEN
					ShipIndex := ShipIndex + 1;
					IF ShipIndex <= 4 THEN
						// Prompt for the next ship with updated board
						brsitoa(USINT_TO_DINT(ShipLenghts[ShipIndex]), ADR(RowNumStr));
						msgSend := 'Ship placed! Next ship, current length ';
						brsstrcat(ADR(msgSend), ADR(RowNumStr));
						brsstrcat(ADR(msgSend), ADR('. Format: X Y DIR (0=Right, 1=Down)$R$N'));
						BOARD_TO_STRING(ADR(P1.board), ADR(boardStr));
						brsstrcat(ADR(msgSend), ADR(boardStr));
					ELSE
						// All ships placed; transition to the shooting phase
						DonePlacing := FALSE;
						ShipIndex   := 0;
						mainState   := SHOOTING;
						msgSend := 'All 5 ships placed! Shoot at enemy (X Y):$R$N';
						GAME_TO_STRING(ADR(P1.board), ADR(P2.board), ADR(boardStr));
						brsstrcat(ADR(msgSend), ADR(boardStr));
					END_IF
				ELSE
					// Keep ShipIndex unchanged so the player retries the same ship
					brsitoa(USINT_TO_DINT(ShipLenghts[ShipIndex]), ADR(RowNumStr));
					msgSend := 'Blocked or out of bounds! Try again, current length ';
					brsstrcat(ADR(msgSend), ADR(RowNumStr));
					brsstrcat(ADR(msgSend), ADR('.$R$N'));
					BOARD_TO_STRING(ADR(P1.board), ADR(boardStr));
					brsstrcat(ADR(msgSend), ADR(boardStr));
				END_IF

				tcpState := TCPSTATE_SEND;
			END_IF
		END_IF
	END_IF

END_ACTION
