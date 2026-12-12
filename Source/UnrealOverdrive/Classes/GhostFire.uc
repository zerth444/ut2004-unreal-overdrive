class GhostFire extends ClassicSniperFire;

var float MaxWallDepth;
var float WallTransmission;
var float PawnTransmission;
var int MaxWalls;
var int MaxPawns;

// Look for the far face of the same obstacle. An inside or a front face
// is never an exit, and a blind forward jump would skip intervening hits.
function bool FindWallExit(Actor Wall, vector Entry, vector Direction, out vector Exit)
{
    local float Distance, Depth;
    local vector Probe, HitNormal, Candidate;
    local bool bHit;

    for (Distance = 8; Distance <= MaxWallDepth + 8; Distance += 8)
    {
        Probe = Entry + Direction * Distance;
        if (Wall == Level)
            bHit = Weapon.Trace(Candidate, HitNormal, Entry - Direction * 3, Probe, false) == Wall;
        else
            bHit = !Wall.TraceThisActor(Candidate, HitNormal, Entry - Direction * 3, Probe);
        if (!bHit || (HitNormal Dot Direction) < 0.05)
            continue;
        Depth = (Candidate - Entry) Dot Direction;
        if (Depth >= 0 && Depth <= MaxWallDepth)
        {
            Exit = Candidate;
            return true;
        }
    }
    return false;
}

function vector AfterPawn(Pawn Target, vector HitLocation, vector Direction)
{
    local vector Offset;
    local float Horizontal, Projection, Travel, Vertical;

    // Solve the forward cylinder exit. The ray can leave through a cap first.
    Offset = HitLocation - Target.Location;
    Horizontal = Square(Direction.X) + Square(Direction.Y);
    Travel = 100000;
    if (Horizontal > 0.00001)
    {
        Projection = Offset.X * Direction.X + Offset.Y * Direction.Y;
        Travel = (-Projection + Sqrt(FMax(0, Square(Projection) + Horizontal *
            (Square(Target.CollisionRadius) - Square(Offset.X) - Square(Offset.Y))))) / Horizontal;
    }
    if (Abs(Direction.Z) > 0.00001)
    {
        Vertical = (Target.CollisionHeight - Offset.Z * (Direction.Z / Abs(Direction.Z))) / Abs(Direction.Z);
        Travel = FMin(Travel, Vertical);
    }
    return HitLocation + Direction * (FMax(Travel, 0) + 2);
}

function DealShotDamage(Actor Other, vector HitLocation, vector Direction, float Strength)
{
    local Pawn HeadShotPawn;
    local int Damage;

    Damage = Max(1, int(DamageMax * Strength + 0.5));
    if (Vehicle(Other) != None)
        HeadShotPawn = Vehicle(Other).CheckForHeadShot(HitLocation, Direction, 1.0);
    if (HeadShotPawn != None)
        HeadShotPawn.TakeDamage(int(Damage * HeadShotDamageMult), Instigator,
            HitLocation, Momentum * Direction * Strength, DamageTypeHeadShot);
    else if (Pawn(Other) != None && Pawn(Other).IsHeadShot(HitLocation, Direction, 1.0))
        Other.TakeDamage(int(Damage * HeadShotDamageMult), Instigator,
            HitLocation, Momentum * Direction * Strength, DamageTypeHeadShot);
    else
        Other.TakeDamage(Damage, Instigator, HitLocation, Momentum * Direction * Strength, DamageType);
}

function DoTrace(vector Start, rotator Dir)
{
    local vector Direction, End, From, HitLocation, HitNormal, Exit, ImpactLocation;
    local Actor Other;
    local Pawn Target;
    local SniperWallHitEffect Impact;
    local float Strength, Depth;
    local int Walls, Pawns;
    local array<Pawn> HitPawns;
    local int Index;
    local bool bFirstSegment;

    Direction = Vector(Dir);
    End = Start + TraceRange * Direction;
    From = Start;
    Strength = 1.0;
    bFirstSegment = true;
    if (Level.NetMode != NM_Standalone || PlayerController(Instigator.Controller) == None)
        Weapon.Spawn(class'TracerProjectile', Instigator.Controller,, Start, Dir);

    while (((End - From) Dot Direction) > 0 && Strength >= 0.10)
    {
        Other = Weapon.Trace(HitLocation, HitNormal, End, From, true);
        if (bFirstSegment)
        {
            bFirstSegment = false;
            if (HitNormal != vect(0,0,0) && HitScanBlockingVolume(Other) == None && Other != Instigator)
            {
                ImpactLocation = HitLocation;
                if (Other != None && Other.bWorldGeometry)
                    ImpactLocation += HitNormal * 2;
                Impact = Weapon.Spawn(class'SniperWallHitEffect',,, ImpactLocation, rotator(-HitNormal));
                if (Impact != None)
                    Impact.FireStart = Start;
            }
        }
        if (Other == None || HitScanBlockingVolume(Other) != None || BlockingVolume(Other) != None)
            break;

        Target = Pawn(Other);
        if (Target != None && Vehicle(Target) == None)
        {
            Exit = AfterPawn(Target, HitLocation, Direction);
            if (((Exit - From) Dot Direction) <= 0)
                break;
            if (Target != Instigator)
            {
                for (Index = 0; Index < HitPawns.Length; Index++)
                    if (HitPawns[Index] == Target)
                        break;
                if (Index == HitPawns.Length)
                {
                    HitPawns[Index] = Target;
                    DealShotDamage(Target, HitLocation, Direction, Strength);
                    Strength *= PawnTransmission;
                    Pawns++;
                    if (Pawns >= MaxPawns)
                        break;
                }
            }
            From = Exit;
        }
        else if (Other.bWorldGeometry || Mover(Other) != None)
        {
            if (Walls >= MaxWalls || !FindWallExit(Other, HitLocation, Direction, Exit))
                break;
            Depth = FMax(0, (Exit - HitLocation) Dot Direction);
            From = Exit + Direction * 2;
            if (((From - HitLocation) Dot Direction) < 1)
                break;
            Strength *= WallTransmission * (1.0 - 0.30 * Depth / MaxWallDepth);
            Walls++;
        }
        else
        {
            DealShotDamage(Other, HitLocation, Direction, Strength);
            break;
        }
    }
}

defaultproperties
{
    AmmoClass=class'GhostAmmo'
    DamageType=class'GhostDamage'
    DamageTypeHeadShot=class'GhostHeadshot'
    MaxWallDepth=192
    WallTransmission=0.65
    PawnTransmission=0.72
    MaxWalls=2
    MaxPawns=4
}
