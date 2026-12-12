class VoidAttachment extends RocketAttachment;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0]=class'VoidArt'.default.Body;
}
defaultproperties
{
    MuzFlashClass=class'VoidThirdFlash'
    LightHue=197
    LightSaturation=64
}
