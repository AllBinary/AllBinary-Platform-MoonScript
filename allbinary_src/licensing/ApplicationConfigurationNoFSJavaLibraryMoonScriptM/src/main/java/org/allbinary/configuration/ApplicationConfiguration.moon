-- Generated Code Do Not Modify
-- package org.allbinary.configuration
ApplicationConfiguration = {}
package.loaded['org.allbinary.configuration.ApplicationConfiguration'] = ApplicationConfiguration
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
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
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
ApplicationConfiguration.__index = ApplicationConfiguration
ApplicationConfiguration.className = 'ApplicationConfiguration'
ApplicationConfiguration.javaClassName = 'org.allbinary.configuration.ApplicationConfiguration'
ApplicationConfiguration._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.fullscreen = true
  self.showTitleBar = false
  self.progressBarView = false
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
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
  return self
ApplicationConfiguration.new = (...) ->
  self = setmetatable({}, ApplicationConfiguration)
  ApplicationConfiguration._jinit(self, ...)
  return self
ApplicationConfiguration.read = =>
  self\setFullscreen(true)
  self\setProgressBarView(false)
  self\setShowTitleBar(false)
  self.logUtil\putF(require('allbinary_java').to_string('Read Configuration: ') .. require('allbinary_java').to_string(tostring(self)), self, 'read')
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
  self.fullscreen = fullscreen
  return
ApplicationConfiguration.isFullscreen = =>
  return self.fullscreen
ApplicationConfiguration.setShowTitleBar = (showTitleBar) =>
  self.showTitleBar = showTitleBar
  return
ApplicationConfiguration.isShowTitleBar = =>
  return self.showTitleBar
ApplicationConfiguration.setProgressBarView = (progressBarView) =>
  self.progressBarView = progressBarView
  return
ApplicationConfiguration.isProgressBarView = =>
  return self.progressBarView
ApplicationConfiguration.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('isFullscreen: ')
  stringBuffer\appendboolean(self\isFullscreen())
  stringBuffer\append(' isProgressBarView: ')
  stringBuffer\appendboolean(self\isProgressBarView())
  stringBuffer\append(' isShowTitleBar: ')
  stringBuffer\appendboolean(self\isShowTitleBar())
  return tostring(stringBuffer)
ApplicationConfiguration.__tostring = (self) ->
  return self\toString()
ApplicationConfiguration.instance_f = NullUtil.getInstance().NULL_OBJECT
return ApplicationConfiguration

