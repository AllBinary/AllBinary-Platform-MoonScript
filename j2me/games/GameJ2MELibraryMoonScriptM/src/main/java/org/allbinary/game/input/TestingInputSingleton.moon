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
-- package org.allbinary.game.input
TestingInputSingleton = {}
package.loaded['org.allbinary.game.input.TestingInputSingleton'] = TestingInputSingleton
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
AllBinaryGameLayer = require('org.allbinary.game.layer.AllBinaryGameLayer')
RectangleFactory = java_lazy('org.allbinary.graphics.RectangleFactory')
NullPaintable = java_lazy('org.allbinary.graphics.paint.NullPaintable')
PaintableInterface = java_lazy('org.allbinary.graphics.paint.PaintableInterface')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
ViewPosition = java_lazy('org.allbinary.view.ViewPosition')
GameInputInterface = require('org.allbinary.game.input.GameInputInterface')
GameInputProcessor = java_lazy('org.allbinary.game.input.GameInputProcessor')
GameInputProcessorUtil = java_lazy('org.allbinary.game.input.GameInputProcessorUtil')
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
TestInputInterface = java_lazy('org.allbinary.game.input.TestInputInterface')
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
TestingInputSingleton.__index = TestingInputSingleton
TestingInputSingleton.className = 'TestingInputSingleton'
TestingInputSingleton.javaClassName = 'org.allbinary.game.input.TestingInputSingleton'
setmetatable(TestingInputSingleton, {__index: AllBinaryGameLayer})
TestingInputSingleton.java_implements = ' GameInputInterface '
TestingInputSingleton.java_interfaces = ->
  return {GameInputInterface}
TestingInputSingleton._init_fields = =>
  self.inputProcessorArray = java_new_array(nil, InputFactory.getInstance().MAX)
  self.testInputPaintable = NullPaintable.getInstance()
  return
TestingInputSingleton.getInstance = ->
  return TestingInputSingleton.instance_f
TestingInputSingleton._jinit = (self) ->
  java_super_init(AllBinaryGameLayer, self, StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPosition.getInstanceD())
  TestingInputSingleton._init_fields(self)
  GameInputProcessorUtil.init(self.inputProcessorArray)
  return self
TestingInputSingleton.new = (...) ->
  self = setmetatable({}, TestingInputSingleton)
  TestingInputSingleton._jinit(self, ...)
  return self
TestingInputSingleton.initInputProcessors = =>
  return
java_overload(TestingInputSingleton, 'initInputProcessors', 0)
TestingInputSingleton.initInputProcessorsForTestInput = (aTestInputInterface) =>
  testInputInterface = aTestInputInterface
  self.testInputPaintable = testInputInterface
  jm_fn_3 = ->
    o = GameInputProcessor.new and GameInputProcessor.new() or setmetatable({}, {__index: GameInputProcessor})
    o.processEvent = (allbinaryLayerManager, gameKeyEvent) =>
      testInputInterface\up()
      return
    jm_fn_4 = (java_a1, java_a2) ->
      return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
    java_overload(o, 'processEvent', 2, jm_fn_4)
    return o
  self.inputProcessorArray[Canvas.UP + 1] = (jm_fn_3)()
  jm_fn_5 = ->
    o = GameInputProcessor.new and GameInputProcessor.new() or setmetatable({}, {__index: GameInputProcessor})
    o.processEvent = (allbinaryLayerManager, gameKeyEvent) =>
      testInputInterface\down()
      return
    jm_fn_6 = (java_a1, java_a2) ->
      return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
    java_overload(o, 'processEvent', 2, jm_fn_6)
    return o
  self.inputProcessorArray[Canvas.DOWN + 1] = (jm_fn_5)()
  jm_fn_7 = ->
    o = GameInputProcessor.new and GameInputProcessor.new() or setmetatable({}, {__index: GameInputProcessor})
    o.processEvent = (allbinaryLayerManager, gameKeyEvent) =>
      testInputInterface\left()
      return
    jm_fn_8 = (java_a1, java_a2) ->
      return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
    java_overload(o, 'processEvent', 2, jm_fn_8)
    return o
  self.inputProcessorArray[Canvas.LEFT + 1] = (jm_fn_7)()
  jm_fn_9 = ->
    o = GameInputProcessor.new and GameInputProcessor.new() or setmetatable({}, {__index: GameInputProcessor})
    o.processEvent = (allbinaryLayerManager, gameKeyEvent) =>
      testInputInterface\right()
      return
    jm_fn_10 = (java_a1, java_a2) ->
      return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
    java_overload(o, 'processEvent', 2, jm_fn_10)
    return o
  self.inputProcessorArray[Canvas.RIGHT + 1] = (jm_fn_9)()
  jm_fn_11 = ->
    o = GameInputProcessor.new and GameInputProcessor.new() or setmetatable({}, {__index: GameInputProcessor})
    o.processEvent = (allbinaryLayerManager, gameKeyEvent) =>
      testInputInterface\strafeLeft()
      return
    jm_fn_12 = (java_a1, java_a2) ->
      return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
    java_overload(o, 'processEvent', 2, jm_fn_12)
    return o
  self.inputProcessorArray[Canvas.KEY_NUM7 + 1] = (jm_fn_11)()
  jm_fn_13 = ->
    o = GameInputProcessor.new and GameInputProcessor.new() or setmetatable({}, {__index: GameInputProcessor})
    o.processEvent = (allbinaryLayerManager, gameKeyEvent) =>
      testInputInterface\strafeRight()
      return
    jm_fn_14 = (java_a1, java_a2) ->
      return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
    java_overload(o, 'processEvent', 2, jm_fn_14)
    return o
  self.inputProcessorArray[Canvas.KEY_NUM9 + 1] = (jm_fn_13)()
  GameInputProcessorUtil.init(self.inputProcessorArray)
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TestInputInterface'))
  java_overload(TestingInputSingleton, 'initInputProcessorsForTestInput', 1, jm_fn_15)
TestingInputSingleton.processInputList = (allbinaryLayerManager, list) =>
  key = 0
  gameKeyEvent = nil
  size = list\size()
  for index = 0, size - 1
    gameKeyEvent = (list.objectArray[index + 1])
    key = gameKeyEvent\getKey()
    self.inputProcessorArray[key + 1]\processEvent(allbinaryLayerManager, GameKeyEvent.NONE)
  return
do
  jm_fn_16 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'BasicArrayList'))
  java_overload(TestingInputSingleton, 'processInputList', 2, jm_fn_16)
TestingInputSingleton.processInput = (allbinaryLayerManager) =>
  self\processInputList(allbinaryLayerManager, self\getGameKeyEventList())
  self\getGameKeyEventList()\clear()
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(TestingInputSingleton, 'processInput', 1, jm_fn_17)
TestingInputSingleton.paint = (graphics) =>
  self.testInputPaintable\paint(graphics)
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(TestingInputSingleton, 'paint', 1, jm_fn_18)
TestingInputSingleton.implmentsGameInputInterface = =>
  return true
java_overload(TestingInputSingleton, 'implmentsGameInputInterface', 0)
TestingInputSingleton.instance_f = TestingInputSingleton.new()
return TestingInputSingleton

