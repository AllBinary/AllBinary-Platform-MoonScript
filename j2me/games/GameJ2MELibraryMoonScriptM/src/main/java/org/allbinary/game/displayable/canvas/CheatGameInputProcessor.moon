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
CheatGameInputProcessor = {}
package.loaded['org.allbinary.game.displayable.canvas.CheatGameInputProcessor'] = CheatGameInputProcessor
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
GameKeyFactory = java_lazy('org.allbinary.game.input.GameKeyFactory')
PlayerGameInput = require('org.allbinary.game.input.PlayerGameInput')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
GameKeyEventUtil = java_lazy('org.allbinary.game.input.event.GameKeyEventUtil')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
SpecialGameInputFactory = java_lazy('org.allbinary.game.layer.special.SpecialGameInputFactory')
SpecialGameInputInterface = java_lazy('org.allbinary.game.layer.special.SpecialGameInputInterface')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
CheatGameInputProcessor.__index = CheatGameInputProcessor
CheatGameInputProcessor.className = 'CheatGameInputProcessor'
CheatGameInputProcessor.javaClassName = 'org.allbinary.game.displayable.canvas.CheatGameInputProcessor'
setmetatable(CheatGameInputProcessor, {__index: PlayerGameInput})
CheatGameInputProcessor._init_fields = =>
  self.PROCESS_GAME = 'processGame'
  if self.gameCanvas == nil
    self.gameCanvas = nil
  self.gameKeyFactory = GameKeyFactory.getInstance()
  return
CheatGameInputProcessor._jinit = (self, gameCanvas) ->
  java_super_init(PlayerGameInput, self, BasicArrayListD.new(), BasicArrayListD.new(), -1)
  CheatGameInputProcessor._init_fields(self)
  self.gameCanvas = gameCanvas
  return self
CheatGameInputProcessor.new = (...) ->
  self = setmetatable({}, CheatGameInputProcessor)
  CheatGameInputProcessor._jinit(self, ...)
  return self
CheatGameInputProcessor.update = =>
  jm_fn_3 = ->
    gameLayerManager = self.gameCanvas\getLayerManager()
    list = self\getGameKeyEventList()
    size = list\size()
    for index = 0, size - 1
      anyType = list.objectArray[index + 1]
      key = GameKeyEventUtil.getKey(anyType)
      if rawequal(key, self.gameKeyFactory.LEVEL_DOWN\getId())
        CheatGameInputProcessor.inputProcessor\strafeLeft()
        break
      elseif rawequal(key, self.gameKeyFactory.LEVEL_UP\getId())
        CheatGameInputProcessor.inputProcessor\strafeRight()
        break
      if rawequal(key, self.gameKeyFactory.LEFT\getId())
        CheatGameInputProcessor.inputProcessor\left()
        break
      elseif rawequal(key, self.gameKeyFactory.RIGHT\getId())
        CheatGameInputProcessor.inputProcessor\right()
        break
      elseif rawequal(key, self.gameKeyFactory.UP\getId())
        CheatGameInputProcessor.inputProcessor\up()
        break
      elseif rawequal(key, self.gameKeyFactory.DOWN\getId())
        CheatGameInputProcessor.inputProcessor\down()
        break
      elseif rawequal(key, self.gameKeyFactory.KEY_NUM1\getId())
        CheatGameInputProcessor.inputProcessor\special1(gameLayerManager, GameKeyEvent.NONE)
        break
      elseif rawequal(key, self.gameKeyFactory.KEY_NUM3\getId())
        CheatGameInputProcessor.inputProcessor\special2(gameLayerManager, GameKeyEvent.NONE)
        break
    list\clear()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.UPDATE, e)
  return
java_overload(CheatGameInputProcessor, 'update', 0)
CheatGameInputProcessor.inputProcessor = SpecialGameInputFactory.NO_SPECIAL_GAME_INPUT
return CheatGameInputProcessor

