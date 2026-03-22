local mem = require('globals').mem;
local Offsets = require('sdk.offsets');

local VisualEngine = {};
VisualEngine.__index = VisualEngine;

function VisualEngine:new(addr)
    local self = setmetatable({}, VisualEngine);
    self.address = addr;
    return self;
end;

function VisualEngine:get()
    local visualengine_ptr = mem:read_ptr(mem.base_address + Offsets.VisualEngine.Pointer);
    return VisualEngine:new(visualengine_ptr);
end;

function VisualEngine:get_view_matrix()
    local view_matrix = mem:read_mtx4(self.address + Offsets.VisualEngine.ViewMatrix);
    return view_matrix;
end;

function VisualEngine:get_dimensions()
    local dimensions = mem:read_vec2(self.address + Offsets.VisualEngine.Dimensions);
    return dimensions;
end;

return VisualEngine;
