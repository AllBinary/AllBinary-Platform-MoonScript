-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
FrameQuality = {}
package.loaded['org.allbinary.graphics.opengles.FrameQuality'] = FrameQuality
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_fmax
java_fmax = (a, b) ->
  if a != a
    return a
  if b != b
    return b
  if a == 0 and b == 0
    if 1 / a < 0
      return b
    return a
  if a >= b
    return a
  return b
local java_fmin
java_fmin = (a, b) ->
  if a != a
    return a
  if b != b
    return b
  if a == 0 and b == 0
    if 1 / b < 0
      return b
    return a
  if a <= b
    return a
  return b
FrameQuality.__index = FrameQuality
FrameQuality.className = 'FrameQuality'
FrameQuality.javaClassName = 'org.allbinary.graphics.opengles.FrameQuality'
FrameQuality._init_fields = =>
  if self.scene_pFrameQuality == nil
    self.scene_pFrameQuality = 0
  if self.previous_pFrameQuality == nil
    self.previous_pFrameQuality = 0
  if self.readyAt_pFrameQuality == nil
    self.readyAt_pFrameQuality = 0
  if self.elapsed_pFrameQuality == nil
    self.elapsed_pFrameQuality = 0
  if self.count_pFrameQuality == nil
    self.count_pFrameQuality = 0
  if self.late_pFrameQuality == nil
    self.late_pFrameQuality = 0
  if self.slowWindows_pFrameQuality == nil
    self.slowWindows_pFrameQuality = 0
  if self.averageMs_f_pFrameQuality == nil
    self.averageMs_f_pFrameQuality = 0
  if self.latePercent_f_pFrameQuality == nil
    self.latePercent_f_pFrameQuality = 0
  return
FrameQuality._jinit = (self) ->
  FrameQuality._init_fields(self)
  return self
FrameQuality.new = ->
  return FrameQuality._jinit(setmetatable({}, FrameQuality))
FrameQuality.averageMs = =>
  return self.averageMs_f_pFrameQuality
FrameQuality.latePercent = =>
  return self.latePercent_f_pFrameQuality
FrameQuality.name = (level) ->
  return FrameQuality.NAMES[level + 1]
FrameQuality.reset = =>
  self.scene_pFrameQuality = FrameQuality.NONE
  self.slowWindows_pFrameQuality = 0
  return
FrameQuality.sample = (now, currentScene, targetMs, level) =>
  delta = now - self.previous_pFrameQuality
  self.previous_pFrameQuality = now
  if (not rawequal(currentScene, FrameQuality.DEMO)) or (not rawequal(currentScene, self.scene_pFrameQuality)) or delta <= 0 or delta > 500
    self.scene_pFrameQuality = currentScene
    self.readyAt_pFrameQuality = now + FrameQuality.WINDOW_MS
    self.elapsed_pFrameQuality = 0
    self.count_pFrameQuality = 0
    self.late_pFrameQuality = 0
    self.slowWindows_pFrameQuality = 0
    return -(1)
  if now < self.readyAt_pFrameQuality
    return -(1)
  self.elapsed_pFrameQuality = self.elapsed_pFrameQuality + (delta)
  self.count_pFrameQuality = (((self.count_pFrameQuality + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if delta > (((targetMs + FrameQuality.CLOCK_TOLERANCE_MS) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self.late_pFrameQuality = (((self.late_pFrameQuality + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if self.elapsed_pFrameQuality < FrameQuality.WINDOW_MS
    return -(1)
  self.averageMs_f_pFrameQuality = ((((java_ldiv((self.elapsed_pFrameQuality + java_idiv(self.count_pFrameQuality, 2)), self.count_pFrameQuality))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.latePercent_f_pFrameQuality = java_idiv((((self.late_pFrameQuality * 100) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.count_pFrameQuality)
  slow = self.latePercent_f_pFrameQuality >= FrameQuality.LATE_LIMIT_PERCENT or (self.latePercent_f_pFrameQuality >= 10 and self.averageMs_f_pFrameQuality > (((targetMs + FrameQuality.CLOCK_TOLERANCE_MS) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.elapsed_pFrameQuality = 0
  self.count_pFrameQuality = 0
  self.late_pFrameQuality = 0
  if not (slow)
    self.slowWindows_pFrameQuality = 0
    return level
  self.slowWindows_pFrameQuality = (((self.slowWindows_pFrameQuality + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if self.slowWindows_pFrameQuality < 2 and self.averageMs_f_pFrameQuality < java_idiv((((targetMs * 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 2)
    return -(1)
  self.slowWindows_pFrameQuality = 0
  self.readyAt_pFrameQuality = now + 750
  return math.max(FrameQuality.LEGACY, (((level - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
FrameQuality.LEGACY = 0
FrameQuality.LOW = 1
FrameQuality.MEDIUM = 2
FrameQuality.HIGH = 3
FrameQuality.ULTRA = 4
FrameQuality.NONE = 0
FrameQuality.DEMO = 1
FrameQuality.GAME_START = 2
FrameQuality.NAMES = {'Legacy', 'Low', 'Medium', 'High', 'Ultra'}
FrameQuality.WINDOW_MS = 3000
FrameQuality.CLOCK_TOLERANCE_MS = 1
FrameQuality.LATE_LIMIT_PERCENT = 20
return FrameQuality

