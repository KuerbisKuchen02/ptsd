{10.5.0.3374}
{Enterprise Dynamics startup information}

if(StartingED, SoftStartED([]));


{Model information}

AddLayer([Layout], 1, 1, 0);
AddLayer([Attractions], 1, 2, 1);
AddLayer([Paths], 1, 3, 2);


{Load required atoms}

StoreActiveAtom;
LoadAtomFromFile([Container], pDir([Atoms\BASIC MODELING\Container.atm]));
LoadAtomFromFile([Accumulating Conveyor], pDir([Atoms\TRANSPORT\CONVEYORS\ACCUMULATING\Accumulating Conveyor.atm]));
LoadAtomFromFile([Textbox], pDir([Atoms\VISUALIZATION\Textbox.atm]));
RestoreActiveAtom;


{Atom: Copy of Intersection3In}

sets;
AtomByName([Accumulating Conveyor], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Accumulating Conveyor'. Inheriting from BaseClass.]));
CreateAtom(a, s, [Copy of Intersection3In], 1, false);
SetExprAtt([Speed], [1]);
SetExprAtt([TravelTimeC], [Length / Speed]);
SetAtt([TempMaxLoc], 9);
SetExprAtt([CurLoc], [Min(TempMaxLoc, Speed * (Time - EntryTime(cs)))]);
SetAtt([ExitTime], 0);
SetAtt([CurContent], 0);
SetExprAtt([Length], [If(Elevation <> 0,   Hor_Length / Cos(Angle), Hor_Length)]);
SetExprAtt([SendTo], [{.Min(NrOC(c), NrOC(c) + 1 - IndexMatch(NrOC(c), 1, OCReady(NrOC(c) + 1 - Count, c)))|2. An open channel (First channel first): search, starting from the first channel, and send to the first open channel found..}Min(NrOC(c), NrOC(c) + 1 - IndexMatch(NrOC(c), 1, OCReady(NrOC(c) + 1 - Count, c)))]);
SetAtt([TimeOfEntry], 0);
SetAtt([ExitLength], 1);
SetExprAtt([CalcLocations], [If(Content(c) <> 0,   Do(   TempMaxLoc :=Min(Length, +((Length - ExitLength), (Speed * (Time - ExitTime)))),   ForAtomLayerUnder(c, Do(     Setcs,     SetLoc(-(*(Display_Factor, CurLoc), xSize(cs)), /(-(ySize(c), ySize(cs)), 2), +(zSize(c), *(/(CurLoc, /(If(Use_Physical, xSize(c), Input_Length), xSize(c))), Sin(Angle))), cs),     SetAtt(3, -(TempMaxLoc, ProductSpacing(SpacingRule, xSize(cs), Spacing)), c)    )   )  ) )]);
SetExprAtt([EntryTrigger], [0]);
SetAtt([Capacity], 10000);
SetAtt([SpacingRule], 1);
SetExprAtt([Spacing], [0]);
SetExprAtt([ExitTrigger], [0]);
SetAtt([Use_Physical], 1);
SetAtt([Input_Length], 3);
SetAtt([Display_Factor], 1);
SetAtt([Leg_Supports], 2);
SetExprAtt([Elevation], [0]);
SetExprAtt([Angle], [ArcTan(Elevation / Hor_Length)]);
SetExprAtt([Hor_Length], [If(Use_Physical, xSize(c),    Input_Length)]);
SetAtt([IsConveyor], 5);
SetAtt([Transparency], 0);
SetAtomSettings([], 11249415, 1072);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\conveyor.bmp]), [conveyor]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\AccumulatingConveyor.ico]));
Set(DdbRec, [>legdist:3.]);
SetChannels(1, 1);
SetChannelRanges(1, 255, 1, 255);
SetLoadAtomID(11);
SetChannelRequestCount(1, 0, true, false, 0, 0, [], []);
SetLoc(92, 133, 0);
SetSize(3, 1, 1);
Set(RotationAs, 270);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(13);
ExecLateInit;


{Atom: Copy of Intersection3Out}

sets;
AtomByName([Accumulating Conveyor], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Accumulating Conveyor'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Intersection3Out], 1, false);
SetExprAtt([Speed], [1]);
SetExprAtt([TravelTimeC], [Length / Speed]);
SetAtt([TempMaxLoc], 9);
SetExprAtt([CurLoc], [Min(TempMaxLoc, Speed * (Time - EntryTime(cs)))]);
SetAtt([ExitTime], 0);
SetAtt([CurContent], 0);
SetExprAtt([Length], [If(Elevation <> 0,   Hor_Length / Cos(Angle), Hor_Length)]);
SetExprAtt([SendTo], [{.~1|~1~.}1]);
SetAtt([TimeOfEntry], 0);
SetAtt([ExitLength], 1);
SetExprAtt([CalcLocations], [If(Content(c) <> 0,   Do(   TempMaxLoc :=Min(Length, +((Length - ExitLength), (Speed * (Time - ExitTime)))),   ForAtomLayerUnder(c, Do(     Setcs,     SetLoc(-(*(Display_Factor, CurLoc), xSize(cs)), /(-(ySize(c), ySize(cs)), 2), +(zSize(c), *(/(CurLoc, /(If(Use_Physical, xSize(c), Input_Length), xSize(c))), Sin(Angle))), cs),     SetAtt(3, -(TempMaxLoc, ProductSpacing(SpacingRule, xSize(cs), Spacing)), c)    )   )  ) )]);
SetExprAtt([EntryTrigger], [0]);
SetAtt([Capacity], 10000);
SetAtt([SpacingRule], 1);
SetExprAtt([Spacing], [0]);
SetExprAtt([ExitTrigger], [0]);
SetAtt([Use_Physical], 1);
SetAtt([Input_Length], 3);
SetAtt([Display_Factor], 1);
SetAtt([Leg_Supports], 2);
SetExprAtt([Elevation], [0]);
SetExprAtt([Angle], [ArcTan(Elevation / Hor_Length)]);
SetExprAtt([Hor_Length], [If(Use_Physical, xSize(c),    Input_Length)]);
SetAtt([IsConveyor], 5);
SetAtt([Transparency], 0);
SetAtomSettings([], 11249415, 1072);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\conveyor.bmp]), [conveyor]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\AccumulatingConveyor.ico]));
Set(DdbRec, [>legdist:3.]);
SetChannels(1, 1);
SetChannelRanges(1, 255, 1, 255);
SetLoadAtomID(12);
SetChannelRequestCount(1, 0, true, false, 0, 0, [], []);
SetLoc(91, 130, 0);
SetSize(3, 1, 1);
Set(RotationAs, 90);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(13);
ExecLateInit;


{Atom: Copy of Intersection4In}

sets;
AtomByName([Accumulating Conveyor], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Accumulating Conveyor'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Intersection4In], 1, false);
SetExprAtt([Speed], [1]);
SetExprAtt([TravelTimeC], [Length / Speed]);
SetAtt([TempMaxLoc], 8);
SetExprAtt([CurLoc], [Min(TempMaxLoc, Speed * (Time - EntryTime(cs)))]);
SetAtt([ExitTime], 0);
SetAtt([CurContent], 0);
SetExprAtt([Length], [If(Elevation <> 0,   Hor_Length / Cos(Angle), Hor_Length)]);
SetExprAtt([SendTo], [{.~1|~1~.}1]);
SetAtt([TimeOfEntry], 0);
SetAtt([ExitLength], 1);
SetExprAtt([CalcLocations], [If(Content(c) <> 0,   Do(   TempMaxLoc :=Min(Length, +((Length - ExitLength), (Speed * (Time - ExitTime)))),   ForAtomLayerUnder(c, Do(     Setcs,     SetLoc(-(*(Display_Factor, CurLoc), xSize(cs)), /(-(ySize(c), ySize(cs)), 2), +(zSize(c), *(/(CurLoc, /(If(Use_Physical, xSize(c), Input_Length), xSize(c))), Sin(Angle))), cs),     SetAtt(3, -(TempMaxLoc, ProductSpacing(SpacingRule, xSize(cs), Spacing)), c)    )   )  ) )]);
SetExprAtt([EntryTrigger], [0]);
SetAtt([Capacity], 10000);
SetAtt([SpacingRule], 1);
SetExprAtt([Spacing], [0]);
SetExprAtt([ExitTrigger], [0]);
SetAtt([Use_Physical], 1);
SetAtt([Input_Length], 3);
SetAtt([Display_Factor], 1);
SetAtt([Leg_Supports], 2);
SetExprAtt([Elevation], [0]);
SetExprAtt([Angle], [ArcTan(Elevation / Hor_Length)]);
SetExprAtt([Hor_Length], [If(Use_Physical, xSize(c),    Input_Length)]);
SetAtt([IsConveyor], 5);
SetAtt([Transparency], 0);
SetAtomSettings([], 11249415, 1072);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\conveyor.bmp]), [conveyor]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\AccumulatingConveyor.ico]));
Set(DdbRec, [>legdist:3.]);
SetChannels(1, 1);
SetChannelRanges(1, 255, 1, 255);
SetLoadAtomID(13);
SetChannelRequestCount(1, 0, true, false, 0, 0, [], []);
SetLoc(86, 128, 0);
SetSize(3, 1, 1);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(13);
ExecLateInit;


{Atom: Copy of Intersection4Out}

