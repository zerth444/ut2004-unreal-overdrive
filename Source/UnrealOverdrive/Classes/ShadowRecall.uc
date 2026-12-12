class ShadowRecall extends TransRecall;

function Translocate()
{
    local vector Origin;
    local xPawn P;
    local float Charges;
    P = xPawn(Instigator);
    if (P == None)
    {
        Super.Translocate();
        return;
    }
    Origin = P.Location;
    Charges = TransLauncher(Weapon).AmmoChargeF;
    Super.Translocate();
    if (P != None && P.bInvis && TransLauncher(Weapon).AmmoChargeF < Charges)
    {
        if (P.OverlayMaterial == TransMaterials[0] || P.OverlayMaterial == TransMaterials[1])
            P.SetOverlayMaterial(None, 0.0, true);
        P.Spawn(class'ShadowMist',,,Origin,rot(16384,0,0));
    }
}

defaultproperties
{
    
}
