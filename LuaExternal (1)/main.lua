local mem = require('globals').mem;
local ffi = require('ffi');
local Datamodel = require('sdk.classes.datamodel');
local VisualEngine = require('sdk.classes.visualengine');
local Part = require('sdk.classes.part');
local Player = require('sdk.classes.player');

local datamodel = Datamodel:get();
local visualengine = VisualEngine:get();
local workspace = datamodel:get_workspace();
local camera = workspace:get_camera();
local players = datamodel:get_players();
local localplayer = players:get_local_player();

print('-------------------------------------------------');
print(' Welcome to cool lua external REPL by zChar');
print('-------------------------------------------------');
print("Pid: " .. mem.pid);
print(string.format('Base address: 0x%X', mem.base_address));
print(string.format('Handle: 0x%X', tonumber(ffi.cast('uintptr_t', mem.process_handle))));
print('-------------------------------------------------');
print(string.format('Datamodel: 0x%X', tonumber(ffi.cast('uintptr_t', Datamodel:get().address))));
print(string.format('VisualEngine: 0x%X', tonumber(ffi.cast('uintptr_t', VisualEngine:get().address))));
print('-------------------------------------------------');
print('Player: ' .. localplayer:get_name());
print("Type 'help' for a list of commands");
print('-------------------------------------------------');

local commands = {};
local help_info = {};

local function add_command(name, func, help_text, aliases)
    commands[name] = func;
    help_info[name] = help_text;
    if aliases then
        for _, alias in ipairs(aliases) do
            commands[alias] = func;
        end
    end
end;

-- I keep echo because i like it
add_command('echo', function(arg)
    print(arg);
end, "echo <text> - Prints text to the console", { "print" });

add_command('walkspeed', function(arg)
    local n = tonumber(arg);
    local character = localplayer:get_model_instance();
    local humanoid = character:get_humanoid();

    if n then
        humanoid:set_walkspeed(n);
        print("Walkspeed set to " .. n);
    else
        print("Walkspeed: " .. humanoid:get_walkspeed());
    end
end, "walkspeed [val] - Gets or sets walkspeed", { "ws" });

add_command('jumppower', function(arg)
    local n = tonumber(arg);
    local character = localplayer:get_model_instance();
    local humanoid = character:get_humanoid();

    if n then
        humanoid:set_jumppower(n);
        print("JumpPower set to " .. n);
    else
        print("JumpPower: " .. humanoid:get_jumppower());
    end
end, "jumppower [val] - Gets or sets jumppower", { "jp" });

add_command('gravity', function(arg)
    local n = tonumber(arg);
    if n then
        workspace:set_gravity(n);
        print("Gravity set to " .. n);
    else
        print("Gravity: " .. workspace:get_gravity());
    end
end, "gravity [val] - Gets or sets workspace gravity");

add_command('camera', function(args)
    local sub, val = args:match("^(%S+)%s*(.-)%s*$");
    sub = sub or args:match("^(%S+)") or args;
    val = val or "";

    if sub == "pos" then
        print(camera:get_position());
    elseif sub == "rot" then
        print(camera:get_rotation());
    elseif sub == "fov" then
        if val ~= "" then
            camera:set_fov(tonumber(val));
            print("FOV set to " .. val);
        else
            print("FOV: " .. camera:get_fov());
        end
    elseif sub == "" then
        print(string.format("Camera: 0x%X", tonumber(ffi.cast('uintptr_t', camera.address))));
        print("  pos - position");
        print("  rot - rotation");
        print("  fov <val> - field of view");
    else
        print('Invalid argument to camera (pos/rot/fov)');
    end
end, "camera <subcommand> - Camera controls (pos, rot, fov)");

add_command('fov', function(arg)
    local n = tonumber(arg);
    if n then
        camera:set_fov(n);
        print("FOV set to " .. n);
    else
        print("FOV: " .. camera:get_fov());
    end
end, "fov [val] - Shorthand for camera fov");

