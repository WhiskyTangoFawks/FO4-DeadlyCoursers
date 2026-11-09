;/ Decompiled by Champollion V1.0.6
PEX format v3.9 GameID: 2
Source   : C:\Users\Kevin\AppData\Local\Temp\PapyrusTemp\CourserCrusherShieldEffectScript.psc
Modified : 2017-06-17 21:29:47
Compiled : 2017-06-17 21:29:48
User     : Kevin
Computer : SVEN
/;
ScriptName CourserCrusherShieldEffectScript extends activemagiceffect

;-- Properties --------------------------------------
int Property timerTime Auto
Weapon Property CROSSweap_VenomGun Auto
Weapon Property baton Auto
Spell Property thisSpell Auto

;-- Variables ---------------------------------------
Actor castman

;-- Functions ---------------------------------------

Event OnEffectFinish(Actor akCaster, Actor akTarget)
	Self.CancelTimer(1)
EndEvent

Event OnEffectStart(Actor akCaster, Actor akTarget)
	castman = akCaster
	castman.RemoveItem(CROSSweap_VenomGun as Form, 1, False, None)
	castman.AddItem(baton as Form, 1, False)
	Self.StartTimer(timerTime as float, 1)
EndEvent

Event OnTimer(int aiTimerID)
	castman.RemoveSpell(thisSpell)
	castman.AddItem(CROSSweap_VenomGun as Form, 1, False)
	castman.RemoveItem(baton as Form, 1, False, None)
EndEvent
