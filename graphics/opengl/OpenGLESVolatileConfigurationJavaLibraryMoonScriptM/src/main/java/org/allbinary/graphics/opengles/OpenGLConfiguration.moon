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
OpenGLConfiguration.__index = OpenGLConfiguration
OpenGLConfiguration.className = 'OpenGLConfiguration'
OpenGLConfiguration.javaClassName = 'org.allbinary.graphics.opengles.OpenGLConfiguration'
OpenGLConfiguration._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.opengl = false
  self.type = OpenGLFeatureFactory.getInstance().OPENGL_AS_GAME_THREAD
  self.imageColor = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444
  self.color = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444
  self.versionSelector = OpenGLFeatureFactory.getInstance().OPENGL_AUTO_SELECT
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
        self.logUtil\putF('Turning on OpenGL', self, self.commonStrings.INIT)
        features\addDefault(OpenGLFeatureFactory.getInstance().OPENGL)
        self.logUtil\putF(require('allbinary_java').to_string('Using OpenGL Type Feature: ') .. require('allbinary_java').to_string(self\getType()), self, self.commonStrings.INIT)
        features\addDefault(self\getType())
        self.logUtil\putF(require('allbinary_java').to_string('Using OpenGL ImageColor Feature: ') .. require('allbinary_java').to_string(self\getImageColor()), self, self.commonStrings.INIT)
        features\addDefault(self\getImageColor())
        self.logUtil\putF(require('allbinary_java').to_string('Using OpenGL Color Feature: ') .. require('allbinary_java').to_string(self\getColor()), self, self.commonStrings.INIT)
        features\addDefault(self\getColor())
        self.logUtil\putF(require('allbinary_java').to_string('Using OpenGL Version Selector Feature: ') .. require('allbinary_java').to_string(self\getVersionSelector()), self, self.commonStrings.INIT)
        features\addDefault(self\getVersionSelector())
    else
      self.logUtil\putF('OpenGL is Off', self, self.commonStrings.INIT)
  else
    if self\isOpenGL() and (not (features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL)))
      PreLogUtil.put('OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)', self, self.commonStrings.INIT)
  PreLogUtil.put(tostring(self), self, self.commonStrings.INIT)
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
  self.opengl = opengl
  return
OpenGLConfiguration.isOpenGL = =>
  return self.opengl
OpenGLConfiguration.setImageColor = (imageColor) =>
  self.imageColor = imageColor
  return
OpenGLConfiguration.getImageColor = =>
  return self.imageColor
OpenGLConfiguration.setColor = (color) =>
  self.color = color
  return
OpenGLConfiguration.getColor = =>
  return self.color
OpenGLConfiguration.setVersionSelector = (versionSelector) =>
  self.versionSelector = versionSelector
  return
OpenGLConfiguration.getVersionSelector = =>
  return self.versionSelector
OpenGLConfiguration.setType = (type) =>
  self.type = type
  return
OpenGLConfiguration.getType = =>
  return self.type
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
  return tostring(stringBuffer)
OpenGLConfiguration.__tostring = (self) ->
  return self\toString()
OpenGLConfiguration.instance_f = NullUtil.getInstance().NULL_OBJECT
return OpenGLConfiguration

