class BloodPickup extends SniperRiflePickup;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0] = class'BloodArt'.default.Armor;
}

defaultproperties
{
    InventoryType=class'BloodRifle'
    PickupMessage="You got the Blood Lightning Gun."
}
