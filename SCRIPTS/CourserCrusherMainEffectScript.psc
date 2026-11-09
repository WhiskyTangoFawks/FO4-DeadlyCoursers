;/ Decompiled by Champollion V1.0.6
PEX format v3.9 GameID: 2
Source   : C:\Users\Kevin\AppData\Local\Temp\PapyrusTemp\CourserCrusherMainEffectScript.psc
Modified : 2017-07-17 01:33:22
Compiled : 2017-07-17 01:33:28
User     : Kevin
Computer : SVEN
/;
ScriptName CourserCrusherMainEffectScript extends activemagiceffect

;-- Properties --------------------------------------
bool Property isRandomTeleporter Auto
bool Property isTwins Auto
bool Property isSecondaryTwin Auto
ObjectReference[] Property validLocations Auto
Spell Property shieldSpell Auto
Spell Property shieldSpell2 Auto
Explosion Property synthsplosionIn Auto
Explosion Property synthsplosionOut Auto
Actor Property twinSwitcher Auto
Activator Property xMarker Auto

;-- Variables ---------------------------------------
Actor castman
int twinShieldStatus = 0
bool canTeleport = True
bool canUseShield = True

;-- Functions ---------------------------------------

ObjectReference Function getNextLocation()
	return validLocations[Utility.RandomInt(0, validLocations.length)]
EndFunction

Event Actor.OnCombatStateChanged(Actor akSender, Actor akTarget, int combatstate)
	If (combatstate == 1 && akTarget == Game.GetPlayer())
		Self.StartTimer(Utility.RandomInt(5, 7) as float, 0)
	EndIf
EndEvent

Event Actor.OnDeath(Actor akSender, Actor akKiller)
	If (isTwins)
		twinShieldStatus = 2
		akSender.RemoveSpell(shieldSpell2)
		twinSwitcher.RemoveSpell(shieldSpell2)
	EndIf
EndEvent

Function selectValidAction()
	int randomAction = Utility.RandomInt(0, 2)
	If (randomAction == 0)
		
	ElseIf (randomAction == 1)
		If (canUseShield)
			Self.EnterShieldMode()
		Else
			Self.selectValidAction()
		EndIf
	ElseIf (randomAction == 2)
		If (canTeleport)
			Self.teleportAround()
		Else
			Self.selectValidAction()
		EndIf
	EndIf
EndFunction

Function teleportAround()
	ObjectReference nextMarker = None
	If (isRandomTeleporter)
		nextMarker = Self.getNextLocation()
		castman.PlaceAtMe(synthsplosionOut as Form, 1, False, False, True)
		nextMarker.PlaceAtMe(synthsplosionIn as Form, 1, False, False, True)
		castman.MoveTo(nextMarker, 0, 0, 0, True)
	ElseIf (isTwins)
		ObjectReference tempMarker = castman.PlaceAtMe(xMarker as Form, 1, False, False, True)
		castman.PlaceAtMe(synthsplosionOut as Form, 1, False, False, True)
		twinSwitcher.PlaceAtMe(synthsplosionIn as Form, 1, False, False, True)
		castman.MoveTo(twinSwitcher as ObjectReference, 0, 0, 0, True)
		twinSwitcher.MoveTo(tempMarker, 0, 0, 0, True)
		tempMarker.DeleteWhenAble()
	Else
		nextMarker = Game.GetPlayer() as ObjectReference
		castman.PlaceAtMe(synthsplosionOut as Form, 1, False, False, True)
		nextMarker.PlaceAtMe(synthsplosionIn as Form, 1, False, False, True)
		castman.MoveTo(nextMarker, 0, 0, 0, True)
	EndIf
	Self.StartTimer(Utility.RandomInt(2, 10) as float, 2)
	canTeleport = False
EndFunction

Function EnterShieldMode()
	If (!isTwins)
		castman.AddSpell(shieldSpell, True)
		Self.StartTimer(10 as float, 1)
		canUseShield = False
	ElseIf (twinShieldStatus == 0)
		castman.RemoveSpell(shieldSpell2)
		twinSwitcher.AddSpell(shieldSpell2, True)
		twinShieldStatus = 1
	ElseIf (twinShieldStatus == 1)
		castman.AddSpell(shieldSpell2, True)
		twinSwitcher.RemoveSpell(shieldSpell2)
		twinShieldStatus = 0
	EndIf
EndFunction

Event OnEffectStart(Actor akTarget, Actor akCaster)
	castman = akCaster
	Self.RegisterForRemoteEvent(akCaster as ScriptObject, "OnCombatStateChanged")
	Self.RegisterForRemoteEvent(akCaster as ScriptObject, "OnDeath")
EndEvent

Event OnTimer(int aiTimerID)
	If (!isSecondaryTwin)
		If (aiTimerID == 0)
			Self.selectValidAction()
			Self.StartTimer(Utility.RandomInt(5, 7) as float, 0)
		ElseIf (aiTimerID == 1)
			canUseShield = True
		ElseIf (aiTimerID == 2)
			canTeleport = True
		EndIf
	EndIf
EndEvent
