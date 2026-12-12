class VoidFlash extends RocketMuzFlash1st;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0]=class'VoidArt'.default.Flash;
}
defaultproperties
{
    mNumTileColumns=2
    mNumTileRows=2
}
