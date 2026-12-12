class ElectroFire extends MinigunFire;

var float ArcRadius;
var float Transmission;
var int MaxJumps;

function bool CanConduct(Pawn Target)
{
    if (Target == None || Target == Instigator || Target.bDeleteMe || Target.Health <= 0
        || Target.bHidden || !Target.bCanBeDamaged || Vehicle(Target) != None)
        return false;
    return !Level.Game.bTeamGame || Target.GetTeamNum() != Instigator.GetTeamNum();
}

function Pawn NearestEnemy(vector Origin, array<Pawn> Visited)
{
    local Pawn Candidate, Best;
    local float Distance, Limit;
    local int Index;

    Limit = ArcRadius;
    foreach Weapon.CollidingActors(class'Pawn', Candidate, ArcRadius, Origin)
    {
        if (!CanConduct(Candidate))
            continue;
        Distance = VSize(Candidate.Location - Origin);
        if (Distance > Limit)
            continue;
        for (Index = 0; Index < Visited.Length; Index++)
            if (Visited[Index] == Candidate)
                break;
        if (Index != Visited.Length || !Weapon.FastTrace(Candidate.Location, Origin))
            continue;
        Best = Candidate;
        Limit = Distance;
    }
    return Best;
}

function Discharge(Pawn First, vector Origin, float Power)
{
    local array<Pawn> Visited;
    local Pawn Target;
    local ElectroArc Arc;
    local vector Destination;
    local int Jump;

    Visited[0] = First;
    for (Jump = 0; Jump < MaxJumps; Jump++)
    {
        Target = NearestEnemy(Origin, Visited);
        if (Target == None)
            break;

        Visited[Visited.Length] = Target;
        Destination = Target.Location;
        Arc = Weapon.Spawn(class'ElectroArc',,, Origin, rotator(Destination - Origin));
        if (Arc != None)
            Arc.mSpawnVecA = Destination;
        Power *= Transmission;
        Target.TakeDamage(Max(1, int(Power + 0.5)), Instigator, Destination,
            vect(0,0,0), class'ElectroChainDamage');
        Origin = Destination;
    }
}

function DoTrace(vector Start, rotator Dir)
{
    local Actor Other;
    local Pawn Victim;
    local vector HitLocation, HitNormal, Origin;
    local int Damage;
    local bool bConduct;

    Other = Weapon.Trace(HitLocation, HitNormal, Start + Vector(Dir) * MaxRange(), Start, true);
    if (Other == None || Other == Instigator)
        return;

    Victim = Pawn(Other);
    bConduct = CanConduct(Victim);
    if (bConduct)
        Origin = Victim.Location;

    if (Weapon.ThirdPersonActor != None && HitScanBlockingVolume(Other) == None)
        WeaponAttachment(Weapon.ThirdPersonActor).UpdateHit(Other, HitLocation, HitNormal);

    if (Other.bWorldGeometry)
        return;
    Damage = int((DamageMin + Rand(DamageMax - DamageMin + 1)) * DamageAtten);
    Other.TakeDamage(Damage, Instigator, HitLocation, Momentum * Vector(Dir), DamageType);
    if (bConduct && Damage > 0 && Weapon != None && Instigator != None)
        Discharge(Victim, Origin, Damage);
}

defaultproperties
{
    ArcRadius=350
    Transmission=0.65
    MaxJumps=3
    AmmoClass=class'ElectroAmmo'
    DamageType=class'ElectroDamage'
    FlashEmitterClass=class'ElectroFlash'
    SmokeEmitterClass=class'ElectroMist'
}
