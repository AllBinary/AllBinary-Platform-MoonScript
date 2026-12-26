-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
BaseAdaptiveQuality = {}
package.loaded['org.allbinary.graphics.opengles.BaseAdaptiveQuality'] = BaseAdaptiveQuality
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BaseRenderQualitySource = java_lazy('org.allbinary.graphics.opengles.BaseRenderQualitySource')
FrameQuality = java_lazy('org.allbinary.graphics.opengles.FrameQuality')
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
BaseAdaptiveQuality.__index = BaseAdaptiveQuality
BaseAdaptiveQuality.className = 'BaseAdaptiveQuality'
BaseAdaptiveQuality.javaClassName = 'org.allbinary.graphics.opengles.BaseAdaptiveQuality'
BaseAdaptiveQuality._init_fields = =>
  self.QUALITY_pBaseAdaptiveQuality = ' quality='
  self.CACHED_pBaseAdaptiveQuality = ' cached='
  self.START_METHOD_pBaseAdaptiveQuality = 'start'
  self.MEASURED_pBaseAdaptiveQuality = ' measured='
  self.SCENE_pBaseAdaptiveQuality = ' scene='
  self.DEMO_pBaseAdaptiveQuality = 'demo'
  self.AVERAGE_MS_pBaseAdaptiveQuality = ' averageMs='
  self.TARGET_MS_pBaseAdaptiveQuality = ' targetMs='
  self.LATE_PERCENT_pBaseAdaptiveQuality = ' latePercent='
  self.STABLE_pBaseAdaptiveQuality = ' stable='
  self.NEXT_LAUNCH_pBaseAdaptiveQuality = ' nextLaunch='
  self.MEASURE_METHOD_pBaseAdaptiveQuality = 'measure'
  self.sampler_pBaseAdaptiveQuality = FrameQuality.new()
  if self.source_pBaseAdaptiveQuality == nil
    self.source_pBaseAdaptiveQuality = nil
  if self.tag_pBaseAdaptiveQuality == nil
    self.tag_pBaseAdaptiveQuality = nil
  if self.saved_pBaseAdaptiveQuality == nil
    self.saved_pBaseAdaptiveQuality = 0
  if self.qualityLevel_f_pBaseAdaptiveQuality == nil
    self.qualityLevel_f_pBaseAdaptiveQuality = 0
  if self.reportedStable_pBaseAdaptiveQuality == nil
    self.reportedStable_pBaseAdaptiveQuality = false
  if self.lastScene_pBaseAdaptiveQuality == nil
    self.lastScene_pBaseAdaptiveQuality = 0
  if self.pendingLegacy_pBaseAdaptiveQuality == nil
    self.pendingLegacy_pBaseAdaptiveQuality = false
  return
BaseAdaptiveQuality._jinit = (self, source, tag) ->
  BaseAdaptiveQuality._init_fields(self)
  self.source_pBaseAdaptiveQuality = source
  self.tag_pBaseAdaptiveQuality = tag
  return self
BaseAdaptiveQuality.new = (...) ->
  self = setmetatable({}, BaseAdaptiveQuality)
  BaseAdaptiveQuality._jinit(self, ...)
  return self
BaseAdaptiveQuality.restore = (saved) =>
  self.saved_pBaseAdaptiveQuality = saved
  jm_fn_3 = ->
    if saved >= FrameQuality.LEGACY and saved <= FrameQuality.ULTRA
      return saved
    else
      return FrameQuality.ULTRA
    return
  self.qualityLevel_f_pBaseAdaptiveQuality = (jm_fn_3)()
  return
BaseAdaptiveQuality.save = (level) =>
  return
BaseAdaptiveQuality.qualityLevel = =>
  return self.qualityLevel_f_pBaseAdaptiveQuality
BaseAdaptiveQuality.legacy = =>
  return rawequal(self.qualityLevel_f_pBaseAdaptiveQuality, FrameQuality.LEGACY)
