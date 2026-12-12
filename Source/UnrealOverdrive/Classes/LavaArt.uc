class LavaArt extends Object abstract;

#exec TEXTURE IMPORT NAME=LavaShock_LavaOriginalRay FILE=Textures\LavaShock_LavaOriginalRay.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaCoreLow FILE=Textures\LavaShock_LavaCoreLow.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaCore FILE=Textures\LavaShock_LavaCore.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaOriginalFlare FILE=Textures\LavaShock_LavaOriginalFlare.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaOriginalSparkle FILE=Textures\LavaShock_LavaOriginalSparkle.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaImpactRingTexture FILE=Textures\LavaShock_LavaImpactRingTexture.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaComboRingTexture FILE=Textures\LavaShock_LavaComboRingTexture.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaOriginalCoil FILE=Textures\LavaShock_LavaOriginalCoil.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaOriginalBeamFlash FILE=Textures\LavaShock_LavaOriginalBeamFlash.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaOriginalAltFlash FILE=Textures\LavaShock_LavaOriginalAltFlash.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaOriginalAltThird FILE=Textures\LavaShock_LavaOriginalAltThird.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaDarkEnergy FILE=Textures\LavaShock_LavaDarkEnergy.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaOriginalVortex FILE=Textures\LavaShock_LavaOriginalVortex.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaSphereElectricity FILE=Textures\LavaShock_LavaSphereElectricity.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaComboBurst FILE=Textures\LavaShock_LavaComboBurst.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaHeatDecal FILE=Textures\LavaShock_LavaHeatDecal.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaEmber FILE=Textures\LavaShock_LavaEmber.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaPanel FILE=Textures\LavaShock_LavaPanel.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaShell FILE=Textures\LavaShock_LavaShell.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaAmmoShell FILE=Textures\LavaShock_LavaAmmoShell.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShock_LavaRifleIcon FILE=Textures\LavaShock_LavaRifleIcon.tga GROUP=Art MIPS=OFF LODSET=0 UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=LavaShock_LavaAmmoIcon FILE=Textures\LavaShock_LavaAmmoIcon.tga GROUP=Art MIPS=OFF LODSET=0 UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP

struct Article
{
    var Material Original;
    var Material Warm;
};

var transient array<Article> Cache;
var transient FinalBlend EmissivePanel;

static function Material PaintedTexture(Material Source)
{
    switch (string(Source))
    {
    case "XWeapons_rc.Effects.ShockBeamTex":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaOriginalRay';
    case "XEffectMat.Shock.shock_core_low":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaCoreLow';
    case "XEffectMat.Shock.shock_core":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaCore';
    case "XEffectMat.Shock.shock_flare_a":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaOriginalFlare';
    case "XEffectMat.Shock.shock_sparkle":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaOriginalSparkle';
    case "XEffectMat.Shock.shock_ring_b":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaImpactRingTexture';
    case "XEffectMat.Shock.Shock_ring_a":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaComboRingTexture';
    case "XEffectMat.Shock.purple_line":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaOriginalCoil';
    case "XEffectMat.Shock.shock_flash":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaOriginalBeamFlash';
    case "XGameShaders.WeaponShaders.shock_muzflash_1st":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaOriginalAltFlash';
    case "XGameShaders.WeaponShaders.shock_muzflash_3rd":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaOriginalAltThird';
    case "XEffectMat.Shock.shock_Energy_green_faded":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaDarkEnergy';
    case "XEffectMat.Shock.Shock_Elec_a":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaOriginalVortex';
    case "DeployableTex.Effects.C_T_Electricity_SG":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaSphereElectricity';
    case "XEffectMat.Shock.ShockComboFlash":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaComboBurst';
    case "XEffects.ShockHeatDecal":
        return Texture'UnrealOverdrive.Art.LavaShock_LavaHeatDecal';
    }
    return Source;
}

static function CopySettings(Object Destination, Object Source, string Settings)
{
    local array<string> Fields;
    local int Index;

    Split(Settings, " ", Fields);
    for (Index = 0; Index < Fields.Length; Index++)
        Destination.SetPropertyText(Fields[Index], Source.GetPropertyText(Fields[Index]));
}

// Copy only the Shock Rifle's material nodes. The game still owns and uses the original graph.
static function Material Warm(Material Source)
{
    local int Index;
    local Material Result;

    if (Source == None)
        return None;

    for (Index = 0; Index < default.Cache.Length; Index++)
        if (default.Cache[Index].Original == Source)
            return default.Cache[Index].Warm;

    Result = BuildWarm(Source);
    Index = default.Cache.Length;
    default.Cache.Length = Index + 1;
    default.Cache[Index].Original = Source;
    default.Cache[Index].Warm = Result;
    return Result;
}

static function Material BuildWarm(Material Source)
{
    local Material Result;
    local string Properties;

    if (Texture(Source) != None)
        return PaintedTexture(Source);

    if (FinalBlend(Source) != None)
    {
        Result = new(None) class'FinalBlend';
        FinalBlend(Result).Material = Warm(FinalBlend(Source).Material);
        Properties = "FrameBufferBlending ZWrite ZTest AlphaTest TwoSided AlphaRef";
    }
    else if (Combiner(Source) != None)
    {
        Result = new(None) class'Combiner';
        Combiner(Result).Material1 = Warm(Combiner(Source).Material1);
        Combiner(Result).Material2 = Warm(Combiner(Source).Material2);
        Combiner(Result).Mask = Combiner(Source).Mask;
        Properties = "CombineOperation AlphaOperation InvertMask Modulate2X Modulate4X";
    }
    else if (Shader(Source) != None)
    {
        Result = new(None) class'Shader';
        Shader(Result).Diffuse = Warm(Shader(Source).Diffuse);
        Shader(Result).SelfIllumination = Warm(Shader(Source).SelfIllumination);
        Shader(Result).SelfIlluminationMask = Shader(Source).SelfIlluminationMask;
        Shader(Result).Opacity = Shader(Source).Opacity;
        Shader(Result).Specular = Shader(Source).Specular;
        Shader(Result).SpecularityMask = Shader(Source).SpecularityMask;
        Shader(Result).Detail = Shader(Source).Detail;
        Properties = "OutputBlending TwoSided Wireframe ModulateStaticLighting2X ModulateSpecular2X PerformLightingOnSpecularPass DetailScale";
    }
    else if (TexPanner(Source) != None || TexScaler(Source) != None)
    {
        Result = new(None) Source.Class;
        TexModifier(Result).Material = Warm(TexModifier(Source).Material);
        Properties = "TexCoordSource TexCoordCount TexCoordProjected ";
        if (TexPanner(Source) != None)
            Properties $= "PanDirection PanRate";
        else
            Properties $= "UScale VScale UOffset VOffset";
    }
    else
        return Source;

    CopySettings(Result, Source, Properties);
    return Result;
}

static function Material WeaponPanel()
{
    local TexPanner Flow;

    if (default.EmissivePanel != None)
        return default.EmissivePanel;

    Flow = new(None) class'TexPanner';
    Flow.Material = Texture'UnrealOverdrive.Art.LavaShock_LavaPanel';
    Flow.PanDirection = rot(0,49152,0);
    Flow.PanRate = 0.10;

    default.EmissivePanel = new(None) class'FinalBlend';
    default.EmissivePanel.Material = Flow;
    default.EmissivePanel.FrameBufferBlending = FB_Brighten;
    default.EmissivePanel.ZWrite = false;
    default.EmissivePanel.TwoSided = true;
    return default.EmissivePanel;
}
