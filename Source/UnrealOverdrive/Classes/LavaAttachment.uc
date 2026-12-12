class LavaAttachment extends ShockAttachment;

simulated function PostNetBeginPlay()
{
    Super(xWeaponAttachment).PostNetBeginPlay();
    Skins[1] = class'LavaArt'.static.WeaponPanel();
}

defaultproperties
{
    MuzFlashClass=class'LavaProjFlashThird'
    Skins(0)=Texture'UnrealOverdrive.Art.LavaShock_LavaShell'
    Skins(1)=Texture'UnrealOverdrive.Art.LavaShock_LavaPanel'
    LightHue=19
    LightSaturation=40
}
