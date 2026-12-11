class LavaArt extends Object abstract;

#exec TEXTURE IMPORT NAME=LavaOriginalRay FILE=Textures\LavaOriginalRay.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaCoreLow FILE=Textures\LavaCoreLow.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaCore FILE=Textures\LavaCore.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaOriginalFlare FILE=Textures\LavaOriginalFlare.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaOriginalSparkle FILE=Textures\LavaOriginalSparkle.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaImpactRingTexture FILE=Textures\LavaImpactRingTexture.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaComboRingTexture FILE=Textures\LavaComboRingTexture.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaOriginalCoil FILE=Textures\LavaOriginalCoil.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaOriginalBeamFlash FILE=Textures\LavaOriginalBeamFlash.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaOriginalAltFlash FILE=Textures\LavaOriginalAltFlash.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaOriginalAltThird FILE=Textures\LavaOriginalAltThird.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaDarkEnergy FILE=Textures\LavaDarkEnergy.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaOriginalVortex FILE=Textures\LavaOriginalVortex.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaSphereElectricity FILE=Textures\LavaSphereElectricity.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaComboBurst FILE=Textures\LavaComboBurst.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaHeatDecal FILE=Textures\LavaHeatDecal.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaEmber FILE=Textures\LavaEmber.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaPanel FILE=Textures\LavaPanel.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaShell FILE=Textures\LavaShell.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaAmmoShell FILE=Textures\LavaAmmoShell.tga GROUP=Art LODSET=3
#exec TEXTURE IMPORT NAME=LavaRifleIcon FILE=Textures\LavaRifleIcon.tga GROUP=Art MIPS=OFF LODSET=0 UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP
#exec TEXTURE IMPORT NAME=LavaAmmoIcon FILE=Textures\LavaAmmoIcon.tga GROUP=Art MIPS=OFF LODSET=0 UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP

struct Article
{
    var Material Original;
    var Material Warm;
};

var transient array<Article> Cache;
var transient FinalBlend EmissivePanel;

static function Material PaintedTexture(Material Source)
{
    switch (string(Source))
    {
    case "XWeapons_rc.Effects.ShockBeamTex":
        return Texture'LavaShock2004.Art.LavaOriginalRay';
    case "XEffectMat.Shock.shock_core_low":
        return Texture'LavaShock2004.Art.LavaCoreLow';
    case "XEffectMat.Shock.shock_core":
        return Texture'LavaShock2004.Art.LavaCore';
    case "XEffectMat.Shock.shock_flare_a":
        return Texture'LavaShock2004.Art.LavaOriginalFlare';
    case "XEffectMat.Shock.shock_sparkle":
        return Texture'LavaShock2004.Art.LavaOriginalSparkle';
    case "XEffectMat.Shock.shock_ring_b":
        return Texture'LavaShock2004.Art.LavaImpactRingTexture';
    case "XEffectMat.Shock.Shock_ring_a":
        return Texture'LavaShock2004.Art.LavaComboRingTexture';
    case "XEffectMat.Shock.purple_line":
        return Texture'LavaShock2004.Art.LavaOriginalCoil';
    case "XEffectMat.Shock.shock_flash":
        return Texture'LavaShock2004.Art.LavaOriginalBeamFlash';
    case "XGameShaders.WeaponShaders.shock_muzflash_1st":
        return Texture'LavaShock2004.Art.LavaOriginalAltFlash';
    case "XGameShaders.WeaponShaders.shock_muzflash_3rd":
        return Texture'LavaShock2004.Art.LavaOriginalAltThird';
    case "XEffectMat.Shock.shock_Energy_green_faded":
        return Texture'LavaShock2004.Art.LavaDarkEnergy';
    case "XEffectMat.Shock.Shock_Elec_a":
        return Texture'LavaShock2004.Art.LavaOriginalVortex';
    case "DeployableTex.Effects.C_T_Electricity_SG":
        return Texture'LavaShock2004.Art.LavaSphereElectricity';
    case "XEffectMat.Shock.ShockComboFlash":
        return Texture'LavaShock2004.Art.LavaComboBurst';
    case "XEffects.ShockHeatDecal":
        return Texture'LavaShock2004.Art.LavaHeatDecal';
    }
    return Source;
}

