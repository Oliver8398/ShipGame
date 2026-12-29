
(* TODO: Add your comment here *)
FUNCTION_BLOCK FB_ShipSpawner
	validCount := 0;

	IF FitRight THEN
		validDirs[validCount] := 0;
		validCount := validCount + 1;
	END_IF

	IF FitLeft THEN
		validDirs[validCount] := 1;
		validCount := validCount + 1;
	END_IF

	IF FitDown THEN
		validDirs[validCount] := 2;
		validCount := validCount + 1;
	END_IF

	IF FitUp THEN
		validDirs[validCount] := 3;
		validCount := validCount + 1;
	END_IF

	// 2. If no direction fits, stop and tell the Manager
	IF validCount = 0 THEN
		Placed := FALSE;
		RETURN;
	END_IF

	// 3. Pick one valid direction at random using modulo (MOD)
	randIdx   := ABS(RandVal) MOD validCount;
	chosenDir := validDirs[randIdx];

	// 4. Reuse the exact same (dx, dy) mapping from FB_FitCheck
	CASE chosenDir OF
		0: dx := 1;  dy := 0;   // Right
		1: dx := -1; dy := 0;   // Left
		2: dx := 0;  dy := 1;   // Down
		3: dx := 0;  dy := -1;  // Up
	END_CASE

	// 5. Paint the ship onto the board
	FOR i := 0 TO ShipLength - 1 DO
		Board[PosX + (dx * i), PosY + (dy * i)] := SHIP; // Match your BF_State enum name
	END_FOR

	Placed := TRUE;
END_FUNCTION_BLOCK
