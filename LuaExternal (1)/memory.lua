local Memory = {};
Memory.__index = Memory;

local ffi = require('ffi');
local Offsets = require('sdk.offsets');
local mathlib = require('sdk.math');

ffi.cdef([[
typedef unsigned long       DWORD;
typedef int                 BOOL;
typedef unsigned char       BYTE;
typedef unsigned short      WORD;
typedef long                LONG;
typedef unsigned long long  ULONG_PTR;
typedef void*               HANDLE;
typedef const char*         LPCSTR;
typedef void*               LPVOID;
typedef const void*         LPCVOID;
typedef unsigned long long  SIZE_T;

typedef struct {
  DWORD dwSize;
  DWORD cntUsage;
  DWORD th32ProcessID;
  ULONG_PTR th32DefaultHeapID;
  DWORD th32ModuleID;
  DWORD cntThreads;
  DWORD th32ParentProcessID;
  LONG  pcPriClassBase;
  DWORD dwFlags;
  char  szExeFile[260];
} PROCESSENTRY32;

typedef struct {
  DWORD dwSize;
  DWORD th32ModuleID;
  DWORD th32ProcessID;
  DWORD GlblcntUsage;
  DWORD ProccntUsage;
  BYTE* modBaseAddr;
  DWORD modBaseSize;
  HANDLE hModule;
  char szModule[256];
  char szExePath[260];
} MODULEENTRY32;

HANDLE CreateToolhelp32Snapshot(DWORD dwFlags, DWORD th32ProcessID);
BOOL Process32First(HANDLE hSnapshot, PROCESSENTRY32* lppe);
BOOL Process32Next(HANDLE hSnapshot, PROCESSENTRY32* lppe);
BOOL Module32First(HANDLE hSnapshot, MODULEENTRY32* lpme);
BOOL Module32Next(HANDLE hSnapshot, MODULEENTRY32* lpme);
BOOL CloseHandle(HANDLE hObject);

HANDLE OpenProcess(DWORD dwDesiredAccess, BOOL bInheritHandle, DWORD dwProcessId);

BOOL ReadProcessMemory(
  HANDLE hProcess,
  LPCVOID lpBaseAddress,
  LPVOID lpBuffer,
  SIZE_T nSize,
  SIZE_T* lpNumberOfBytesRead
);

BOOL WriteProcessMemory(
  HANDLE hProcess,
  LPVOID lpBaseAddress,
  LPCVOID lpBuffer,
  SIZE_T nSize,
  SIZE_T* lpNumberOfBytesWritten
);
]]);

local k32                       = ffi.load('kernel32');

local TH32CS_SNAPPROCESS        = 0x00000002;
local TH32CS_SNAPMODULE         = 0x00000008;
local TH32CS_SNAPMODULE32       = 0x00000010;

local PROCESS_VM_READ           = 0x0010;
local PROCESS_VM_WRITE          = 0x0020;
local PROCESS_VM_OPERATION      = 0x0008;
local PROCESS_QUERY_INFORMATION = 0x0400;

local function get_pid(proc_name)
    local snap = k32.CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
    local entry = ffi.new('PROCESSENTRY32');
    entry.dwSize = ffi.sizeof(entry);

    if k32.Process32First(snap, entry) == 0 then
        k32.CloseHandle(snap);
        return nil;
    end

    repeat
        local exe = ffi.string(entry.szExeFile);
        if exe:lower() == proc_name:lower() then
            k32.CloseHandle(snap);
            return entry.th32ProcessID;
        end
    until k32.Process32Next(snap, entry) == 0;

    k32.CloseHandle(snap);
    return nil;
end;

local function get_base_address(pid)
    local snap = k32.CreateToolhelp32Snapshot(TH32CS_SNAPMODULE, pid);
    local entry = ffi.new('MODULEENTRY32');
    entry.dwSize = ffi.sizeof(entry);

    if k32.Module32First(snap, entry) == 0 then
        k32.CloseHandle(snap);
        return nil;
    end

    local base = tonumber(ffi.cast("uintptr_t", entry.modBaseAddr));
    k32.CloseHandle(snap);
    return base;
end;


function Memory.new(proc_name)
    local self = setmetatable({}, Memory);

    self.pid = get_pid(proc_name);
    self.base_address = get_base_address(self.pid);

    local proc_handle = k32.OpenProcess(
        PROCESS_VM_READ + PROCESS_VM_WRITE + PROCESS_VM_OPERATION + PROCESS_QUERY_INFORMATION, 0, self.pid);
    assert(proc_handle ~= nil, "Failed to get process handle");
    self.process_handle = ffi.gc(proc_handle, k32.CloseHandle);

    return self;
