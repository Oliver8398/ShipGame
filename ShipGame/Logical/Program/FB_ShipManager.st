
(* TODO: Add your comment here *)
FUNCTION_BLOCK FB_ShipManager
// Reset outputs before checking Execute
	Done   := FALSE;
	Failed := FALSE;

	IF Execute THEN
		// 1. Check which directions fit from (PosX, PosY)
		fitCheck(
			PosX       := PosX,
			PosY       := PosY,
			ShipLength := ShipLength,
			Board      := Board
			);

		// 2. Pass the 4 BOOL results directly into shipSpawner
		shipSpawner(
			PosX       := PosX,
			PosY       := PosY,
			ShipLength := ShipLength,
		FitRight   := fitCheck.FitRight,
		FitLeft    := fitCheck.FitLeft,
		FitDown    := fitCheck.FitDown,
		FitUp      := fitCheck.FitUp,
		RandVal    := RandVal,
		Board      := Board
		);

		// 3. Report the result
		IF shipSpawner.Placed THEN
			Done := TRUE;
		ELSE
			Failed := TRUE;
		END_IF
	END_IF
END_FUNCTION_BLOCK
