local Instance = require('sdk.classes.instance');
local mem = require('globals').mem;
local Offsets = require('sdk.offsets');

local Part = {};
Part.__index = Part;
setmetatable(Part, { __index = Instance });

function Part:new(address)
    local self = Instance:new(address);
    setmetatable(self, Part);
    return self;
end;

function Part:get_position()
    local prim = mem:read_ptr(self.address + Offsets.BasePart.Primitive);
    return mem:read_vec3(prim + Offsets.BasePart.Position);
end;

function Part:get_rotation()
    local prim = mem:read_ptr(self.address + Offsets.BasePart.Primitive);
    return mem:read_mtx3(prim + Offsets.BasePart.Rotation);
end;

function Part:set_position(value)
    local prim = mem:read_ptr(self.address + Offsets.BasePart.Primitive);
    mem:write_vec3(prim + Offsets.BasePart.Position, value);
end;

function Part:set_rotation(value)
    local prim = mem:read_ptr(self.address + Offsets.BasePart.Primitive);
    mem:write_mtx3(prim + Offsets.BasePart.Rotation, value);
end;

return Part;
