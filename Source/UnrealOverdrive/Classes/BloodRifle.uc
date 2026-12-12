class BloodRifle extends SniperRifle;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0] = class'BloodArt'.default.Armor;
    Skins[1] = class'BloodArt'.default.Pulse;
    Skins[2] = Texture'UnrealOverdrive.Art.BloodLightning_Readout';
}

// Redraw the stock charge indicator in the same position while scoped.
simulated event RenderOverlays(Canvas C)
{
    local float Progress, SX, SY;
    local Color OldColor;
    local byte OldStyle;
    local float SavedWidth;
    SavedWidth = RechargeSize.X;
    RechargeSize.X = 0;
    Super.RenderOverlays(C);
    RechargeSize.X = SavedWidth;
    if (!zoomed)
        return;
    Progress = FClamp(1.0-(FireMode[0].NextFireTime-Level.TimeSeconds)/FireMode[0].FireRate,0,1);
    SX = C.SizeY / 480.0;
    SY = C.SizeY / 480.0;
    OldColor = C.DrawColor;
    OldStyle = C.Style;
    C.Style = ERenderStyle.STY_Alpha;
    C.SetDrawColor(135 + 120*Progress, 18 + 34*Progress, 37 + 32*Progress, 255);
    C.SetPos(C.SizeX*0.5+(RechargeOrigin.X-320)*SX,RechargeOrigin.Y*SY);
    C.DrawTile(Texture'Engine.WhiteTexture',RechargeSize.X*SX,RechargeSize.Y*SY*Progress,0,0,1,1);
    C.Style = OldStyle;
    C.DrawColor = OldColor;
}

state TickEffects
{
    simulated function Tick(float Delta)
    {
        if (chargeEmitter == None)
        {
            chargeEmitter = Spawn(class'BloodCharge',self);
            if (chargeEmitter != None)
                AttachToBone(chargeEmitter,'tip');
        }
        if (chargeEmitter != None)
            chargeEmitter.mRegenPause = FireMode[0].NextFireTime > Level.TimeSeconds || AmmoAmount(0)==0;
    }
}

defaultproperties
{
    ItemName="Blood Lightning Gun"
    Description="Siphons health from enemies with crimson lightning. Headshots double the drain rate."
    FireModeClass(0)=class'BloodFire'
    PickupClass=class'BloodPickup'
    AttachmentClass=class'BloodAttachment'
    IconMaterial=Texture'UnrealOverdrive.Art.BloodLightning_CoilsIcon'
    IconCoords=(X1=0,Y1=0,X2=85,Y2=28)
    EffectOffset=(X=100,Y=25,Z=-22.5)
    SmallEffectOffset=(X=92,Y=29,Z=-32)
    LightHue=0
    LightSaturation=40
    HighDetailOverlay=None
    HudColor=(R=255,G=52,B=74,A=255)
    FocusColor=(R=190,G=47,B=58,A=215)
    CustomCrossHairColor=(R=255,G=65,B=82,A=255)
}
