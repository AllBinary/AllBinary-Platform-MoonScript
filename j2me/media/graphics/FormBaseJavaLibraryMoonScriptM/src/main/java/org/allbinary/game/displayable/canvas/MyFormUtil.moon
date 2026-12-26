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
MyFormUtil.__index = MyFormUtil
MyFormUtil.className = 'MyFormUtil'
MyFormUtil.javaClassName = 'org.allbinary.game.displayable.canvas.MyFormUtil'
MyFormUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pMyFormUtil = CommonStrings.getInstance()
  self.popupMenuRectangle_pMyFormUtil = RectangleFactory.SINGLETON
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
    self.popupMenuRectangle_pMyFormUtil = Rectangle.new(pointFactory\createXY(0, 25), width, ((((font\getHeight() * 4) + 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  else
    self.popupMenuRectangle_pMyFormUtil = Rectangle.new(pointFactory\createXY(0, (((displayInfo\getLastHalfHeight() - 70) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), width, ((((font\getHeight() * 5) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  return
MyFormUtil.getPopupMenuRectangle = =>
  return self.popupMenuRectangle_pMyFormUtil
MyFormUtil.instance_f = MyFormUtil.new()
return MyFormUtil

