-- Imtheo offsets
local Offsets = {};

Offsets.ClientVersion = "version-80c7b8e578f241ff";

Offsets.AnimationTrack = {
    Animation = 0xd0,
    Animator = 0x118,
    IsPlaying = 0x5a8,
    Looped = 0xf5,
    Speed = 0xe4,
};

Offsets.BasePart = {
    AssemblyAngularVelocity = 0xfc,
    AssemblyLinearVelocity = 0xf0,
    Color3 = 0x194,
    Material = 0x0,
    Position = 0xe4,
    Primitive = 0x148,
    PrimitiveFlags = 0x1ae,
    PrimitiveOwner = 0x210,
    Rotation = 0xc0,
    Shape = 0x1b1,
    Size = 0x1b0,
    Transparency = 0xf0,
    ValidatePrimitive = 0x6,
};

Offsets.ByteCode = {
    Pointer = 0x10,
    Size = 0x20,
};

Offsets.Camera = {
    CameraSubject = 0xe8,
    CameraType = 0x158,
    FieldOfView = 0x160,
    Position = 0x11c,
    Rotation = 0xf8,
    Viewport = 0x2ac,
};

Offsets.ClickDetector = {
    MaxActivationDistance = 0x100,
    MouseIcon = 0xe0,
};

Offsets.DataModel = {
    CreatorId = 0x188,
    GameId = 0x190,
    GameLoaded = 0x5f8,
    JobId = 0x138,
    PlaceId = 0x198,
    PlaceVersion = 0x1b4,
    PrimitiveCount = 0x438,
    ScriptContext = 0x3f0,
    ServerIP = 0x5e0,
    Workspace = 0x178,
};

Offsets.FFlags = {
    DebugDisableTimeoutDisconnect = 0x6898e08,
    EnableLoadModule = 0x688de60,
    PartyPlayerInactivityTimeoutInSeconds = 0x684892c,
    PhysicsSenderMaxBandwidthBps = 0x6848e04,
    PhysicsSenderMaxBandwidthBpsScaling = 0x6848e04,
    TaskSchedulerTargetFps = 0x75a7c64,
    WebSocketServiceEnableClientCreation = 0x68a5bf8,
    WorldStepMax = 0x684ca74,
    WorldStepsOffsetAdjustRate = 0x684ca70,
};

Offsets.FakeDataModel = {
    Pointer = 0x7c75728,
    RealDataModel = 0x1c0,
};

Offsets.GuiObject = {
    BackgroundColor3 = 0x548,
    BorderColor3 = 0x554,
    Image = 0xa00,
    LayoutOrder = 0x584,
    Position = 0x518,
    RichText = 0xaa8,
    Rotation = 0x188,
    ScreenGui_Enabled = 0x4cc,
    Size = 0x538,
    Text = 0xe08,
    TextColor3 = 0xeb8,
    Visible = 0x5b1,
};

Offsets.Humanoid = {
    AutoRotate = 0x1d9,
    FloorMaterial = 0x190,
    Health = 0x194,
    HipHeight = 0x1a0,
    HumanoidState = 0x8d8,
    HumanoidStateID = 0x20,
    Jump = 0x1dd,
    JumpHeight = 0x1ac,
    JumpPower = 0x1b0,
    MaxHealth = 0x1b4,
    MaxSlopeAngle = 0x1b8,
    MoveDirection = 0x158,
    RigType = 0x1c8,
    Walkspeed = 0x1d4,
    WalkspeedCheck = 0x3c0,
};

Offsets.Instance = {
    AttributeContainer = 0x48,
    AttributeList = 0x18,
    AttributeToNext = 0x58,
    AttributeToValue = 0x18,
    ChildrenEnd = 0x8,
    ChildrenStart = 0x70,
    ClassBase = 0xcf0,
    ClassDescriptor = 0x18,
    ClassName = 0x8,
    Name = 0xb0,
    Parent = 0x68,
};

