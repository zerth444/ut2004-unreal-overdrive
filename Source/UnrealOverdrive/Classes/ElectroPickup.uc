class ElectroPickup extends MinigunPickup;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0] = class'ElectroArt'.default.Armor;
}

defaultproperties
{
    InventoryType=class'ElectroMinigun'
    PickupMessage="You got the Electro Minigun."
}
