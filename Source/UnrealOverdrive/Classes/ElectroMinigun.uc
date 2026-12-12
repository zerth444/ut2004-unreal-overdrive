class ElectroMinigun extends Minigun;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0] = class'ElectroArt'.default.Armor;
    if (ShellCaseEmitter != None)
        ShellCaseEmitter.Skins[0] = Texture'UnrealOverdrive.Art.ElectroMini_Casing';
}

defaultproperties
{
    ItemName="Electro Minigun"
    Description="Bullets arc to up to three nearby enemies. Each jump deals less damage."
    FireModeClass(0)=class'ElectroFire'
    FireModeClass(1)=class'ElectroAltFire'
    PickupClass=class'ElectroPickup'
    AttachmentClass=class'ElectroAttachment'
    IconMaterial=Texture'UnrealOverdrive.Art.ElectroMini_GunIcon'
    IconCoords=(X1=0,Y1=0,X2=86,Y2=26)
    LightHue=148
    LightSaturation=72
    HighDetailOverlay=None
    HudColor=(R=58,G=193,B=255,A=255)
    CustomCrossHairColor=(R=85,G=215,B=255,A=255)
}
