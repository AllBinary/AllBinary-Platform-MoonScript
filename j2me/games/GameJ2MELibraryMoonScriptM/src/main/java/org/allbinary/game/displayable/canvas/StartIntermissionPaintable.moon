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
StartIntermissionPaintable = {}
package.loaded['org.allbinary.game.displayable.canvas.StartIntermissionPaintable'] = StartIntermissionPaintable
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
Anchor = java_lazy('org.allbinary.graphics.Anchor')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
BasicColorSetUtil = java_lazy('org.allbinary.graphics.color.BasicColorSetUtil')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
FontDebugFactory = java_lazy('org.allbinary.graphics.font.FontDebugFactory')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
InitUpdatePaintable = require('org.allbinary.graphics.paint.InitUpdatePaintable')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
StartIntermissionPaintable.__index = StartIntermissionPaintable
StartIntermissionPaintable.className = 'StartIntermissionPaintable'
StartIntermissionPaintable.javaClassName = 'org.allbinary.game.displayable.canvas.StartIntermissionPaintable'
setmetatable(StartIntermissionPaintable, {__index: InitUpdatePaintable})
StartIntermissionPaintable.java_implements = ' UpdateMyFontInterface '
StartIntermissionPaintable.java_interfaces = ->
  return {UpdateMyFontInterface}
StartIntermissionPaintable._init_fields = =>
  self.fontDebugFactory = FontDebugFactory.getInstance()
  self.basicSetColorUtil = BasicColorSetUtil.getInstance()
  if self.gameCanvas == nil
    self.gameCanvas = nil
  if self.stringArray == nil
    self.stringArray = nil
  if self.fontSize == nil
    self.fontSize = 0
  if self.font == nil
    self.font = nil
  if self.lastWidth == nil
    self.lastWidth = nil
  self.updateMyFontProcessor = UpdateMyFontProcessor.new(self)
  self.myFontProcessor = self.updateMyFontProcessor
  self.basicColor = BasicColorFactory.getInstance().BLACK
  if self.color == nil
    self.color = 0
  self.lineYOffsetArray = NullUtil.getInstance().NULL_INT_ARRAY
  self.hasChanged = true
  self.anchor = Anchor.TOP_LEFT
  if self.fontHeightP == nil
    self.fontHeightP = 0
  self.BEGIN_LEVEL = 'Begin Level '
  self.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  return
StartIntermissionPaintable._jinit = (self, gameCanvas, stringArray, basicColor, font) ->
  java_super_init(InitUpdatePaintable, self)
  StartIntermissionPaintable._init_fields(self)
  self.gameCanvas = gameCanvas
  self.stringArray = stringArray
  self.lastWidth = java_typed_array('I', java_new_array(0, (self.stringArray.n or (#self.stringArray))))
  self\setBasicColorP(basicColor)
  self.color = require('allbinary_java').number_value(basicColor, 'intValue')
  self.fontSize = font\getSize()
  self.font = font
  return self
StartIntermissionPaintable.new = (...) ->
  self = setmetatable({}, StartIntermissionPaintable)
  StartIntermissionPaintable._jinit(self, ...)
  return self
StartIntermissionPaintable.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.fontHeightP = font\getHeight()
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(StartIntermissionPaintable, 'updateMeasurement', 1, jm_fn_3)
StartIntermissionPaintable.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  existingFont = graphics\getFont()
  self.fontDebugFactory\setFont(self.font, graphics)
  displayInfo = DisplayInfoSingleton.getInstance()
  self.basicSetColorUtil\setBasicColorP3(graphics, self.basicColor, self.color)
  beginWidth = 0
  for index = (self.lineYOffsetArray.n or (#self.lineYOffsetArray)) - 1, 0, -1
    if self.hasChanged
      self.lastWidth[index + 1] = (((graphics\getFont()\stringWidth(self.stringArray[index + 1])) // (1 << (1))))
    beginWidth = self.lastWidth[index + 1]
    graphics\drawString(self.stringArray[index + 1], displayInfo\getLastHalfWidth() - beginWidth, displayInfo\getLastHalfHeight() - self.lineYOffsetArray[index + 1], self.anchor)
  self.hasChanged = false
  self.fontDebugFactory\setFont(existingFont, graphics)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(StartIntermissionPaintable, 'paint', 1, jm_fn_4)
StartIntermissionPaintable.update = =>
  level = self.gameCanvas\getLayerManager()\getGameInfo()\getCurrentLevel()
  self.stringArray[1] = tostring(StringMaker.new()\append(self.BEGIN_LEVEL)\appendint(level))
  for index = (self.stringArray.n or (#self.stringArray)) - 1, 1, -1
    self.stringArray[index + 1] = self.EMPTY_STRING
  return
java_overload(StartIntermissionPaintable, 'update', 0)
StartIntermissionPaintable.setBasicColorP = (basicColor) =>
  self.basicColor = basicColor
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(StartIntermissionPaintable, 'setBasicColorP', 1, jm_fn_5)
StartIntermissionPaintable.getBasicColorP = =>
  return self.basicColor
java_overload(StartIntermissionPaintable, 'getBasicColorP', 0)
return StartIntermissionPaintable

