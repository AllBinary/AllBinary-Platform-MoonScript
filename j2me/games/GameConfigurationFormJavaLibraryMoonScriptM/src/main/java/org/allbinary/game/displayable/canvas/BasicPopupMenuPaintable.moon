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
BasicPopupMenuPaintable = {}
package.loaded['org.allbinary.game.displayable.canvas.BasicPopupMenuPaintable'] = BasicPopupMenuPaintable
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
AndroidUtil = java_lazy('org.allbinary.AndroidUtil')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
Animation = java_lazy('org.allbinary.animation.Animation')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
TextAnimation = java_lazy('org.allbinary.animation.text.TextAnimation')
RectangleFilledAnimation = java_lazy('org.allbinary.animation.vector.RectangleFilledAnimation')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
SWTUtil = java_lazy('org.allbinary.game.layer.SWTUtil')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
BasicColorSetUtil = java_lazy('org.allbinary.graphics.color.BasicColorSetUtil')
DrawVerticalStringUtil = java_lazy('org.allbinary.graphics.draw.DrawVerticalStringUtil')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
OpenGLFeatureUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureUtil')
Paintable = require('org.allbinary.graphics.paint.Paintable')
SWTJOGLProcessor = java_lazy('org.allbinary.graphics.threed.SWTJOGLProcessor')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
BasicPopupMenuPaintable.__index = BasicPopupMenuPaintable
BasicPopupMenuPaintable.className = 'BasicPopupMenuPaintable'
BasicPopupMenuPaintable.javaClassName = 'org.allbinary.game.displayable.canvas.BasicPopupMenuPaintable'
setmetatable(BasicPopupMenuPaintable, {__index: Paintable})
BasicPopupMenuPaintable.java_implements = ' UpdateMyFontInterface '
BasicPopupMenuPaintable.java_interfaces = ->
  return {UpdateMyFontInterface}
BasicPopupMenuPaintable._init_fields = =>
  self.basicSetColorUtil = BasicColorSetUtil.getInstance()
  self.drawStringUtil_pBasicPopupMenuPaintable = DrawVerticalStringUtil.getInstance()
  if self.label_pBasicPopupMenuPaintable == nil
    self.label_pBasicPopupMenuPaintable = nil
  if self.foregroundBasicColor_pBasicPopupMenuPaintable == nil
    self.foregroundBasicColor_pBasicPopupMenuPaintable = nil
  self.myFontProcessor_pBasicPopupMenuPaintable = UpdateMyFontProcessor.new(self)
  if self.rectangle_pBasicPopupMenuPaintable == nil
    self.rectangle_pBasicPopupMenuPaintable = nil
  if self.BORDER_pBasicPopupMenuPaintable == nil
    self.BORDER_pBasicPopupMenuPaintable = 0
  if self.heightOffset_pBasicPopupMenuPaintable == nil
    self.heightOffset_pBasicPopupMenuPaintable = 0
  if self.offset_pBasicPopupMenuPaintable == nil
    self.offset_pBasicPopupMenuPaintable = 0
  if self.animationInterface_pBasicPopupMenuPaintable == nil
    self.animationInterface_pBasicPopupMenuPaintable = nil
  return
BasicPopupMenuPaintable._jinit = (self, rectangle, backgroundBasicColor, foregroundBasicColor) ->
  java_super_init(Paintable, self)
  BasicPopupMenuPaintable._init_fields(self)
  self.foregroundBasicColor_pBasicPopupMenuPaintable = foregroundBasicColor
  self.label_pBasicPopupMenuPaintable = BasicPopupMenuPaintable.NAME
  self.rectangle_pBasicPopupMenuPaintable = rectangle
  if J2MEUtil.isJ2ME() or J2MEUtil.isHTML()
    self.animationInterface_pBasicPopupMenuPaintable = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  else
    self.animationInterface_pBasicPopupMenuPaintable = RectangleFilledAnimation.new(self.rectangle_pBasicPopupMenuPaintable\getWidth(), self.rectangle_pBasicPopupMenuPaintable\getHeight(), BasicColorFactory.getInstance().TRANSPARENT_GREY)
  self\init(rectangle)
  return self
BasicPopupMenuPaintable.new = (...) ->
  self = setmetatable({}, BasicPopupMenuPaintable)
  BasicPopupMenuPaintable._jinit(self, ...)
  return self
