class LavaHitSparks extends xEmitter;

defaultproperties
{
    mSpawningType=ST_Explode
    mRegen=False
    mStartParticles=15
    mMaxParticles=18
    mLifeRange(0)=0.25
    mLifeRange(1)=0.58
    mPosDev=(X=3.0,Y=3.0,Z=3.0)
    mSpeedRange(0)=70.0
    mSpeedRange(1)=185.0
    mPosRelative=False
    mRandOrient=True
    mDirDev=(X=1.0,Y=1.0,Z=1.0)
    mSizeRange(0)=5.0
    mSizeRange(1)=10.0
    mGrowthRate=-6.0
    mMassRange(0)=0.75
    mMassRange(1)=1.2
    mAttenKa=0.16
    LifeSpan=0.75
    Begin Object Class=FinalBlend Name=LavaHitSparksBlend
        Material=Texture'LavaShock2004.Art.LavaEmber'
        FrameBufferBlending=FB_Brighten
        ZWrite=False
        TwoSided=True
    End Object
    Skins(0)=LavaHitSparksBlend
    Style=STY_Additive
    RemoteRole=ROLE_None
}
