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
GameCanvasInputProcessor = {}
package.loaded['org.allbinary.game.displayable.canvas.GameCanvasInputProcessor'] = GameCanvasInputProcessor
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
Canvas = java_lazy('javax.microedition.lcdui.Canvas')
GameKey = java_lazy('org.allbinary.game.input.GameKey')
GameKeyEventSourceInterface = java_lazy('org.allbinary.game.input.GameKeyEventSourceInterface')
GameKeyFactory = java_lazy('org.allbinary.game.input.GameKeyFactory')
InputProcessor = require('org.allbinary.game.input.InputProcessor')
PlatformInputMappingFactory = java_lazy('org.allbinary.game.input.PlatformInputMappingFactory')
DownGameKeyEventHandler = java_lazy('org.allbinary.game.input.event.DownGameKeyEventHandler')
DownKeyEventHandler = java_lazy('org.allbinary.game.input.event.DownKeyEventHandler')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
GameKeyEventFactory = java_lazy('org.allbinary.game.input.event.GameKeyEventFactory')
UpGameKeyEventHandler = java_lazy('org.allbinary.game.input.event.UpGameKeyEventHandler')
InputToGameKeyMapping = java_lazy('org.allbinary.game.input.mapping.InputToGameKeyMapping')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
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
GameCanvasInputProcessor.__index = GameCanvasInputProcessor
GameCanvasInputProcessor.className = 'GameCanvasInputProcessor'
GameCanvasInputProcessor.javaClassName = 'org.allbinary.game.displayable.canvas.GameCanvasInputProcessor'
setmetatable(GameCanvasInputProcessor, {__index: InputProcessor})
GameCanvasInputProcessor._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.allBinaryGameCanvas == nil
    self.allBinaryGameCanvas = nil
  self.downGameKeyEventHandler = DownGameKeyEventHandler.getInstance()
  self.upGameKeyEventHandler = UpGameKeyEventHandler.getInstance()
  self.downKeyEventHandler = DownKeyEventHandler.getInstance()
  self.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
  self.inputToGameKeyMapping = PlatformInputMappingFactory.getInstance()\getPersistentInputMappingInstance()\getInputMapping()
  self.NONE = GameKeyFactory.getInstance().NONE
  self.gameKeyEventFactory = GameKeyEventFactory.getInstance()
  return
GameCanvasInputProcessor._jinit = (self, allBinaryGameCanvas) ->
  java_super_init(InputProcessor, self)
  GameCanvasInputProcessor._init_fields(self)
  self.allBinaryGameCanvas = allBinaryGameCanvas
  self.inputToGameKeyMapping\init(self.allBinaryGameCanvas)
  return self
GameCanvasInputProcessor.new = (...) ->
  self = setmetatable({}, GameCanvasInputProcessor)
  GameCanvasInputProcessor._jinit(self, ...)
  return self
GameCanvasInputProcessor.keyPressedByDevice = (keyCode, deviceId) =>
  jm_fn_3 = ->
    gameKey = self.inputToGameKeyMapping\getInstanceForCanvas(self.allBinaryGameCanvas, keyCode)
    if not rawequal(gameKey, self.NONE)
      gameKeyEvent = self.gameKeyEventFactory\getInstanceForInput(self.allBinaryGameCanvas, gameKey)
      self.downGameKeyEventHandler\fireEvent(gameKeyEvent)
      self.downGameKeyEventHandler\getInstanceForDevice(deviceId)\fireEvent(gameKeyEvent)
    else
      self.logUtil\putF(tostring(StringMaker.new()\append(self.gameInputStrings.NO_KEY)\appendint(keyCode)), self, self.gameInputStrings.ADD_KEY_EVENT)
    keyCodeAsInteger = self.smallIntegerSingletonFactory\getAtNoThrow(keyCode)
    self.downKeyEventHandler\fireEventI(keyCodeAsInteger)
    self.downKeyEventHandler\getInstanceForDevice(deviceId)\fireEventI(keyCodeAsInteger)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Key Event Error', self, self.gameInputStrings.ADD_KEY_EVENT, e)
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(GameCanvasInputProcessor, 'keyPressedByDevice', 2, jm_fn_4)
GameCanvasInputProcessor.keyReleasedByDevice = (canvas, keyCode, deviceId) =>
  self\removeGameKeyEvent(canvas, keyCode, deviceId, false)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Canvas')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(GameCanvasInputProcessor, 'keyReleasedByDevice', 3, jm_fn_5)
GameCanvasInputProcessor.removeGameKeyEvent = (canvas, keyCode, deviceId, repeated) =>
  jm_fn_6 = ->
    gameKey = self.inputToGameKeyMapping\getInstanceForCanvas(canvas, keyCode)
    if not rawequal(gameKey, self.NONE)
      gameKeyEventSourceInterface = canvas
      gameKeyEvent = self.gameKeyEventFactory\getInstanceForInput(gameKeyEventSourceInterface, gameKey)
      self.upGameKeyEventHandler\fireEvent(gameKeyEvent)
      self.upGameKeyEventHandler\getInstanceForDevice(deviceId)\fireEvent(gameKeyEvent)
    else
      self.logUtil\putF(tostring(StringMaker.new()\append(self.gameInputStrings.NO_KEY)\appendint(keyCode)), self, self.gameInputStrings.REMOVE_KEY_EVENT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Key Event Error', self, self.gameInputStrings.REMOVE_KEY_EVENT, e)
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Canvas')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'boolean'
  java_overload(GameCanvasInputProcessor, 'removeGameKeyEvent', 4, jm_fn_7)
return GameCanvasInputProcessor

