local mem = require('globals').mem;
local Offsets = require('sdk.offsets');

local Instance = {};
Instance.__index = Instance;

function Instance:new(address)
    local self = setmetatable({}, Instance);
    self.address = address;
    return self;
end;

function Instance:get_name()
    local name_ptr = mem:read_ptr(self.address + Offsets.Instance.Name);
    return mem:read_string(name_ptr);
end;

function Instance:get_class()
    local classAddress = mem:read_ptr(self.address + Offsets.Instance.ClassDescriptor);
    local className = mem:read_ptr(classAddress + Offsets.Instance.ClassName);
    return mem:read_string(className);
end;

function Instance:get_children()
    local container = {};

    local start = mem:read_ptr(self.address + Offsets.Instance.ChildrenStart);
    local cend = mem:read_ptr(start + Offsets.Instance.ChildrenEnd);

    local instances = mem:read_ptr(start);
    while instances ~= cend do
        local child = Instance:new(mem:read_ptr(instances));
        table.insert(container, child);
        instances = instances + 0x10;
    end

    return container;
end;

function Instance:get_descendants()
    local container = {};

    local stack = self:get_children();

    while #stack ~= 0 do
        local instance = table.remove(stack);

        table.insert(container, instance);
        local children = instance:get_children();
        for i = 1, #children do
            table.insert(stack, children[i]);
        end
    end

    return container;
end;

function Instance:find_first_child(name)
    for _, v in ipairs(self:get_children()) do
        if v:get_name() == name then
            return v;
        end
    end
    return Instance:new(0);
end;

function Instance:find_first_child_of_class(class_name)
    for _, v in ipairs(self:get_children()) do
        if v:get_class() == class_name then
            return v;
        end
    end
    return Instance:new(0);
end;

function Instance:find_first_descendant(name)
    for _, v in ipairs(self:get_descendants()) do
        if v:get_name() == name then
            return v;
        end
    end
end;

return Instance;
