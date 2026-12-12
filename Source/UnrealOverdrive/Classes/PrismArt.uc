class PrismArt extends Object abstract;
#exec TEXTURE IMPORT NAME=PrismFlak_AmmoIcon FILE=Textures\PrismFlak_AmmoIcon.tga GROUP=Art LODSET=0 MIPS=OFF UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=PrismFlak_Vent FILE=Textures\PrismFlak_Vent.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=PrismFlak_Box FILE=Textures\PrismFlak_Box.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=PrismFlak_Burst FILE=Textures\PrismFlak_Burst.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=PrismFlak_Gem FILE=Textures\PrismFlak_Gem.tga ALPHA=1 GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=PrismFlak_GunIcon FILE=Textures\PrismFlak_GunIcon.tga GROUP=Art LODSET=0 MIPS=OFF UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=PrismFlak_Halo FILE=Textures\PrismFlak_Halo.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=PrismFlak_Plate FILE=Textures\PrismFlak_Plate.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=PrismFlak_Ray FILE=Textures\PrismFlak_Ray.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=PrismFlak_World FILE=Textures\PrismFlak_World.tga GROUP=Art LODSET=3
#exec MESH IMPORT MESH=Quartz ANIVFILE=Models\Gem_a.3d DATAFILE=Models\Gem_d.3d LODSTYLE=2
#exec MESH ORIGIN MESH=Quartz X=0 Y=0 Z=0
#exec MESH SEQUENCE MESH=Quartz SEQ=All STARTFRAME=0 NUMFRAMES=1
#exec MESHMAP SCALE MESHMAP=Quartz X=0.1 Y=0.1 Z=0.2
#exec MESHMAP SETTEXTURE MESHMAP=Quartz NUM=0 TEXTURE=PrismFlak_Gem

#exec MESH IMPORT MESH=QuartzCluster ANIVFILE=Models\Cluster_a.3d DATAFILE=Models\Cluster_d.3d LODSTYLE=2
#exec MESH ORIGIN MESH=QuartzCluster X=0 Y=0 Z=0
#exec MESH SEQUENCE MESH=QuartzCluster SEQ=All STARTFRAME=0 NUMFRAMES=1
#exec MESHMAP SCALE MESHMAP=QuartzCluster X=0.1 Y=0.1 Z=0.2
#exec MESHMAP SETTEXTURE MESHMAP=QuartzCluster NUM=0 TEXTURE=PrismFlak_Gem

var FinalBlend Flash, Glass;
defaultproperties
{
    Begin Object Class=FinalBlend Name=RoseFlash
        Material=Texture'UnrealOverdrive.Art.PrismFlak_Burst'
        FrameBufferBlending=FB_Brighten
        ZWrite=False
        TwoSided=True
    End Object
    Flash=RoseFlash
    Begin Object Class=FinalBlend Name=QuartzGlass
        Material=Texture'UnrealOverdrive.Art.PrismFlak_Gem'
        FrameBufferBlending=FB_AlphaBlend
        ZWrite=True
        TwoSided=True
    End Object
    Glass=QuartzGlass
}
