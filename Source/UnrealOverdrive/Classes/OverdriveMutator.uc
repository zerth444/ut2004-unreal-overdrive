class OverdriveMutator extends Mutator;

function PreBeginPlay()
{
    Super.PreBeginPlay();
    if (Level.NetMode != NM_Standalone)
        AddToPackageMap();
}

function PostBeginPlay()
{
    Super.PostBeginPlay();
    Level.Game.AddGameModifier(Spawn(class'CorrosiveRules'));
    Level.Game.AddGameModifier(Spawn(class'LavaDamageRules'));
    Level.Game.AddGameModifier(Spawn(class'VenomDamageRules'));
    Spawn(class'AzureLinkHitEffects');
}

function string GetInventoryClassOverride(string InventoryClassName)
{
    local string Key;
    Key = Super.GetInventoryClassOverride(InventoryClassName);
    if (Key ~= "XWeapons.SniperRifle") return "UnrealOverdrive.BloodRifle";
    if (Key ~= "XWeapons.SniperAmmo") return "UnrealOverdrive.BloodAmmo";
    if (Key ~= "XWeapons.Minigun") return "UnrealOverdrive.ElectroMinigun";
    if (Key ~= "XWeapons.MinigunAmmo") return "UnrealOverdrive.ElectroAmmo";
    if (Key ~= "UTClassic.ClassicSniperRifle") return "UnrealOverdrive.GhostRifle";
    if (Key ~= "UTClassic.ClassicSniperAmmo") return "UnrealOverdrive.GhostAmmo";
    if (Key ~= "XWeapons.FlakCannon") return "UnrealOverdrive.PrismCannon";
    if (Key ~= "XWeapons.FlakAmmo") return "UnrealOverdrive.PrismAmmo";
    if (Key ~= "XWeapons.AssaultRifle") return "UnrealOverdrive.VenomRifle";
    if (Key ~= "XWeapons.AssaultAmmo") return "UnrealOverdrive.VenomAmmo";
    if (Key ~= "XWeapons.RocketLauncher") return "UnrealOverdrive.VoidLauncher";
    if (Key ~= "XWeapons.RocketAmmo") return "UnrealOverdrive.VoidAmmo";
    if (Key ~= "XWeapons.ShieldGun") return "UnrealOverdrive.GoldShieldGun";
    if (Key ~= "XWeapons.ShockRifle") return "UnrealOverdrive.LavaRifle";
    if (Key ~= "XWeapons.ShockAmmo") return "UnrealOverdrive.LavaAmmo";
    if (Key ~= "XWeapons.LinkGun") return "UnrealOverdrive.AzureLinkGun";
    if (Key ~= "XWeapons.LinkAmmo") return "UnrealOverdrive.AzureLinkAmmo";
    if (Key ~= "Onslaught.ONSGrenadeLauncher") return "UnrealOverdrive.ClusterGun";
    if (Key ~= "Onslaught.ONSGrenadeAmmo") return "UnrealOverdrive.ClusterAmmo";
    if (Key ~= "XWeapons.BioRifle") return "UnrealOverdrive.CorrosiveGun";
    if (Key ~= "XWeapons.BioAmmo") return "UnrealOverdrive.CorrosiveAmmo";
    if (Key ~= "XWeapons.TransLauncher") return "UnrealOverdrive.ShadowGun";
    if (Key ~= "XWeapons.Redeemer") return "UnrealOverdrive.SolarGun";
    return Key;
}

function class<Weapon> OverrideWeapon(class<Weapon> W)
{
    if (W == class'XWeapons.SniperRifle') return class'BloodRifle';
    if (W == class'XWeapons.Minigun') return class'ElectroMinigun';
    if (W == class'UTClassic.ClassicSniperRifle') return class'GhostRifle';
    if (W == class'XWeapons.FlakCannon') return class'PrismCannon';
    if (W == class'XWeapons.AssaultRifle') return class'VenomRifle';
    if (W == class'XWeapons.RocketLauncher') return class'VoidLauncher';
    if (W == class'XWeapons.ShieldGun') return class'GoldShieldGun';
    if (W == class'XWeapons.ShockRifle') return class'LavaRifle';
    if (W == class'XWeapons.LinkGun') return class'AzureLinkGun';
    if (W == class'Onslaught.ONSGrenadeLauncher') return class'ClusterGun';
    if (W == class'XWeapons.BioRifle') return class'CorrosiveGun';
    if (W == class'XWeapons.TransLauncher') return class'ShadowGun';
    if (W == class'XWeapons.Redeemer') return class'SolarGun';
    return W;
}

function class<Weapon> GetDefaultWeapon()
{
    return OverrideWeapon(Super.GetDefaultWeapon());
}

