class AzureLinkGun extends LinkGun;

#exec OBJ LOAD FILE=UT2004Weapons.utx

simulated function UpdateLinkColor(LinkAttachment.ELinkColor Color)
{
    Super.UpdateLinkColor(LC_Blue);
}

defaultproperties
{
    ItemName="Azure Link Gun"
    FireModeClass(0)=class'AzureLinkPlasmaFire'
    FireModeClass(1)=class'AzureLinkBeamFire'
    AttachmentClass=class'AzureLinkAttachment'
    PickupClass=class'AzureLinkPickup'
    Skins(0)=Shader'UT2004Weapons.NewWeaps.LinkGunBlueShader'
    Skins(1)=Shader'UT2004Weapons.NewWeaps.PowerPulseShaderBlue'
    IconMaterial=Texture'UnrealOverdrive.Art.AzureLink_AzureWeaponIcon'
    IconCoords=(X1=2,Y1=2,X2=77,Y2=48)
    HudColor=(R=64,G=185,B=255,A=255)
    CustomCrossHairColor=(R=64,G=185,B=255,A=255)
}
