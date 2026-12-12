class VenomAttachment extends AssaultAttachment;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0]=class'VenomArt'.default.Body;
}
defaultproperties
{
    mMuzFlashClass=class'VenomThirdFlash'
    LightHue=74
    LightSaturation=96
}
