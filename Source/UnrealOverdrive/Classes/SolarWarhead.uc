class SolarWarhead extends RedeemerWarhead;

var bool bPulseStarted;

function BlowUp(vector HitLocation)
{
    local SolarPulse Pulse;
    if (Role == ROLE_Authority && !bPulseStarted)
    {
        bPulseStarted = true;
        Pulse = Spawn(class'SolarPulse',,, HitLocation);
        if (Pulse != None)
            Pulse.Instigator = OldPawn;
    }
    Super.BlowUp(HitLocation);
}

defaultproperties
{
    LightHue=19
}
