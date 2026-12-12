class ElectroAmmoPickup extends MinigunAmmoPickup;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0] = class'ElectroArt'.default.Battery;
}

defaultproperties
{
    InventoryType=class'ElectroAmmo'
    PickupMessage="You picked up charged rounds."
}
