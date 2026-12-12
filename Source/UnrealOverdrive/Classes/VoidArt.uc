class VoidArt extends Object abstract;
#exec TEXTURE IMPORT NAME=VoidRocket_AmmoIcon FILE=Textures\VoidRocket_AmmoIcon.tga GROUP=Art LODSET=0 MIPS=OFF UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=VoidRocket_Box FILE=Textures\VoidRocket_Box.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=VoidRocket_Burst FILE=Textures\VoidRocket_Burst.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=VoidRocket_Dust FILE=Textures\VoidRocket_Dust.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=VoidRocket_Flare FILE=Textures\VoidRocket_Flare.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=VoidRocket_Glow FILE=Textures\VoidRocket_Glow.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=VoidRocket_GunIcon FILE=Textures\VoidRocket_GunIcon.tga GROUP=Art LODSET=0 MIPS=OFF UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=VoidRocket_Plate FILE=Textures\VoidRocket_Plate.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=VoidRocket_Shell FILE=Textures\VoidRocket_Shell.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=VoidRocket_Vortex FILE=Textures\VoidRocket_Vortex.tga GROUP=Art ALPHA=1 LODSET=3

var FinalBlend Flash;
var Shader Body;
defaultproperties
{
    Begin Object Class=Shader Name=VoidFinish
        Diffuse=Texture'UnrealOverdrive.Art.VoidRocket_Plate'
        SelfIllumination=Texture'UnrealOverdrive.Art.VoidRocket_Glow'
        SelfIlluminationMask=Texture'UnrealOverdrive.Art.VoidRocket_Glow'
        TwoSided=True
    End Object
    Body=VoidFinish
    Begin Object Class=FinalBlend Name=VioletFlash
        Material=Texture'UnrealOverdrive.Art.VoidRocket_Burst'
        FrameBufferBlending=FB_Brighten
        ZWrite=False
        TwoSided=True
    End Object
    Flash=VioletFlash
}
