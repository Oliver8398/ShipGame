//Plays a fake loading loading sequence for aesthetics ;)
ACTION A_FakeIntro:
	CASE introStep OF
		1:  msgSend := 'Gathering crew'; //Prins a message, then dots
		2:  msgSend := '.';
		3:  msgSend := '.';
		4:  msgSend := '.$R$N';

		5:  msgSend := 'Loading guns'; //same here
		6:  msgSend := '.';
		7:  msgSend := '.';
		8:  msgSend := '.$R$N';

		9:  msgSend := 'Setting sails'; //and here
		10: msgSend := '.';
		11: msgSend := '.';
		12: msgSend := '.$R$N$R$N';

		13: 
			msgSend := 'ALL CLEAR!$R$N$R$N'; //prints a final message
			brsstrcat(ADR(msgSend), ADR('Type: START PVP  - Player vs Player gamemode$R$N'));
			brsstrcat(ADR(msgSend), ADR('Type: START PVE  - Player vs Enemy gamemode$R$N'));
			brsstrcat(ADR(msgSend), ADR('Type: HELP - Full list of commands$R$N'));
			brsstrcat(ADR(msgSend), ADR('Type: INFO - In-depth view of gamemodes and general info$R$N'));
			brsstrcat(ADR(msgSend), ADR('Type: QUIT - QUITS AND LEAVES THE GAME$R$N$R$N>'));
	END_CASE
END_ACTION
