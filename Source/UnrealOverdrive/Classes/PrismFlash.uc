class PrismFlash extends FlakMuzFlash1st;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0]=class'PrismArt'.default.Flash;
}
defaultproperties
{
    mNumPerFlash=3
}
