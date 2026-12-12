class AzureLinkBeamDamage extends DamTypeLinkShaft abstract;

#exec OBJ LOAD FILE=XGameShaders.utx
#exec OBJ LOAD FILE=PlayerSkins.utx

defaultproperties
{
    Begin Object Class=ConstantColor Name=HitTint
        Color=(R=26,G=36,B=112,A=255)
    End Object

    Begin Object Class=Combiner Name=TintedHitSpecular
        Material1=TexScaler'XGameShaders.PlayerShaders.TexScaler0'
        Material2=HitTint
        CombineOperation=CO_Multiply
        AlphaOperation=AO_Use_Alpha_From_Material1
        Modulate4X=True
    End Object

    Begin Object Class=Shader Name=BlueLinkHit
        Diffuse=Texture'PlayerSkins.JuggFemaleABodyA'
        Specular=TintedHitSpecular
        SpecularityMask=ConstantColor'XGameShaders.OverlayConstant'
    End Object

    DamageOverlayMaterial=BlueLinkHit
    DeathString="%o was carved up by %k's Link Gun beam."
}
