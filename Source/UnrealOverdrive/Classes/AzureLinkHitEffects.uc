class AzureLinkHitEffects extends Info;

simulated function PostNetBeginPlay()
{
    Super.PostNetBeginPlay();
    if (Level.NetMode != NM_DedicatedServer)
        SetTimer(0.05, true);
}

simulated function Timer()
{
    local BodyEffect Ghost;
    local ColorModifier Fade;

    foreach DynamicActors(class'BodyEffect', Ghost)
    {
        if (Ghost.DamageType == class'AzureLinkBeamDamage' && Ghost.Skins.Length > 0)
        {
            Fade = ColorModifier(Ghost.Skins[0]);
            if (Fade != None)
                Fade.Material = class'AzureLinkBeamDamage'.default.DamageOverlayMaterial;
        }
    }
}

defaultproperties
{
    bAlwaysRelevant=True
    RemoteRole=ROLE_SimulatedProxy
}
