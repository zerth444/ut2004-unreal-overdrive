class PrismCannon extends FlakCannon;

defaultproperties
{
    ItemName="Prism Flak Cannon"
    Description="Fire ricocheting quartz shards. Alt-fire plants a crystal. Shoot it to shatter it."
    FireModeClass(0)=class'PrismFire'
    FireModeClass(1)=class'PrismAltFire'
    AttachmentClass=class'PrismAttachment'
    PickupClass=class'PrismPickup'
    Skins(0)=Texture'UnrealOverdrive.Art.PrismFlak_Plate'
    Skins(1)=Texture'UnrealOverdrive.Art.PrismFlak_Vent'
    IconMaterial=Texture'UnrealOverdrive.Art.PrismFlak_GunIcon'
    IconCoords=(X1=0,Y1=0,X2=76,Y2=36)
    HudColor=(R=255,G=116,B=197,A=255)
    CustomCrossHairColor=(R=255,G=140,B=215,A=255)
    HighDetailOverlay=None
    LightHue=231
    LightSaturation=94
}
