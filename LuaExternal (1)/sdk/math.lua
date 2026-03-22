local ffi = require('ffi');

ffi.cdef [[
typedef struct { float x, y; } Vector2;
typedef struct { float x, y, z; } Vector3;
typedef struct { float x, y, z, w; } Vector4;

typedef struct { float m[9]; } Matrix3;
typedef struct { float m[16]; } Matrix4;

typedef struct {
    Matrix3 rot;
    float px,py,pz;
} CFrame;

typedef struct { float r,g,b; } Color3;
]];

local mathlib = {};

mathlib.Vector2 = {};
mathlib.Vector2.__index = mathlib.Vector2;

function mathlib.Vector2.new(x, y)
    return ffi.new("Vector2", x or 0, y or 0);
end;

function mathlib.Vector2.new_from_table(t)
    return ffi.new("Vector2", t.x or 0, t.y or 0);
end;

function mathlib.Vector2:__tostring()
    return string.format("Vector2(%f, %f)", self.x, self.y);
end;

function mathlib.Vector2:Magnitude()
    return math.sqrt(self.x ^ 2 + self.y ^ 2);
end;

function mathlib.Vector2:Normalize()
    local m = self:Magnitude();
    if m == 0 then return mathlib.Vector2.new(0, 0); end
    return mathlib.Vector2.new(self.x / m, self.y / m);
end;

function mathlib.Vector2:Dot(o)
    return self.x * o.x + self.y * o.y;
end;

mathlib.Vector2.__add = function(a, b) return mathlib.Vector2.new(a.x + b.x, a.y + b.y); end;
mathlib.Vector2.__sub = function(a, b) return mathlib.Vector2.new(a.x - b.x, a.y - b.y); end;
mathlib.Vector2.__mul = function(a, b)
    if type(b) == "number" then
        return mathlib.Vector2.new(a.x * b, a.y * b);
    else
        return mathlib.Vector2.new(a.x * b.x, a.y * b.y);
    end
end;
mathlib.Vector2.__div = function(a, b)
    if type(b) == "number" then
        return mathlib.Vector2.new(a.x / b, a.y / b);
    else
        return mathlib.Vector2.new(a.x * b.x, a.y * b.y);
    end
end;

ffi.metatype("Vector2", mathlib.Vector2);

mathlib.Vector3 = {};
mathlib.Vector3.__index = mathlib.Vector3;

function mathlib.Vector3.new(x, y, z)
    return ffi.new("Vector3", x or 0, y or 0, z or 0);
end;

function mathlib.Vector3.new_from_table(t)
    return ffi.new("Vector3", t.x or 0, t.y or 0, t.z or 0);
end;

function mathlib.Vector3:__tostring()
    return string.format("Vector3(%f, %f, %f)", self.x, self.y, self.z);
end;

function mathlib.Vector3:Magnitude()
    return math.sqrt(self.x ^ 2 + self.y ^ 2 + self.z ^ 2);
end;

function mathlib.Vector3:Normalize()
    local m = self:Magnitude();
    if m == 0 then return mathlib.Vector3.new(0, 0, 0); end
    return mathlib.Vector3.new(self.x / m, self.y / m, self.z / m);
end;

function mathlib.Vector3:Dot(o)
    return self.x * o.x + self.y * o.y + self.z * o.z;
end;

function mathlib.Vector3:Cross(o)
    return mathlib.Vector3.new(
        self.y * o.z - self.z * o.y,
        self.z * o.x - self.x * o.z,
        self.x * o.y - self.y * o.x
    );
end;

mathlib.Vector3.__add = function(a, b) return mathlib.Vector3.new(a.x + b.x, a.y + b.y, a.z + b.z); end;
mathlib.Vector3.__sub = function(a, b) return mathlib.Vector3.new(a.x - b.x, a.y - b.y, a.z - b.z); end;
mathlib.Vector3.__mul = function(a, b)
    if type(b) == "number" then
        return mathlib.Vector3.new(a.x * b, a.y * b, a.z * b);
    else
        return mathlib.Vector3.new(a.x * b.x, a.y * b.y, a.z * b.z);
    end
