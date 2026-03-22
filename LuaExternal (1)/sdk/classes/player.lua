local Instance = require('sdk.classes.instance');
local mem = require('globals').mem;
local Offsets = require('sdk.offsets');
local Model = require('sdk.classes.model');

local Player = {};
Player.__index = Player;
setmetatable(Player, { __index = Instance });

function Player:new(address)
    local self = Instance:new(address);
    setmetatable(self, Player);
    return self;
end;

function Player:get_model_instance()
    local model_instance = mem:read_ptr(self.address + Offsets.Player.ModelInstance);
    return Model:new(model_instance);
end;

return Player;
