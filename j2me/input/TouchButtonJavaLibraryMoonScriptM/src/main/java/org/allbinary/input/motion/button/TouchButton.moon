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
-- package org.allbinary.input.motion.button
TouchButton = {}
package.loaded['org.allbinary.input.motion.button.TouchButton'] = TouchButton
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Animation = java_lazy('org.allbinary.animation.Animation')
FeaturedAnimationInterfaceFactoryInterfaceFactory = java_lazy('org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory')
CellPosition = java_lazy('org.allbinary.graphics.CellPosition')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
RectangleFactory = java_lazy('org.allbinary.graphics.RectangleFactory')
Paintable = require('org.allbinary.graphics.paint.Paintable')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TouchButtonInput = java_lazy('org.allbinary.input.motion.button.TouchButtonInput')
TouchButtonResource = java_lazy('org.allbinary.input.motion.button.TouchButtonResource')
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
TouchButton.__index = TouchButton
TouchButton.className = 'TouchButton'
TouchButton.javaClassName = 'org.allbinary.input.motion.button.TouchButton'
setmetatable(TouchButton, {__index: Paintable})
TouchButton._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.touchButtonInput == nil
    self.touchButtonInput = nil
  if self.animationInterface == nil
    self.animationInterface = nil
  if self.hintAnimationInterface == nil
    self.hintAnimationInterface = nil
  if self.rawRectangle == nil
    self.rawRectangle = nil
  if self.xBorder == nil
    self.xBorder = 0
  if self.yBorder == nil
    self.yBorder = 0
  self.rectangleP = RectangleFactory.SINGLETON
  if self.cellPositionP == nil
    self.cellPositionP = nil
  if self.animationX == nil
    self.animationX = 0
  if self.animationY == nil
    self.animationY = 0
  if self.hintAnimationY == nil
    self.hintAnimationY = 0
  return
TouchButton.createButton = (touchButtonInput, touchButtonResource, rawRectangle, cellPosition, xBorder, yBorder) ->
  return TouchButton.new(touchButtonInput, FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()\get(touchButtonResource.RESOURCE)\getInstance(0), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()\get(touchButtonResource.HINT)\getInstance(0), rawRectangle, cellPosition, xBorder, yBorder)
TouchButton._jinit = (self, touchButtonInput, animationInterface, hintAnimationInterface, rawRectangle, cellPosition, xBorder, yBorder) ->
  java_super_init(Paintable, self)
  TouchButton._init_fields(self)
  self.touchButtonInput = touchButtonInput
  self.animationInterface = animationInterface
  self.hintAnimationInterface = hintAnimationInterface
  self.rawRectangle = rawRectangle
  self.cellPositionP = cellPosition
  self.xBorder = xBorder
  self.yBorder = yBorder
  self\updateRectangle()
  self.logUtil\putF(tostring(StringMaker.new()\append('Created: ')\append(tostring(self))), self, self.commonStrings.CONSTRUCTOR)
  return self
TouchButton.new = (...) ->
  self = setmetatable({}, TouchButton)
  TouchButton._jinit(self, ...)
  return self
TouchButton.paintHint = (graphics) =>
  self.hintAnimationInterface\paintXY(graphics, self.animationX, self.hintAnimationY)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(TouchButton, 'paintHint', 1, jm_fn_3)
TouchButton.paint = (graphics) =>
  self.animationInterface\paintXY(graphics, self.animationX, self.animationY)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(TouchButton, 'paint', 1, jm_fn_4)
TouchButton.updateRectangle = =>
  jm_fn_5 = ->
    pointFactory = PointFactory.getInstance()
    x = self.rawRectangle\getWidth() * self.cellPositionP\getColumn()
    y = self.rawRectangle\getHeight() * self.cellPositionP\getRow()
    self.rectangleP = Rectangle.new(pointFactory\createXY(x + self.xBorder, y + self.yBorder), self.rawRectangle\getWidth(), self.rawRectangle\getHeight())
    point = self.rectangleP\getPoint()
    self.animationX = point\getX()
    self.animationY = point\getY()
    self.hintAnimationY = self.animationY - 32
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'updateRectangle', e)
  return
java_overload(TouchButton, 'updateRectangle', 0)
TouchButton.getCellPosition = =>
  return self.cellPositionP
java_overload(TouchButton, 'getCellPosition', 0)
TouchButton.getRectangle = =>
  return self.rectangleP
java_overload(TouchButton, 'getRectangle', 0)
TouchButton.getTouchButtonInput = =>
  return self.touchButtonInput
java_overload(TouchButton, 'getTouchButtonInput', 0)
TouchButton.toString = =>
  stringBuffer = StringMaker.new()
  stringUtil = StringUtil.getInstance()
  stringBuffer\append('TouchButton: ')
  stringBuffer\append(stringUtil\toString(self\getRectangle()))
  stringBuffer\append(' CellPosition: ')
  stringBuffer\append(stringUtil\toString(self.cellPositionP))
  stringBuffer\append(' xBorder: ')
  stringBuffer\appendint(self.xBorder)
  stringBuffer\append(' yBorder: ')
  stringBuffer\appendint(self.yBorder)
  return tostring(stringBuffer)
java_overload(TouchButton, 'toString', 0)
TouchButton.__tostring = (self) ->
  return self\toString()
return TouchButton