sets;
AtomByName([Accumulating Conveyor], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Accumulating Conveyor'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Intersection4Out], 1, false);
SetExprAtt([Speed], [1]);
SetExprAtt([TravelTimeC], [Length / Speed]);
SetAtt([TempMaxLoc], 8.99999999999932);
SetExprAtt([CurLoc], [Min(TempMaxLoc, Speed * (Time - EntryTime(cs)))]);
SetAtt([ExitTime], 0);
SetAtt([CurContent], 0);
SetExprAtt([Length], [If(Elevation <> 0,   Hor_Length / Cos(Angle), Hor_Length)]);
SetExprAtt([SendTo], [{.~1|~1~.}1]);
SetAtt([TimeOfEntry], 0);
SetAtt([ExitLength], 1);
SetExprAtt([CalcLocations], [If(Content(c) <> 0,   Do(   TempMaxLoc :=Min(Length, +((Length - ExitLength), (Speed * (Time - ExitTime)))),   ForAtomLayerUnder(c, Do(     Setcs,     SetLoc(-(*(Display_Factor, CurLoc), xSize(cs)), /(-(ySize(c), ySize(cs)), 2), +(zSize(c), *(/(CurLoc, /(If(Use_Physical, xSize(c), Input_Length), xSize(c))), Sin(Angle))), cs),     SetAtt(3, -(TempMaxLoc, ProductSpacing(SpacingRule, xSize(cs), Spacing)), c)    )   )  ) )]);
SetExprAtt([EntryTrigger], [0]);
SetAtt([Capacity], 10000);
SetAtt([SpacingRule], 1);
SetExprAtt([Spacing], [0]);
SetExprAtt([ExitTrigger], [0]);
SetAtt([Use_Physical], 1);
SetAtt([Input_Length], 3);
SetAtt([Display_Factor], 1);
SetAtt([Leg_Supports], 2);
SetExprAtt([Elevation], [0]);
SetExprAtt([Angle], [ArcTan(Elevation / Hor_Length)]);
SetExprAtt([Hor_Length], [If(Use_Physical, xSize(c),    Input_Length)]);
SetAtt([IsConveyor], 5);
SetAtt([Transparency], 0);
SetAtomSettings([], 11249415, 1072);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\conveyor.bmp]), [conveyor]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\AccumulatingConveyor.ico]));
Set(DdbRec, [>legdist:3.]);
SetChannels(1, 1);
SetChannelRanges(1, 255, 1, 255);
SetLoadAtomID(14);
SetChannelRequestCount(1, 0, true, false, 0, 0, [], []);
SetLoc(89, 127, 0);
SetSize(3, 1, 1);
Set(RotationAs, 180);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(13);
ExecLateInit;


{Atom: Copy of Intersection1In}

sets;
AtomByName([Accumulating Conveyor], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Accumulating Conveyor'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Intersection1In], 1, false);
SetExprAtt([Speed], [1]);
SetExprAtt([TravelTimeC], [Length / Speed]);
SetAtt([TempMaxLoc], 7);
SetExprAtt([CurLoc], [Min(TempMaxLoc, Speed * (Time - EntryTime(cs)))]);
SetAtt([ExitTime], 0);
SetAtt([CurContent], 0);
SetExprAtt([Length], [If(Elevation <> 0,   Hor_Length / Cos(Angle), Hor_Length)]);
SetExprAtt([SendTo], [{.~1|~1~.}1]);
SetAtt([TimeOfEntry], 0);
SetAtt([ExitLength], 1);
SetExprAtt([CalcLocations], [If(Content(c) <> 0,   Do(   TempMaxLoc :=Min(Length, +((Length - ExitLength), (Speed * (Time - ExitTime)))),   ForAtomLayerUnder(c, Do(     Setcs,     SetLoc(-(*(Display_Factor, CurLoc), xSize(cs)), /(-(ySize(c), ySize(cs)), 2), +(zSize(c), *(/(CurLoc, /(If(Use_Physical, xSize(c), Input_Length), xSize(c))), Sin(Angle))), cs),     SetAtt(3, -(TempMaxLoc, ProductSpacing(SpacingRule, xSize(cs), Spacing)), c)    )   )  ) )]);
SetExprAtt([EntryTrigger], [0]);
SetAtt([Capacity], 10000);
SetAtt([SpacingRule], 1);
SetExprAtt([Spacing], [0]);
SetExprAtt([ExitTrigger], [0]);
SetAtt([Use_Physical], 1);
SetAtt([Input_Length], 3);
SetAtt([Display_Factor], 1);
SetAtt([Leg_Supports], 2);
SetExprAtt([Elevation], [0]);
SetExprAtt([Angle], [ArcTan(Elevation / Hor_Length)]);
SetExprAtt([Hor_Length], [If(Use_Physical, xSize(c),    Input_Length)]);
SetAtt([IsConveyor], 5);
SetAtt([Transparency], 0);
SetAtomSettings([], 11249415, 1072);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\conveyor.bmp]), [conveyor]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\AccumulatingConveyor.ico]));
Set(DdbRec, [>legdist:3.]);
SetChannels(1, 1);
SetChannelRanges(1, 255, 1, 255);
SetLoadAtomID(15);
SetChannelRequestCount(1, 0, true, false, 0, 0, [], []);
SetLoc(91, 122, 0);
SetSize(3, 1, 1);
Set(RotationAs, 90);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(13);
ExecLateInit;


{Atom: Copy of Intersection1Out}

sets;
AtomByName([Accumulating Conveyor], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Accumulating Conveyor'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Intersection1Out], 1, false);
SetExprAtt([Speed], [1]);
SetExprAtt([TravelTimeC], [Length / Speed]);
SetAtt([TempMaxLoc], 8);
SetExprAtt([CurLoc], [Min(TempMaxLoc, Speed * (Time - EntryTime(cs)))]);
SetAtt([ExitTime], 0);
SetAtt([CurContent], 0);
SetExprAtt([Length], [If(Elevation <> 0,   Hor_Length / Cos(Angle), Hor_Length)]);
SetExprAtt([SendTo], [{.Min(NrOC(c), NrOC(c) + 1 - IndexMatch(NrOC(c), 1, OCReady(NrOC(c) + 1 - Count, c)))|2. An open channel (First channel first): search, starting from the first channel, and send to the first open channel found..}Min(NrOC(c), NrOC(c) + 1 - IndexMatch(NrOC(c), 1, OCReady(NrOC(c) + 1 - Count, c)))]);
SetAtt([TimeOfEntry], 0);
SetAtt([ExitLength], 1);
SetExprAtt([CalcLocations], [If(Content(c) <> 0,   Do(   TempMaxLoc :=Min(Length, +((Length - ExitLength), (Speed * (Time - ExitTime)))),   ForAtomLayerUnder(c, Do(     Setcs,     SetLoc(-(*(Display_Factor, CurLoc), xSize(cs)), /(-(ySize(c), ySize(cs)), 2), +(zSize(c), *(/(CurLoc, /(If(Use_Physical, xSize(c), Input_Length), xSize(c))), Sin(Angle))), cs),     SetAtt(3, -(TempMaxLoc, ProductSpacing(SpacingRule, xSize(cs), Spacing)), c)    )   )  ) )]);
SetExprAtt([EntryTrigger], [0]);
SetAtt([Capacity], 10000);
SetAtt([SpacingRule], 1);
SetExprAtt([Spacing], [0]);
SetExprAtt([ExitTrigger], [0]);
SetAtt([Use_Physical], 1);
SetAtt([Input_Length], 3);
SetAtt([Display_Factor], 1);
SetAtt([Leg_Supports], 2);
SetExprAtt([Elevation], [0]);
SetExprAtt([Angle], [ArcTan(Elevation / Hor_Length)]);
SetExprAtt([Hor_Length], [If(Use_Physical, xSize(c),    Input_Length)]);
SetAtt([IsConveyor], 5);
SetAtt([Transparency], 0);
SetAtomSettings([], 11249415, 1072);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\conveyor.bmp]), [conveyor]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\AccumulatingConveyor.ico]));
Set(DdbRec, [>legdist:3.]);
SetChannels(1, 1);
SetChannelRanges(1, 255, 1, 255);
SetLoadAtomID(16);
SetChannelRequestCount(1, 0, true, false, 0, 0, [], []);
SetLoc(92, 125, 0);
SetSize(3, 1, 1);
Set(RotationAs, 270);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(13);
ExecLateInit;


{Atom: Copy of Intersection2In}