Offsets.Lighting = {
    Ambient = 0xd8,
    Brightness = 0x120,
    ClockTime = 0x1b8,
    ColorShift_Bottom = 0xf0,
    ColorShift_Top = 0xe4,
    ExposureCompensation = 0x12c,
    FogColor = 0xfc,
    FogEnd = 0x134,
    FogStart = 0x138,
    GeographicLatitude = 0x190,
    OutdoorAmbient = 0x108,
};

Offsets.LocalScript = {
    ByteCode = 0x1a8,
};

Offsets.MeshPart = {
    MeshId = 0x2e8,
    Texture = 0x318,
};

Offsets.Misc = {
    Adornee = 0x108,
    AnimationId = 0xd0,
    RequireLock = 0x0,
    StringLength = 0x10,
    Value = 0xd0,
};

Offsets.Model = {
    PrimaryPart = 0x278,
    Scale = 0x164,
};

Offsets.ModuleScript = {
    ByteCode = 0x150,
};

Offsets.MouseService = {
    InputObject = 0x100,
    MousePosition = 0xec,
    SensitivityPointer = 0x7cfd200,
};

Offsets.Player = {
    CameraMode = 0x318,
    Country = 0x110,
    DisplayName = 0x130,
    Gender = 0xeb8,
    LocalPlayer = 0x130,
    MaxZoomDistance = 0x310,
    MinZoomDistance = 0x314,
    ModelInstance = 0x380,
    Mouse = 0xd28,
    Team = 0x290,
    UserId = 0x2b8,
};

Offsets.PlayerConfigurer = {
    OverrideDuration = 0x3b8,
    Pointer = 0x7c53948,
};

Offsets.PlayerMouse = {
    Icon = 0xe0,
    Workspace = 0x168,
};

Offsets.PrimitiveFlags = {
    Anchored = 0x2,
    CanCollide = 0x8,
    CanTouch = 0x10,
};

Offsets.ProximityPrompt = {
    ActionText = 0xd0,
    Enabled = 0x156,
    GamepadKeyCode = 0x13c,
    HoldDuration = 0x140,
    KeyCode = 0x144,
    MaxActivationDistance = 0x148,
    ObjectText = 0xf0,
    RequiresLineOfSight = 0x157,
};

Offsets.RenderView = {
    DeviceD3D11 = 0x8,
    VisualEngine = 0x10,
};

Offsets.RunService = {
    HeartbeatFPS = 0xb8,
    HeartbeatTask = 0xe8,
};

Offsets.Sky = {
    MoonAngularSize = 0x25c,
    MoonTextureId = 0xe0,
    SkyboxBk = 0x110,
    SkyboxDn = 0x140,
    SkyboxFt = 0x170,
    SkyboxLf = 0x1a0,
    SkyboxOrientation = 0x250,
    SkyboxRt = 0x1d0,
    SkyboxUp = 0x200,
    StarCount = 0x260,
    SunAngularSize = 0x254,
    SunTextureId = 0x230,
};

Offsets.SpecialMesh = {
    MeshId = 0x108,
    Scale = 0x164,
};

Offsets.StatsItem = {
    Value = 0xc8,
};

Offsets.TaskScheduler = {
    FakeDataModelToDataModel = 0x1b0,
    JobEnd = 0x1d8,
    JobName = 0x18,
    JobStart = 0x1d0,
    MaxFPS = 0x1b0,
    Pointer = 0x7d33708,
    RenderJobToFakeDataModel = 0x38,
    RenderJobToRenderView = 0x218,
};

Offsets.Team = {
    BrickColor = 0xd0,
};

Offsets.Textures = {
    Decal_Texture = 0x198,
    Texture_Texture = 0x198,
};

Offsets.VisualEngine = {
    Dimensions = 0x720,
    Pointer = 0x775e8d0,
    ToDataModel1 = 0x700,
    ToDataModel2 = 0x1c0,
    ViewMatrix = 0x120,
};

Offsets.Workspace = {
    CurrentCamera = 0x460,
    DistributedGameTime = 0x480,
    Gravity = 0x1d0,
    GravityContainer = 0x3d8,
    PrimitivesPointer1 = 0x3d8,
    PrimitivesPointer2 = 0x240,
    ReadOnlyGravity = 0x940,
};

return Offsets;
