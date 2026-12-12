class BloodFork extends ChildLightningBolt;

simulated function PostBeginPlay()
{
    Super(xEmitter).PostBeginPlay();
    if (EffectIsRelevant(Location+vect(0,0,2),false))
        Spawn(class'BloodSpark',,,Location,Rotation);
}

defaultproperties
{
    Skins(0)=Texture'UnrealOverdrive.Art.BloodLightning_Bolt'
}