sets;
AtomByName([Accumulating Conveyor], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Accumulating Conveyor'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Intersection2In], 1, false);
SetExprAtt([Speed], [1]);
SetExprAtt([TravelTimeC], [Length / Speed]);
SetAtt([TempMaxLoc], 8);
SetExprAtt([CurLoc], [Min(TempMaxLoc, Speed * (Time - EntryTime(cs)))]);
SetAtt([ExitTime], 0);
SetAtt([CurContent], 0);
SetExprAtt([Length], [If(Elevation <> 0,   Hor_Length / Cos(Angle), Hor_Length)]);
SetExprAtt([SendTo], [{.~1|~1~.}1]);
SetAtt([TimeOfEntry], 0);
SetAtt([ExitLength], 1);
SetExprAtt([CalcLocations], [If(Content(c) <> 0,   Do(   TempMaxLoc :=Min(Length, +((Length - ExitLength), (Speed * (Time - ExitTime)))),   ForAtomLayerUnder(c, Do(     Setcs,     SetLoc(-(*(Display_Factor, CurLoc), xSize(cs)), /(-(ySize(c), ySize(cs)), 2), +(zSize(c), *(/(CurLoc, /(If(Use_Physical, xSize(c), Input_Length), xSize(c))), Sin(Angle))), cs),     SetAtt(3, -(TempMaxLoc, ProductSpacing(SpacingRule, xSize(cs), Spacing)), c)    )   )  ) )]);
SetExprAtt([EntryTrigger], [0]);
SetAtt([Capacity], 10000);
SetAtt([SpacingRule], 1);
SetExprAtt([Spacing], [0]);
SetExprAtt([ExitTrigger], [0]);
SetAtt([Use_Physical], 1);
SetAtt([Input_Length], 3);
SetAtt([Display_Factor], 1);
SetAtt([Leg_Supports], 2);
SetExprAtt([Elevation], [0]);
SetExprAtt([Angle], [ArcTan(Elevation / Hor_Length)]);
SetExprAtt([Hor_Length], [If(Use_Physical, xSize(c),    Input_Length)]);
SetAtt([IsConveyor], 5);
SetAtt([Transparency], 0);
SetAtomSettings([], 11249415, 1072);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\conveyor.bmp]), [conveyor]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\AccumulatingConveyor.ico]));
Set(DdbRec, [>legdist:3.]);
SetChannels(1, 1);
SetChannelRanges(1, 255, 1, 255);
SetLoadAtomID(17);
SetChannelRequestCount(1, 0, true, false, 0, 0, [], []);
SetLoc(97, 127, 0);
SetSize(3, 1, 1);
Set(RotationAs, 180);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(13);
ExecLateInit;


{Atom: Copy of Intersection2Out}

sets;
AtomByName([Accumulating Conveyor], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Accumulating Conveyor'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Intersection2Out], 1, false);
SetExprAtt([Speed], [1]);
SetExprAtt([TravelTimeC], [Length / Speed]);
SetAtt([TempMaxLoc], 8);
SetExprAtt([CurLoc], [Min(TempMaxLoc, Speed * (Time - EntryTime(cs)))]);
SetAtt([ExitTime], 0);
SetAtt([CurContent], 0);
SetExprAtt([Length], [If(Elevation <> 0,   Hor_Length / Cos(Angle), Hor_Length)]);
SetExprAtt([SendTo], [{.~1|~1~.}1]);
SetAtt([TimeOfEntry], 0);
SetAtt([ExitLength], 1);
SetExprAtt([CalcLocations], [If(Content(c) <> 0,   Do(   TempMaxLoc :=Min(Length, +((Length - ExitLength), (Speed * (Time - ExitTime)))),   ForAtomLayerUnder(c, Do(     Setcs,     SetLoc(-(*(Display_Factor, CurLoc), xSize(cs)), /(-(ySize(c), ySize(cs)), 2), +(zSize(c), *(/(CurLoc, /(If(Use_Physical, xSize(c), Input_Length), xSize(c))), Sin(Angle))), cs),     SetAtt(3, -(TempMaxLoc, ProductSpacing(SpacingRule, xSize(cs), Spacing)), c)    )   )  ) )]);
SetExprAtt([EntryTrigger], [0]);
SetAtt([Capacity], 10000);
SetAtt([SpacingRule], 1);
SetExprAtt([Spacing], [0]);
SetExprAtt([ExitTrigger], [0]);
SetAtt([Use_Physical], 1);
SetAtt([Input_Length], 3);
SetAtt([Display_Factor], 1);
SetAtt([Leg_Supports], 2);
SetExprAtt([Elevation], [0]);
SetExprAtt([Angle], [ArcTan(Elevation / Hor_Length)]);
SetExprAtt([Hor_Length], [If(Use_Physical, xSize(c),    Input_Length)]);
SetAtt([IsConveyor], 5);
SetAtt([Transparency], 0);
SetAtomSettings([], 11249415, 1072);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\conveyor.bmp]), [conveyor]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\AccumulatingConveyor.ico]));
Set(DdbRec, [>legdist:3.]);
SetChannels(1, 1);
SetChannelRanges(1, 255, 1, 255);
SetLoadAtomID(18);
SetChannelRequestCount(1, 0, true, false, 0, 0, [], []);
SetLoc(94, 128, 0);
SetSize(3, 1, 1);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(13);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Textbox10 (1) (2)}

sets;
AtomByName([Textbox], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Textbox'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Textbox10 (1) (2)], 1, false);
SetTextAtt([Text], [2]);
SetAtt([TextColor], 1);
SetAtt([BackgroundColor], 16777215);
SetAtt([FontSize], 1);
SetExprAtt([Font], [4DS[[Arial]]4DS]);
SetAtt([FontScale], 5);
SetAtt([Italic], 0);
SetAtt([Pitch], 0);
SetAtt([xPitch], -45);
SetAtt([zPitch], 0);
SetAtt([3DEnabled], 0);
SetAtt([3DFontSize], 1);
SetAtt([2DEnabled], 1);
SetAtt([TextScript], 0);
SetAtomSettings([], 15, 8224);
Set(Icon(a), 
	RegisterIcon(pDir([media\images\default.jpg]), [default]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Textbox.ico]));
SetChannels(1, 0);
SetChannelRanges(1, 1, 0, 0);
SetLoadAtomID(19);
SetLoc(93, 127, 1);
SetSize(1, 1, 0);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Textbox10 (1) (2) (1)}

sets;
AtomByName([Textbox], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Textbox'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Textbox10 (1) (2) (1)], 1, false);
SetTextAtt([Text], [1]);
SetAtt([TextColor], 1);
SetAtt([BackgroundColor], 16777215);
SetAtt([FontSize], 1);
SetExprAtt([Font], [4DS[[Arial]]4DS]);
SetAtt([FontScale], 5);
SetAtt([Italic], 0);
SetAtt([Pitch], 0);
SetAtt([xPitch], -45);
SetAtt([zPitch], 0);
SetAtt([3DEnabled], 0);
SetAtt([3DFontSize], 1);
SetAtt([2DEnabled], 1);
SetAtt([TextScript], 0);
SetAtomSettings([], 15, 8224);
Set(Icon(a), 
	RegisterIcon(pDir([media\images\default.jpg]), [default]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Textbox.ico]));
SetChannels(1, 0);
SetChannelRanges(1, 1, 0, 0);
SetLoadAtomID(20);
SetLoc(91, 125, 1);
SetSize(1, 1, 0);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Textbox10 (1)}

sets;
AtomByName([Textbox], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Textbox'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Textbox10 (1)], 1, false);
SetTextAtt([Text], [4]);
SetAtt([TextColor], 1);
SetAtt([BackgroundColor], 16777215);
SetAtt([FontSize], 1);
SetExprAtt([Font], [4DS[[Arial]]4DS]);
SetAtt([FontScale], 5);
SetAtt([Italic], 0);
SetAtt([Pitch], 0);
SetAtt([xPitch], -45);
SetAtt([zPitch], 0);
SetAtt([3DEnabled], 0);
SetAtt([3DFontSize], 1);
SetAtt([2DEnabled], 1);
SetAtt([TextScript], 0);
SetAtomSettings([], 15, 8224);
Set(Icon(a), 
	RegisterIcon(pDir([media\images\default.jpg]), [default]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Textbox.ico]));
SetChannels(1, 0);
SetChannelRanges(1, 1, 0, 0);
SetLoadAtomID(21);
SetLoc(89, 127, 1);
SetSize(1, 1, 0);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Textbox10 (1) (1)}

sets;
AtomByName([Textbox], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Textbox'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Textbox10 (1) (1)], 1, false);
SetTextAtt([Text], [3]);
SetAtt([TextColor], 1);
SetAtt([BackgroundColor], 16777215);
SetAtt([FontSize], 1);
SetExprAtt([Font], [4DS[[Arial]]4DS]);
SetAtt([FontScale], 5);
SetAtt([Italic], 0);
SetAtt([Pitch], 0);
SetAtt([xPitch], -45);
SetAtt([zPitch], 0);
SetAtt([3DEnabled], 0);
SetAtt([3DFontSize], 1);
SetAtt([2DEnabled], 1);
SetAtt([TextScript], 0);
SetAtomSettings([], 15, 8224);
Set(Icon(a), 
	RegisterIcon(pDir([media\images\default.jpg]), [default]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Textbox.ico]));
SetChannels(1, 0);
SetChannelRanges(1, 1, 0, 0);
SetLoadAtomID(22);
SetLoc(91, 129, 1);
SetSize(1, 1, 0);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Intersection}

