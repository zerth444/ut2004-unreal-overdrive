class VenomFlash extends AssaultMuzFlash1st;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0]=class'VenomArt'.default.Flash;
}
defaultproperties
{
    
}
