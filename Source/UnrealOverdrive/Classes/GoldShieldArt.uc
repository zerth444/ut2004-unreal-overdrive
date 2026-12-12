class GoldShieldArt extends Object abstract;

#exec TEXTURE IMPORT NAME=GoldShield_Aurum0 FILE=Textures\GoldShield_Aurum0.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=GoldShield_Aurum1 FILE=Textures\GoldShield_Aurum1.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=GoldShield_Aurum2 FILE=Textures\GoldShield_Aurum2.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=GoldShield_Aurum3 FILE=Textures\GoldShield_Aurum3.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=GoldShield_Aurum4 FILE=Textures\GoldShield_Aurum4.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=GoldShield_Aurum5 FILE=Textures\GoldShield_Aurum5.tga GROUP=Art LODSET=3

#exec TEXTURE IMPORT NAME=GoldShield_GoldMetal FILE=Textures\GoldShield_GoldMetal.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=GoldShield_GoldMetalSheen FILE=Textures\GoldShield_GoldMetalSheen.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=GoldShield_GoldWeaponIcon FILE=Textures\GoldShield_GoldWeaponIcon.tga GROUP=Art MIPS=OFF LODSET=0 UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=GoldShield_GoldShieldFlow FILE=Textures\GoldShield_GoldShieldFlow.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=GoldShield_GoldShieldRipple FILE=Textures\GoldShield_GoldShieldRipple.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=GoldShield_GoldShieldSpark FILE=Textures\GoldShield_GoldShieldSpark.tga GROUP=Art LODSET=3 UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=GoldShield_GoldImpactRing FILE=Textures\GoldShield_GoldImpactRing.tga GROUP=Art LODSET=3 UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP

var transient FinalBlend Live;
var transient FinalBlend Hit;
var transient Combiner Metal;

static function Combiner MetalMaterial()
{
    local Cubemap Studio;
    local TexEnvMap Reflection;

    if (default.Metal == None)
    {
        Studio = new(None) class'Cubemap';
        Studio.Faces[0] = Texture'UnrealOverdrive.Art.GoldShield_Aurum0';
        Studio.Faces[1] = Texture'UnrealOverdrive.Art.GoldShield_Aurum1';
        Studio.Faces[2] = Texture'UnrealOverdrive.Art.GoldShield_Aurum2';
        Studio.Faces[3] = Texture'UnrealOverdrive.Art.GoldShield_Aurum3';
        Studio.Faces[4] = Texture'UnrealOverdrive.Art.GoldShield_Aurum4';
        Studio.Faces[5] = Texture'UnrealOverdrive.Art.GoldShield_Aurum5';
        Reflection = new(None) class'TexEnvMap';
        Reflection.Material = Studio;
        Reflection.EnvMapType = EM_WorldSpace;
        default.Metal = new(None) class'Combiner';
        default.Metal.CombineOperation = CO_AlphaBlend_With_Mask;
        default.Metal.Material1 = Texture'UnrealOverdrive.Art.GoldShield_GoldMetal';
        default.Metal.FallbackMaterial = default.Metal.Material1;
        default.Metal.Material2 = Reflection;
        default.Metal.Mask = Texture'UnrealOverdrive.Art.GoldShield_GoldMetalSheen';
    }
    return default.Metal;
}

static function CopySettings(Object Destination, Object Source, string Settings)
{
    local array<string> Fields;
    local int Index;

    Split(Settings, " ", Fields);
    for (Index = 0; Index < Fields.Length; Index++)
        Destination.SetPropertyText(Fields[Index], Source.GetPropertyText(Fields[Index]));
}

static function TexPanner CopyPanner(TexPanner Original, Material Surface)
{
    local TexPanner Result;

    Result = new(None) class'TexPanner';
    Result.Material = Surface;
    CopySettings(Result, Original, "TexCoordSource TexCoordCount TexCoordProjected PanDirection PanRate");
    return Result;
}

static function FinalBlend WithBlend(FinalBlend Original, Material Surface)
{
    local FinalBlend Result;

    Result = new(None) class'FinalBlend';
    Result.Material = Surface;
    CopySettings(Result, Original, "FrameBufferBlending ZWrite ZTest AlphaTest TwoSided AlphaRef");
    return Result;
}

static function FinalBlend ShieldMaterial()
{
    local FinalBlend Stock;
    local Shader Original, Surface;
    local TexPanner Pan;
    local TexOscillator Oscillator;

    if (default.Live != None)
        return default.Live;

    Stock = FinalBlend(class'ShieldEffect'.default.Skins[0]);
    Original = Shader(Stock.Material);
    Pan = TexPanner(Original.Diffuse);
    Oscillator = new(None) class'TexOscillator';
    Oscillator.Material = Texture'UnrealOverdrive.Art.GoldShield_GoldShieldFlow';
    CopySettings(Oscillator, Pan.Material, "TexCoordSource TexCoordCount TexCoordProjected UOscillationRate VOscillationRate UOscillationPhase VOscillationPhase UOscillationAmplitude VOscillationAmplitude UOscillationType VOscillationType UOffset VOffset");

    Surface = new(None) class'Shader';
    Surface.Diffuse = CopyPanner(Pan, Oscillator);
    Surface.Opacity = Texture'UnrealOverdrive.Art.GoldShield_GoldShieldFlow';
    CopySettings(Surface, Original, "OutputBlending TwoSided Wireframe ModulateStaticLighting2X");
    default.Live = WithBlend(Stock, Surface);
    return default.Live;
}

static function FinalBlend ImpactMaterial()
{
    local FinalBlend Stock;
    local Combiner Original, Surface;

    if (default.Hit != None)
        return default.Hit;

    Stock = FinalBlend(class'ShieldEffect'.default.Skins[1]);
    Original = Combiner(Stock.Material);
    Surface = new(None) class'Combiner';
    Surface.Material1 = CopyPanner(TexPanner(Original.Material1), Texture'UnrealOverdrive.Art.GoldShield_GoldShieldRipple');
    Surface.Material2 = Original.Material2;
    Surface.Mask = Original.Mask;
    CopySettings(Surface, Original, "CombineOperation AlphaOperation InvertMask Modulate2X Modulate4X");
    default.Hit = WithBlend(Stock, Surface);
    return default.Hit;
}
