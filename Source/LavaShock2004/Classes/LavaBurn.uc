class LavaBurn extends Emitter;

var Pawn Source;
var Controller SourceController;
var int TicksLeft;

function Refresh(Pawn Igniter)
{
    Source = Igniter;
    if (Igniter.Controller != None)
        SourceController = Igniter.Controller;
    else
        SourceController = Igniter.DelayedDamageInstigatorController;

    if (TicksLeft == 0)
        SetTimer(0.6, true);
    TicksLeft = 5;
}

function Timer()
{
    local Pawn Victim;

    Victim = Pawn(Owner);
    if (Victim == None || Victim.Health <= 0 || Victim.PhysicsVolume.bWaterVolume
        || (SourceController != None && Victim.GetTeamNum() != 255
            && Victim.GetTeamNum() == SourceController.GetTeamNum()))
    {
        Destroy();
        return;
    }

    if (Source == None || Source.Controller != SourceController)
        Victim.SetDelayedDamageInstigatorController(SourceController);
    Victim.TakeDamage(4, Source, Victim.Location, vect(0,0,0), class'LavaBurnDamage');
    if (--TicksLeft <= 0 || Victim.Health <= 0)
        Destroy();
}

defaultproperties
{
    Begin Object Class=SpriteEmitter Name=LavaBurnFlames
        DrawStyle=PTDS_Brighten
        Texture=Texture'EmitterTextures.MultiFrame.fire3'
        TextureUSubdivisions=4
        TextureVSubdivisions=4
        BlendBetweenSubdivisions=True
        UseRandomSubdivision=True
        UniformSize=True
        FadeOut=True
        FadeOutStartTime=0.16
        SpinParticles=True
        StartSpinRange=(X=(Min=-0.08,Max=0.08))
        MaxParticles=35
        InitialParticlesPerSecond=45.0
        StartLocationRange=(X=(Min=-13,Max=13),Y=(Min=-13,Max=13),Z=(Min=-22,Max=14))
        StartSizeRange=(X=(Min=10,Max=20))
        StartVelocityRange=(X=(Min=-14,Max=14),Y=(Min=-14,Max=14),Z=(Min=25,Max=85))
        LifetimeRange=(Min=0.30,Max=0.55)
    End Object
    Emitters(0)=SpriteEmitter'LavaBurnFlames'
    AutoDestroy=False
    bNoDelete=False
    bNetTemporary=False
    RemoteRole=ROLE_SimulatedProxy
    bHardAttach=True
}
