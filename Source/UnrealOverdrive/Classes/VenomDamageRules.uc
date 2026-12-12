class VenomDamageRules extends GameRules;

function int NetDamage(int OriginalDamage, int Damage, Pawn Injured, Pawn InstigatedBy,
                       vector HitLocation, out vector Momentum, class<DamageType> DamageType)
{
    local VenomPoison Poison;

    Damage = Super.NetDamage(OriginalDamage, Damage, Injured, InstigatedBy, HitLocation, Momentum, DamageType);
    if (Damage <= 0 || Injured == None || Vehicle(Injured) != None || Injured == InstigatedBy
        || InstigatedBy == None || Injured.Health <= Damage
        || (Injured.GetTeamNum() != 255 && Injured.GetTeamNum() == InstigatedBy.GetTeamNum())
        || (DamageType != class'VenomBullet' && DamageType != class'VenomBlast'))
        return Damage;

    foreach Injured.ChildActors(class'VenomPoison', Poison)
    {
        Poison.Refresh(InstigatedBy);
        return Damage;
    }

    Poison = Spawn(class'VenomPoison', Injured,, Injured.Location);
    if (Poison != None)
    {
        Poison.SetBase(Injured);
        Poison.Refresh(InstigatedBy);
    }
    return Damage;
}
