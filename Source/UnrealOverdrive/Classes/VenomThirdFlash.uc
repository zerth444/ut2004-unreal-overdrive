class VenomThirdFlash extends AssaultMuzFlash3rd;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0]=class'VenomArt'.default.Flash;
}
defaultproperties
{
    
}
