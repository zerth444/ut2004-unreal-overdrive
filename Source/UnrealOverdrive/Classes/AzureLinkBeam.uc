class AzureLinkBeam extends LinkBeamEffect;

#exec OBJ LOAD FILE=XEffectMat.utx

simulated function Tick(float DeltaTime)
{
    local int Index;

    Super.Tick(DeltaTime);
    if (bDeleteMe || Level.NetMode == NM_DedicatedServer)
        return;

    Skins[0] = default.Skins[0];
    LightHue = default.LightHue;
    for (Index = 0; Index < NumChildren; Index++)
    {
        if (Child[Index] != None)
            Child[Index].Skins[0] = Skins[0];
    }

    if (MuzFlash != None)
        MuzFlash.Skins[0] = Texture'XEffectMat.Link.link_muz_blue';
    if (ProtSphere != None)
        ProtSphere.Skins[0] = Texture'XEffectMat.Link.link_muz_blue';
    if (Sparks != None)
    {
        Sparks.Skins[0] = Texture'UnrealOverdrive.Art.AzureLink_PlasmaSpark';
        Sparks.LightHue = LightHue;
    }
}

defaultproperties
{
    Skins(0)=FinalBlend'XEffectMat.Link.LinkBeamBlueFB'
    LightHue=148
}
