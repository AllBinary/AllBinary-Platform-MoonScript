-- Generated Code Do Not Modify
-- package org.allbinary.configuration
ApplicationConfiguration = {}
package.loaded['org.allbinary.configuration.ApplicationConfiguration'] = ApplicationConfiguration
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
Feature = java_lazy('org.allbinary.game.configuration.feature.Feature')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
MainFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.MainFeatureFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
ApplicationConfiguration.__index = ApplicationConfiguration
ApplicationConfiguration.className = 'ApplicationConfiguration'
ApplicationConfiguration.javaClassName = 'org.allbinary.configuration.ApplicationConfiguration'
ApplicationConfiguration._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.fullscreen_pApplicationConfiguration = true
  self.showTitleBar_pApplicationConfiguration = false
  self.progressBarView_pApplicationConfiguration = false
  return
ApplicationConfiguration.getInstance = ->
  if rawequal(ApplicationConfiguration.instance_f, NullUtil.getInstance().NULL_OBJECT)
    ApplicationConfiguration.instance_f = ApplicationConfiguration.new()
  return ApplicationConfiguration.instance_f
ApplicationConfiguration._jinit = (self) ->
  ApplicationConfiguration._init_fields(self)
  jm_fn_3 = ->
    self\read()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
  if not try_ok
    error(try_error, 0)
  return self
ApplicationConfiguration.new = (...) ->
  self = setmetatable({}, ApplicationConfiguration)
  ApplicationConfiguration._jinit(self, ...)
  return self
ApplicationConfiguration.read = =>
  self\setFullscreen(true)
  self\setProgressBarView(false)
  self\setShowTitleBar(false)
  self.logUtil\putF('Read Configuration: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(self)), self, 'read')
  return
ApplicationConfiguration.write = =>
  return
ApplicationConfiguration.update = (gameFeature) =>
  if rawequal(gameFeature, MainFeatureFactory.getInstance().FULL_SCREEN)
    features = Features.getInstance()
    if features\isFeature(gameFeature)
      if not (self\isFullscreen())
        self\setFullscreen(true)
        self\write()
    else
      if self\isFullscreen()
        self\setFullscreen(false)
        self\write()
  return
ApplicationConfiguration.setFullscreen = (fullscreen) =>
  self.fullscreen_pApplicationConfiguration = fullscreen
  return
ApplicationConfiguration.isFullscreen = =>
  return self.fullscreen_pApplicationConfiguration
ApplicationConfiguration.setShowTitleBar = (showTitleBar) =>
  self.showTitleBar_pApplicationConfiguration = showTitleBar
  return
ApplicationConfiguration.isShowTitleBar = =>
  return self.showTitleBar_pApplicationConfiguration
ApplicationConfiguration.setProgressBarView = (progressBarView) =>
  self.progressBarView_pApplicationConfiguration = progressBarView
  return
ApplicationConfiguration.isProgressBarView = =>
  return self.progressBarView_pApplicationConfiguration
ApplicationConfiguration.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('isFullscreen: ')
  stringBuffer\appendboolean(self\isFullscreen())
  stringBuffer\append(' isProgressBarView: ')
  stringBuffer\appendboolean(self\isProgressBarView())
  stringBuffer\append(' isShowTitleBar: ')
  stringBuffer\appendboolean(self\isShowTitleBar())
  return require('allbinary_java').to_string(stringBuffer)
ApplicationConfiguration.__tostring = (self) ->
  return self\toString()
ApplicationConfiguration.instance_f = NullUtil.getInstance().NULL_OBJECT
return ApplicationConfiguration