function bool SwapAmmo(Ammo Original, class<Ammo> NewClass)
{
    local Ammo Box;
    Box = Spawn(NewClass, Original.Owner, Original.Tag, Original.Location, Original.Rotation);
    if (Box == None)
        return false;
    Box.AmmoAmount = Original.AmmoAmount;
    Box.RespawnTime = Original.RespawnTime;
    Box.Event = Original.Event;
    if (Original.MyMarker != None)
    {
        Box.MyMarker = Original.MyMarker;
        Box.MyMarker.MarkedItem = Box;
        Original.MyMarker = None;
    }
    return true;
}

function bool CheckReplacement(Actor Other, out byte bSuperRelevant)
{
    local xWeaponBase Stand;
    local WeaponLocker Locker;
    local int I;

    Stand = xWeaponBase(Other);
    if (Stand != None)
        Stand.WeaponType = OverrideWeapon(Stand.WeaponType);
    Locker = WeaponLocker(Other);
    if (Locker != None)
        for (I=0; I<Locker.Weapons.Length; I++)
            Locker.Weapons[I].WeaponClass = OverrideWeapon(Locker.Weapons[I].WeaponClass);

    if (Pickup(Other) == None)
        return Super.CheckReplacement(Other, bSuperRelevant);

    if (Other.Class == class'SniperRiflePickup') return !ReplaceWith(Other, "UnrealOverdrive.BloodPickup");
    if (Other.Class == class'MinigunPickup') return !ReplaceWith(Other, "UnrealOverdrive.ElectroPickup");
    if (Other.Class == class'ClassicSniperRiflePickup') return !ReplaceWith(Other, "UnrealOverdrive.GhostRiflePickup");
    if (Other.Class == class'FlakCannonPickup') return !ReplaceWith(Other, "UnrealOverdrive.PrismPickup");
    if (Other.Class == class'AssaultRiflePickup') return !ReplaceWith(Other, "UnrealOverdrive.VenomPickup");
    if (Other.Class == class'RocketLauncherPickup') return !ReplaceWith(Other, "UnrealOverdrive.VoidPickup");
    if (Other.Class == class'ShieldGunPickup') return !ReplaceWith(Other, "UnrealOverdrive.GoldShieldPickup");
    if (Other.Class == class'ShockRiflePickup') return !ReplaceWith(Other, "UnrealOverdrive.LavaRiflePickup");
    if (Other.Class == class'LinkGunPickup') return !ReplaceWith(Other, "UnrealOverdrive.AzureLinkPickup");
    if (Other.Class == class'ONSGrenadePickup') return !ReplaceWith(Other, "UnrealOverdrive.ClusterPickup");
    if (Other.Class == class'BioRiflePickup') return !ReplaceWith(Other, "UnrealOverdrive.CorrosivePickup");
    if (Other.Class == class'TransPickup') return !ReplaceWith(Other, "UnrealOverdrive.ShadowPickup");
    if (Other.Class == class'RedeemerPickup') return !ReplaceWith(Other, "UnrealOverdrive.SolarPickup");
    if (Other.Class == class'SniperAmmoPickup') return !SwapAmmo(Ammo(Other), class'BloodAmmoPickup');
    if (Other.Class == class'MinigunAmmoPickup') return !SwapAmmo(Ammo(Other), class'ElectroAmmoPickup');
    if (Other.Class == class'ClassicSniperAmmoPickup') return !SwapAmmo(Ammo(Other), class'GhostAmmoPickup');
    if (Other.Class == class'FlakAmmoPickup') return !SwapAmmo(Ammo(Other), class'PrismAmmoPickup');
    if (Other.Class == class'AssaultAmmoPickup') return !SwapAmmo(Ammo(Other), class'VenomAmmoPickup');
    if (Other.Class == class'RocketAmmoPickup') return !SwapAmmo(Ammo(Other), class'VoidAmmoPickup');
    if (Other.Class == class'ShockAmmoPickup') return !SwapAmmo(Ammo(Other), class'LavaAmmoPickup');
    if (Other.Class == class'LinkAmmoPickup') return !SwapAmmo(Ammo(Other), class'AzureLinkAmmoPickup');
    if (Other.Class == class'ONSGrenadeAmmoPickup') return !SwapAmmo(Ammo(Other), class'ClusterAmmoPickup');
    if (Other.Class == class'BioAmmoPickup') return !SwapAmmo(Ammo(Other), class'CorrosiveAmmoPickup');
    return Super.CheckReplacement(Other, bSuperRelevant);
}

defaultproperties
{
    FriendlyName="Unreal Overdrive"
    Description="Thirteen weapons in one mutator, from Gold Shield Gun to Solar Redeemer. Lava Shock Rifle uses standard ammo costs."
    GroupName="UnrealOverdrive"
}
