class LavaRiflePickup extends ShockRiflePickup;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[1] = class'LavaArt'.static.WeaponPanel();
}

defaultproperties
{
    InventoryType=class'LavaRifle'
    PickupMessage="You got the Lava Shock Rifle."
    Skins(0)=Texture'UnrealOverdrive.Art.LavaShock_LavaShell'
    Skins(1)=Texture'UnrealOverdrive.Art.LavaShock_LavaPanel'
}
