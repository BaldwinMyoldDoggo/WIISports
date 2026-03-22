local Instance = require('sdk.classes.instance');
local mem = require('globals').mem;
local Offsets = require('sdk.offsets');
local Camera = require('sdk.classes.camera');

local Workspace = {};
Workspace.__index = Workspace;
setmetatable(Workspace, { __index = Instance });

function Workspace:new(address)
    local self = Instance:new(address);
    setmetatable(self, Workspace);
    return self;
end;

function Workspace:get_camera()
    local camera = mem:read_ptr(self.address + Offsets.Workspace.CurrentCamera);
    return Camera:new(camera);
end;

function Workspace:get_gravity()
    local container = mem:read_ptr(self.address + Offsets.Workspace.GravityContainer);
    return mem:read_float(container + Offsets.Workspace.Gravity);
end;

function Workspace:set_gravity(value)
    local container = mem:read_ptr(self.address + Offsets.Workspace.GravityContainer);
    mem:write_float(container + Offsets.Workspace.Gravity, value);
end;

return Workspace;
