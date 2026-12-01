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
-- package org.allbinary.game.displayable.canvas
MyFormUtil = {}
package.loaded['org.allbinary.game.displayable.canvas.MyFormUtil'] = MyFormUtil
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
Font = java_lazy('javax.microedition.lcdui.Font')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
RectangleFactory = java_lazy('org.allbinary.graphics.RectangleFactory')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
SWTJOGLProcessor = java_lazy('org.allbinary.graphics.threed.SWTJOGLProcessor')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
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
MyFormUtil.__index = MyFormUtil
MyFormUtil.className = 'MyFormUtil'
MyFormUtil.javaClassName = 'org.allbinary.game.displayable.canvas.MyFormUtil'
MyFormUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.popupMenuRectangle = RectangleFactory.SINGLETON
  return
MyFormUtil._jinit = (self) ->
  MyFormUtil._init_fields(self)
  return self
MyFormUtil.new = ->
  return MyFormUtil._jinit(setmetatable({}, MyFormUtil))
MyFormUtil.getInstance = ->
  return MyFormUtil.instance_f
MyFormUtil.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  displayInfo = DisplayInfoSingleton.getInstance()
  features = Features.getInstance()
  isOpenGL = features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL)
  jm_fn_3 = ->
    if SWTJOGLProcessor.getInstance()\isJOGL() and isOpenGL
      return 2
    else
      return 3
    return
  TOTAL_CHAR_WIDTH = (jm_fn_3)()
  width = MyFontProcessor.defaultStringWidth(font, TOTAL_CHAR_WIDTH)
  pointFactory = PointFactory.getInstance()
  if displayInfo\getLastHeight() < 320
    self.popupMenuRectangle = Rectangle.new(pointFactory\createXY(0, 25), width, (font\getHeight() * 4) + 2)
  else
    self.popupMenuRectangle = Rectangle.new(pointFactory\createXY(0, displayInfo\getLastHalfHeight() - 70), width, (font\getHeight() * 5))
  return
MyFormUtil.getPopupMenuRectangle = =>
  return self.popupMenuRectangle
MyFormUtil.instance_f = MyFormUtil.new()
return MyFormUtil

