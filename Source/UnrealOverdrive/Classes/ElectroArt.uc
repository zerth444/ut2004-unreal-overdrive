class ElectroArt extends Object abstract;

#exec TEXTURE IMPORT NAME=ElectroMini_Coils FILE=Textures\ElectroMini_Coils.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=ElectroMini_CoilsLight FILE=Textures\ElectroMini_CoilsLight.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=ElectroMini_Cell FILE=Textures\ElectroMini_Cell.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=ElectroMini_CellLight FILE=Textures\ElectroMini_CellLight.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=ElectroMini_Pulse FILE=Textures\ElectroMini_Pulse.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=ElectroMini_Casing FILE=Textures\ElectroMini_Casing.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=ElectroMini_Discharge FILE=Textures\ElectroMini_Discharge.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=ElectroMini_GunIcon FILE=Textures\ElectroMini_GunIcon.tga GROUP=Art LODSET=0 MIPS=OFF UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=ElectroMini_CellIcon FILE=Textures\ElectroMini_CellIcon.tga GROUP=Art LODSET=0 MIPS=OFF UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP

var Shader Armor;
var Shader Battery;
var FinalBlend Flash;

defaultproperties
{
    Begin Object Class=Shader Name=CoilsShader
        Diffuse=Texture'UnrealOverdrive.Art.ElectroMini_Coils'
        SelfIllumination=Texture'UnrealOverdrive.Art.ElectroMini_CoilsLight'
        SelfIlluminationMask=Texture'UnrealOverdrive.Art.ElectroMini_CoilsLight'
    End Object
    Armor=CoilsShader
    Begin Object Class=Shader Name=CellShader
        Diffuse=Texture'UnrealOverdrive.Art.ElectroMini_Cell'
        SelfIllumination=Texture'UnrealOverdrive.Art.ElectroMini_CellLight'
        SelfIlluminationMask=Texture'UnrealOverdrive.Art.ElectroMini_CellLight'
    End Object
    Battery=CellShader
    Begin Object Class=FinalBlend Name=FlashBlend
        Material=Texture'UnrealOverdrive.Art.ElectroMini_Discharge'
        FrameBufferBlending=FB_Brighten
        ZWrite=False
    End Object
    Flash=FlashBlend
}
