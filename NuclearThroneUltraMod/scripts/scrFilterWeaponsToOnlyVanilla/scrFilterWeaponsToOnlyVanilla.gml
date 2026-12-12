/// @description
function scrFilterWeaponsToOnlyVanilla(){
	var vanilla = scrVanillaWeapons();
	var total = array_length(wep_name);

	// Lookup so we don't search the list for every weapon
	var keep = array_create(total, false);
	keep[0] = true; // always keep the "nothing" weapon
	for (var v = 0; v < array_length(vanilla); v++)
	{
		if (vanilla[v] >= 0 && vanilla[v] < total)
			keep[vanilla[v]] = true;
	}

	// New arrays
	var newName = [], newType = [], newAuto = [], newLoad = [], newCost = [];
	var newSprt = [], newArea = [], newText = [], newSwap = [], newRad = [], newPopup = [];

	var pop_len = array_length(wep_popup);
	var j = 0;

	for (var i = 0; i < total; i++)
	{
		if (!keep[i]) continue;

		newName[j]  = wep_name[i];
		newType[j]  = wep_type[i];
		newAuto[j]  = wep_auto[i];
		newLoad[j]  = wep_load[i];
		newCost[j]  = wep_cost[i];
		newSprt[j]  = wep_sprt[i];
		newArea[j]  = wep_area[i];
		newText[j]  = wep_text[i];
		newSwap[j]  = wep_swap[i];
		newRad[j]   = wep_rad[i];
		newPopup[j] = (i < pop_len && is_string(wep_popup[i])) ? wep_popup[i] : "";

		j++;
	}

	// Replace the full arrays with the vanilla-only ones
	wep_name  = newName;
	wep_type  = newType;
	wep_auto  = newAuto;
	wep_load  = newLoad;
	wep_cost  = newCost;
	wep_sprt  = newSprt;
	wep_area  = newArea;
	wep_text  = newText;
	wep_swap  = newSwap;
	wep_rad   = newRad;
	wep_popup = newPopup;
	
	maxwep = array_length(wep_name)-1;
	debug("This maxwep: ", maxwep);
	debug("UBERCONT maxwep: ", UberCont.maxwep);
}