class ElectroTracer extends NewTracer;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Emitters[0].ColorMultiplierRange.X.Min = 0.12;
    Emitters[0].ColorMultiplierRange.X.Max = 0.18;
    Emitters[0].ColorMultiplierRange.Y.Min = 0.76;
    Emitters[0].ColorMultiplierRange.Y.Max = 0.92;
    Emitters[0].ColorMultiplierRange.Z.Min = 1.0;
    Emitters[0].ColorMultiplierRange.Z.Max = 1.0;
}
