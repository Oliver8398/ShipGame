(* Generates a pseudo-random number in range 0..MaxValue *)
FUNCTION_BLOCK Random
	// Linear congruential generator
	Seed := (A * Seed + C) MOD M;
	Value := Seed MOD (MaxValue + 1);
END_FUNCTION_BLOCK

(* Shoots at a field. Returns TRUE if new spot was hit/missed, FALSE if already shot *)
FUNCTION ShootAt
	IF (posX >= 10) OR (posY >= 10) THEN
		ShootAt := FALSE;
		RETURN;
	END_IF

	IF board[posX, posY] = FIELDSTATE_EMPTY THEN
		board[posX, posY] := FIELDSTATE_MISS;
		ShootAt := TRUE;
	ELSIF board[posX, posY] = FIELDSTATE_SHIP THEN 
		board[posX, posY] := FIELDSTATE_HIT;
		ShootAt := TRUE;
	ELSE 
		ShootAt := FALSE;
	END_IF
END_FUNCTION

(* Places a ship on the board. Returns FALSE if out of bounds or overlapping *)
FUNCTION PlaceShip
	IF (posX >= 10) OR (posY >= 10) THEN 
		PlaceShip := FALSE;
		RETURN;
	END_IF 
	
	IF length < 1 THEN 
		PlaceShip := FALSE;
		RETURN;
	END_IF

	// Ensure ship fits within board bounds
	IF (NOT vertical) AND (posX > (10 - length)) THEN 
		PlaceShip := FALSE;
		RETURN;
	END_IF 
	
	IF vertical AND (posY > (10 - length)) THEN 
		PlaceShip := FALSE;
		RETURN;
	END_IF
	
	// Reject placement if any target cell is occupied
	FOR i := 0 TO length - 1 BY 1 DO 
		IF vertical THEN 
			IF player.board[posX, posY + i] = FIELDSTATE_SHIP THEN
				PlaceShip := FALSE;
				RETURN;
			END_IF
		ELSE
			IF player.board[posX + i, posY] = FIELDSTATE_SHIP THEN 
				PlaceShip := FALSE;
				RETURN;
			END_IF
		END_IF
	END_FOR
	
	FOR i := 0 TO length - 1 BY 1 DO 
		IF vertical THEN 
			player.board[posX, posY + i] := FIELDSTATE_SHIP;
		ELSE
			player.board[posX + i, posY] := FIELDSTATE_SHIP;
		END_IF
	END_FOR
	
	// Claim the first unused ship slot
	FOR i := 0 TO 4 BY 1 DO
		IF player.ships[i].Dead THEN
			player.ships[i].Dead := FALSE;
			player.ships[i].Length := length;
			player.ships[i].Vertical := vertical;
			player.ships[i].Position.X := posX;
			player.ships[i].Position.Y := posY;
			EXIT;
		END_IF
	END_FOR
	PlaceShip := TRUE;	
END_FUNCTION
	
FUNCTION ClearBoard
	FOR i := 0 TO 9 BY 1 DO
		FOR j := 0 TO 9 BY 1 DO
			player.board[i, j] := FIELDSTATE_EMPTY;	
		END_FOR
	END_FOR
	
	// Mark all ship slots available for reuse
	FOR i := 0 TO 4 BY 1 DO
		player.ships[i].Dead := TRUE;
	END_FOR
	
	ClearBoard := TRUE;
END_FUNCTION

FUNCTION PlaceShipRandom
	randGenerator(MaxValue := 1);
	Vertical := (randGenerator.Value = 1);
					
	// Restrict starting coordinate so ship fits inside the grid
	IF Vertical THEN 
		randGenerator(MaxValue := 9);
		X := UINT_TO_USINT(randGenerator.Value); 
		randGenerator(MaxValue := 9 - length + 1);
		Y := UINT_TO_USINT(randGenerator.Value);
	ELSE 
		randGenerator(MaxValue := 9 - length + 1);
		X := UINT_TO_USINT(randGenerator.Value); 
		randGenerator(MaxValue := 9);
		Y := UINT_TO_USINT(randGenerator.Value);
	END_IF 
					
	PlaceShipRandom := PlaceShip(ADR(player), Vertical, X, Y, length);					
END_FUNCTION

