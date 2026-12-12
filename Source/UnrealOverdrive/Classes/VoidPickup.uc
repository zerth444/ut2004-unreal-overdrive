class VoidPickup extends RocketLauncherPickup;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0]=class'VoidArt'.default.Body;
}
defaultproperties
{
    InventoryType=class'VoidLauncher'
    PickupMessage="You got the Void Rocket Launcher."
}