end;

function Memory:read_ptr(addr)
    local buf = ffi.new('ULONG_PTR[1]');
    k32.ReadProcessMemory(self.process_handle, ffi.cast('LPCVOID', addr), buf, ffi.sizeof(buf), nil);
    return tonumber(buf[0]);
end;

function Memory:read_i64(addr)
    local buf = ffi.new('LONG[1]');
    k32.ReadProcessMemory(self.process_handle, ffi.cast('LPCVOID', addr), buf, ffi.sizeof(buf), nil);
    return buf[0];
end;

function Memory:read_i32(addr)
    local buf = ffi.new('int[1]');
    k32.ReadProcessMemory(self.process_handle, ffi.cast('LPCVOID', addr), buf, ffi.sizeof(buf), nil);
    return buf[0];
end;

function Memory:read_i8(addr)
    local buf = ffi.new('char[1]');
    k32.ReadProcessMemory(self.process_handle, ffi.cast('LPCVOID', addr), buf, ffi.sizeof(buf), nil);
    return buf[0];
end;

function Memory:read_float(addr)
    local buf = ffi.new('float[1]');
    k32.ReadProcessMemory(self.process_handle, ffi.cast('LPCVOID', addr), buf, ffi.sizeof(buf), nil);
    return buf[0];
end;

function Memory:read_string(addr)
    local length = self:read_i32(addr + Offsets.Misc.StringLength);
    if length >= 16 then
        addr = self:read_ptr(addr);
    end

    local buf = ffi.new('char[256]');

    for i = 0, ffi.sizeof(buf) - 1 do
        buf[i] = self:read_i8(addr + i);

        if buf[i] == '\0' then break; end
    end

    return ffi.string(buf);
end;

function Memory:read_vec2(addr)
    local buf = ffi.new("Vector2");
    k32.ReadProcessMemory(self.process_handle, ffi.cast("LPCVOID", addr), buf, ffi.sizeof(buf), nil);
    return buf;
end;

function Memory:read_vec3(addr)
    local buf = ffi.new("Vector3");
    k32.ReadProcessMemory(self.process_handle, ffi.cast("LPCVOID", addr), buf, ffi.sizeof(buf), nil);
    return buf;
end;

function Memory:read_vec4(addr)
    local buf = ffi.new("Vector4");
    k32.ReadProcessMemory(self.process_handle, ffi.cast("LPCVOID", addr), buf, ffi.sizeof(buf), nil);
    return buf;
end;

function Memory:read_mtx3(addr)
    local buf = ffi.new("Matrix3");
    k32.ReadProcessMemory(self.process_handle, ffi.cast("LPCVOID", addr), buf, ffi.sizeof(buf), nil);
    return buf;
end;

function Memory:read_mtx4(addr)
    local buf = ffi.new("Matrix4");
    k32.ReadProcessMemory(self.process_handle, ffi.cast("LPCVOID", addr), buf, ffi.sizeof(buf), nil);
    return buf;
end;

function Memory:read_cframe(addr)
    local buf = ffi.new("CFrame");
    k32.ReadProcessMemory(self.process_handle, ffi.cast("LPCVOID", addr), buf, ffi.sizeof(buf), nil);
    return buf;
end;

function Memory:read_color3(addr)
    local buf = ffi.new("Color3");
    k32.ReadProcessMemory(self.process_handle, ffi.cast("LPCVOID", addr), buf, ffi.sizeof(buf), nil);
    return buf;
end;

function Memory:write_float(addr, value)
    local buf = ffi.new("float[1]", value);
    k32.WriteProcessMemory(
        self.process_handle,
        ffi.cast("LPVOID", addr),
        buf,
        ffi.sizeof(buf),
        nil
    );
end;

function Memory:write_vec3(addr, value)
    k32.WriteProcessMemory(
        self.process_handle,
        ffi.cast("LPVOID", addr),
        value,
        ffi.sizeof(value),
        nil
    );
end;

function Memory:write_mtx3(addr, value)
    k32.WriteProcessMemory(
        self.process_handle,
        ffi.cast("LPVOID", addr),
        value,
        ffi.sizeof(value),
        nil
    );
end;

return Memory;