BaseAdaptiveQuality.start = (maximum) =>
  self.qualityLevel_f_pBaseAdaptiveQuality = math.min(maximum, self.qualityLevel_f_pBaseAdaptiveQuality)
  self.sampler_pBaseAdaptiveQuality\reset()
  self.lastScene_pBaseAdaptiveQuality = FrameQuality.NONE
  self.reportedStable_pBaseAdaptiveQuality = false
  LogUtil.getInstance()\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.tag_pBaseAdaptiveQuality)\append(self.QUALITY_pBaseAdaptiveQuality)\append(FrameQuality.name(self.qualityLevel_f_pBaseAdaptiveQuality))\append(self.CACHED_pBaseAdaptiveQuality)\appendboolean(rawequal(self.saved_pBaseAdaptiveQuality, self.qualityLevel_f_pBaseAdaptiveQuality))), self, self.START_METHOD_pBaseAdaptiveQuality)
  return
BaseAdaptiveQuality.samplingDemo = =>
  if rawequal(self.source_pBaseAdaptiveQuality\scene(), FrameQuality.DEMO)
    return true
  if not rawequal(self.lastScene_pBaseAdaptiveQuality, FrameQuality.NONE)
    self.lastScene_pBaseAdaptiveQuality = FrameQuality.NONE
    self.sampler_pBaseAdaptiveQuality\reset()
    self.reportedStable_pBaseAdaptiveQuality = false
  return false
BaseAdaptiveQuality.measure = (now, drewScene, canRestartDemo) =>
  if self\legacy() or self.pendingLegacy_pBaseAdaptiveQuality
    return false
  jm_fn_4 = ->
    if drewScene
      return self.source_pBaseAdaptiveQuality\scene()
    else
      return FrameQuality.NONE
    return
  scene = (jm_fn_4)()
  if not rawequal(scene, self.lastScene_pBaseAdaptiveQuality)
    self.lastScene_pBaseAdaptiveQuality = scene
    self.reportedStable_pBaseAdaptiveQuality = false
    self.sampler_pBaseAdaptiveQuality\reset()
  if not rawequal(scene, FrameQuality.DEMO)
    return false
  target = self.source_pBaseAdaptiveQuality\targetMs()
  result = self.sampler_pBaseAdaptiveQuality\sample(now, scene, target, self.qualityLevel_f_pBaseAdaptiveQuality)
  if result < 0
    return false
  stable = rawequal(result, self.qualityLevel_f_pBaseAdaptiveQuality)
  if stable and self.reportedStable_pBaseAdaptiveQuality
    return false
  self.reportedStable_pBaseAdaptiveQuality = stable
  self.pendingLegacy_pBaseAdaptiveQuality = rawequal(result, FrameQuality.LEGACY) and (not (canRestartDemo))
  LogUtil.getInstance()\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.tag_pBaseAdaptiveQuality)\append(self.MEASURED_pBaseAdaptiveQuality)\append(FrameQuality.name(self.qualityLevel_f_pBaseAdaptiveQuality))\append(self.SCENE_pBaseAdaptiveQuality)\append(self.DEMO_pBaseAdaptiveQuality)\append(self.AVERAGE_MS_pBaseAdaptiveQuality)\appendint(self.sampler_pBaseAdaptiveQuality\averageMs())\append(self.TARGET_MS_pBaseAdaptiveQuality)\appendint(target)\append(self.LATE_PERCENT_pBaseAdaptiveQuality)\appendint(self.sampler_pBaseAdaptiveQuality\latePercent())\append(self.QUALITY_pBaseAdaptiveQuality)\append(FrameQuality.name(result))\append(self.STABLE_pBaseAdaptiveQuality)\appendboolean(stable)\append(self.NEXT_LAUNCH_pBaseAdaptiveQuality)\appendboolean(self.pendingLegacy_pBaseAdaptiveQuality)), self, self.MEASURE_METHOD_pBaseAdaptiveQuality)
  if not rawequal(result, self.saved_pBaseAdaptiveQuality)
    self\save(result)
    self.saved_pBaseAdaptiveQuality = result
  if stable or self.pendingLegacy_pBaseAdaptiveQuality
    return false
  self.qualityLevel_f_pBaseAdaptiveQuality = result
  return true
BaseAdaptiveQuality.scaledSize = (size, level) ->
  if rawequal(level, FrameQuality.LOW) or rawequal(level, FrameQuality.MEDIUM)
    jm_fn_5 = ->
      if rawequal(level, FrameQuality.MEDIUM)
        return 3
      else
        return 2
      return
    return math.max(1, java_idiv((((size * ((jm_fn_5)())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 4))
  return size
return BaseAdaptiveQuality

