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
-- package org.allbinary.game.input.mapping
InputToGameKeyMapping = {}
package.loaded['org.allbinary.game.input.mapping.InputToGameKeyMapping'] = InputToGameKeyMapping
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
GameKeyFactory = java_lazy('org.allbinary.game.input.GameKeyFactory')
Input = java_lazy('org.allbinary.game.input.Input')
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
InputMapping = require('org.allbinary.game.input.mapping.InputMapping')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
InputToGameKeyMapping.__index = InputToGameKeyMapping
InputToGameKeyMapping.className = 'InputToGameKeyMapping'
InputToGameKeyMapping.javaClassName = 'org.allbinary.game.input.mapping.InputToGameKeyMapping'
setmetatable(InputToGameKeyMapping, {__index: InputMapping})
InputToGameKeyMapping._init_fields = =>
  self.gameKeyFactory = GameKeyFactory.getInstance()
  self.mappedGameKeys = {self.gameKeyFactory.UP, self.gameKeyFactory.DOWN, self.gameKeyFactory.LEFT, self.gameKeyFactory.RIGHT}
  self.platformToGameKeyMapping = java_new_array(nil, InputFactory.getInstance().MAX)
  self.negativePlatformToGameKeyMapping = java_new_array(nil, 0)
  return
InputToGameKeyMapping.getNullInstance = ->
  if rawequal(InputToGameKeyMapping.instance_f, NullUtil.getInstance().NULL_OBJECT)
    InputToGameKeyMapping.instance_f = InputToGameKeyMapping.new()
  return InputToGameKeyMapping.instance_f
InputToGameKeyMapping._jinit = (self) ->
  java_super_init(InputMapping, self)
  InputToGameKeyMapping._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  self\clear()
  return self
InputToGameKeyMapping.new = (...) ->
  self = setmetatable({}, InputToGameKeyMapping)
  InputToGameKeyMapping._jinit(self, ...)
  return self
InputToGameKeyMapping.clear = =>
  for index = (self.platformToGameKeyMapping.n or (#self.platformToGameKeyMapping)) - 1, 0, -1
    self.platformToGameKeyMapping[index + 1] = self.gameKeyFactory.NONE
  return
java_overload(InputToGameKeyMapping, 'clear', 0)
InputToGameKeyMapping.removeAll = =>
  java_super(InputMapping, 'removeAll', 0)(self)
  self\clear()
  return
java_overload(InputToGameKeyMapping, 'removeAll', 0)
InputToGameKeyMapping.addMapping = (inputToGameKeyMapping) =>
  for index = inputToGameKeyMapping\getMaxMappable() - 1, 0, -1
    input = inputToGameKeyMapping\getInstance(index)
    if not rawequal(input, self.gameKeyFactory.NONE)
      self\addAll(input, inputToGameKeyMapping\getMappedInput(input))
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'InputToGameKeyMapping'))
  java_overload(InputToGameKeyMapping, 'addMapping', 1, jm_fn_4)
InputToGameKeyMapping.addAll = (input, list) =>
  for index = list\size() - 1, 0, -1
    mappedToInput = list.objectArray[index + 1]
    self\add(input, mappedToInput)
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Input')) and (java_a2 == nil or java_is(java_a2, 'BasicArrayList'))
  java_overload(InputToGameKeyMapping, 'addAll', 2, jm_fn_5)
InputToGameKeyMapping.add = (input, mappedToInput) =>
  java_super(InputMapping, 'add', 2)(self, input, mappedToInput)
  self\set(input, mappedToInput)
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Input')) and (java_a2 == nil or java_is(java_a2, 'Input'))
  java_overload(InputToGameKeyMapping, 'add', 2, jm_fn_6)
InputToGameKeyMapping.remove = (input, mappedToInput) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(CommonLabels.getInstance().START_LABEL)\append(StringUtil.getInstance()\toString(input))\append(' == ')\append(StringUtil.getInstance()\toString(mappedToInput))), self, 'InputToGameKeyMapping::remove')
  java_super(InputMapping, 'remove', 2)(self, input, mappedToInput)
  self\set(input, self.gameKeyFactory.NONE)
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Input')) and (java_a2 == nil or java_is(java_a2, 'Input'))
  java_overload(InputToGameKeyMapping, 'remove', 2, jm_fn_7)