end;
mathlib.Vector3.__div = function(a, b)
    if type(b) == "number" then
        return mathlib.Vector3.new(a.x / b, a.y / b, a.z / b);
    else
        return mathlib.Vector3.new(a.x / b.x, a.y / b.y, a.z / b.z);
    end
end;

ffi.metatype("Vector3", mathlib.Vector3);

mathlib.Vector4 = {};
mathlib.Vector4.__index = mathlib.Vector4;

function mathlib.Vector4.new(x, y, z, w)
    return ffi.new("Vector4", x or 0, y or 0, z or 0, w or 0);
end;

function mathlib.Vector4:__tostring()
    return string.format("Vector4(%f, %f, %f, %f)", self.x, self.y, self.z, self.w);
end;

function mathlib.Vector4:Dot(o)
    return self.x * o.x + self.y * o.y + self.z * o.z + self.w * o.w;
end;

function mathlib.Vector4:Magnitude()
    return math.sqrt(self.x ^ 2 + self.y ^ 2 + self.z ^ 2 + self.w ^ 2);
end;

function mathlib.Vector4:Normalize()
    local m = self:Magnitude();
    if m == 0 then return mathlib.Vector4.new(0, 0, 0, 0); end
    return mathlib.Vector4.new(self.x / m, self.y / m, self.z / m, self.w / m);
end;

mathlib.Vector4.__add = function(a, b) return mathlib.Vector4.new(a.x + b.x, a.y + b.y, a.z + b.z, a.w + b.w); end;
mathlib.Vector4.__sub = function(a, b) return mathlib.Vector4.new(a.x - b.x, a.y - b.y, a.z - b.z, a.w - b.w); end;
mathlib.Vector4.__mul = function(a, b)
    if type(b) == "number" then
        return mathlib.Vector4.new(a.x * b, a.y * b, a.z * b, a.w * b);
    else
        return mathlib.Vector4.new(a.x * b.x, a.y * b.y, a.z * b.z, a.w * b.w);
    end
end;
mathlib.Vector4.__div = function(a, b)
    if type(b) == "number" then
        return mathlib.Vector4.new(a.x / b, a.y / b, a.z / b, a.w / b);
    else
        return mathlib.Vector4.new(a.x / b.x, a.y / b.y, a.z / b.z, a.w / b.w);
    end
end;

ffi.metatype("Vector4", mathlib.Vector4);

mathlib.Matrix3 = {};
mathlib.Matrix3.__index = mathlib.Matrix3;

function mathlib.Matrix3.new(t)
    local m = ffi.new("Matrix3");
    if t then
        for i = 0, 8 do m.m[i] = t[i + 1] or 0; end
    else
        m.m[0], m.m[1], m.m[2] = 1, 0, 0;
        m.m[3], m.m[4], m.m[5] = 0, 1, 0;
        m.m[6], m.m[7], m.m[8] = 0, 0, 1;
    end
    return m;
end;

function mathlib.Matrix3:Mul(o)
    local r, a, b = {}, self.m, o.m;
    for i = 0, 2 do
        for j = 0, 2 do
            r[i * 3 + j] = a[i * 3 + 0] * b[0 * 3 + j] + a[i * 3 + 1] * b[1 * 3 + j] + a[i * 3 + 2] * b[2 * 3 + j];
        end
    end
    return mathlib.Matrix3.new(r);
end;

function mathlib.Matrix3:__tostring()
    return string.format("Matrix3(\n    %f, %f, %f,\n    %f, %f, %f,\n    %f, %f, %f\n)",
        self.m[0], self.m[1], self.m[2],
        self.m[3], self.m[4], self.m[5],
        self.m[6], self.m[7], self.m[8]);
end;

ffi.metatype("Matrix3", mathlib.Matrix3);

mathlib.Matrix4 = {};
mathlib.Matrix4.__index = mathlib.Matrix4;

function mathlib.Matrix4.new(t)
    local m = ffi.new("Matrix4");
    if t then
        for i = 0, 15 do m.m[i] = t[i + 1] or 0; end
    else
        for i = 0, 15 do m.m[i] = (i % 5 == 0) and 1 or 0; end
    end
    return m;
end;

