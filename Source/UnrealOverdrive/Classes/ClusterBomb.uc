class ClusterBomb extends ONSGrenadeProjectile;

var bool bSplit;

simulated function Explode(vector HitLocation, vector HitNormal)
{
    local ClusterChild Child;
    local rotator Dir;
    local int I;
    if (bSplit || bPendingDelete)
        return;
    bSplit = true;
    if (Role == ROLE_Authority)
    {
        Dir.Yaw = Rand(65536);
        Dir.Pitch = 7800;
        for (I=0; I<5; I++)
        {
            Child = Spawn(class'ClusterChild',,, HitLocation, Dir);
            if (Child != None)
            {
                Child.Instigator = Instigator;
                Child.InstigatorController = InstigatorController;
            }
            Dir.Yaw += 13107;
        }
    }
    Super.Explode(HitLocation, HitNormal);
}

defaultproperties
{
    Skins(0)=Texture'UnrealOverdrive.Art.Cluster_ClusterShell'
}