sets;
AtomByName([Accumulating Conveyor], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Accumulating Conveyor'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Intersection], 1, false);
SetExprAtt([Speed], [1]);
SetExprAtt([TravelTimeC], [Length / Speed]);
SetAtt([TempMaxLoc], 0);
SetExprAtt([CurLoc], [Min(TempMaxLoc, Speed * (Time - EntryTime(cs)))]);
SetAtt([ExitTime], 0);
SetAtt([CurContent], 0);
SetExprAtt([Length], [If(Elevation <> 0,   Hor_Length / Cos(Angle), Hor_Length)]);
SetExprAtt([SendTo], [{.~1|~search()~.}search()]);
SetAtt([TimeOfEntry], 0);
SetAtt([ExitLength], 1);
SetExprAtt([CalcLocations], [If(Content(c) <> 0,   Do(   TempMaxLoc :=Min(Length, +((Length - ExitLength), (Speed * (Time - ExitTime)))),   ForAtomLayerUnder(c, Do(     Setcs,     SetLoc(-(*(Display_Factor, CurLoc), xSize(cs)), /(-(ySize(c), ySize(cs)), 2), +(zSize(c), *(/(CurLoc, /(If(Use_Physical, xSize(c), Input_Length), xSize(c))), Sin(Angle))), cs),     SetAtt(3, -(TempMaxLoc, ProductSpacing(SpacingRule, xSize(cs), Spacing)), c)    )   )  ) )]);
SetExprAtt([EntryTrigger], [0]);
SetAtt([Capacity], 10000);
SetAtt([SpacingRule], 1);
SetExprAtt([Spacing], [0]);
SetExprAtt([ExitTrigger], [0]);
SetAtt([Use_Physical], 1);
SetAtt([Input_Length], 1);
SetAtt([Display_Factor], 1);
SetAtt([Leg_Supports], 1);
SetExprAtt([Elevation], [0]);
SetExprAtt([Angle], [ArcTan(Elevation / Hor_Length)]);
SetExprAtt([Hor_Length], [If(Use_Physical, xSize(c),    Input_Length)]);
SetAtt([IsConveyor], 5);
SetAtt([Transparency], 0);
SetAtomSettings([], 11249415, 1072);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\conveyor.bmp]), [conveyor]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\AccumulatingConveyor.ico]));
Set(DdbRec, [>legdist:3.]);
SetChannels(4, 4);
SetChannelRanges(1, 255, 1, 255);
SetLoadAtomID(23);
SetChannelRequestCount(1, 0, true, false, 0, 0, [], []);
SetChannelRequestCount(2, 0, true, false, 0, 0, [], []);
SetChannelRequestCount(3, 0, true, false, 0, 0, [], []);
SetChannelRequestCount(4, 0, true, false, 0, 0, [], []);
SetLoc(91, 127, 0);
SetSize(1, 1, 1);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(13);
ExecLateInit;


{Atom: Container27}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Container27], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8454143, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(24);
SetLoc(99, 107, 0);
SetSize(14, 6, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Container27}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Container27], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(26);
SetLoc(52, -41, 0);
SetSize(17, 72, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Container27}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Container27], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(28);
SetLoc(99, 114, 0);
SetSize(14, 6, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Gewässer Text}

sets;
AtomByName([Textbox], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Textbox'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Gewässer Text], 1, false);
SetTextAtt([Text], [Gewässer]);
SetAtt([TextColor], 0);
SetAtt([BackgroundColor], 16765864);
SetAtt([FontSize], 1);
SetExprAtt([Font], [4DS[[Arial]]4DS]);
SetAtt([FontScale], 5);
SetAtt([Italic], 0);
SetAtt([Pitch], 0);
SetAtt([xPitch], -45);
SetAtt([zPitch], 0);
SetAtt([3DEnabled], 0);
SetAtt([3DFontSize], 1);
SetAtt([2DEnabled], 1);
SetAtt([TextScript], 0);
SetAtomSettings([], 15, 8224);
Set(Icon(a), 
	RegisterIcon(pDir([media\images\default.jpg]), [default]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Textbox.ico]));
SetChannels(1, 0);
SetChannelRanges(1, 1, 0, 0);
SetLoadAtomID(29);
SetLoc(103, 116, 1);
SetSize(6, 2, 0);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Container27}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Container27], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 11249415, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(34);
SetLoc(99, 121, 0);
SetSize(14, 7, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Container27}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Container27], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(39);
SetLoc(99, 129, 0);
SetSize(14, 7, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Accumulating Conveyor30 (1) (1)}

sets;
AtomByName([Accumulating Conveyor], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Accumulating Conveyor'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Accumulating Conveyor30 (1) (1)], 1, false);
SetExprAtt([Speed], [1]);
SetExprAtt([TravelTimeC], [Length / Speed]);
SetAtt([TempMaxLoc], 0);
SetExprAtt([CurLoc], [Min(TempMaxLoc, Speed * (Time - EntryTime(cs)))]);
SetAtt([ExitTime], 0);
SetAtt([CurContent], 0);
SetExprAtt([Length], [If(Elevation <> 0,   Hor_Length / Cos(Angle), Hor_Length)]);
SetExprAtt([SendTo], [{.~1|~1~.}1]);
SetAtt([TimeOfEntry], 0);
SetAtt([ExitLength], 0);
SetExprAtt([CalcLocations], [If(Content(c) <> 0,   Do(   TempMaxLoc :=Min(Length, +((Length - ExitLength), (Speed * (Time - ExitTime)))),   ForAtomLayerUnder(c, Do(     Setcs,     SetLoc(-(*(Display_Factor, CurLoc), xSize(cs)), /(-(ySize(c), ySize(cs)), 2), +(zSize(c), *(/(CurLoc, /(If(Use_Physical, xSize(c), Input_Length), xSize(c))), Sin(Angle))), cs),     SetAtt(3, -(TempMaxLoc, ProductSpacing(SpacingRule, xSize(cs), Spacing)), c)    )   )  ) )]);
SetExprAtt([EntryTrigger], [0]);
SetAtt([Capacity], 10000);
SetAtt([SpacingRule], 1);
SetExprAtt([Spacing], [0]);
SetExprAtt([ExitTrigger], [0]);
SetAtt([Use_Physical], 1);
SetAtt([Input_Length], 10);
SetAtt([Display_Factor], 1);
SetAtt([Leg_Supports], 4);
SetExprAtt([Elevation], [0]);
SetExprAtt([Angle], [ArcTan(Elevation / Hor_Length)]);
SetExprAtt([Hor_Length], [If(Use_Physical, xSize(c),    Input_Length)]);
SetAtt([IsConveyor], 5);
SetAtt([Transparency], 0);
SetAtomSettings([], 11249415, 1072);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\conveyor.bmp]), [conveyor]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\AccumulatingConveyor.ico]));
Set(DdbRec, [>legdist:3.]);
SetChannels(1, 1);
SetChannelRanges(1, 255, 1, 255);
SetLoadAtomID(45);
SetLoc(86, 117, 0);
SetSize(10, 1, 1);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(13);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Accumulating Conveyor30 (1)}

sets;
AtomByName([Accumulating Conveyor], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Accumulating Conveyor'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Accumulating Conveyor30 (1)], 1, false);
SetExprAtt([Speed], [1]);
SetExprAtt([TravelTimeC], [Length / Speed]);
SetAtt([TempMaxLoc], 0);
SetExprAtt([CurLoc], [Min(TempMaxLoc, Speed * (Time - EntryTime(cs)))]);
SetAtt([ExitTime], 0);
SetAtt([CurContent], 0);
SetExprAtt([Length], [If(Elevation <> 0,   Hor_Length / Cos(Angle), Hor_Length)]);
SetExprAtt([SendTo], [{.~1|~1~.}1]);
SetAtt([TimeOfEntry], 0);
SetAtt([ExitLength], 0);
SetExprAtt([CalcLocations], [If(Content(c) <> 0,   Do(   TempMaxLoc :=Min(Length, +((Length - ExitLength), (Speed * (Time - ExitTime)))),   ForAtomLayerUnder(c, Do(     Setcs,     SetLoc(-(*(Display_Factor, CurLoc), xSize(cs)), /(-(ySize(c), ySize(cs)), 2), +(zSize(c), *(/(CurLoc, /(If(Use_Physical, xSize(c), Input_Length), xSize(c))), Sin(Angle))), cs),     SetAtt(3, -(TempMaxLoc, ProductSpacing(SpacingRule, xSize(cs), Spacing)), c)    )   )  ) )]);
SetExprAtt([EntryTrigger], [0]);
SetAtt([Capacity], 10000);
SetAtt([SpacingRule], 1);
SetExprAtt([Spacing], [0]);
SetExprAtt([ExitTrigger], [0]);
SetAtt([Use_Physical], 1);
SetAtt([Input_Length], 10);
SetAtt([Display_Factor], 1);
SetAtt([Leg_Supports], 4);
SetExprAtt([Elevation], [0]);
SetExprAtt([Angle], [ArcTan(Elevation / Hor_Length)]);
SetExprAtt([Hor_Length], [If(Use_Physical, xSize(c),    Input_Length)]);
SetAtt([IsConveyor], 5);
SetAtt([Transparency], 0);
SetAtomSettings([], 11249415, 1072);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\conveyor.bmp]), [conveyor]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\AccumulatingConveyor.ico]));
Set(DdbRec, [>legdist:3.]);
SetChannels(1, 1);
SetChannelRanges(1, 255, 1, 255);
SetLoadAtomID(46);
SetLoc(96, 116, 0);
SetSize(10, 1, 1);
Set(RotationAs, 180);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(13);
ExecLateInit;


{Atom: Copy of Copy of Accumulating Conveyor30 (1) (1)}

