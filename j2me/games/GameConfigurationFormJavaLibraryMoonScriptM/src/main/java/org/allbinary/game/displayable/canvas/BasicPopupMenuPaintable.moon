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
AndroidUtil = java_lazy('org.allbinary.AndroidUtil')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
Animation = java_lazy('org.allbinary.animation.Animation')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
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
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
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
BasicPopupMenuPaintable.__index = BasicPopupMenuPaintable
BasicPopupMenuPaintable.className = 'BasicPopupMenuPaintable'
BasicPopupMenuPaintable.javaClassName = 'org.allbinary.game.displayable.canvas.BasicPopupMenuPaintable'
setmetatable(BasicPopupMenuPaintable, {__index: Paintable})
BasicPopupMenuPaintable.java_implements = ' UpdateMyFontInterface '
BasicPopupMenuPaintable.java_interfaces = ->
  return {UpdateMyFontInterface}
BasicPopupMenuPaintable._init_fields = =>
  self.basicSetColorUtil = BasicColorSetUtil.getInstance()
  self.drawStringUtil = DrawVerticalStringUtil.getInstance()
  if self.label == nil
    self.label = nil
  if self.foregroundBasicColor == nil
    self.foregroundBasicColor = nil
  self.myFontProcessor = UpdateMyFontProcessor.new(self)
  if self.rectangle == nil
    self.rectangle = nil
  if self.BORDER == nil
    self.BORDER = 0
  if self.heightOffset == nil
    self.heightOffset = 0
  if self.offset == nil
    self.offset = 0
  if self.animationInterface == nil
    self.animationInterface = nil
  return
BasicPopupMenuPaintable._jinit = (self, rectangle, backgroundBasicColor, foregroundBasicColor) ->
  java_super_init(Paintable, self)
  BasicPopupMenuPaintable._init_fields(self)
  self.foregroundBasicColor = foregroundBasicColor
  self.label = BasicPopupMenuPaintable.NAME
  self.rectangle = rectangle
  if J2MEUtil.isJ2ME() or J2MEUtil.isHTML()
    self.animationInterface = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  else
    self.animationInterface = RectangleFilledAnimation.new(self.rectangle\getWidth(), self.rectangle\getHeight(), BasicColorFactory.getInstance().TRANSPARENT_GREY)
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
  self.drawStringUtil\updateMeasurement(graphics, self.label)
  BORDER = 0
  if J2MEUtil.isHTML() or isOpenGL
    BORDER = MyFontProcessor.defaultCharWidth(font) / 2
  elseif AndroidUtil.isAndroid() or J2MEUtil.isJ2SE() or SWTUtil.isSWT
    BORDER = MyFontProcessor.defaultCharWidth(font)
  else
    BORDER = MyFontProcessor.defaultCharWidth(font) * 2
  self.BORDER = BORDER
  self.heightOffset = self.rectangle\getHeight() - (font\getHeight() * BasicPopupMenuPaintable.NAME\length())
  if OpenGLFeatureUtil.getInstance()\isAnyThreed()
    self.heightOffset = self.heightOffset - (font\getHeight() + 2)
    if AndroidUtil.isAndroid()
      self.heightOffset = font\getHeight()
    else
      self.heightOffset = self.heightOffset - (font\getHeight() + 2)
  jm_fn_3 = ->
    if SWTJOGLProcessor.getInstance()\isJOGL()
      return 4
    else
      return 0
    return
  self.offset = (((self.heightOffset) // (1 << (1)))) + ((jm_fn_3)())
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(BasicPopupMenuPaintable, 'updateMeasurement', 1, jm_fn_4)
BasicPopupMenuPaintable.init = (rectangle) =>
  self.rectangle = rectangle
  width = self.rectangle\getWidth()
  height = self.rectangle\getHeight()
  if J2MEUtil.isJ2ME() or J2MEUtil.isHTML()
    nil
  else
    rectangleFilledAnimation = self.animationInterface
    rectangleFilledAnimation\setWidth(width)
    rectangleFilledAnimation\setHeight(height)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Rectangle'))
  java_overload(BasicPopupMenuPaintable, 'init', 1, jm_fn_5)
BasicPopupMenuPaintable.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  point = self.rectangle\getPoint()
  x = point\getX()
  y = point\getY()
  width = self.rectangle\getWidth()
  height = self.rectangle\getHeight()
  self.animationInterface\paintXY(graphics, x, y)
  self.basicSetColorUtil\setBasicColorP(graphics, self.foregroundBasicColor)
  self.drawStringUtil\paintVerticle(graphics, self.label, x + self.BORDER, y + self.offset, 0)
  graphics\drawRect(x, y, width, height)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(BasicPopupMenuPaintable, 'paint', 1, jm_fn_6)
BasicPopupMenuPaintable.NAME = 'MENU'
return BasicPopupMenuPaintable

