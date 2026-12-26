-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.graphics.opengles
OpenGLConfiguration = {}
package.loaded['org.allbinary.graphics.opengles.OpenGLConfiguration'] = OpenGLConfiguration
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
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
ChangedGameFeatureListener = java_lazy('org.allbinary.game.configuration.event.ChangedGameFeatureListener')
Feature = java_lazy('org.allbinary.game.configuration.feature.Feature')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
MainFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.MainFeatureFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
OpenGLFeature = java_lazy('org.allbinary.graphics.opengles.OpenGLFeature')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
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
OpenGLConfiguration.__index = OpenGLConfiguration
OpenGLConfiguration.className = 'OpenGLConfiguration'
OpenGLConfiguration.javaClassName = 'org.allbinary.graphics.opengles.OpenGLConfiguration'
OpenGLConfiguration._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pOpenGLConfiguration = CommonStrings.getInstance()
  self.opengl_pOpenGLConfiguration = false
  self.type_pOpenGLConfiguration = OpenGLFeatureFactory.getInstance().OPENGL_AS_GAME_THREAD
  self.imageColor_pOpenGLConfiguration = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444
  self.color_pOpenGLConfiguration = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444
  self.versionSelector_pOpenGLConfiguration = OpenGLFeatureFactory.getInstance().OPENGL_AUTO_SELECT
  return
OpenGLConfiguration.getInstance = ->
  if rawequal(OpenGLConfiguration.instance_f, NullUtil.getInstance().NULL_OBJECT)
    OpenGLConfiguration.instance_f = OpenGLConfiguration.new()
  return OpenGLConfiguration.instance_f
OpenGLConfiguration._jinit = (self) ->
  OpenGLConfiguration._init_fields(self)
  return self
OpenGLConfiguration.new = (...) ->
  self = setmetatable({}, OpenGLConfiguration)
  OpenGLConfiguration._jinit(self, ...)
  return self
OpenGLConfiguration.write = =>
  return
OpenGLConfiguration.init = =>
  features = Features.getInstance()
  if ChangedGameFeatureListener.getInstance()\isChangedFeature(MainFeatureFactory.getInstance().STATIC)
    if self\isOpenGL()
      if not (features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL))
        self.logUtil\putF('Turning on OpenGL', self, self.commonStrings_pOpenGLConfiguration.INIT)
        features\addDefault(OpenGLFeatureFactory.getInstance().OPENGL)
        self.logUtil\putF('Using OpenGL Type Feature: ' .. require('allbinary_java').to_string(self\getType()), self, self.commonStrings_pOpenGLConfiguration.INIT)
        features\addDefault(self\getType())
        self.logUtil\putF('Using OpenGL ImageColor Feature: ' .. require('allbinary_java').to_string(self\getImageColor()), self, self.commonStrings_pOpenGLConfiguration.INIT)
        features\addDefault(self\getImageColor())
        self.logUtil\putF('Using OpenGL Color Feature: ' .. require('allbinary_java').to_string(self\getColor()), self, self.commonStrings_pOpenGLConfiguration.INIT)
        features\addDefault(self\getColor())
        self.logUtil\putF('Using OpenGL Version Selector Feature: ' .. require('allbinary_java').to_string(self\getVersionSelector()), self, self.commonStrings_pOpenGLConfiguration.INIT)
        features\addDefault(self\getVersionSelector())
    else
      self.logUtil\putF('OpenGL is Off', self, self.commonStrings_pOpenGLConfiguration.INIT)
  else
    if self\isOpenGL() and (not (features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL)))
      PreLogUtil.put('OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)', self, self.commonStrings_pOpenGLConfiguration.INIT)
  PreLogUtil.put(require('allbinary_java').to_string(self), self, self.commonStrings_pOpenGLConfiguration.INIT)
  return
OpenGLConfiguration.update = (gameFeature, colorLocked) =>
  features = Features.getInstance()
  openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
  modified = false
  if rawequal(gameFeature, openGLFeatureFactory.OPENGL)
    if features\isFeature(gameFeature)
      if not (self\isOpenGL())
        self\setOpenGL(true)
        modified = true
    else
      if self\isOpenGL()
        self\setOpenGL(false)
        modified = true
  if rawequal(gameFeature, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS) or rawequal(gameFeature, openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
    if features\isFeature(gameFeature)
      if not rawequal(gameFeature, self\getType())
        self\setType(gameFeature)
        modified = true
  if rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444) or rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_565) or rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)
    if features\isFeature(gameFeature)
      if not rawequal(self\getImageColor(), gameFeature)
        self\setImageColor(gameFeature)
        if colorLocked
          if rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
            self\setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
          elseif rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_565)
            self\setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
          elseif rawequal(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)
            self\setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
        modified = true
  if rawequal(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444) or rawequal(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565) or rawequal(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
    if features\isFeature(gameFeature)
      if not rawequal(self\getColor(), gameFeature)
        self\setColor(gameFeature)
        modified = true
  if rawequal(gameFeature, openGLFeatureFactory.OPENGL_AUTO_SELECT) or rawequal(gameFeature, openGLFeatureFactory.OPENGL_MINIMUM)
    if features\isFeature(gameFeature)
      self\setVersionSelector(gameFeature)
    modified = true
  return
OpenGLConfiguration.setOpenGL = (opengl) =>
  self.opengl_pOpenGLConfiguration = opengl
  return
OpenGLConfiguration.isOpenGL = =>
  return self.opengl_pOpenGLConfiguration
OpenGLConfiguration.setImageColor = (imageColor) =>
  self.imageColor_pOpenGLConfiguration = imageColor
  return
OpenGLConfiguration.getImageColor = =>
  return self.imageColor_pOpenGLConfiguration
OpenGLConfiguration.setColor = (color) =>
  self.color_pOpenGLConfiguration = color
  return
OpenGLConfiguration.getColor = =>
  return self.color_pOpenGLConfiguration
OpenGLConfiguration.setVersionSelector = (versionSelector) =>
  self.versionSelector_pOpenGLConfiguration = versionSelector
  return
OpenGLConfiguration.getVersionSelector = =>
  return self.versionSelector_pOpenGLConfiguration
OpenGLConfiguration.setType = (type) =>
  self.type_pOpenGLConfiguration = type
  return
OpenGLConfiguration.getType = =>
  return self.type_pOpenGLConfiguration
OpenGLConfiguration.toString = =>
  stringBuffer = StringMaker.new()
  stringUtil = StringUtil.getInstance()
  stringBuffer\append(' isOpenGL: ')
  stringBuffer\appendboolean(self\isOpenGL())
  stringBuffer\append(' VersionSelector: ')
  stringBuffer\append(stringUtil\toString(self\getVersionSelector()))
  stringBuffer\append(' Type: ')
  stringBuffer\append(stringUtil\toString(self\getType()))
  stringBuffer\append(' Image Color: ')
  stringBuffer\append(stringUtil\toString(self\getImageColor()))
  stringBuffer\append(' Color: ')
  stringBuffer\append(stringUtil\toString(self\getColor()))
  return require('allbinary_java').to_string(stringBuffer)
OpenGLConfiguration.__tostring = (self) ->
  return self\toString()
OpenGLConfiguration.instance_f = NullUtil.getInstance().NULL_OBJECT
return OpenGLConfiguration

