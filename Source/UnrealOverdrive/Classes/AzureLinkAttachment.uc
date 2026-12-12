class AzureLinkAttachment extends LinkAttachment;

#exec OBJ LOAD FILE=UT2004Weapons.utx

simulated function UpdateLinkColor()
{
    Super.UpdateLinkColor();

    if (MuzFlash != None)
        MuzFlash.Skins[0] = class'AzureLinkPlasmaFire'.static.GetFlashMaterial(Links);
}

defaultproperties
{
    Skins(0)=Shader'UT2004Weapons.NewWeaps.LinkGunBlueShader'
    Skins(1)=Shader'UT2004Weapons.NewWeaps.PowerPulseShaderBlue'
}
