class AzureLinkPickup extends LinkGunPickup;

#exec OBJ LOAD FILE=UT2004Weapons.utx

defaultproperties
{
    PickupMessage="You got the Azure Link Gun."
    InventoryType=class'AzureLinkGun'
    Skins(0)=Shader'UT2004Weapons.NewWeaps.LinkGunBlueShader'
    Skins(1)=Shader'UT2004Weapons.NewWeaps.PowerPulseShaderBlue'
}
