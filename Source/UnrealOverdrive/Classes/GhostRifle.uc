class GhostRifle extends ClassicSniperRifle;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0] = class'GhostArt'.default.Receiver;
    Skins[1] = class'GhostArt'.default.Optic;
}

defaultproperties
{
    ItemName="Ghost Sniper Rifle"
    Description="The Ghost Sniper Rifle phases through walls and opponents. Each penetration weakens the shot."
    FireModeClass(0)=class'GhostFire'
    AttachmentClass=class'GhostAttachment'
    PickupClass=class'GhostRiflePickup'
    IconMaterial=Texture'UnrealOverdrive.Art.GhostSniper_RifleIcon'
    IconCoords=(X1=0,Y1=0,X2=92,Y2=30)
    HudColor=(R=228,G=228,B=228,A=255)
    CustomCrossHairColor=(R=228,G=228,B=228,A=255)
    HighDetailOverlay=None
}
