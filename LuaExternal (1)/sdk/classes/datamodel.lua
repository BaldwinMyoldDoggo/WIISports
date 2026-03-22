local Instance = require('sdk.classes.instance');
local mem = require('globals').mem;
local Offsets = require('sdk.offsets');
local Players = require('sdk.classes.players');
local Workspace = require('sdk.classes.workspace');

local Datamodel = {};
Datamodel.__index = Datamodel;
setmetatable(Datamodel, { __index = Instance });

function Datamodel:new(address)
    local self = Instance:new(address);
    setmetatable(self, Datamodel);
    return self;
end;

function Datamodel:get()
    local fake = mem:read_ptr(mem.base_address + Offsets.FakeDataModel.Pointer);
    local real = mem:read_ptr(fake + Offsets.FakeDataModel.RealDataModel);
    return Datamodel:new(real);
end;

function Datamodel:get_players()
    return Players:new(self:find_first_child_of_class("Players").address);
end;

function Datamodel:get_workspace()
    return Workspace:new(self:find_first_child_of_class("Workspace").address);
end;

return Datamodel;
