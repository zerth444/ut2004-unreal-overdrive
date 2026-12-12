class BloodAttachment extends SniperAttachment;
simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0] = class'BloodArt'.default.Armor;
}

simulated event ThirdPersonEffects()
{
    if (Level.NetMode != NM_DedicatedServer && charge == None)
    {
        charge = Spawn(class'BloodThirdCharge');
        if (charge != None)
            AttachToBone(charge,'tip');
    }
    Super.ThirdPersonEffects();
}
defaultproperties
{
    LightHue=0
    LightSaturation=40
}
