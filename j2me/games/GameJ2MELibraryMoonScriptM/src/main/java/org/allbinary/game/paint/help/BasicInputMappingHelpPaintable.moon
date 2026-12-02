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
-- package org.allbinary.game.paint.help
BasicInputMappingHelpPaintable = {}
package.loaded['org.allbinary.game.paint.help.BasicInputMappingHelpPaintable'] = BasicInputMappingHelpPaintable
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
GameKey = java_lazy('org.allbinary.game.input.GameKey')
GameKeyFactory = java_lazy('org.allbinary.game.input.GameKeyFactory')
Input = java_lazy('org.allbinary.game.input.Input')
PlatformInputMappingFactory = java_lazy('org.allbinary.game.input.PlatformInputMappingFactory')
GameInputMapping = java_lazy('org.allbinary.game.input.mapping.GameInputMapping')
PersistentInputMapping = java_lazy('org.allbinary.game.input.mapping.PersistentInputMapping')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
HelpPaintable = require('org.allbinary.game.paint.help.HelpPaintable')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
BasicInputMappingHelpPaintable.__index = BasicInputMappingHelpPaintable
BasicInputMappingHelpPaintable.className = 'BasicInputMappingHelpPaintable'
BasicInputMappingHelpPaintable.javaClassName = 'org.allbinary.game.paint.help.BasicInputMappingHelpPaintable'
setmetatable(BasicInputMappingHelpPaintable, {__index: HelpPaintable})
BasicInputMappingHelpPaintable._init_fields = =>
  if self.gameInputMappingArray == nil
    self.gameInputMappingArray = nil
  self.NONE = GameKeyFactory.getInstance().NONE
  return
BasicInputMappingHelpPaintable._jinit = (self, gameInputMappingArray, basicColor) ->
  java_super_init(HelpPaintable, self, 'Help Screen', BasicColorFactory.getInstance().BLACK, basicColor)
  BasicInputMappingHelpPaintable._init_fields(self)
  self.gameInputMappingArray = gameInputMappingArray
  self\update(self.NONE, self.NONE)
  return self
BasicInputMappingHelpPaintable.new = (...) ->
  self = setmetatable({}, BasicInputMappingHelpPaintable)
  BasicInputMappingHelpPaintable._jinit(self, ...)
  return self
BasicInputMappingHelpPaintable.update = (selectedGameKey, selectedInput) =>
  gameKeyMapping = PlatformInputMappingFactory.getInstance()\getPersistentInputMappingInstance()
  EQUAL = ' = '
  stringMaker = StringMaker.new()
  size = (self.gameInputMappingArray.n or (#self.gameInputMappingArray))
  keyInfo = java_new_array(nil, size)
  gameInputMapping = nil
  gameKey = nil
  list = nil
  for index = 0, size - 1
    gameInputMapping = self.gameInputMappingArray[index + 1]
    gameKey = gameInputMapping\getGameKey()
    list = gameKeyMapping\getInputMapping()\getMappedInput(gameKey)
    stringMaker\delete(0, stringMaker\length())
    keyInfo[index + 1] = tostring(stringMaker\append(gameInputMapping\getName())\append(EQUAL)\append(self\get(list)))
  java_super(HelpPaintable, 'setInputInfoP', 1)(self, keyInfo)
  return
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameKey')) and (java_a2 == nil or java_is(java_a2, 'Input'))
  java_overload(BasicInputMappingHelpPaintable, 'update', 2, jm_fn_3)
BasicInputMappingHelpPaintable.get = (keyList) =>
  commonSeps = CommonSeps.getInstance()
  stringBuffer = StringMaker.new()
  AND = 'and '
  key = nil
  size = keyList\size()
  for index = 0, size - 1
    key = keyList.objectArray[index + 1]
    stringBuffer\append(key\getName())
    if index + 1 < keyList\size()
      if rawequal(keyList\size(), 2)
        stringBuffer\append(commonSeps.SPACE)\append(AND)
      else
        if rawequal(index + 2, keyList\size())
          stringBuffer\append(commonSeps.COMMA_SEP)
          stringBuffer\append(AND)
        else
          stringBuffer\append(commonSeps.COMMA_SEP)
  return tostring(stringBuffer)
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(BasicInputMappingHelpPaintable, 'get', 1, jm_fn_4)
return BasicInputMappingHelpPaintable

