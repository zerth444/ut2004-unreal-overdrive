class ElectroFlashThird extends NewMinigunMFlash;

simulated function PostBeginPlay()
{
    local int Index;

    Super.PostBeginPlay();
    for (Index = 0; Index < Emitters.Length; Index++)
    {
        Emitters[Index].Texture = Texture'UnrealOverdrive.Art.ElectroMini_Pulse';
        Emitters[Index].TextureUSubdivisions = 1;
        Emitters[Index].TextureVSubdivisions = 1;
        Emitters[Index].BlendBetweenSubdivisions = false;
    }
}
