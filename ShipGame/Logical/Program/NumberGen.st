
//Generates pseudo random numbers by using a simple math equation, to be used in other functions/logic. 
FUNCTION_BLOCK NumberGen
	
	//Both X and Y follow the same equation, but with different starting values, so the result is different.
	X := (A*X+C) MOD M;
	Y := (A*Y+C) MOD M;
	
	(* MOD and Maks set an upper limit for the output value range,
   ensuring they can't exceed the size of the array *)
	RandX := X MOD Maks;
	RandY := Y MOD Maks;
	
	// Give ShipSpawner a varying number for picking a valid direction
	RandDir := X + Y;
END_FUNCTION_BLOCK
