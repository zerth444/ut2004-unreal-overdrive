class VenomRifle extends AssaultRifle;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0]=class'VenomArt'.default.Body;
}
simulated function PreDrawFPWeapon()
{
    Super.PreDrawFPWeapon();
    if (Mesh==OldMesh) Skins[0]=None;
    else Skins[0]=class'VenomArt'.default.Body;
}

simulated function NewDrawWeaponInfo(Canvas Canvas, float YPos)
{
	local int i,Count;
	local float ScaleFactor;

	ScaleFactor = 99 * Canvas.ClipX/3200;
	Canvas.Style = ERenderStyle.STY_Alpha;
	Canvas.DrawColor = class'HUD'.Default.WhiteColor;
	Count = Min(8,AmmoAmount(1));
    for( i=0; i<Count; i++ )
    {
		Canvas.SetPos(Canvas.ClipX - (0.5*i+1) * ScaleFactor, YPos);
		Canvas.DrawTile( Texture'UnrealOverdrive.Art.VenomAssault_BombIcon', ScaleFactor, ScaleFactor, 0, 0, 46, 45);
	}
	if ( AmmoAmount(1) > 8 )
	{
		Count = Min(16,AmmoAmount(1));
		for( i=8; i<Count; i++ )
		{
			Canvas.SetPos(Canvas.ClipX - (0.5*(i-8)+1) * ScaleFactor, YPos - ScaleFactor);
			Canvas.DrawTile( Texture'UnrealOverdrive.Art.VenomAssault_BombIcon', ScaleFactor, ScaleFactor, 0, 0, 46, 45);
		}
	}
}


defaultproperties
{
    ItemName="Venom Assault Rifle"
    Description="Bullets and grenades poison enemies. Repeated hits refresh the effect."
    FireModeClass(0)=class'VenomFire'
    FireModeClass(1)=class'VenomAlt'
    AttachmentClass=class'VenomAttachment'
    PickupClass=class'VenomPickup'
    IconMaterial=Texture'UnrealOverdrive.Art.VenomAssault_GunIcon'
    IconCoords=(X1=0,Y1=0,X2=84,Y2=40)
    HudColor=(R=149,G=230,B=66,A=255)
    LightHue=74
    LightSaturation=96
}
