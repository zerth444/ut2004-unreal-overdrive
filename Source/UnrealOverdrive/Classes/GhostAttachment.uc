class GhostAttachment extends ClassicSniperAttachment;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0] = class'GhostArt'.default.Receiver;
    Skins[1] = class'GhostArt'.default.Optic;
}
