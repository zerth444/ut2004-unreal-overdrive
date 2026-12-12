class VenomPickup extends AssaultRiflePickup;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0]=class'VenomArt'.default.Body;
}
defaultproperties
{
    InventoryType=class'VenomRifle'
    PickupMessage="You got the Venom Assault Rifle."
}
