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
-- package org.allbinary.game.ai
BasicAI = {}
package.loaded['org.allbinary.game.ai.BasicAI'] = BasicAI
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
ArtificialIntelligence = require('org.allbinary.ai.ArtificialIntelligence')
CanvasUtil = java_lazy('org.allbinary.game.displayable.canvas.CanvasUtil')
GameInput = java_lazy('org.allbinary.game.input.GameInput')
GameKeyEventSourceInterface = java_lazy('org.allbinary.game.input.GameKeyEventSourceInterface')
GameKeyEventFactory = java_lazy('org.allbinary.game.input.event.GameKeyEventFactory')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
BasicAI.__index = BasicAI
BasicAI.className = 'BasicAI'
BasicAI.javaClassName = 'org.allbinary.game.ai.BasicAI'
setmetatable(BasicAI, {__index: ArtificialIntelligence})
BasicAI.java_implements = ' GameKeyEventSourceInterface '
BasicAI.java_interfaces = ->
  return {GameKeyEventSourceInterface}
BasicAI._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.gameKeyEventFactory = GameKeyEventFactory.getInstance()
  if self.ownerLayerInterface == nil
    self.ownerLayerInterface = nil
  if self.gameInput == nil
    self.gameInput = nil
  self.lastKey = -1
  return
BasicAI._jinit = (self, ownerLayerInterface, gameInput) ->
  java_super_init(ArtificialIntelligence, self)
  BasicAI._init_fields(self)
  self.ownerLayerInterface = ownerLayerInterface
  self.gameInput = gameInput
  return self
BasicAI.new = (...) ->
  self = setmetatable({}, BasicAI)
  BasicAI._jinit(self, ...)
  return self
BasicAI.processAI = (allBinaryLayerManager) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(BasicAI, 'processAI', 1, jm_fn_4)
BasicAI.processKeyAI = (key) =>
  if not rawequal(key, -1)
    self.gameInput\add(self.gameKeyEventFactory\getInstanceForKey(self, key))
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(BasicAI, 'processKeyAI', 1, jm_fn_5)
BasicAI.setLastKey = (lastKey) =>
  self.lastKey = lastKey
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(BasicAI, 'setLastKey', 1, jm_fn_6)
BasicAI.getLastKey = =>
  return self.lastKey
java_overload(BasicAI, 'getLastKey', 0)
BasicAI.getOwnerLayerInterface = =>
  return self.ownerLayerInterface
java_overload(BasicAI, 'getOwnerLayerInterface', 0)
BasicAI.getGameInput = =>
  return self.gameInput
java_overload(BasicAI, 'getGameInput', 0)
BasicAI.getName = =>
  return (getmetatable(self).javaClassName or getmetatable(self).className)
java_overload(BasicAI, 'getName', 0)
BasicAI.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(CommonSeps.getInstance().NEW_LINE)
  stringBuffer\append(self\getName())
  stringBuffer\append(' LastKey: ')
  stringBuffer\append(CanvasUtil.getKeyName(self\getLastKey()))
  return tostring(stringBuffer)
java_overload(BasicAI, 'toString', 0)
BasicAI.__tostring = (self) ->
  return self\toString()
BasicAI.getSourceId = =>
  return 1
java_overload(BasicAI, 'getSourceId', 0)
BasicAI.AI_VISITOR = SmallIntegerSingletonFactory.getInstance()\getAt(2)
BasicAI.ID = SmallIntegerSingletonFactory.getInstance()\getAt(1)
return BasicAI

