class GhostArt extends Object abstract;

#exec TEXTURE IMPORT NAME=GhostSniper_GhostMetal FILE=Textures\GhostSniper_GhostMetal.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=GhostSniper_GhostMetalEdges FILE=Textures\GhostSniper_GhostMetalEdges.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=GhostSniper_GhostOptic FILE=Textures\GhostSniper_GhostOptic.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=GhostSniper_RifleIcon FILE=Textures\GhostSniper_RifleIcon.tga GROUP=Art LODSET=0 MIPS=OFF UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP

var Shader Receiver;
var Shader Optic;

defaultproperties
{
    Begin Object Class=Shader Name=ReceiverShader
        Diffuse=Texture'UnrealOverdrive.Art.GhostSniper_GhostMetal'
        Opacity=Texture'UnrealOverdrive.Art.GhostSniper_GhostMetal'
        SelfIllumination=Texture'UnrealOverdrive.Art.GhostSniper_GhostMetalEdges'
        SelfIlluminationMask=Texture'UnrealOverdrive.Art.GhostSniper_GhostMetalEdges'
        OutputBlending=OB_Translucent
    End Object
    Receiver=ReceiverShader
    Begin Object Class=Shader Name=OpticShader
        Diffuse=Texture'UnrealOverdrive.Art.GhostSniper_GhostOptic'
        Opacity=Texture'UnrealOverdrive.Art.GhostSniper_GhostOptic'
        OutputBlending=OB_Translucent
    End Object
    Optic=OpticShader
}
