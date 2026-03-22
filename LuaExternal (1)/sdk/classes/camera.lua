local Instance = require('sdk.classes.instance');
local mem = require('globals').mem;
local Offsets = require('sdk.offsets');

local Camera = {};
Camera.__index = Camera;
setmetatable(Camera, { __index = Instance });

function Camera:new(address)
    local self = Instance:new(address);
    setmetatable(self, Camera);
    return self;
end;

function Camera:get_rotation()
    local rot = mem:read_mtx3(self.address + Offsets.Camera.Rotation);
    return rot;
end;

function Camera:get_position()
    local pos = mem:read_vec3(self.address + Offsets.Camera.Position);
    return pos;
end;

function Camera:get_fov()
    local rads = mem:read_float(self.address + Offsets.Camera.FieldOfView);
    return math.floor(rads * 180 / math.pi + 0.5);
end;

function Camera:set_fov(fov)
    fov = math.floor(fov + 0.5);
    local rads = fov * math.pi / 180;
    mem:write_float(self.address + Offsets.Camera.FieldOfView, rads);
end;

return Camera;
