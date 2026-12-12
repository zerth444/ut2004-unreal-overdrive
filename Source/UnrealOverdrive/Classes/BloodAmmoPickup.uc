class BloodAmmoPickup extends SniperAmmoPickup;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0] = class'BloodArt'.default.Battery;
}

defaultproperties
{
    InventoryType=class'BloodAmmo'
    PickupMessage="You picked up blood charges."
}
