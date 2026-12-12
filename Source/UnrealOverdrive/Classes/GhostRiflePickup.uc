class GhostRiflePickup extends ClassicSniperRiflePickup;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0] = class'GhostArt'.default.Receiver;
    Skins[1] = class'GhostArt'.default.Optic;
}

defaultproperties
{
    InventoryType=class'GhostRifle'
    PickupMessage="You got the Ghost Sniper Rifle."
}
