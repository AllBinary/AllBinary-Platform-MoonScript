-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2003 AllBinary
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
-- package org.allbinary.game.layer
SelectionHudPaintable = {}
package.loaded['org.allbinary.game.layer.SelectionHudPaintable'] = SelectionHudPaintable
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Animation = java_lazy('org.allbinary.animation.Animation')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
InitUpdatePaintable = require('org.allbinary.graphics.paint.InitUpdatePaintable')
CommonButtons = java_lazy('org.allbinary.input.motion.button.CommonButtons')
TouchButtonLocationHelper = java_lazy('org.allbinary.input.motion.button.TouchButtonLocationHelper')
PrimitiveLongUtil = java_lazy('org.allbinary.logic.math.PrimitiveLongUtil')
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
SelectionHudPaintable.__index = SelectionHudPaintable
SelectionHudPaintable.className = 'SelectionHudPaintable'
SelectionHudPaintable.javaClassName = 'org.allbinary.game.layer.SelectionHudPaintable'
setmetatable(SelectionHudPaintable, {__index: InitUpdatePaintable})
SelectionHudPaintable.java_implements = ' UpdateMyFontInterface '
SelectionHudPaintable.java_interfaces = ->
  return {UpdateMyFontInterface}
SelectionHudPaintable._init_fields = =>
  self.y = CommonButtons.getInstance().STANDARD_BUTTON_SIZE + 17
  if self.primitiveLongUtil == nil
    self.primitiveLongUtil = nil
  self.updateMyFontProcessor = UpdateMyFontProcessor.new(self)
  self.myFontProcessor = self.updateMyFontProcessor
  if self.x == nil
    self.x = 0
  if self.textX == nil
    self.textX = 0
  if self.imageX == nil
    self.imageX = 0
  self.basicColor = BasicColorFactory.getInstance().BLACK
  if self.color == nil
    self.color = 0
  if self.width == nil
    self.width = 0
  if self.height == nil
    self.height = 0
  self.name_f = StringUtil.getInstance().EMPTY_STRING
  self.animationInterface = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  self.backgroundColor = require('allbinary_java').number_value(BasicColorFactory.getInstance().GREY, 'intValue')
  return
SelectionHudPaintable._jinit = (self) ->
  java_super_init(InitUpdatePaintable, self)
  SelectionHudPaintable._init_fields(self)
  self\update()
  self.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000)
  return self
SelectionHudPaintable.new = (...) ->
  self = setmetatable({}, SelectionHudPaintable)
  SelectionHudPaintable._jinit(self, ...)
  return self
SelectionHudPaintable.updateMeasurement = (graphics) =>
  commonButtons = CommonButtons.getInstance()
  font = graphics\getFont()
  self\setHeight(commonButtons.STANDARD_BUTTON_SIZE + font\getHeight())
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(SelectionHudPaintable, 'updateMeasurement', 1, jm_fn_3)
SelectionHudPaintable.update = =>
  commonButtons = CommonButtons.getInstance()
  touchButtonLocationHelper = TouchButtonLocationHelper.new()
  displayInfoSingleton = DisplayInfoSingleton.getInstance()
  self.x = commonButtons.STANDARD_BUTTON_SIZE + touchButtonLocationHelper\getColumnsRemainderHalf()
  self.textX = self\getX() + 4
  self.width = displayInfoSingleton\getLastWidth() - self\getX() * 2
  self.imageX = self\getWidth() + touchButtonLocationHelper\getColumnsRemainderHalf() - 10
  self.myFontProcessor = self.updateMyFontProcessor
  return
java_overload(SelectionHudPaintable, 'update', 0)
SelectionHudPaintable.updateSelectionInfo = =>
  return
java_overload(SelectionHudPaintable, 'updateSelectionInfo', 0)
SelectionHudPaintable.updateInfo = =>
  return
java_overload(SelectionHudPaintable, 'updateInfo', 0)
SelectionHudPaintable.getPrimitiveLongUtil = =>
  return self.primitiveLongUtil
java_overload(SelectionHudPaintable, 'getPrimitiveLongUtil', 0)
SelectionHudPaintable.setAnimationInterface = (animationInterface) =>
  self.animationInterface = animationInterface
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Animation'))
  java_overload(SelectionHudPaintable, 'setAnimationInterface', 1, jm_fn_4)
SelectionHudPaintable.getAnimationInterface = =>
  return self.animationInterface
java_overload(SelectionHudPaintable, 'getAnimationInterface', 0)
SelectionHudPaintable.setName = (name) =>
  self.name_f = name
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(SelectionHudPaintable, 'setName', 1, jm_fn_5)
SelectionHudPaintable.getName = =>
  return self.name_f
java_overload(SelectionHudPaintable, 'getName', 0)
SelectionHudPaintable.setBasicColorP = (basicColor) =>
  self.basicColor = basicColor
  self\setColor(require('allbinary_java').number_value(basicColor, 'intValue'))
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(SelectionHudPaintable, 'setBasicColorP', 1, jm_fn_6)
SelectionHudPaintable.getBasicColorP = =>
  return self.basicColor
java_overload(SelectionHudPaintable, 'getBasicColorP', 0)
SelectionHudPaintable.setColor = (color) =>
  self.color = color
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(SelectionHudPaintable, 'setColor', 1, jm_fn_7)
SelectionHudPaintable.getColor = =>
  return self.color
java_overload(SelectionHudPaintable, 'getColor', 0)
SelectionHudPaintable.getWidth = =>
  return self.width
java_overload(SelectionHudPaintable, 'getWidth', 0)
SelectionHudPaintable.setHeight = (height) =>
  self.height = height
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(SelectionHudPaintable, 'setHeight', 1, jm_fn_8)
SelectionHudPaintable.getHeight = =>
  return self.height
java_overload(SelectionHudPaintable, 'getHeight', 0)
SelectionHudPaintable.getX = =>
  return self.x
java_overload(SelectionHudPaintable, 'getX', 0)
SelectionHudPaintable.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  graphics\setColor(self.backgroundColor)
  graphics\drawRect(self\getX(), self.y, self\getWidth(), self\getHeight())
  graphics\setColor(self\getColor())
  graphics\drawString(self\getName(), self.textX, self.y, 0)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(SelectionHudPaintable, 'paint', 1, jm_fn_9)
return SelectionHudPaintable

