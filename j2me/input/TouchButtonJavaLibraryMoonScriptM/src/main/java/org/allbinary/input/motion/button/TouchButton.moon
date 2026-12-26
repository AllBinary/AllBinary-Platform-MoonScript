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
TouchButton.__index = TouchButton
TouchButton.className = 'TouchButton'
TouchButton.javaClassName = 'org.allbinary.input.motion.button.TouchButton'
setmetatable(TouchButton, {__index: Paintable})
TouchButton._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.touchButtonInput_pTouchButton == nil
    self.touchButtonInput_pTouchButton = nil
  if self.animationInterface_pTouchButton == nil
    self.animationInterface_pTouchButton = nil
  if self.hintAnimationInterface_pTouchButton == nil
    self.hintAnimationInterface_pTouchButton = nil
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
  self.touchButtonInput_pTouchButton = touchButtonInput
  self.animationInterface_pTouchButton = animationInterface
  self.hintAnimationInterface_pTouchButton = hintAnimationInterface
  self.rawRectangle = rawRectangle
  self.cellPositionP = cellPosition
  self.xBorder = xBorder
  self.yBorder = yBorder
  self\updateRectangle()
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Created: ')\append(require('allbinary_java').to_string(self))), self, self.commonStrings.CONSTRUCTOR)
  return self
TouchButton.new = (...) ->
  self = setmetatable({}, TouchButton)
  TouchButton._jinit(self, ...)
  return self
TouchButton.paintHint = (graphics) =>
  self.hintAnimationInterface_pTouchButton\paintXY(graphics, self.animationX, self.hintAnimationY)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(TouchButton, 'paintHint', 1, jm_fn_3, 'ClassOrInterfaceType:Graphics')
TouchButton.paint = (graphics) =>
  self.animationInterface_pTouchButton\paintXY(graphics, self.animationX, self.animationY)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(TouchButton, 'paint', 1, jm_fn_4, 'ClassOrInterfaceType:Graphics')
TouchButton.updateRectangle = =>
  jm_fn_5 = ->
    pointFactory = PointFactory.getInstance()
    x = (((self.rawRectangle\getWidth() * self.cellPositionP\getColumn()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    y = (((self.rawRectangle\getHeight() * self.cellPositionP\getRow()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self.rectangleP = Rectangle.new(pointFactory\createXY((((x + self.xBorder) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((y + self.yBorder) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)), self.rawRectangle\getWidth(), self.rawRectangle\getHeight())
    point = self.rectangleP\getPoint()
    self.animationX = point\getX()
    self.animationY = point\getY()
    self.hintAnimationY = (((self.animationY - 32) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'updateRectangle', e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(TouchButton, 'updateRectangle', 0, nil, '')
TouchButton.getCellPosition = =>
  return self.cellPositionP
java_overload(TouchButton, 'getCellPosition', 0, nil, '')
TouchButton.getRectangle = =>
  return self.rectangleP
java_overload(TouchButton, 'getRectangle', 0, nil, '')
TouchButton.getTouchButtonInput = =>
  return self.touchButtonInput_pTouchButton
java_overload(TouchButton, 'getTouchButtonInput', 0, nil, '')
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
  return require('allbinary_java').to_string(stringBuffer)
java_overload(TouchButton, 'toString', 0, nil, '')
TouchButton.__tostring = (self) ->
  return self\toString()
return TouchButton

