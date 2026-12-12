class VenomArt extends Object abstract;
#exec TEXTURE IMPORT NAME=VenomAssault_BombIcon FILE=Textures\VenomAssault_BombIcon.tga GROUP=Art LODSET=0 MIPS=OFF UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=VenomAssault_BulletIcon FILE=Textures\VenomAssault_BulletIcon.tga GROUP=Art LODSET=0 MIPS=OFF UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=VenomAssault_Burst FILE=Textures\VenomAssault_Burst.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=VenomAssault_Cap FILE=Textures\VenomAssault_Cap.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=VenomAssault_Case FILE=Textures\VenomAssault_Case.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=VenomAssault_Drop FILE=Textures\VenomAssault_Drop.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=VenomAssault_GunIcon FILE=Textures\VenomAssault_GunIcon.tga GROUP=Art LODSET=0 MIPS=OFF UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=VenomAssault_Mask FILE=Textures\VenomAssault_Mask.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=VenomAssault_Metal FILE=Textures\VenomAssault_Metal.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=VenomAssault_Mist FILE=Textures\VenomAssault_Mist.tga GROUP=Art LODSET=3

var FinalBlend Flash;
var Shader Body;
defaultproperties
{
    Begin Object Class=Shader Name=RifleFinish
        Diffuse=Texture'UnrealOverdrive.Art.VenomAssault_Metal'
        SelfIllumination=Texture'UnrealOverdrive.Art.VenomAssault_Mask'
        SelfIlluminationMask=Texture'UnrealOverdrive.Art.VenomAssault_Mask'
        TwoSided=True
    End Object
    Body=RifleFinish
    Begin Object Class=FinalBlend Name=GreenFlash
        Material=Texture'UnrealOverdrive.Art.VenomAssault_Burst'
        FrameBufferBlending=FB_Brighten
        ZWrite=False
        TwoSided=True
    End Object
    Flash=GreenFlash
}
