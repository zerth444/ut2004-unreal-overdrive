class ShadowCloak extends Actor;

function PostBeginPlay()
{
    Super.PostBeginPlay();
    Refresh();
}

function Refresh()
{
    local xPawn P;
    P = xPawn(Owner);
    if (P == None)
        return;
    P.SetInvisibility(1.0);
    
    SetTimer(1.0, false);
}

function Timer()
{
    local xPawn P;
    P = xPawn(Owner);
    if (P != None && P.Health > 0 && ComboInvis(P.CurrentCombo) == None)
        P.SetInvisibility(0);
    Destroy();
}

defaultproperties
{
    RemoteRole=ROLE_None
    bHidden=True
}
