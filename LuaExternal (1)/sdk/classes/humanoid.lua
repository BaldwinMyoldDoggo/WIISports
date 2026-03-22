local Instance = require('sdk.classes.instance');
local mem = require('globals').mem;
local Offsets = require('sdk.offsets');

local Humanoid = {};
Humanoid.__index = Humanoid;
setmetatable(Humanoid, { __index = Instance });

function Humanoid:new(address)
    local self = Instance:new(address);
    setmetatable(self, Humanoid);
    return self;
end;

function Humanoid:get_walkspeed()
    local walkspeed = mem:read_float(self.address + Offsets.Humanoid.Walkspeed);
    return walkspeed;
end;

function Humanoid:set_walkspeed(value)
    mem:write_float(self.address + Offsets.Humanoid.Walkspeed, value);
    mem:write_float(self.address + Offsets.Humanoid.WalkspeedCheck, value);
end;

function Humanoid:get_jumppower()
    local jumppower = mem:read_float(self.address + Offsets.Humanoid.JumpPower);
    return jumppower;
end;

function Humanoid:set_jumppower(value)
    mem:write_float(self.address + Offsets.Humanoid.JumpPower, value);
end;

function Humanoid:get_health()
    return mem:read_float(self.address + Offsets.Humanoid.Health);
end;

function Humanoid:get_max_health()
    return mem:read_float(self.address + Offsets.Humanoid.MaxHealth);
end;

return Humanoid;
