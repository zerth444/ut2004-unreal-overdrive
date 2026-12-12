class SolarGun extends Redeemer;



defaultproperties
{
    ItemName="Solar Redeemer"
    Description="A second shockwave strikes 1.5 seconds later with 50% greater reach."
    PickupClass=class'SolarPickup'
    AttachmentClass=class'SolarAttachment'
    Skins(0)=Texture'UnrealOverdrive.Art.Solar_SolarBody'
    IconMaterial=Texture'UnrealOverdrive.Art.Solar_SolarIcon'
    IconCoords=(X1=0,Y1=0,X2=106,Y2=45)
    FireModeClass(0)=class'SolarFire'
    FireModeClass(1)=class'SolarAlt'
}
