class ClusterGun extends ONSGrenadeLauncher;



defaultproperties
{
    ItemName="Cluster Grenade Launcher"
    Description="Remote detonation scatters five bouncing charges with 0.7 second fuses."
    PickupClass=class'ClusterPickup'
    AttachmentClass=class'ClusterAttachment'
    Skins(0)=Texture'UnrealOverdrive.Art.Cluster_ClusterBody'
    IconMaterial=Texture'UnrealOverdrive.Art.Cluster_ClusterIcon'
    IconCoords=(X1=0,Y1=0,X2=72,Y2=39)
    FireModeClass(0)=class'ClusterFire'
}
