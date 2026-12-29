
{REDUND_ERROR} FUNCTION_BLOCK NumberGen (*Generates pseudo random numbers (Used in other functions/logic)*) (*$GROUP=User,$CAT=User,$GROUPICON=User.png,$CATICON=User.png*)
	VAR_OUTPUT
		RandX : INT; (*Pseudo random value for X*)
		RandY : INT; (*Pseudo random value for Y*)
	END_VAR
	VAR
		X : INT := 0; (*Starting value for X*)
		Y : INT := 40; (*Starting value for Y*)
		M : INT := 256; (*Modulus constant, part of function *)
		C : INT := 7; (*Constant, part of function (Prime number)*)
		A : INT := 5; (*Constant, part of function (Multiply factor)*)
		Maks : INT := 10; (*Sets an upper limit, for both outputs (Meaning output can not be bigger than 9)*)
	END_VAR
	VAR_OUTPUT
		RandDir : INT;
	END_VAR
END_FUNCTION_BLOCK

{REDUND_ERROR} FUNCTION_BLOCK FB_FitCheck (*Checks if the ship fits within the array limit, also checks for overlaping ships.*) (*$GROUP=User,$CAT=User,$GROUPICON=User.png,$CATICON=User.png*)
	VAR_INPUT
		PosX : INT; (*X coordinates in the array*)
		PosY : INT; (*Y coordinates in the array*)
		ShipLength : INT; (*lenght a ship*)
	END_VAR
	VAR_OUTPUT
		FitUp : BOOL; (*Bool for corresponding direction, if true then a ship fits*)
		FitDown : BOOL; (*Bool for corresponding direction, if true then a ship fits*)
		FitRight : BOOL; (*Bool for corresponding direction, if true then a ship fits*)
		FitLeft : BOOL; (*Bool for corresponding direction, if true then a ship fits*)
	END_VAR
	VAR_IN_OUT
		Board : ARRAY[0..9,0..9] OF BF_State; (*Array where elements will be checked*)
	END_VAR
	VAR
		i : INT; (*Used in for loops, nothing else*)
		blocked : BOOL; (*Bool used for setting a direction as blocked*)
		dy : INT; (*Direction of y-axis*)
		dx : INT; (*Direction of x-axis*)
		endX : INT; (*The opposite ending of a ship on the X axis*)
		endY : INT; (*The opposite ending of a ship on the Y axis*)
		fits : ARRAY[0..3] OF BOOL := [4(FALSE)]; (*Array of booleans, used to store the vaule of each direction as an output*)
		dir : INT; (*Dir, stores the vaules needed to change direction*)
	END_VAR
END_FUNCTION_BLOCK

FUNCTION_BLOCK FB_ShipSpawner
	VAR_INPUT
		PosX : INT;
		PosY : INT;
		ShipLength : INT;
		FitRight : BOOL;
		FitLeft : BOOL;
		FitUp : BOOL;
		FitDown : BOOL;
		RandVal : INT;
	END_VAR
	VAR_OUTPUT
		Placed : BOOL;
	END_VAR
	VAR_IN_OUT
		Board : ARRAY[0..9,0..9] OF BF_State;
	END_VAR
	VAR
		validDirs : ARRAY[0..3] OF INT;
		validCount : INT;
		randIdx : INT;
		chosenDir : INT;
		dx : INT;
		dy : INT;
		i : INT;
	END_VAR
END_FUNCTION_BLOCK

FUNCTION_BLOCK FB_ShipManager
	VAR_INPUT
		Execute : BOOL;
		PosX : INT;
		PosY : INT;
		ShipLength : INT;
		RandVal : INT;
	END_VAR
	VAR_OUTPUT
		Done : BOOL;
		Failed : BOOL;
	END_VAR
	VAR_IN_OUT
		Board : ARRAY[0..9,0..9] OF BF_State;
	END_VAR
	VAR
		fitCheck : FB_FitCheck;
		shipSpawner : FB_ShipSpawner;
	END_VAR
END_FUNCTION_BLOCK
