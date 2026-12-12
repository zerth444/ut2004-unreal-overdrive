class BloodArt extends Object abstract;

#exec TEXTURE IMPORT NAME=BloodLightning_Coils FILE=Textures\BloodLightning_Coils.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=BloodLightning_CoilsLight FILE=Textures\BloodLightning_CoilsLight.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=BloodLightning_Cell FILE=Textures\BloodLightning_Cell.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=BloodLightning_CellLight FILE=Textures\BloodLightning_CellLight.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=BloodLightning_Charge FILE=Textures\BloodLightning_Charge.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=BloodLightning_Bolt FILE=Textures\BloodLightning_Bolt.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=BloodLightning_Spark FILE=Textures\BloodLightning_Spark.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=BloodLightning_Monitor FILE=Textures\BloodLightning_Monitor.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=BloodLightning_CoilsIcon FILE=Textures\BloodLightning_CoilsIcon.tga GROUP=Art LODSET=0 MIPS=OFF UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=BloodLightning_CellIcon FILE=Textures\BloodLightning_CellIcon.tga GROUP=Art LODSET=0 MIPS=OFF UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP

#exec TEXTURE IMPORT NAME=BloodLightning_Readout FILE=Textures\BloodLightning_Readout.tga GROUP=Art LODSET=3
var Shader Armor;
var TexPanner Pulse;
var Shader Battery;


defaultproperties
{
    Begin Object Class=Shader Name=CoilsShader
        TwoSided=True
        Diffuse=Texture'UnrealOverdrive.Art.BloodLightning_Coils'
        SelfIllumination=Texture'UnrealOverdrive.Art.BloodLightning_CoilsLight'
        SelfIlluminationMask=Texture'UnrealOverdrive.Art.BloodLightning_CoilsLight'
    End Object
    Armor=CoilsShader
    Begin Object Class=TexPanner Name=MovingPulse
        Material=Texture'UnrealOverdrive.Art.BloodLightning_Monitor'
        PanRate=0.16
    End Object
    Pulse=MovingPulse
    Begin Object Class=Shader Name=CellShader
        Diffuse=Texture'UnrealOverdrive.Art.BloodLightning_Cell'
        SelfIllumination=Texture'UnrealOverdrive.Art.BloodLightning_CellLight'
        SelfIlluminationMask=Texture'UnrealOverdrive.Art.BloodLightning_CellLight'
    End Object
    Battery=CellShader
}