(* Returns bitmask of dead ships. 31 (2#11111) means all 5 ships are sunk *)
FUNCTION CheckPlayerState
	CheckPlayerState := 0;
	FOR i := 0 TO 4 BY 1 DO
		IF NOT player.ships[i].Dead THEN
			hits := 0;
			FOR j := 0 TO player.ships[i].Length - 1 BY 1 DO 
				IF (player.ships[i].Vertical AND 
					player.board[player.ships[i].Position.X, player.ships[i].Position.Y + j] = FIELDSTATE_HIT) OR 
					((NOT player.ships[i].Vertical) AND 
					player.board[player.ships[i].Position.X + j, player.ships[i].Position.Y] = FIELDSTATE_HIT) THEN
					hits := hits + 1;	
				END_IF
			END_FOR
			player.ships[i].Dead := (hits = player.ships[i].Length);
		END_IF
		
		IF player.ships[i].Dead THEN
			CheckPlayerState := CheckPlayerState OR SHL(1, i);
		END_IF
	END_FOR
END_FUNCTION

FUNCTION BOARD_TO_STRING
	OUT := '   0 1 2 3 4 5 6 7 8 9$R$N';
	brsstrcat(ADR(OUT), ADR('  ---------------------$R$N'));
	FOR i := 0 TO 9 BY 1 DO
		brsitoa(USINT_TO_DINT(i), ADR(rowStr));
		brsstrcat(ADR(OUT), ADR(rowStr));
		brsstrcat(ADR(OUT), ADR(' |'));
		FOR j := 0 TO 9 BY 1 DO
			CASE IN[j, i] OF
				FIELDSTATE_EMPTY: brsstrcat(ADR(OUT), ADR('~ '));
				FIELDSTATE_SHIP:  brsstrcat(ADR(OUT), ADR('+ '));
				FIELDSTATE_HIT:   brsstrcat(ADR(OUT), ADR('X '));
				FIELDSTATE_MISS:  brsstrcat(ADR(OUT), ADR('O '));
			END_CASE
		END_FOR
		brsstrcat(ADR(OUT), ADR('$R$N'));
	END_FOR
	BOARD_TO_STRING := TRUE;
END_FUNCTION

FUNCTION GAME_TO_STRING
	string := '   YOUR BOARD             TARGET BOARD$R$N';
	brsstrcat(ADR(string), ADR('   0 1 2 3 4 5 6 7 8 9    0 1 2 3 4 5 6 7 8 9$R$N'));
	brsstrcat(ADR(string), ADR('  ---------------------  ---------------------$R$N'));
	FOR i := 0 TO 9 BY 1 DO
		brsitoa(USINT_TO_DINT(i), ADR(rowStr));
		// Own board (left)
		brsstrcat(ADR(string), ADR(rowStr));
		brsstrcat(ADR(string), ADR(' |'));
		FOR j := 0 TO 9 BY 1 DO
			CASE ownBoard[j, i] OF
				FIELDSTATE_EMPTY: brsstrcat(ADR(string), ADR('~ '));
				FIELDSTATE_SHIP:  brsstrcat(ADR(string), ADR('+ '));
				FIELDSTATE_HIT:   brsstrcat(ADR(string), ADR('X '));
				FIELDSTATE_MISS:  brsstrcat(ADR(string), ADR('O '));
			END_CASE
		END_FOR
		// Enemy board (right, ships hidden)
		brsstrcat(ADR(string), ADR('  '));
		brsstrcat(ADR(string), ADR(rowStr));
		brsstrcat(ADR(string), ADR(' |'));
		FOR j := 0 TO 9 BY 1 DO
			CASE enemyBoard[j, i] OF
				FIELDSTATE_EMPTY: brsstrcat(ADR(string), ADR('~ '));
				FIELDSTATE_SHIP:  brsstrcat(ADR(string), ADR('~ '));
				FIELDSTATE_HIT:   brsstrcat(ADR(string), ADR('X '));
				FIELDSTATE_MISS:  brsstrcat(ADR(string), ADR('O '));
			END_CASE
		END_FOR
		brsstrcat(ADR(string), ADR('$R$N'));
	END_FOR
	GAME_TO_STRING := TRUE;
END_FUNCTION