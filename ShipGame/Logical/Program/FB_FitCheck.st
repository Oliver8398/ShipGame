FUNCTION_BLOCK FB_FitCheck
	FOR dir := 0 TO 3 DO
		(* The values needed to change direction is stored in the dir case*)
		(* Thinking of the array as a coordinate system, direction would be based on the sign vaule of x and y *)
		CASE dir OF                 
			0: dx := 1;  dy := 0;   (* Right *)
			1: dx := -1; dy := 0;   (* Left *)
			2: dx := 0;  dy := 1;   (* Down *)
			3: dx := 0;  dy := -1;  (* Up *)
		END_CASE  
		
		(* The mathematical formula is used to determine the vaule("position") of the ship's opposite end, in the case dir direction *)
		endX := PosX + (dx * (ShipLength - 1));
		endY := PosY + (dy * (ShipLength - 1)); 

		(* Evaluates the end value of a ship, checking if the ship fits within the array limit. *)
		fits[dir] := FALSE;
		IF (endX >= 0) AND (endX <= 9) AND (endY >= 0) AND (endY <= 9) THEN 
			blocked := FALSE; 
			FOR i := 0 TO ShipLength - 1 DO // Evaluates every element in the array, along the case dir direction.
				IF Board[PosX + (dx * i), PosY + (dy * i)] <> EMPTY THEN 
					blocked := TRUE; // If any element evaluates somthing that isn't empty then blocked is true.
					EXIT;
				END_IF
			END_FOR
			fits[dir] := NOT blocked; //Assigns a boolean in the array at index dir, to be either true or false depending on the vaule of blocked 
		END_IF
	END_FOR
	// Outputs the vaule of every boolean in the array at index dir 
	FitRight := fits[0];
	FitLeft  := fits[1];
	FitDown  := fits[2];
	FitUp    := fits[3];
END_FUNCTION_BLOCK
