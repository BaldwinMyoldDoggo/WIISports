local Instance = require('sdk.classes.instance');
local Humanoid = require('sdk.classes.humanoid');

local Model = {};
Model.__index = Model;
setmetatable(Model, { __index = Instance });

function Model:new(address)
    local self = Instance:new(address);
    setmetatable(self, Model);
    return self;
end;

function Model:get_humanoid()
    return Humanoid:new(self:find_first_child_of_class('Humanoid').address);
end;

return Model;
