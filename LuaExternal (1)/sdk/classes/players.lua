local Instance = require('sdk.classes.instance');
local mem = require('globals').mem;
local Offsets = require('sdk.offsets');
local Player = require('sdk.classes.player');

local Players = {};
Players.__index = Players;
setmetatable(Players, { __index = Instance });

function Players:new(address)
    local self = Instance:new(address);
    setmetatable(self, Players);
    return self;
end;

function Players:get_local_player()
    local local_player = mem:read_ptr(self.address + Offsets.Player.LocalPlayer);
    return Player:new(local_player);
end;

return Players;