function mathlib.Matrix4:Mul(o)
    local r, a, b = {}, self.m, o.m;
    for i = 0, 3 do
        for j = 0, 3 do
            r[i * 4 + j] = a[i * 4 + 0] * b[0 * 4 + j] + a[i * 4 + 1] * b[1 * 4 + j] + a[i * 4 + 2] * b[2 * 4 + j] +
                a[i * 4 + 3] * b[3 * 4 + j];
        end
    end
    return mathlib.Matrix4.new(r);
end;

function mathlib.Matrix4:__tostring()
    return string.format(
        "Matrix4(\n    %f, %f, %f, %f,\n    %f, %f, %f, %f,\n    %f, %f, %f, %f,\n    %f, %f, %f, %f\n)",
        self.m[0], self.m[1], self.m[2], self.m[3],
        self.m[4], self.m[5], self.m[6], self.m[7],
        self.m[8], self.m[9], self.m[10], self.m[11],
        self.m[12], self.m[13], self.m[14], self.m[15]);
end;

ffi.metatype("Matrix4", mathlib.Matrix4);

mathlib.CFrame = {};
mathlib.CFrame.__index = mathlib.CFrame;

function mathlib.CFrame.new(rot, pos)
    pos = pos or mathlib.Vector3.new();
    rot = rot or mathlib.Matrix3.new();
    local cf = ffi.new("CFrame");
    cf.rot = rot;
    cf.px = pos.x;
    cf.py = pos.y;
    cf.pz = pos.z;
    return cf;
end;

function mathlib.CFrame:Position()
    return mathlib.Vector3.new(self.px, self.py, self.pz);
end;

function mathlib.CFrame:__tostring()
    local rot_str = tostring(self.rot):gsub("\n", "\n    ");
    return string.format("CFrame(\n    pos: %f, %f, %f,\n    rot: %s\n)", self.px, self.py, self.pz, rot_str);
end;

ffi.metatype("CFrame", mathlib.CFrame);

mathlib.Color3 = {};
mathlib.Color3.__index = mathlib.Color3;

function mathlib.Color3.new(r, g, b)
    return ffi.new("Color3", r or 0, g or 0, b or 0);
end;

function mathlib.Color3:toHex()
    local r = math.floor(self.r * 255);
    local g = math.floor(self.g * 255);
    local b = math.floor(self.b * 255);
    return string.format("#%02X%02X%02X", r, g, b);
end;

function mathlib.Color3.fromHex(hex)
    hex = hex:gsub("#", "");
    local r = tonumber(hex:sub(1, 2), 16) / 255;
    local g = tonumber(hex:sub(3, 4), 16) / 255;
    local b = tonumber(hex:sub(5, 6), 16) / 255;
    return mathlib.Color3.new(r, g, b);
end;

function mathlib.Color3:__tostring()
    return string.format("Color3(%f, %f, %f)", self.r, self.g, self.b);
end;

ffi.metatype("Color3", mathlib.Color3);

function mathlib.Vector3:WorldToScreen(viewMatrix, dimensions)
    local quat = mathlib.Vector4.new(0, 0, 0, 0);

    quat.x = (self.x * viewMatrix.m[0]) + (self.y * viewMatrix.m[1]) + (self.z * viewMatrix.m[2]) + viewMatrix.m[3];
    quat.y = (self.x * viewMatrix.m[4]) + (self.y * viewMatrix.m[5]) + (self.z * viewMatrix.m[6]) + viewMatrix.m[7];
    quat.z = (self.x * viewMatrix.m[8]) + (self.y * viewMatrix.m[9]) + (self.z * viewMatrix.m[10]) + viewMatrix.m[11];
    quat.w = (self.x * viewMatrix.m[12]) + (self.y * viewMatrix.m[13]) + (self.z * viewMatrix.m[14]) + viewMatrix.m[15];

    if quat.w < 0.5 then
        return mathlib.Vector2.new(-1, -1);
    end

    local ndc = mathlib.Vector3.new(0, 0, 0);

    ndc.x = quat.x / quat.w;
    ndc.y = quat.y / quat.w;
    ndc.z = quat.z / quat.w;

    local screenPos = mathlib.Vector2.new(
        (dimensions.x / 2 * ndc.x) + (dimensions.x / 2),
        -(dimensions.y / 2 * ndc.y) + (dimensions.y / 2)
    );

    return screenPos;
end;

return mathlib;
