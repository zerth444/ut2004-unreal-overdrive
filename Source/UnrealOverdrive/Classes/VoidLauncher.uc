class VoidLauncher extends RocketLauncher;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0]=class'VoidArt'.default.Body;
}

function Projectile SpawnProjectile(Vector Start, Rotator Dir)
{
    local RocketProj Rocket;
    local SeekingRocketProj SeekingRocket;
	local bot B;

    bBreakLock = true;

	// decide if bot should be locked on
	B = Bot(Instigator.Controller);
	if ( (B != None) && (B.Skill > 2 + 5 * FRand()) && (FRand() < 0.6) && (B.Target != None)
		&& (B.Target == B.Enemy) && (VSize(B.Enemy.Location - B.Pawn.Location) > 2000 + 2000 * FRand())
		&& (Level.TimeSeconds - B.LastSeenTime < 0.4) && (Level.TimeSeconds - B.AcquireTime > 1.5) )
	{
		bLockedOn = true;
		SeekTarget = B.Enemy;
	}

    if (bLockedOn && SeekTarget != None)
    {
        SeekingRocket = Spawn(class'VoidMissile',,, Start, Dir);
        if (SeekingRocket!=None)
        {
            SeekingRocket.Seeking=SeekTarget;
            SeekingRocket.MyDamageType=class'VoidHomingDamage';
            SeekingRocket.LifeSpan=10;
            SeekingRocket.SetTimer(0.1,true);
        }
        if ( B != None )
        {
			//log("LOCKED");
			bLockedOn = false;
			SeekTarget = None;
		}
        return SeekingRocket;
    }
    else
    {
        Rocket = Spawn(class'VoidMissile',,, Start, Dir);
        return Rocket;
    }
}
defaultproperties
{
    ItemName="Void Rocket Launcher"
    Description="Rockets create gravity wells. A full volley increases their range and pull."
    FireModeClass(0)=class'VoidFire'
    FireModeClass(1)=class'VoidMulti'
    AttachmentClass=class'VoidAttachment'
    PickupClass=class'VoidPickup'
    IconMaterial=Texture'UnrealOverdrive.Art.VoidRocket_GunIcon'
    IconCoords=(X1=0,Y1=0,X2=80,Y2=35)
    HudColor=(R=175,G=97,B=255,A=255)
    CrosshairColor=(R=207,G=119,B=255,A=255)
    CustomCrossHairColor=(R=183,G=112,B=255,A=255)
    HighDetailOverlay=None
}
