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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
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
AllBinaryGameLayerManager.__index = AllBinaryGameLayerManager
AllBinaryGameLayerManager.className = 'AllBinaryGameLayerManager'
AllBinaryGameLayerManager.javaClassName = 'org.allbinary.game.layer.AllBinaryGameLayerManager'
setmetatable(AllBinaryGameLayerManager, {__index: AllBinaryLayerManager})
AllBinaryGameLayerManager._init_fields = =>
  if self.backgroundBasicColor_pAllBinaryGameLayerManager == nil
    self.backgroundBasicColor_pAllBinaryGameLayerManager = nil
  if self.foregroundBasicColor_pAllBinaryGameLayerManager == nil
    self.foregroundBasicColor_pAllBinaryGameLayerManager = nil
  if self.gameInfo_pAllBinaryGameLayerManager == nil
    self.gameInfo_pAllBinaryGameLayerManager = nil
  self.playerGameInputCompositeInterface_pAllBinaryGameLayerManager = NullPlayerGameInputComposite.NULL_PLAYER_GAME_INPUT_COMPOSITE
  return
AllBinaryGameLayerManager.getNullInstance = ->
  if rawequal(AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER, NullUtil.getInstance().NULL_OBJECT)
    AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER = AllBinaryGameLayerManager.new(BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE, GameInfo.NONE)
  return AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER
AllBinaryGameLayerManager._jinit = (self, backgroundBasicColor, foregroundBasicColor, gameInfo) ->
  java_super_init(AllBinaryLayerManager, self)
  AllBinaryGameLayerManager._init_fields(self)
  self.backgroundBasicColor_pAllBinaryGameLayerManager = backgroundBasicColor
  self.foregroundBasicColor_pAllBinaryGameLayerManager = foregroundBasicColor
  itemColorFactory = ItemColorFactory.getInstance()
  itemColorFactory.INVERT_PAINT = require('allbinary_java').number_value(self.backgroundBasicColor_pAllBinaryGameLayerManager, 'intValue')
  itemColorFactory.PAINT = require('allbinary_java').number_value(self.foregroundBasicColor_pAllBinaryGameLayerManager, 'intValue')
  self.gameInfo_pAllBinaryGameLayerManager = gameInfo
  return self
AllBinaryGameLayerManager.new = (...) ->
  self = setmetatable({}, AllBinaryGameLayerManager)
  AllBinaryGameLayerManager._jinit(self, ...)
  return self
AllBinaryGameLayerManager.getLayerManager = =>
  return self
java_overload(AllBinaryGameLayerManager, 'getLayerManager', 0, nil, '')
AllBinaryGameLayerManager.init = =>
  return
java_overload(AllBinaryGameLayerManager, 'init', 0, nil, '')
AllBinaryGameLayerManager.getBackgroundBasicColor = =>
  return self.backgroundBasicColor_pAllBinaryGameLayerManager
java_overload(AllBinaryGameLayerManager, 'getBackgroundBasicColor', 0, nil, '')
AllBinaryGameLayerManager.setBackgroundBasicColor = (backgroundBasicColor) =>
  self.backgroundBasicColor_pAllBinaryGameLayerManager = backgroundBasicColor
  do
    java_o = ItemColorFactory.getInstance()
    java_o.INVERT_PAINT = require('allbinary_java').number_value(self.backgroundBasicColor_pAllBinaryGameLayerManager, 'intValue')
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(AllBinaryGameLayerManager, 'setBackgroundBasicColor', 1, jm_fn_3, 'ClassOrInterfaceType:BasicColor')
AllBinaryGameLayerManager.getForegroundBasicColor = =>
  return self.foregroundBasicColor_pAllBinaryGameLayerManager
java_overload(AllBinaryGameLayerManager, 'getForegroundBasicColor', 0, nil, '')
AllBinaryGameLayerManager.setForegroundBasicColor = (foregroundBasicColor) =>
  self.foregroundBasicColor_pAllBinaryGameLayerManager = foregroundBasicColor
  do
    java_o = ItemColorFactory.getInstance()
    java_o.PAINT = require('allbinary_java').number_value(self.foregroundBasicColor_pAllBinaryGameLayerManager, 'intValue')
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicColor'))
  java_overload(AllBinaryGameLayerManager, 'setForegroundBasicColor', 1, jm_fn_4, 'ClassOrInterfaceType:BasicColor')
AllBinaryGameLayerManager.getGameInfo = =>
  return self.gameInfo_pAllBinaryGameLayerManager
java_overload(AllBinaryGameLayerManager, 'getGameInfo', 0, nil, '')
AllBinaryGameLayerManager.setGameInfo = (gameInfo) =>
  self.gameInfo_pAllBinaryGameLayerManager = gameInfo
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameInfo'))
  java_overload(AllBinaryGameLayerManager, 'setGameInfo', 1, jm_fn_5, 'ClassOrInterfaceType:GameInfo')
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
  java_overload(AllBinaryGameLayerManager, 'setLayerProcessorList', 1, jm_fn_6, 'ClassOrInterfaceType:BasicArrayList')
AllBinaryGameLayerManager.setPlayerGameInputCompositeInterface = (playerGameInputCompositeInterface) =>
  self.playerGameInputCompositeInterface_pAllBinaryGameLayerManager = playerGameInputCompositeInterface
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PlayerGameInputCompositeInterface'))
  java_overload(AllBinaryGameLayerManager, 'setPlayerGameInputCompositeInterface', 1, jm_fn_7, 'ClassOrInterfaceType:PlayerGameInputCompositeInterface')
AllBinaryGameLayerManager.getPlayerGameInputCompositeInterface = =>
  return self.playerGameInputCompositeInterface_pAllBinaryGameLayerManager
java_overload(AllBinaryGameLayerManager, 'getPlayerGameInputCompositeInterface', 0, nil, '')
AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER = NullUtil.getInstance().NULL_OBJECT
AllBinaryGameLayerManager.ID = SmallIntegerSingletonFactory.getInstance()\getAt(22)
return AllBinaryGameLayerManager

