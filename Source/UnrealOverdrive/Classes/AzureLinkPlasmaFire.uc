class AzureLinkPlasmaFire extends LinkAltFire;

#exec OBJ LOAD FILE=XEffectMat.utx

var Material PlasmaFlashMaterial;
var Material LinkedFlashMaterial;

static function Material GetFlashMaterial(int LinkCount)
{
    if (LinkCount > 0)
        return default.LinkedFlashMaterial;

    return default.PlasmaFlashMaterial;
}

function Projectile SpawnProjectile(vector Start, rotator Dir)
{
    local LinkProjectile Bolt;
    local int LinkCount;

    LinkCount = LinkGun(Weapon).Links;
    Bolt = LinkProjectile(Weapon.Spawn(ProjectileClass,,,
        Start + Vector(Dir) * 10.0 * LinkCount, Dir));
    if (Bolt != None)
    {
        Bolt.Links = LinkCount;
        Bolt.LinkAdjust();
    }
    return Bolt;
}

function FlashMuzzleFlash()
{
    if (FlashEmitter != None)
        FlashEmitter.Skins[0] = GetFlashMaterial(LinkGun(Weapon).Links);

    Super(ProjectileFire).FlashMuzzleFlash();
}

defaultproperties
{
    AmmoClass=class'AzureLinkAmmo'

    Begin Object Class=ConstantColor Name=FlashTint
        Color=(R=29,G=20,B=112,A=255)
    End Object

    Begin Object Class=Combiner Name=TintedPlasmaFlash
        Material1=Texture'XEffectMat.Link.link_muzmesh_green'
        Material2=FlashTint
        CombineOperation=CO_Multiply
        AlphaOperation=AO_Use_Alpha_From_Material1
        Modulate4X=True
    End Object
    Begin Object Class=FinalBlend Name=PlasmaFlashBlend
        Material=TintedPlasmaFlash
        FrameBufferBlending=FB_Brighten
        ZWrite=False
        TwoSided=True
    End Object

    Begin Object Class=Combiner Name=TintedLinkedFlash
        Material1=Texture'XEffectMat.Link.link_muzmesh_yellow'
        Material2=FlashTint
        CombineOperation=CO_Multiply
        AlphaOperation=AO_Use_Alpha_From_Material1
        Modulate4X=True
    End Object
    Begin Object Class=FinalBlend Name=LinkedFlashBlend
        Material=TintedLinkedFlash
        FrameBufferBlending=FB_Brighten
        ZWrite=False
        TwoSided=True
    End Object

    PlasmaFlashMaterial=PlasmaFlashBlend
    LinkedFlashMaterial=LinkedFlashBlend
    ProjectileClass=class'AzureLinkBolt'
}