add_command('visualengine', function(args)
    local sub = args:match("^(%S+)") or args;
    if sub == "viewmatrix" then
        print(visualengine:get_view_matrix());
    elseif sub == "dimensions" then
        print(visualengine:get_dimensions());
    elseif sub == "" then
        print(string.format("VisualEngine: 0x%X", tonumber(ffi.cast('uintptr_t', visualengine.address))));
        print("  viewmatrix - view matrix");
        print("  dimensions - dimensions");
    else
        print('Invalid argument to visualengine (viewmatrix/dimensions)');
    end
end, "visualengine <subcommand> - VisualEngine info (viewmatrix, dimensions)", { "ve" });

add_command('plist', function()
    local all_players = players:get_children();
    print("Players (" .. #all_players .. "):");
    for _, p in ipairs(all_players) do
        print(string.format("  [%s] - 0x%X", p:get_name(), tonumber(ffi.cast('uintptr_t', p.address))));
    end
end, "plist - Lists all players");

add_command('pinfo', function(name)
    if not name or name == "" then
        print("Usage: pinfo <name>");
        return;
    end

    local p_inst = players:find_first_child(name);
    if not p_inst or p_inst.address == 0 then
        print("Player not found: " .. name);
        return;
    end

    local p = Player:new(p_inst.address);
    local character = p:get_model_instance();
    local humanoid = character:get_humanoid();

    print(string.format("Player: %s (0x%X)", p:get_name(), tonumber(ffi.cast('uintptr_t', p.address))));
    print(string.format("  Health: %d/%d", humanoid:get_health(), humanoid:get_max_health()));
    print(string.format("  Position: %s",
        tostring(character:find_first_child("HumanoidRootPart").address ~= 0 and
            Part:new(character:find_first_child("HumanoidRootPart").address):get_position() or "Unknown")));
    print(string.format("  Walkspeed: %d, JumpPower: %d", humanoid:get_walkspeed(), humanoid:get_jumppower()));
end, "pinfo <name> - Shows info about a player");

add_command('tp', function(args)
    local target_name = args:match("^(%S+)");
    if not target_name then
        print("Usage: tp <player_name>");
        return;
    end

    local target_p_inst = players:find_first_child(target_name);
    if not target_p_inst or target_p_inst.address == 0 then
        print("Player not found: " .. target_name);
        return;
    end

    local target_player = Player:new(target_p_inst.address);
    local target_char = target_player:get_model_instance();
    local target_root = target_char:find_first_child("HumanoidRootPart");

    if target_root.address == 0 then
        print("Target root part not found");
        return;
    end

    local local_char = localplayer:get_model_instance();
    local local_root = local_char:find_first_child("HumanoidRootPart");

    if local_root.address == 0 then
        print("Local root part not found");
        return;
    end

    local target_pos = Part:new(target_root.address):get_position();
    Part:new(local_root.address):set_position(target_pos);
    print("Teleported to " .. target_name);
end, "tp <name> - Teleports to a player");

add_command('localplayer', function()
    local character = localplayer:get_model_instance();
    local humanoid = character:get_humanoid();
    local root = character:find_first_child("HumanoidRootPart");
    local pos = root.address ~= 0 and Part:new(root.address):get_position() or "Unknown";

    print("LocalPlayer: " .. localplayer:get_name());
    print(string.format("  Health: %d/%d", humanoid:get_health(), humanoid:get_max_health()));
    print(string.format("  Position: %s", tostring(pos)));
    print(string.format("  Walkspeed: %d, JumpPower: %d", humanoid:get_walkspeed(), humanoid:get_jumppower()));
end, "localplayer - Shows your info", { "lp", "me" });

add_command('help', function(arg)
    if arg and arg ~= "" then
        if help_info[arg] then
            print(help_info[arg]);
        else
            print("No help for: " .. arg);
        end
    else
        print("Available commands:");
        local sorted_cmds = {};
        for k in pairs(help_info) do table.insert(sorted_cmds, k); end
        table.sort(sorted_cmds);
        for _, k in ipairs(sorted_cmds) do
            local text = help_info[k];
            if text then
                print("  " .. text);
            end
        end
    end
end, "help [command] - Shows this help message");

add_command('exit', function()
    print("Ok bye");
    os.exit();
end, "exit - Bye", { "quit" });

while true do
    io.write("> ");
    local line = io.read();
    if not line then break; end

    local cmd, arg = line:match("^(%S+)%s*(.*)$");

    if cmd and commands[cmd] then
        commands[cmd](arg);
    else
        print("Invalid command: " .. (cmd or "nil"));
    end
end;