sets;
AtomByName([Accumulating Conveyor], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Accumulating Conveyor'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Accumulating Conveyor30 (1) (1)], 1, false);
SetExprAtt([Speed], [1]);
SetExprAtt([TravelTimeC], [Length / Speed]);
SetAtt([TempMaxLoc], 0);
SetExprAtt([CurLoc], [Min(TempMaxLoc, Speed * (Time - EntryTime(cs)))]);
SetAtt([ExitTime], 0);
SetAtt([CurContent], 0);
SetExprAtt([Length], [If(Elevation <> 0,   Hor_Length / Cos(Angle), Hor_Length)]);
SetExprAtt([SendTo], [{.~1|~1~.}1]);
SetAtt([TimeOfEntry], 0);
SetAtt([ExitLength], 0);
SetExprAtt([CalcLocations], [If(Content(c) <> 0,   Do(   TempMaxLoc :=Min(Length, +((Length - ExitLength), (Speed * (Time - ExitTime)))),   ForAtomLayerUnder(c, Do(     Setcs,     SetLoc(-(*(Display_Factor, CurLoc), xSize(cs)), /(-(ySize(c), ySize(cs)), 2), +(zSize(c), *(/(CurLoc, /(If(Use_Physical, xSize(c), Input_Length), xSize(c))), Sin(Angle))), cs),     SetAtt(3, -(TempMaxLoc, ProductSpacing(SpacingRule, xSize(cs), Spacing)), c)    )   )  ) )]);
SetExprAtt([EntryTrigger], [0]);
SetAtt([Capacity], 10000);
SetAtt([SpacingRule], 1);
SetExprAtt([Spacing], [0]);
SetExprAtt([ExitTrigger], [0]);
SetAtt([Use_Physical], 1);
SetAtt([Input_Length], 10);
SetAtt([Display_Factor], 1);
SetAtt([Leg_Supports], 4);
SetExprAtt([Elevation], [0]);
SetExprAtt([Angle], [ArcTan(Elevation / Hor_Length)]);
SetExprAtt([Hor_Length], [If(Use_Physical, xSize(c),    Input_Length)]);
SetAtt([IsConveyor], 5);
SetAtt([Transparency], 0);
SetAtomSettings([], 11249415, 1072);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\conveyor.bmp]), [conveyor]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\AccumulatingConveyor.ico]));
Set(DdbRec, [>legdist:3.]);
SetChannels(1, 1);
SetChannelRanges(1, 255, 1, 255);
SetLoadAtomID(47);
SetLoc(82, 115, 0);
SetSize(10, 1, 1);
Set(RotationAs, 90);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(13);
ExecLateInit;


{Atom: Copy of Copy of Copy of Accumulating Conveyor30 (2)}

sets;
AtomByName([Accumulating Conveyor], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Accumulating Conveyor'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Accumulating Conveyor30 (2)], 1, false);
SetExprAtt([Speed], [1]);
SetExprAtt([TravelTimeC], [Length / Speed]);
SetAtt([TempMaxLoc], 0);
SetExprAtt([CurLoc], [Min(TempMaxLoc, Speed * (Time - EntryTime(cs)))]);
SetAtt([ExitTime], 0);
SetAtt([CurContent], 0);
SetExprAtt([Length], [If(Elevation <> 0,   Hor_Length / Cos(Angle), Hor_Length)]);
SetExprAtt([SendTo], [{.~1|~1~.}1]);
SetAtt([TimeOfEntry], 0);
SetAtt([ExitLength], 0);
SetExprAtt([CalcLocations], [If(Content(c) <> 0,   Do(   TempMaxLoc :=Min(Length, +((Length - ExitLength), (Speed * (Time - ExitTime)))),   ForAtomLayerUnder(c, Do(     Setcs,     SetLoc(-(*(Display_Factor, CurLoc), xSize(cs)), /(-(ySize(c), ySize(cs)), 2), +(zSize(c), *(/(CurLoc, /(If(Use_Physical, xSize(c), Input_Length), xSize(c))), Sin(Angle))), cs),     SetAtt(3, -(TempMaxLoc, ProductSpacing(SpacingRule, xSize(cs), Spacing)), c)    )   )  ) )]);
SetExprAtt([EntryTrigger], [0]);
SetAtt([Capacity], 10000);
SetAtt([SpacingRule], 1);
SetExprAtt([Spacing], [0]);
SetExprAtt([ExitTrigger], [0]);
SetAtt([Use_Physical], 1);
SetAtt([Input_Length], 10);
SetAtt([Display_Factor], 1);
SetAtt([Leg_Supports], 4);
SetExprAtt([Elevation], [0]);
SetExprAtt([Angle], [ArcTan(Elevation / Hor_Length)]);
SetExprAtt([Hor_Length], [If(Use_Physical, xSize(c),    Input_Length)]);
SetAtt([IsConveyor], 5);
SetAtt([Transparency], 0);
SetAtomSettings([], 11249415, 1072);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\conveyor.bmp]), [conveyor]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\AccumulatingConveyor.ico]));
Set(DdbRec, [>legdist:3.]);
SetChannels(1, 1);
SetChannelRanges(1, 255, 1, 255);
SetLoadAtomID(48);
SetLoc(83, 125, 0);
SetSize(10, 1, 1);
Set(RotationAs, 270);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(13);
ExecLateInit;


