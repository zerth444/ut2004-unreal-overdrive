class ShadowGun extends TransLauncher;

simulated function class<Ammunition> GetAmmoClass(int Mode)
{
    if (Mode == 0) return class'ShadowChargeAmmo';
    return Super.GetAmmoClass(Mode);
}

// The stock recall only spends a charge after it has moved the pawn.
function ReduceAmmo()
{
    local ShadowCloak C;
    local xPawn P;
    Super.ReduceAmmo();
    P = xPawn(Instigator);
    if (Role != ROLE_Authority || P == None || P.Health <= 0)
        return;
    foreach P.ChildActors(class'ShadowCloak', C)
    {
        C.Refresh();
        return;
    }
    if (!P.bInvis)
        P.Spawn(class'ShadowCloak', P);
}

defaultproperties
{
    ItemName="Shadow Translocator"
    Description="Successful jumps cloak the user for one second."
    PickupClass=class'ShadowPickup'
    AttachmentClass=class'ShadowAttachment'
    Skins(1)=Texture'UnrealOverdrive.Art.Shadow_ShadowBody'
    Skins(2)=Texture'UnrealOverdrive.Art.Shadow_ShadowDisc'
    IconMaterial=Texture'UnrealOverdrive.Art.Shadow_ShadowCharge'
    IconCoords=(X1=0,Y1=0,X2=46,Y2=46)
    bTeamSet=True
    FireModeClass(1)=class'ShadowRecall'
    FireModeClass(0)=class'ShadowLaunch'
}
