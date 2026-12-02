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
-- package org.allbinary.game.layer
AllBinaryGameLayerManager = {}
package.loaded['org.allbinary.game.layer.AllBinaryGameLayerManager'] = AllBinaryGameLayerManager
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
GameInfo = java_lazy('org.allbinary.game.GameInfo')
NullPlayerGameInputComposite = java_lazy('org.allbinary.game.input.NullPlayerGameInputComposite')
PlayerGameInputCompositeInterface = java_lazy('org.allbinary.game.input.PlayerGameInputCompositeInterface')
ItemColorFactory = java_lazy('org.allbinary.graphics.ItemColorFactory')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
AllBinaryLayerManager = require('org.allbinary.layer.AllBinaryLayerManager')
LayerProcessor = java_lazy('org.allbinary.layer.LayerProcessor')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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
AllBinaryGameLayerManager.__index = AllBinaryGameLayerManager
AllBinaryGameLayerManager.className = 'AllBinaryGameLayerManager'
AllBinaryGameLayerManager.javaClassName = 'org.allbinary.game.layer.AllBinaryGameLayerManager'
setmetatable(AllBinaryGameLayerManager, {__index: AllBinaryLayerManager})
AllBinaryGameLayerManager._init_fields = =>
  if self.backgroundBasicColor == nil
    self.backgroundBasicColor = nil
  if self.foregroundBasicColor == nil
    self.foregroundBasicColor = nil
  if self.gameInfo == nil
    self.gameInfo = nil
  self.playerGameInputCompositeInterface = NullPlayerGameInputComposite.NULL_PLAYER_GAME_INPUT_COMPOSITE
  return
AllBinaryGameLayerManager.getNullInstance = ->
  if rawequal(AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER, NullUtil.getInstance().NULL_OBJECT)
    AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER = AllBinaryGameLayerManager.new(BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE, GameInfo.NONE)
  return AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER
AllBinaryGameLayerManager._jinit = (self, backgroundBasicColor, foregroundBasicColor, gameInfo) ->
  java_super_init(AllBinaryLayerManager, self)
  AllBinaryGameLayerManager._init_fields(self)
  self.backgroundBasicColor = backgroundBasicColor
  self.foregroundBasicColor = foregroundBasicColor
  itemColorFactory = ItemColorFactory.getInstance()
  itemColorFactory.INVERT_PAINT = require('allbinary_java').number_value(self.backgroundBasicColor, 'intValue')
  itemColorFactory.PAINT = require('allbinary_java').number_value(self.foregroundBasicColor, 'intValue')
  self.gameInfo = gameInfo
  return self
AllBinaryGameLayerManager.new = (...) ->
  self = setmetatable({}, AllBinaryGameLayerManager)
  AllBinaryGameLayerManager._jinit(self, ...)
  return self
AllBinaryGameLayerManager.getLayerManager = =>
  return self
java_overload(AllBinaryGameLayerManager, 'getLayerManager', 0)
AllBinaryGameLayerManager.init = =>
  return
java_overload(AllBinaryGameLayerManager, 'init', 0)
AllBinaryGameLayerManager.getBackgroundBasicColor = =>
  return self.backgroundBasicColor
java_overload(AllBinaryGameLayerManager, 'getBackgroundBasicColor', 0)
AllBinaryGameLayerManager.setBackgroundBasicColor = (backgroundBasicColor) =>
  self.backgroundBasicColor = backgroundBasicColor
  ItemColorFactory.getInstance().INVERT_PAINT = require('allbinary_java').number_value(self.backgroundBasicColor, 'intValue')
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(AllBinaryGameLayerManager, 'setBackgroundBasicColor', 1, jm_fn_3)
AllBinaryGameLayerManager.getForegroundBasicColor = =>
  return self.foregroundBasicColor
java_overload(AllBinaryGameLayerManager, 'getForegroundBasicColor', 0)
AllBinaryGameLayerManager.setForegroundBasicColor = (foregroundBasicColor) =>
  self.foregroundBasicColor = foregroundBasicColor
  ItemColorFactory.getInstance().PAINT = require('allbinary_java').number_value(self.foregroundBasicColor, 'intValue')
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(AllBinaryGameLayerManager, 'setForegroundBasicColor', 1, jm_fn_4)
AllBinaryGameLayerManager.getGameInfo = =>
  return self.gameInfo
java_overload(AllBinaryGameLayerManager, 'getGameInfo', 0)
AllBinaryGameLayerManager.setGameInfo = (gameInfo) =>
  self.gameInfo = gameInfo
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameInfo'))
  java_overload(AllBinaryGameLayerManager, 'setGameInfo', 1, jm_fn_5)
AllBinaryGameLayerManager.setLayerProcessorList = (list) =>
  layerProcessorInterfaceArray = java_new_array(nil, list\size())
  size = (layerProcessorInterfaceArray.n or (#layerProcessorInterfaceArray))
  for index = 0, size - 1
    layerProcessorInterfaceArray[index + 1] = list.objectArray[index + 1]
  self\setLayerProcessorArray(layerProcessorInterfaceArray)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(AllBinaryGameLayerManager, 'setLayerProcessorList', 1, jm_fn_6)
AllBinaryGameLayerManager.setPlayerGameInputCompositeInterface = (playerGameInputCompositeInterface) =>
  self.playerGameInputCompositeInterface = playerGameInputCompositeInterface
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PlayerGameInputCompositeInterface'))
  java_overload(AllBinaryGameLayerManager, 'setPlayerGameInputCompositeInterface', 1, jm_fn_7)
AllBinaryGameLayerManager.getPlayerGameInputCompositeInterface = =>
  return self.playerGameInputCompositeInterface
java_overload(AllBinaryGameLayerManager, 'getPlayerGameInputCompositeInterface', 0)
AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER = NullUtil.getInstance().NULL_OBJECT
AllBinaryGameLayerManager.ID = SmallIntegerSingletonFactory.getInstance()\getAt(22)
return AllBinaryGameLayerManager

