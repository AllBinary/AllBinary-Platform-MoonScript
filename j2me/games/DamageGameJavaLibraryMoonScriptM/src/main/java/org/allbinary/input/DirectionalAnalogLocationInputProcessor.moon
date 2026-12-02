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
-- package org.allbinary.input
DirectionalAnalogLocationInputProcessor = {}
package.loaded['org.allbinary.input.DirectionalAnalogLocationInputProcessor'] = DirectionalAnalogLocationInputProcessor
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
AnalogLocationInputProcessor = require('org.allbinary.android.input.motion.AnalogLocationInputProcessor')
GameInputProcessor = java_lazy('org.allbinary.game.input.GameInputProcessor')
GameKeyEventSourceInterface = java_lazy('org.allbinary.game.input.GameKeyEventSourceInterface')
GameKeyFactory = java_lazy('org.allbinary.game.input.GameKeyFactory')
AnalogLocationInput = java_lazy('org.allbinary.game.input.analog.AnalogLocationInput')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
GameKeyEventFactory = java_lazy('org.allbinary.game.input.event.GameKeyEventFactory')
CustomGPoint = java_lazy('org.allbinary.graphics.CustomGPoint')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
DirectionalAnalogLocationInputProcessor.__index = DirectionalAnalogLocationInputProcessor
DirectionalAnalogLocationInputProcessor.className = 'DirectionalAnalogLocationInputProcessor'
DirectionalAnalogLocationInputProcessor.javaClassName = 'org.allbinary.input.DirectionalAnalogLocationInputProcessor'
setmetatable(DirectionalAnalogLocationInputProcessor, {__index: AnalogLocationInputProcessor})
DirectionalAnalogLocationInputProcessor.java_implements = ' GameKeyEventSourceInterface '
DirectionalAnalogLocationInputProcessor.java_interfaces = ->
  return {GameKeyEventSourceInterface}
DirectionalAnalogLocationInputProcessor._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.inputProcessorArray == nil
    self.inputProcessorArray = nil
  self.gameKeyFactory = GameKeyFactory.getInstance()
  self.leftGameKeyEvent = GameKeyEvent.NONE
  self.rightGameKeyEvent = GameKeyEvent.NONE
  self.upGameKeyEvent = GameKeyEvent.NONE
  self.downGameKeyEvent = GameKeyEvent.NONE
  self.leftTriggerGameKeyEvent = GameKeyEvent.NONE
  self.rightTriggerGameKeyEvent = GameKeyEvent.NONE
  return
DirectionalAnalogLocationInputProcessor._jinit = (self, inputProcessorArray) ->
  java_super_init(AnalogLocationInputProcessor, self)
  DirectionalAnalogLocationInputProcessor._init_fields(self)
  self.inputProcessorArray = inputProcessorArray
  jm_fn_3 = ->
    self.leftGameKeyEvent = GameKeyEventFactory.getInstance()\getInstanceForInput(self, self.gameKeyFactory.LEFT)
    self.rightGameKeyEvent = GameKeyEventFactory.getInstance()\getInstanceForInput(self, self.gameKeyFactory.RIGHT)
    self.upGameKeyEvent = GameKeyEventFactory.getInstance()\getInstanceForInput(self, self.gameKeyFactory.UP)
    self.downGameKeyEvent = GameKeyEventFactory.getInstance()\getInstanceForInput(self, self.gameKeyFactory.DOWN)
    self.leftTriggerGameKeyEvent = GameKeyEventFactory.getInstance()\getInstanceForInput(self, self.gameKeyFactory.KEY_NUM0)
    self.rightTriggerGameKeyEvent = GameKeyEventFactory.getInstance()\getInstanceForInput(self, self.gameKeyFactory.KEY_NUM5)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.CONSTRUCTOR, e)
  return self
DirectionalAnalogLocationInputProcessor.new = (...) ->
  self = setmetatable({}, DirectionalAnalogLocationInputProcessor)
  DirectionalAnalogLocationInputProcessor._jinit(self, ...)
  return self
DirectionalAnalogLocationInputProcessor.process = (allbinaryLayerManager, analogLocationInput) =>
  jm_fn_4 = ->
    customGPoint = nil
    customGPoint = analogLocationInput\getCustomGPoint()
    x = customGPoint\getX()
    y = customGPoint\getY()
    leftTrigger = analogLocationInput\getLeftTrigger()
    rightTrigger = analogLocationInput\getRightTrigger()
    if x < 0
      self.inputProcessorArray[self.leftGameKeyEvent\getKey() + 1]\processAnalog(allbinaryLayerManager, self.leftGameKeyEvent, x)
    elseif x > 0
      self.inputProcessorArray[self.rightGameKeyEvent\getKey() + 1]\processAnalog(allbinaryLayerManager, self.rightGameKeyEvent, x)
    if y < 0
      self.inputProcessorArray[self.downGameKeyEvent\getKey() + 1]\processAnalog(allbinaryLayerManager, self.downGameKeyEvent, y)
    elseif y > 0
      self.inputProcessorArray[self.upGameKeyEvent\getKey() + 1]\processAnalog(allbinaryLayerManager, self.upGameKeyEvent, y)
    if leftTrigger > 0
      self.inputProcessorArray[self.leftTriggerGameKeyEvent\getKey() + 1]\processAnalog(allbinaryLayerManager, self.leftTriggerGameKeyEvent, leftTrigger)
    if rightTrigger > 0
      self.inputProcessorArray[self.rightTriggerGameKeyEvent\getKey() + 1]\processAnalog(allbinaryLayerManager, self.rightTriggerGameKeyEvent, rightTrigger)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put('Unable to process analog input', self, commonStrings.PROCESS, e)
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'AnalogLocationInput'))
  java_overload(DirectionalAnalogLocationInputProcessor, 'process', 2, jm_fn_5)
DirectionalAnalogLocationInputProcessor.getSourceId = =>
  return 0
java_overload(DirectionalAnalogLocationInputProcessor, 'getSourceId', 0)
return DirectionalAnalogLocationInputProcessor