BasicPopupMenuPaintable.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  features = Features.getInstance()
  isOpenGL = features\isDefault(OpenGLFeatureFactory.getInstance().OPENGL)
  self.drawStringUtil_pBasicPopupMenuPaintable\updateMeasurement(graphics, self.label_pBasicPopupMenuPaintable)
  BORDER = 0
  if J2MEUtil.isHTML() or isOpenGL
    BORDER = java_idiv(MyFontProcessor.defaultCharWidth(font), 2)
  elseif AndroidUtil.isAndroid() or J2MEUtil.isJ2SE() or SWTUtil.isSWT
    BORDER = MyFontProcessor.defaultCharWidth(font)
  else
    BORDER = (((MyFontProcessor.defaultCharWidth(font) * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.BORDER_pBasicPopupMenuPaintable = BORDER
  self.heightOffset_pBasicPopupMenuPaintable = (((self.rectangle_pBasicPopupMenuPaintable\getHeight() - (font\getHeight() * (#BasicPopupMenuPaintable.NAME))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if OpenGLFeatureUtil.getInstance()\isAnyThreed()
    self.heightOffset_pBasicPopupMenuPaintable = (((self.heightOffset_pBasicPopupMenuPaintable - (font\getHeight() + 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if AndroidUtil.isAndroid()
      self.heightOffset_pBasicPopupMenuPaintable = font\getHeight()
    else
      self.heightOffset_pBasicPopupMenuPaintable = (((self.heightOffset_pBasicPopupMenuPaintable - (font\getHeight() + 2)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  jm_fn_3 = ->
    if SWTJOGLProcessor.getInstance()\isJOGL()
      return 4
    else
      return 0
    return
  self.offset_pBasicPopupMenuPaintable = (((self.heightOffset_pBasicPopupMenuPaintable) // (1 << ((1) & 31)))) + ((jm_fn_3)())
  if not (TextAnimation.isFontTextureOffset())
    self.BORDER_pBasicPopupMenuPaintable = ((self.rectangle_pBasicPopupMenuPaintable\getWidth()) // (1 << ((1) & 31)))
    self.offset_pBasicPopupMenuPaintable = ((((((self.rectangle_pBasicPopupMenuPaintable\getHeight() - (font\getHeight() * (#self.label_pBasicPopupMenuPaintable))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))) // (1 << ((1) & 31)))
  self.myFontProcessor_pBasicPopupMenuPaintable = MyFontProcessor.getInstance()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(BasicPopupMenuPaintable, 'updateMeasurement', 1, jm_fn_4, 'ClassOrInterfaceType:Graphics')
BasicPopupMenuPaintable.init = (rectangle) =>
  self.rectangle_pBasicPopupMenuPaintable = rectangle
  width = self.rectangle_pBasicPopupMenuPaintable\getWidth()
  height = self.rectangle_pBasicPopupMenuPaintable\getHeight()
  if J2MEUtil.isJ2ME() or J2MEUtil.isHTML()
    nil
  else
    rectangleFilledAnimation = self.animationInterface_pBasicPopupMenuPaintable
    rectangleFilledAnimation\setWidth(width)
    rectangleFilledAnimation\setHeight(height)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Rectangle'))
  java_overload(BasicPopupMenuPaintable, 'init', 1, jm_fn_5, 'ClassOrInterfaceType:Rectangle')
BasicPopupMenuPaintable.paint = (graphics) =>
  self.myFontProcessor_pBasicPopupMenuPaintable\process(graphics)
  point = self.rectangle_pBasicPopupMenuPaintable\getPoint()
  x = point\getX()
  y = point\getY()
  width = self.rectangle_pBasicPopupMenuPaintable\getWidth()
  height = self.rectangle_pBasicPopupMenuPaintable\getHeight()
  self.animationInterface_pBasicPopupMenuPaintable\paintXY(graphics, x, y)
  self.basicSetColorUtil\setBasicColorP(graphics, self.foregroundBasicColor_pBasicPopupMenuPaintable)
  self.drawStringUtil_pBasicPopupMenuPaintable\paintVerticle(graphics, self.label_pBasicPopupMenuPaintable, (((x + self.BORDER_pBasicPopupMenuPaintable) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.offset_pBasicPopupMenuPaintable) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0)
  graphics\drawRect(x, y, width, height)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(BasicPopupMenuPaintable, 'paint', 1, jm_fn_6, 'ClassOrInterfaceType:Graphics')
BasicPopupMenuPaintable.NAME = 'MENU'
return BasicPopupMenuPaintable

