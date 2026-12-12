class AzureLinkBolt extends LinkProjectile;

#exec OBJ LOAD FILE=XEffectMat.utx

simulated function PostNetBeginPlay()
{
    Super.PostNetBeginPlay();
    ApplyPlasmaColor();
}

simulated function LinkAdjust()
{
    Super.LinkAdjust();
    ApplyPlasmaColor();
}

simulated function ApplyPlasmaColor()
{
    Skins[0] = default.Skins[0];
    LightHue = default.LightHue;
    if (Trail == None)
        return;

    Trail.Emitters[0].ColorMultiplierRange.X.Min = 0.22;
    Trail.Emitters[0].ColorMultiplierRange.X.Max = 0.22;
    Trail.Emitters[0].ColorMultiplierRange.Y.Min = 0.65;
    Trail.Emitters[0].ColorMultiplierRange.Y.Max = 0.65;
    Trail.Emitters[0].ColorMultiplierRange.Z.Min = 1.0;
    Trail.Emitters[0].ColorMultiplierRange.Z.Max = 1.0;
    Trail.Emitters[1].ColorScale[1].Color.R = 40;
    Trail.Emitters[1].ColorScale[1].Color.G = 165;
    Trail.Emitters[1].ColorScale[1].Color.B = 255;
    Trail.Emitters[1].ColorScale[2].Color.R = 0;
    Trail.Emitters[1].ColorScale[2].Color.G = 100;
    Trail.Emitters[1].ColorScale[2].Color.B = 235;
}

simulated function Explode(vector HitLocation, vector HitNormal)
{
    local LinkProjSparks Impact;

    if (EffectIsRelevant(Location, false))
    {
        if (Links == 0)
            Impact = Spawn(class'LinkProjSparks',,, HitLocation, rotator(HitNormal));
        else
            Impact = Spawn(class'LinkProjSparksYellow',,, HitLocation, rotator(HitNormal));

        if (Impact != None)
            Impact.Skins[0] = Texture'UnrealOverdrive.Art.AzureLink_PlasmaSpark';
    }
    PlaySound(Sound'WeaponSounds.BioRifle.BioRifleGoo2');
    Destroy();
}

defaultproperties
{
    MyDamageType=class'AzureLinkPlasmaDamage'
    ExplosionDecal=None
    LightHue=148
    Begin Object Class=FinalBlend Name=BlueBolt
        Material=Texture'XEffectMat.Link.link_muz_blue'
        FrameBufferBlending=FB_Translucent
        ZWrite=False
        TwoSided=True
    End Object
    Skins(0)=BlueBolt
}