static function CopySettings(Object Destination, Object Source, string Settings)
{
    local array<string> Fields;
    local int Index;

    Split(Settings, " ", Fields);
    for (Index = 0; Index < Fields.Length; Index++)
        Destination.SetPropertyText(Fields[Index], Source.GetPropertyText(Fields[Index]));
}

// Copy only the Shock Rifle's material nodes. The game still owns and uses the original graph.
static function Material Warm(Material Source)
{
    local int Index;
    local Material Result;

    if (Source == None)
        return None;

    for (Index = 0; Index < default.Cache.Length; Index++)
        if (default.Cache[Index].Original == Source)
            return default.Cache[Index].Warm;

    Result = BuildWarm(Source);
    Index = default.Cache.Length;
    default.Cache.Length = Index + 1;
    default.Cache[Index].Original = Source;
    default.Cache[Index].Warm = Result;
    return Result;
}

static function Material BuildWarm(Material Source)
{
    local Material Result;
    local string Properties;

    if (Texture(Source) != None)
        return PaintedTexture(Source);

    if (FinalBlend(Source) != None)
    {
        Result = new(None) class'FinalBlend';
        FinalBlend(Result).Material = Warm(FinalBlend(Source).Material);
        Properties = "FrameBufferBlending ZWrite ZTest AlphaTest TwoSided AlphaRef";
    }
    else if (Combiner(Source) != None)
    {
        Result = new(None) class'Combiner';
        Combiner(Result).Material1 = Warm(Combiner(Source).Material1);
        Combiner(Result).Material2 = Warm(Combiner(Source).Material2);
        Combiner(Result).Mask = Combiner(Source).Mask;
        Properties = "CombineOperation AlphaOperation InvertMask Modulate2X Modulate4X";
    }
    else if (Shader(Source) != None)
    {
        Result = new(None) class'Shader';
        Shader(Result).Diffuse = Warm(Shader(Source).Diffuse);
        Shader(Result).SelfIllumination = Warm(Shader(Source).SelfIllumination);
        Shader(Result).SelfIlluminationMask = Shader(Source).SelfIlluminationMask;
        Shader(Result).Opacity = Shader(Source).Opacity;
        Shader(Result).Specular = Shader(Source).Specular;
        Shader(Result).SpecularityMask = Shader(Source).SpecularityMask;
        Shader(Result).Detail = Shader(Source).Detail;
        Properties = "OutputBlending TwoSided Wireframe ModulateStaticLighting2X ModulateSpecular2X PerformLightingOnSpecularPass DetailScale";
    }
    else if (TexPanner(Source) != None || TexScaler(Source) != None)
    {
        Result = new(None) Source.Class;
        TexModifier(Result).Material = Warm(TexModifier(Source).Material);
        Properties = "TexCoordSource TexCoordCount TexCoordProjected ";
        if (TexPanner(Source) != None)
            Properties $= "PanDirection PanRate";
        else
            Properties $= "UScale VScale UOffset VOffset";
    }
    else
        return Source;

    CopySettings(Result, Source, Properties);
    return Result;
}

static function Material WeaponPanel()
{
    local TexPanner Flow;

    if (default.EmissivePanel != None)
        return default.EmissivePanel;

    Flow = new(None) class'TexPanner';
    Flow.Material = Texture'LavaShock2004.Art.LavaPanel';
    Flow.PanDirection = rot(0,49152,0);
    Flow.PanRate = 0.10;

    default.EmissivePanel = new(None) class'FinalBlend';
    default.EmissivePanel.Material = Flow;
    default.EmissivePanel.FrameBufferBlending = FB_Brighten;
    default.EmissivePanel.ZWrite = false;
    default.EmissivePanel.TwoSided = true;
    return default.EmissivePanel;
}
