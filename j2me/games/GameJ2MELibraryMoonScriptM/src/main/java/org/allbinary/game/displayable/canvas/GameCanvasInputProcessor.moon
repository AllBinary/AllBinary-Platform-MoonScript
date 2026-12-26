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
GameCanvasInputProcessor.__index = GameCanvasInputProcessor
GameCanvasInputProcessor.className = 'GameCanvasInputProcessor'
GameCanvasInputProcessor.javaClassName = 'org.allbinary.game.displayable.canvas.GameCanvasInputProcessor'
setmetatable(GameCanvasInputProcessor, {__index: InputProcessor})
GameCanvasInputProcessor._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.allBinaryGameCanvas_pGameCanvasInputProcessor == nil
    self.allBinaryGameCanvas_pGameCanvasInputProcessor = nil
  self.downGameKeyEventHandler_pGameCanvasInputProcessor = DownGameKeyEventHandler.getInstance()
  self.upGameKeyEventHandler_pGameCanvasInputProcessor = UpGameKeyEventHandler.getInstance()
  self.downKeyEventHandler_pGameCanvasInputProcessor = DownKeyEventHandler.getInstance()
  self.smallIntegerSingletonFactory_pGameCanvasInputProcessor = SmallIntegerSingletonFactory.getInstance()
  self.inputToGameKeyMapping_pGameCanvasInputProcessor = PlatformInputMappingFactory.getInstance()\getPersistentInputMappingInstance()\getInputMapping()
  self.NONE_pGameCanvasInputProcessor = GameKeyFactory.getInstance().NONE
  self.gameKeyEventFactory_pGameCanvasInputProcessor = GameKeyEventFactory.getInstance()
  return
GameCanvasInputProcessor._jinit = (self, allBinaryGameCanvas) ->
  java_super_init(InputProcessor, self)
  GameCanvasInputProcessor._init_fields(self)
  self.allBinaryGameCanvas_pGameCanvasInputProcessor = allBinaryGameCanvas
  self.inputToGameKeyMapping_pGameCanvasInputProcessor\init(self.allBinaryGameCanvas_pGameCanvasInputProcessor)
  return self
GameCanvasInputProcessor.new = (...) ->
  self = setmetatable({}, GameCanvasInputProcessor)
  GameCanvasInputProcessor._jinit(self, ...)
  return self
GameCanvasInputProcessor.keyPressedByDevice = (keyCode, deviceId) =>
  jm_fn_3 = ->
    gameKey = self.inputToGameKeyMapping_pGameCanvasInputProcessor\getInstanceForCanvas(self.allBinaryGameCanvas_pGameCanvasInputProcessor, keyCode)
    if not rawequal(gameKey, self.NONE_pGameCanvasInputProcessor)
      gameKeyEvent = self.gameKeyEventFactory_pGameCanvasInputProcessor\getInstanceForInput(self.allBinaryGameCanvas_pGameCanvasInputProcessor, gameKey)
      self.downGameKeyEventHandler_pGameCanvasInputProcessor\fireEvent(gameKeyEvent)
      self.downGameKeyEventHandler_pGameCanvasInputProcessor\getInstanceForDevice(deviceId)\fireEvent(gameKeyEvent)
    else
      self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.gameInputStrings.NO_KEY)\appendint(keyCode)), self, self.gameInputStrings.ADD_KEY_EVENT)
    keyCodeAsInteger = self.smallIntegerSingletonFactory_pGameCanvasInputProcessor\getAtNoThrow(keyCode)
    self.downKeyEventHandler_pGameCanvasInputProcessor\fireEventI(keyCodeAsInteger)
    self.downKeyEventHandler_pGameCanvasInputProcessor\getInstanceForDevice(deviceId)\fireEventI(keyCodeAsInteger)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('Key Event Error', self, self.gameInputStrings.ADD_KEY_EVENT, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(GameCanvasInputProcessor, 'keyPressedByDevice', 2, jm_fn_4, 'INT:,INT:')
GameCanvasInputProcessor.keyReleasedByDevice = (canvas, keyCode, deviceId) =>
  self\removeGameKeyEvent(canvas, keyCode, deviceId, false)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Canvas')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(GameCanvasInputProcessor, 'keyReleasedByDevice', 3, jm_fn_5, 'ClassOrInterfaceType:Canvas,INT:,INT:')
GameCanvasInputProcessor.removeGameKeyEvent = (canvas, keyCode, deviceId, repeated) =>
  jm_fn_6 = ->
    gameKey = self.inputToGameKeyMapping_pGameCanvasInputProcessor\getInstanceForCanvas(canvas, keyCode)
    if not rawequal(gameKey, self.NONE_pGameCanvasInputProcessor)
      gameKeyEventSourceInterface = canvas
      gameKeyEvent = self.gameKeyEventFactory_pGameCanvasInputProcessor\getInstanceForInput(gameKeyEventSourceInterface, gameKey)
      self.upGameKeyEventHandler_pGameCanvasInputProcessor\fireEvent(gameKeyEvent)
      self.upGameKeyEventHandler_pGameCanvasInputProcessor\getInstanceForDevice(deviceId)\fireEvent(gameKeyEvent)
    else
      self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.gameInputStrings.NO_KEY)\appendint(keyCode)), self, self.gameInputStrings.REMOVE_KEY_EVENT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('Key Event Error', self, self.gameInputStrings.REMOVE_KEY_EVENT, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Canvas')) and type(java_a2) == 'number' and type(java_a3) == 'number' and type(java_a4) == 'boolean'
  java_overload(GameCanvasInputProcessor, 'removeGameKeyEvent', 4, jm_fn_7, 'ClassOrInterfaceType:Canvas,INT:,INT:,BOOLEAN:')
return GameCanvasInputProcessor