{Atom: Copy of Copy of Copy of Container27 (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Container27 (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(71);
SetLoc(-8, 35, 0);
SetSize(17, 23, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Container27 (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Container27 (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(72);
SetLoc(16, 67, 0);
SetSize(31, 10, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(73);
SetLoc(55, 62, 0);
SetSize(14, 15, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(74);
SetLoc(9, 26, 0);
SetSize(38, 31, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(79);
SetLoc(27, -51, 0);
SetSize(9, 82, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Container27 (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Container27 (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8454143, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(101);
SetLoc(24, 38, 0);
SetSize(15, 15, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Attraktion Text}

sets;
AtomByName([Textbox], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Textbox'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Attraktion Text], 1, false);
SetTextAtt([Text], [Pferdekarussell]);
SetAtt([TextColor], 0);
SetAtt([BackgroundColor], 8454143);
SetAtt([FontSize], 1);
SetExprAtt([Font], [4DS[[Arial]]4DS]);
SetAtt([FontScale], 5);
SetAtt([Italic], 0);
SetAtt([Pitch], 0);
SetAtt([xPitch], -45);
SetAtt([zPitch], 0);
SetAtt([3DEnabled], 0);
SetAtt([3DFontSize], 1);
SetAtt([2DEnabled], 1);
SetAtt([TextScript], 0);
SetAtomSettings([], 15, 8224);
Set(Icon(a), 
	RegisterIcon(pDir([media\images\default.jpg]), [default]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Textbox.ico]));
SetChannels(1, 0);
SetChannelRanges(1, 1, 0, 0);
SetLoadAtomID(102);
SetLoc(27, 45, 1);
SetSize(6, 2, 0);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Attraktion Text}

sets;
AtomByName([Textbox], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Textbox'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Attraktion Text], 1, false);
SetTextAtt([Text], [Eingang]);
SetAtt([TextColor], 0);
SetAtt([BackgroundColor], 8421631);
SetAtt([FontSize], 1);
SetExprAtt([Font], [4DS[[Arial]]4DS]);
SetAtt([FontScale], 5);
SetAtt([Italic], 0);
SetAtt([Pitch], 0);
SetAtt([xPitch], -45);
SetAtt([zPitch], 0);
SetAtt([3DEnabled], 0);
SetAtt([3DFontSize], 1);
SetAtt([2DEnabled], 1);
SetAtt([TextScript], 0);
SetAtomSettings([], 15, 8224);
Set(Icon(a), 
	RegisterIcon(pDir([media\images\default.jpg]), [default]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Textbox.ico]));
SetChannels(1, 0);
SetChannelRanges(1, 1, 0, 0);
SetLoadAtomID(104);
SetLoc(29, 71, 1);
SetSize(6, 2, 0);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Container27 (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Container27 (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8454143, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(105);
SetLoc(47, 46, 0);
SetSize(9, 9, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Container27 (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Container27 (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8454143, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(108);
SetLoc(9, 41, 0);
SetSize(5, 9, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Attraktion Text (1)}

sets;
AtomByName([Textbox], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Textbox'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Attraktion Text (1)], 1, false);
SetTextAtt([Text], [Bolles Riesenrad]);
SetAtt([TextColor], 0);
SetAtt([BackgroundColor], 8454143);
SetAtt([FontSize], 1);
SetExprAtt([Font], [4DS[[Arial]]4DS]);
SetAtt([FontScale], 5);
SetAtt([Italic], 0);
SetAtt([Pitch], 0);
SetAtt([xPitch], -45);
SetAtt([zPitch], 0);
SetAtt([3DEnabled], 0);
SetAtt([3DFontSize], 1);
SetAtt([2DEnabled], 1);
SetAtt([TextScript], 0);
SetAtomSettings([], 15, 8224);
Set(Icon(a), 
	RegisterIcon(pDir([media\images\default.jpg]), [default]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Textbox.ico]));
SetChannels(1, 0);
SetChannelRanges(1, 1, 0, 0);
SetLoadAtomID(110);
SetLoc(6, 43, 1);
SetSize(6, 2, 0);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Container27 (4)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Container27 (4)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 6730675, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(111);
SetLoc(19, 57, 0);
SetSize(6, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Gebäude Text (1)}

sets;
AtomByName([Textbox], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Textbox'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Gebäude Text (1)], 1, false);
SetTextAtt([Text], [Gebäude]);
SetAtt([TextColor], 0);
SetAtt([BackgroundColor], 8421631);
SetAtt([FontSize], 1);
SetExprAtt([Font], [4DS[[Arial]]4DS]);
SetAtt([FontScale], 5);
SetAtt([Italic], 0);
SetAtt([Pitch], 0);
SetAtt([xPitch], -45);
SetAtt([zPitch], 0);
SetAtt([3DEnabled], 0);
SetAtt([3DFontSize], 1);
SetAtt([2DEnabled], 1);
SetAtt([TextScript], 0);
SetAtomSettings([], 15, 8224);
Set(Icon(a), 
	RegisterIcon(pDir([media\images\default.jpg]), [default]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Textbox.ico]));
SetChannels(1, 0);
SetChannelRanges(1, 1, 0, 0);
SetLoadAtomID(120);
SetLoc(58, 68, 1);
SetSize(6, 2, 0);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Attraktion Text (1) (1)}

sets;
AtomByName([Textbox], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Textbox'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Attraktion Text (1) (1)], 1, false);
SetTextAtt([Text], [Bolles Flugschule]);
SetAtt([TextColor], 0);
SetAtt([BackgroundColor], 8454143);
SetAtt([FontSize], 1);
SetExprAtt([Font], [4DS[[Arial]]4DS]);
SetAtt([FontScale], 5);
SetAtt([Italic], 0);
SetAtt([Pitch], 0);
SetAtt([xPitch], -45);
SetAtt([zPitch], 0);
SetAtt([3DEnabled], 0);
SetAtt([3DFontSize], 1);
SetAtt([2DEnabled], 1);
SetAtt([TextScript], 0);
SetAtomSettings([], 15, 8224);
Set(Icon(a), 
	RegisterIcon(pDir([media\images\default.jpg]), [default]));
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Textbox.ico]));
SetChannels(1, 0);
SetChannelRanges(1, 1, 0, 0);
SetLoadAtomID(400);
SetLoc(47, 50, 1);
SetSize(6, 2, 0);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Container27 (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Container27 (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(403);
SetLoc(0, -24, 0);
SetSize(27, 49, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(404);
SetLoc(47, 31, 0);
SetSize(22, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(405);
SetLoc(25, 58, 0);
SetSize(13, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(406);
SetLoc(38, 60, 0);
SetSize(9, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(407);
SetLoc(44, 57, 0);
SetSize(3, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(408);
SetLoc(16, 60, 0);
SetSize(9, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(409);
SetLoc(16, 57, 0);
SetSize(3, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (4)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (4)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 6730675, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(410);
SetLoc(38, 57, 0);
SetSize(6, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (4) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (4) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 6730675, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(411);
SetLoc(25, 57, 0);
SetSize(13, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(412);
SetLoc(25, 63, 0);
SetSize(13, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (4) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (4) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 6730675, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(413);
SetLoc(9, 63, 0);
SetSize(16, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 6730675, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(414);
SetLoc(38, 63, 0);
SetSize(9, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 6730675, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(415);
SetLoc(47, 34, 0);
SetSize(22, 9, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Container27 (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Container27 (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 5197647, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(416);
SetLoc(99, 137, 0);
SetSize(14, 7, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 5197647, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(417);
SetLoc(69, -37, 0);
SetSize(5, 114, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 5197647, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(418);
SetLoc(-38, 77, 0);
SetSize(112, 13, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(419);
SetLoc(30, 77, 0);
SetSize(3, 32, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(420);
SetLoc(27, 103, 0);
SetSize(3, 6, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Container27 (1) (4)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Container27 (1) (4)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(421);
SetLoc(-38, 65, 0);
SetSize(47, 12, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(422);
SetLoc(-38, 55, 0);
SetSize(18, 10, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(423);
SetLoc(-20, 58, 0);
SetSize(29, 7, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(424);
SetLoc(9, 66, 0);
SetSize(3, 11, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(425);
SetLoc(-38, 43, 0);
SetSize(6, 12, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(426);
SetLoc(-35, 35, 0);
SetSize(12, 8, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Container27 (2) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Container27 (2) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(427);
SetLoc(-5, -50, 0);
SetSize(18, 26, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(428);
SetLoc(-5, -118, 0);
SetSize(75, 67, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Container27 (2) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Container27 (2) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(429);
SetLoc(13, -43, 0);
SetSize(14, 19, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (2) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (2) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(430);
SetLoc(13, -44, 0);
SetSize(13, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(431);
SetLoc(13, -45, 0);
SetSize(12, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(432);
SetLoc(12, -46, 0);
SetSize(12, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(433);
SetLoc(11, -47, 0);
SetSize(12, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(434);
SetLoc(10, -48, 0);
SetSize(12, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(435);
SetLoc(9, -49, 0);
SetSize(12, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (4)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (4)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(436);
SetLoc(8, -50, 0);
SetSize(12, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(437);
SetLoc(-5, -51, 0);
SetSize(24, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(438);
SetLoc(-4, -52, 0);
SetSize(22, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(439);
SetLoc(-3, -53, 0);
SetSize(20, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(440);
SetLoc(-2, -54, 0);
SetSize(18, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(441);
SetLoc(-1, -55, 0);
SetSize(16, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(442);
SetLoc(0, -56, 0);
SetSize(14, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(443);
SetLoc(1, -57, 0);
SetSize(12, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(444);
SetLoc(2, -58, 0);
SetSize(10, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(445);
SetLoc(3, -59, 0);
SetSize(8, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(446);
SetLoc(4, -60, 0);
SetSize(6, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(447);
SetLoc(5, -61, 0);
SetSize(4, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Container27 (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Container27 (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(448);
SetLoc(9, 25, 0);
SetSize(18, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Container27 (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Container27 (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(449);
SetLoc(9, 26, 0);
SetSize(16, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(450);
SetLoc(9, 27, 0);
SetSize(14, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(451);
SetLoc(9, 28, 0);
SetSize(12, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Container27 (1) (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Container27 (1) (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(452);
SetLoc(0, 25, 0);
SetSize(9, 7, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(453);
SetLoc(9, 29, 0);
SetSize(10, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(454);
SetLoc(9, 30, 0);
SetSize(8, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(455);
SetLoc(9, 31, 0);
SetSize(6, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(456);
SetLoc(9, 32, 0);
SetSize(4, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(457);
SetLoc(9, 33, 0);
SetSize(2, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Container27 (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Container27 (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(458);
SetLoc(36, -29, 0);
SetSize(16, 58, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(459);
SetLoc(36, -30, 0);
SetSize(16, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(460);
SetLoc(37, -31, 0);
SetSize(15, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(461);
SetLoc(38, -32, 0);
SetSize(14, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(462);
SetLoc(39, -33, 0);
SetSize(13, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(463);
SetLoc(40, -34, 0);
SetSize(12, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(464);
SetLoc(41, -35, 0);
SetSize(11, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(465);
SetLoc(42, -36, 0);
SetSize(10, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(466);
SetLoc(43, -37, 0);
SetSize(9, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(467);
SetLoc(44, -38, 0);
SetSize(8, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(468);
SetLoc(45, -39, 0);
SetSize(7, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(469);
SetLoc(46, -40, 0);
SetSize(6, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (2) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(470);
SetLoc(47, -41, 0);
SetSize(5, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Container27 (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Container27 (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(471);
SetLoc(37, 29, 0);
SetSize(15, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Container27 (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Container27 (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(472);
SetLoc(38, 30, 0);
SetSize(14, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (1) (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (1) (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(473);
SetLoc(-5, -127, 0);
SetSize(80, 9, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (1) (6)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (1) (6)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(474);
SetLoc(-58, -136, 0);
SetSize(35, 32, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(475);
SetLoc(-11, -95, 0);
SetSize(6, 53, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (6)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (6)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(476);
SetLoc(-13, -127, 0);
SetSize(8, 32, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (6) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (6) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(477);
SetLoc(-62, -85, 0);
SetSize(51, 43, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (6)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (6)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(478);
SetLoc(-23, -134, 0);
SetSize(10, 30, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (6)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (6)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(479);
SetLoc(-64, -104, 0);
SetSize(51, 9, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(480);
SetLoc(-62, -95, 0);
SetSize(51, 10, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(481);
SetLoc(47, 43, 0);
SetSize(12, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 6730675, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(482);
SetLoc(9, 57, 0);
SetSize(7, 6, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(483);
SetLoc(56, 46, 0);
SetSize(3, 13, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(484);
SetLoc(47, 59, 0);
SetSize(12, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 6730675, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(485);
SetLoc(47, 55, 0);
SetSize(9, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (3) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (3) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(486);
SetLoc(59, 48, 0);
SetSize(18, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 6730675, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(487);
SetLoc(47, 62, 0);
SetSize(8, 15, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Container27 (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Container27 (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8454143, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(488);
SetLoc(-78, -42, 0);
SetSize(69, 74, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Container27 (2) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Container27 (2) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8454143, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(489);
SetLoc(-78, 32, 0);
SetSize(41, 26, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(490);
SetLoc(-83, 58, 0);
SetSize(45, 19, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(491);
SetLoc(-89, 11, 0);
SetSize(11, 47, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(492);
SetLoc(-180, 40, 0);
SetSize(40, 37, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(493);
SetLoc(-107, 5, 0);
SetSize(18, 6, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(494);
SetLoc(-255, 26, 0);
SetSize(56, 37, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(495);
SetLoc(-219, -30, 0);
SetSize(44, 56, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(496);
SetLoc(-255, 6, 0);
SetSize(80, 20, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(497);
SetLoc(-140, 12, 0);
SetSize(1, 65, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(498);
SetLoc(-151, -14, 0);
SetSize(1, 91, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 12632256, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(499);
SetLoc(-180, 35, 0);
SetSize(13, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 12632256, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(500);
SetLoc(-168, -17, 0);
SetSize(1, 52, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(501);
SetLoc(-139, 10, 0);
SetSize(1, 65, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(502);
SetLoc(-138, 8, 0);
SetSize(1, 65, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(503);
SetLoc(-137, 6, 0);
SetSize(1, 65, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(504);
SetLoc(-136, 4, 0);
SetSize(1, 65, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(505);
SetLoc(-135, 2, 0);
SetSize(1, 65, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(506);
SetLoc(-134, 0, 0);
SetSize(1, 65, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(508);
SetLoc(-133, -2, 0);
SetSize(1, 65, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(509);
SetLoc(-132, -4, 0);
SetSize(1, 65, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(510);
SetLoc(-131, -4, 0);
SetSize(1, 63, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(511);
SetLoc(-130, -4, 0);
SetSize(1, 61, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(512);
SetLoc(-129, -3, 0);
SetSize(1, 58, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(513);
SetLoc(-128, -3, 0);
SetSize(1, 56, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(514);
SetLoc(-127, -2, 0);
SetSize(1, 53, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(515);
SetLoc(-126, -2, 0);
SetSize(1, 51, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(516);
SetLoc(-125, -1, 0);
SetSize(1, 48, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(517);
SetLoc(-124, -1, 0);
SetSize(1, 46, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(518);
SetLoc(-123, 0, 0);
SetSize(1, 43, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(519);
SetLoc(-122, 0, 0);
SetSize(1, 41, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(520);
SetLoc(-121, 1, 0);
SetSize(1, 38, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(521);
SetLoc(-120, 1, 0);
SetSize(1, 36, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(522);
SetLoc(-119, 2, 0);
SetSize(1, 33, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(523);
SetLoc(-117, 3, 0);
SetSize(1, 28, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(524);
SetLoc(-118, 2, 0);
SetSize(1, 31, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(526);
SetLoc(-116, 3, 0);
SetSize(1, 26, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(527);
SetLoc(-115, 4, 0);
SetSize(1, 23, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(528);
SetLoc(-114, 4, 0);
SetSize(1, 21, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(529);
SetLoc(-113, 5, 0);
SetSize(1, 18, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(530);
SetLoc(-112, 5, 0);
SetSize(1, 16, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(531);
SetLoc(-111, 4, 0);
SetSize(1, 15, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(532);
SetLoc(-110, 3, 0);
SetSize(1, 14, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(533);
SetLoc(-109, 2, 0);
SetSize(1, 13, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(534);
SetLoc(-108, 1, 0);
SetSize(1, 12, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(535);
SetLoc(-151, -14, 0);
SetSize(2, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(536);
SetLoc(-151, -13, 0);
SetSize(4, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(537);
SetLoc(-151, -12, 0);
SetSize(6, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(538);
SetLoc(-151, -11, 0);
SetSize(8, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(539);
SetLoc(-151, -10, 0);
SetSize(10, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(540);
SetLoc(-151, -9, 0);
SetSize(12, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(541);
SetLoc(-151, -8, 0);
SetSize(14, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(542);
SetLoc(-151, -7, 0);
SetSize(16, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(543);
SetLoc(-151, -6, 0);
SetSize(18, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(544);
SetLoc(-151, -5, 0);
SetSize(20, 1, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (4)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (4)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(545);
SetLoc(-150, -4, 0);
SetSize(18, 44, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(546);
SetLoc(-112, -85, 0);
SetSize(50, 43, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Container27 (4)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Container27 (4)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(547);
SetLoc(-324, -85, 0);
SetSize(212, 40, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(548);
SetLoc(-252, 3, 0);
SetSize(31, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(549);
SetLoc(-249, 0, 0);
SetSize(31, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(550);
SetLoc(-249, 3, 0);
SetSize(31, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(551);
SetLoc(-246, -3, 0);
SetSize(31, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(552);
SetLoc(-243, -6, 0);
SetSize(31, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(553);
SetLoc(-240, -9, 0);
SetSize(31, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(554);
SetLoc(-237, -12, 0);
SetSize(31, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(555);
SetLoc(-234, -15, 0);
SetSize(31, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(556);
SetLoc(-231, -18, 0);
SetSize(31, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(557);
SetLoc(-228, -21, 0);
SetSize(31, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(558);
SetLoc(-225, -24, 0);
SetSize(31, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4) (2) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(559);
SetLoc(-222, -27, 0);
SetSize(31, 3, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(560);
SetLoc(-234, -59, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(561);
SetLoc(-237, -56, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(562);
SetLoc(-240, -53, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(563);
SetLoc(-243, -50, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(564);
SetLoc(-246, -47, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(565);
SetLoc(-249, -44, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(566);
SetLoc(-252, -41, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(567);
SetLoc(-255, -38, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(568);
SetLoc(-258, -35, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(569);
SetLoc(-261, -32, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(570);
SetLoc(-264, -29, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(571);
SetLoc(-267, -26, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(572);
SetLoc(-270, -23, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(573);
SetLoc(-273, -20, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(574);
SetLoc(-276, -17, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(575);
SetLoc(-279, -14, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(576);
SetLoc(-324, -56, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(577);
SetLoc(-321, -53, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(578);
SetLoc(-318, -50, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(579);
SetLoc(-315, -47, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(580);
SetLoc(-312, -44, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(581);
SetLoc(-309, -41, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(582);
SetLoc(-306, -38, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(583);
SetLoc(-303, -35, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(584);
SetLoc(-300, -32, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(585);
SetLoc(-297, -29, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(586);
SetLoc(-294, -26, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(587);
SetLoc(-291, -23, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(588);
SetLoc(-288, -20, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(589);
SetLoc(-285, -17, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(590);
SetLoc(-282, -14, 0);
SetSize(3, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(591);
SetLoc(70, -118, 0);
SetSize(5, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(592);
SetLoc(61, -101, 0);
SetSize(14, 9, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(593);
SetLoc(70, -92, 0);
SetSize(5, 22, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(594);
SetLoc(80, -118, 0);
SetSize(28, 39, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(595);
SetLoc(75, -125, 0);
SetSize(38, 7, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(596);
SetLoc(75, -118, 0);
SetSize(5, 48, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(597);
SetLoc(108, -118, 0);
SetSize(5, 39, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(598);
SetLoc(80, -79, 0);
SetSize(33, 14, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 6730675, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(599);
SetLoc(74, -26, 0);
SetSize(50, 103, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(600);
SetLoc(223, -177, 0);
SetSize(5, 57, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(601);
SetLoc(194, -170, 0);
SetSize(28, 29, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(602);
SetLoc(194, -141, 0);
SetSize(20, 21, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(603);
SetLoc(229, -170, 0);
SetSize(21, 28, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(604);
SetLoc(230, -142, 0);
SetSize(25, 12, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(605);
SetLoc(233, -130, 0);
SetSize(25, 9, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(606);
SetLoc(179, -207, 0);
SetSize(21, 24, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(607);
SetLoc(179, -183, 0);
SetSize(18, 8, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(608);
SetLoc(172, -115, 0);
SetSize(30, 21, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(609);
SetLoc(192, -94, 0);
SetSize(22, 40, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(610);
SetLoc(172, -120, 0);
SetSize(51, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(611);
SetLoc(223, -115, 0);
SetSize(5, 61, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(612);
SetLoc(187, -54, 0);
SetSize(41, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(613);
SetLoc(175, -212, 0);
SetSize(36, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 6730675, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(614);
SetLoc(200, -207, 0);
SetSize(6, 8, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(615);
SetLoc(201, -194, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(616);
SetLoc(200, -199, 0);
SetSize(6, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(617);
SetLoc(206, -207, 0);
SetSize(5, 25, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(618);
SetLoc(197, -182, 0);
SetSize(43, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(619);
SetLoc(211, -212, 0);
SetSize(38, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(620);
SetLoc(213, -253, 0);
SetSize(25, 31, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(621);
SetLoc(223, -222, 0);
SetSize(5, 10, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 6730675, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(622);
SetLoc(205, -253, 0);
SetSize(8, 31, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 6730675, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(623);
SetLoc(205, -222, 0);
SetSize(18, 10, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 6730675, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(624);
SetLoc(228, -222, 0);
SetSize(16, 10, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (2) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (4) (2) (2) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 6730675, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(625);
SetLoc(238, -241, 0);
SetSize(6, 19, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(626);
SetLoc(238, -250, 0);
SetSize(24, 9, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(627);
SetLoc(244, -241, 0);
SetSize(5, 29, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(628);
SetLoc(256, -220, 0);
SetSize(15, 15, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(629);
SetLoc(235, -207, 0);
SetSize(5, 25, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(630);
SetLoc(252, -239, 0);
SetSize(25, 16, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(631);
SetLoc(142, -121, 0);
SetSize(5, 16, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(632);
SetLoc(167, -120, 0);
SetSize(5, 60, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(633);
SetLoc(137, -128, 0);
SetSize(10, 7, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(634);
SetLoc(113, -125, 0);
SetSize(29, 7, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Container27 (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Container27 (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(635);
SetLoc(114, -118, 0);
SetSize(13, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(636);
SetLoc(139, -118, 0);
SetSize(7, 7, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Container27 (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Container27 (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(637);
SetLoc(114, -132, 0);
SetSize(23, 7, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(638);
SetLoc(108, -135, 0);
SetSize(5, 10, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(639);
SetLoc(108, -140, 0);
SetSize(30, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Container27 (5) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Container27 (5) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(640);
SetLoc(114, -114, 0);
SetSize(15, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (5) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (5) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(641);
SetLoc(114, -110, 0);
SetSize(17, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(642);
SetLoc(147, -119, 0);
SetSize(5, 16, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(643);
SetLoc(152, -117, 0);
SetSize(5, 16, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(644);
SetLoc(157, -115, 0);
SetSize(5, 16, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(645);
SetLoc(162, -113, 0);
SetSize(5, 16, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(646);
SetLoc(147, -126, 0);
SetSize(5, 7, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(647);
SetLoc(152, -124, 0);
SetSize(5, 7, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(648);
SetLoc(157, -122, 0);
SetSize(5, 7, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(649);
SetLoc(162, -120, 0);
SetSize(5, 7, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(650);
SetLoc(114, -106, 0);
SetSize(19, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(651);
SetLoc(114, -102, 0);
SetSize(31, 2, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(652);
SetLoc(114, -100, 0);
SetSize(36, 2, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(653);
SetLoc(114, -98, 0);
SetSize(41, 2, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(654);
SetLoc(114, -96, 0);
SetSize(46, 2, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(655);
SetLoc(114, -94, 0);
SetSize(46, 18, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(656);
SetLoc(113, -75, 0);
SetSize(2, 10, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(657);
SetLoc(115, -73, 0);
SetSize(2, 8, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(658);
SetLoc(117, -71, 0);
SetSize(2, 6, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(659);
SetLoc(119, -76, 0);
SetSize(41, 2, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(660);
SetLoc(124, -74, 0);
SetSize(36, 2, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(661);
SetLoc(129, -72, 0);
SetSize(33, 2, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(662);
SetLoc(134, -70, 0);
SetSize(30, 2, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(663);
SetLoc(139, -68, 0);
SetSize(25, 2, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(664);
SetLoc(120, -65, 0);
SetSize(47, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(665);
SetLoc(119, -69, 0);
SetSize(2, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(666);
SetLoc(121, -67, 0);
SetSize(2, 2, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (5)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (5)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(667);
SetLoc(114, -134, 0);
SetSize(21, 2, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(668);
SetLoc(138, -140, 0);
SetSize(5, 12, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(669);
SetLoc(189, -158, 0);
SetSize(5, 38, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(670);
SetLoc(191, -175, 0);
SetSize(6, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(671);
SetLoc(191, -170, 0);
SetSize(3, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(672);
SetLoc(193, -162, 0);
SetSize(1, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(673);
SetLoc(192, -166, 0);
SetSize(2, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(674);
SetLoc(188, -162, 0);
SetSize(5, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(675);
SetLoc(187, -166, 0);
SetSize(5, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(676);
SetLoc(113, -171, 0);
SetSize(19, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(677);
SetLoc(162, -247, 0);
SetSize(38, 35, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(678);
SetLoc(200, -252, 0);
SetSize(5, 40, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(679);
SetLoc(158, -245, 0);
SetSize(4, 33, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(680);
SetLoc(100, -252, 0);
SetSize(100, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(681);
SetLoc(119, -247, 0);
SetSize(21, 8, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Container27 (5) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Container27 (5) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(682);
SetLoc(107, -239, 0);
SetSize(45, 20, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(683);
SetLoc(105, -239, 0);
SetSize(2, 16, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(684);
SetLoc(103, -237, 0);
SetSize(2, 10, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (5) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 16764108, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(685);
SetLoc(102, -235, 0);
SetSize(1, 4, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(686);
SetLoc(154, -243, 0);
SetSize(4, 31, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(687);
SetLoc(152, -241, 0);
SetSize(2, 29, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(688);
SetLoc(150, -237, 0);
SetSize(2, 25, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(689);
SetLoc(148, -233, 0);
SetSize(2, 21, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(690);
SetLoc(95, -252, 0);
SetSize(5, 40, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(691);
SetLoc(108, -171, 0);
SetSize(5, 31, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(692);
SetLoc(127, -202, 0);
SetSize(5, 31, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(693);
SetLoc(147, -171, 0);
SetSize(44, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(694);
SetLoc(173, -210, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(695);
SetLoc(171, -208, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(696);
SetLoc(169, -206, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(697);
SetLoc(167, -204, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(698);
SetLoc(165, -202, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(699);
SetLoc(163, -200, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(700);
SetLoc(121, -207, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(701);
SetLoc(125, -206, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(702);
SetLoc(129, -205, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(703);
SetLoc(133, -204, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(704);
SetLoc(137, -203, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(705);
SetLoc(141, -202, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(706);
SetLoc(145, -201, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(707);
SetLoc(149, -200, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(708);
SetLoc(153, -199, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(709);
SetLoc(157, -198, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(710);
SetLoc(161, -198, 0);
SetSize(5, 6, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(711);
SetLoc(161, -192, 0);
SetSize(5, 6, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(712);
SetLoc(160, -189, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(713);
SetLoc(158, -185, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(714);
SetLoc(159, -187, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(715);
SetLoc(156, -184, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(716);
SetLoc(154, -183, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(717);
SetLoc(152, -182, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(718);
SetLoc(147, -176, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (2) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(719);
SetLoc(132, -181, 0);
SetSize(23, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(720);
SetLoc(117, -208, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(721);
SetLoc(113, -209, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(722);
SetLoc(109, -210, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(723);
SetLoc(105, -211, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(724);
SetLoc(101, -212, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(725);
SetLoc(97, -213, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (3) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(726);
SetLoc(95, -214, 0);
SetSize(4, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(727);
SetLoc(95, -298, 0);
SetSize(5, 46, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (2) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(728);
SetLoc(101, -275, 0);
SetSize(26, 22, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (2) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(729);
SetLoc(107, -298, 0);
SetSize(5, 23, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(730);
SetLoc(100, -287, 0);
SetSize(7, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(731);
SetLoc(100, -298, 0);
SetSize(7, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(732);
SetLoc(246, -210, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(733);
SetLoc(248, -208, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(734);
SetLoc(250, -206, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(735);
SetLoc(259, -198, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(736);
SetLoc(240, -190, 0);
SetSize(11, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(737);
SetLoc(248, -192, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(738);
SetLoc(250, -194, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(739);
SetLoc(252, -196, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(740);
SetLoc(252, -204, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (2)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (2)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(741);
SetLoc(254, -202, 0);
SetSize(5, 9, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(742);
SetLoc(267, -185, 0);
SetSize(5, 114, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(743);
SetLoc(261, -196, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(744);
SetLoc(263, -194, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(745);
SetLoc(265, -192, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (1) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(746);
SetLoc(267, -190, 0);
SetSize(5, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (4)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(747);
SetLoc(228, -76, 0);
SetSize(39, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(748);
SetLoc(229, -71, 0);
SetSize(20, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (3)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (3) (3)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 14143753, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(749);
SetLoc(245, -93, 0);
SetSize(29, 17, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;


{Atom: Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (1)}

sets;
AtomByName([Container], Main);
if(not(AtomExists), Error([Cannot find mother atom 'Container'. Inheriting from BaseClass.]));
CreateAtom(a, Up(s), [Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Copy of Container27 (1) (5) (1) (1)], 1, false);
SetAtt([AutoReSize], 0);
SetExprAtt([sx], [1.1]);
SetExprAtt([sy], [1.1]);
SetExprAtt([sz], [1]);
SetAtt([ContainerType], 4);
SetAtt([UseBoxVisible], 1);
SetAtomSettings([], 8421631, 1170);
Set(Icon(a), 
	RegisterIcon(IconsDir([bmp\atoms\Pallet.bmp]), [Pallet.bmp]));
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-wood.wrl]), [pallet-wood.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([pallet-plastic.wrl]), [pallet-plastic.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
AddModel3D(
	RegisterModel3D(Model3DDir([crate.wrl]), [crate.wrl], 0, 0, 0, 1, 1, -1, -90, 0, 0), a);
SetMaterial(
	RegisterMaterial([Default], 8421504, 8421504, 3289650, 0, 0.100000001490116, 0, false, false, 1, 0), 1, a);
Set(Version(a), 0);
SetTreeIcon(pDir([Media\Icons\Container.ico]));
SetLoadAtomID(750);
SetLoc(242, -121, 0);
SetSize(16, 5, 0.15);
LockPosition(false);
LockSize(false);
DisableIconRotation(false);
SetStatus(0);
ExecLateInit;
Up;
ConnectLoadAtoms(1, 11, 3, 23, 0);
ConnectLoadAtoms(3, 23, 1, 12, 0);
ConnectLoadAtoms(1, 13, 4, 23, 0);
ConnectLoadAtoms(4, 23, 1, 14, 0);
ConnectLoadAtoms(1, 15, 1, 23, 0);
ConnectLoadAtoms(1, 23, 1, 16, 0);
ConnectLoadAtoms(1, 17, 2, 23, 0);
ConnectLoadAtoms(2, 23, 1, 18, 0);


{Experiment settings}

ActivateExperimentAtom;
SetAtt(17, 1);

{Saved Model3D settings.}

ExecOnCreationOnLoad;