InputToGameKeyMapping.set = (input, mappedToInput) =>
  id = mappedToInput\getId()
  if id >= 0 and id < (self.platformToGameKeyMapping.n or (#self.platformToGameKeyMapping))
    self.platformToGameKeyMapping[id + 1] = input
  return
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Input')) and (java_a2 == nil or java_is(java_a2, 'Input'))
  java_overload(InputToGameKeyMapping, 'set', 2, jm_fn_8)
InputToGameKeyMapping.getMaxMappable = =>
  return (self.platformToGameKeyMapping.n or (#self.platformToGameKeyMapping))
java_overload(InputToGameKeyMapping, 'getMaxMappable', 0)
InputToGameKeyMapping.getReverseInstance = (id) =>
  list = BasicArrayListD.new()
  inputFactory = InputFactory.getInstance()
  for index = 0, (self.platformToGameKeyMapping.n or (#self.platformToGameKeyMapping)) - 1
    if rawequal(self.platformToGameKeyMapping[index + 1]\getId(), id)
      input = inputFactory\getInstanceById(index)
      if not rawequal(input, nil)
        list\add(input)
  return list
do
  jm_fn_9 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(InputToGameKeyMapping, 'getReverseInstance', 1, jm_fn_9)
InputToGameKeyMapping.initGameKey = (canvas, gameKey) =>
  key = canvas\getKeyCode(gameKey\getId())
  if key < 0 and (-key) < (self.negativePlatformToGameKeyMapping.n or (#self.negativePlatformToGameKeyMapping))
    self.negativePlatformToGameKeyMapping[(-key) + 1] = gameKey
  elseif key > 0
    if rawequal(self.platformToGameKeyMapping[key + 1], self.gameKeyFactory.NONE)
      self.platformToGameKeyMapping[key + 1] = gameKey
  else
    PreLogUtil.putOE(tostring(StringMaker.new()\append(tostring(gameKey))\append(CommonSeps.getInstance().COLON_SEP)\appendint(key)), self, self.commonStrings.INIT, require('java.lang.Exception').new())
  return
do
  jm_fn_10 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Canvas')) and (java_a2 == nil or java_is(java_a2, 'GameKey'))
  java_overload(InputToGameKeyMapping, 'initGameKey', 2, jm_fn_10)
InputToGameKeyMapping.getSmallestCanvasGameKeyCode = (canvas) =>
  nextKey = 0
  smallestKey = 0
  do
    index = (self.mappedGameKeys.n or (#self.mappedGameKeys))
    jm_fn_11 = ->
      index = index - 1
      return index
    while (jm_fn_11)() >= 0
      nextKey = canvas\getKeyCode(self.mappedGameKeys[index + 1]\getId())
      if nextKey < smallestKey
        smallestKey = nextKey
  return smallestKey
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Canvas'))
  java_overload(InputToGameKeyMapping, 'getSmallestCanvasGameKeyCode', 1, jm_fn_12)
InputToGameKeyMapping.init = (canvas) =>
  jm_fn_13 = ->
    negativePlatformToGameKeyMapping = java_new_array(nil, 0)
    smallestKey = self\getSmallestCanvasGameKeyCode(canvas)
    if smallestKey < 0
      smallestKey = smallestKey - 1
      if smallestKey < (-256)
        smallestKey = -256
      negativePlatformToGameKeyMapping = java_new_array(nil, -smallestKey)
      do
        index = (negativePlatformToGameKeyMapping.n or (#negativePlatformToGameKeyMapping))
        jm_fn_14 = ->
          index = index - 1
          return index
        while (jm_fn_14)() >= 0
          negativePlatformToGameKeyMapping[index + 1] = self.gameKeyFactory.NONE
      self.negativePlatformToGameKeyMapping = negativePlatformToGameKeyMapping
    do
      index = (self.mappedGameKeys.n or (#self.mappedGameKeys))
      jm_fn_15 = ->
        index = index - 1
        return index
      while (jm_fn_15)() >= 0
        self\initGameKey(canvas, self.mappedGameKeys[index + 1])
    return
  try_ok, try_error, try_value = pcall(jm_fn_13)
  if not try_ok
    t = try_error
    if type(t) != 'table'
      t = require('java.lang.RuntimeException').new(tostring(t))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, t)
  return
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Canvas'))
  java_overload(InputToGameKeyMapping, 'init', 1, jm_fn_16)
InputToGameKeyMapping.getInstanceForCanvas = (canvas, id) =>
  if id >= 0 and id < (self.platformToGameKeyMapping.n or (#self.platformToGameKeyMapping))
    return self.platformToGameKeyMapping[id + 1]
  elseif id < 0 and (-id) < (self.negativePlatformToGameKeyMapping.n or (#self.negativePlatformToGameKeyMapping))
    return self.negativePlatformToGameKeyMapping[(-id) + 1]
  else
    return self.gameKeyFactory.NONE
  return
do
  jm_fn_17 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Canvas')) and type(java_a2) == 'number'
  java_overload(InputToGameKeyMapping, 'getInstanceForCanvas', 2, jm_fn_17)
InputToGameKeyMapping.getInstance = (id) =>
  if id >= 0 and id < (self.platformToGameKeyMapping.n or (#self.platformToGameKeyMapping))
    return self.platformToGameKeyMapping[id + 1]
  elseif id < 0 and (-id) < (self.negativePlatformToGameKeyMapping.n or (#self.negativePlatformToGameKeyMapping))
    return self.negativePlatformToGameKeyMapping[(-id) + 1]
  else
    return self.gameKeyFactory.NONE
  return
do
  jm_fn_18 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(InputToGameKeyMapping, 'getInstance', 1, jm_fn_18)
InputToGameKeyMapping.instance_f = NullUtil.getInstance().NULL_OBJECT
return InputToGameKeyMapping

