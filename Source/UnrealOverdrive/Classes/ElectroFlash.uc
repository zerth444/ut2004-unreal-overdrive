class ElectroFlash extends MinigunMuzFlash1st;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0] = class'ElectroArt'.default.Flash;
}
