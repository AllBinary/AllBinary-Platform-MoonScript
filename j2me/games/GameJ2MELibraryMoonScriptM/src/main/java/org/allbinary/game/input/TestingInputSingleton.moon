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
TestingInputSingleton.__index = TestingInputSingleton
TestingInputSingleton.className = 'TestingInputSingleton'
TestingInputSingleton.javaClassName = 'org.allbinary.game.input.TestingInputSingleton'
setmetatable(TestingInputSingleton, {__index: AllBinaryGameLayer})
TestingInputSingleton.java_implements = ' GameInputInterface '
TestingInputSingleton.java_interfaces = ->
  return {GameInputInterface}
TestingInputSingleton._init_fields = =>
  self.inputProcessorArray = java_new_array(nil, InputFactory.getInstance().MAX)
  self.testInputPaintable_pTestingInputSingleton = NullPaintable.getInstance()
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
java_overload(TestingInputSingleton, 'initInputProcessors', 0, nil, '')
TestingInputSingleton.initInputProcessorsForTestInput = (aTestInputInterface) =>
  testInputInterface = aTestInputInterface
  self.testInputPaintable_pTestingInputSingleton = testInputInterface
  jm_fn_3 = ->
    o = GameInputProcessor.new and GameInputProcessor.new() or setmetatable({}, {__index: GameInputProcessor})
    o.processEvent = (allbinaryLayerManager, gameKeyEvent) =>
      testInputInterface\up()
      return
    jm_fn_4 = (java_a1, java_a2) ->
      return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
    java_overload(o, 'processEvent', 2, jm_fn_4, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent')
    return o
  self.inputProcessorArray[Canvas.UP + 1] = (jm_fn_3)()
  jm_fn_5 = ->
    o = GameInputProcessor.new and GameInputProcessor.new() or setmetatable({}, {__index: GameInputProcessor})
    o.processEvent = (allbinaryLayerManager, gameKeyEvent) =>
      testInputInterface\down()
      return
    jm_fn_6 = (java_a1, java_a2) ->
      return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
    java_overload(o, 'processEvent', 2, jm_fn_6, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent')
    return o
  self.inputProcessorArray[Canvas.DOWN + 1] = (jm_fn_5)()
  jm_fn_7 = ->
    o = GameInputProcessor.new and GameInputProcessor.new() or setmetatable({}, {__index: GameInputProcessor})
    o.processEvent = (allbinaryLayerManager, gameKeyEvent) =>
      testInputInterface\left()
      return
    jm_fn_8 = (java_a1, java_a2) ->
      return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
    java_overload(o, 'processEvent', 2, jm_fn_8, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent')
    return o
  self.inputProcessorArray[Canvas.LEFT + 1] = (jm_fn_7)()
  jm_fn_9 = ->
    o = GameInputProcessor.new and GameInputProcessor.new() or setmetatable({}, {__index: GameInputProcessor})
    o.processEvent = (allbinaryLayerManager, gameKeyEvent) =>
      testInputInterface\right()
      return
    jm_fn_10 = (java_a1, java_a2) ->
      return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
    java_overload(o, 'processEvent', 2, jm_fn_10, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent')
    return o
  self.inputProcessorArray[Canvas.RIGHT + 1] = (jm_fn_9)()
  jm_fn_11 = ->
    o = GameInputProcessor.new and GameInputProcessor.new() or setmetatable({}, {__index: GameInputProcessor})
    o.processEvent = (allbinaryLayerManager, gameKeyEvent) =>
      testInputInterface\strafeLeft()
      return
    jm_fn_12 = (java_a1, java_a2) ->
      return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
    java_overload(o, 'processEvent', 2, jm_fn_12, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent')
    return o
  self.inputProcessorArray[Canvas.KEY_NUM7 + 1] = (jm_fn_11)()
  jm_fn_13 = ->
    o = GameInputProcessor.new and GameInputProcessor.new() or setmetatable({}, {__index: GameInputProcessor})
    o.processEvent = (allbinaryLayerManager, gameKeyEvent) =>
      testInputInterface\strafeRight()
      return
    jm_fn_14 = (java_a1, java_a2) ->
      return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
    java_overload(o, 'processEvent', 2, jm_fn_14, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent')
    return o
  self.inputProcessorArray[Canvas.KEY_NUM9 + 1] = (jm_fn_13)()
  GameInputProcessorUtil.init(self.inputProcessorArray)
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TestInputInterface'))
  java_overload(TestingInputSingleton, 'initInputProcessorsForTestInput', 1, jm_fn_15, 'ClassOrInterfaceType:TestInputInterface')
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
  java_overload(TestingInputSingleton, 'processInputList', 2, jm_fn_16, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:BasicArrayList')
TestingInputSingleton.processInput = (allbinaryLayerManager) =>
  self\processInputList(allbinaryLayerManager, self\getGameKeyEventList())
  self\getGameKeyEventList()\clear()
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(TestingInputSingleton, 'processInput', 1, jm_fn_17, 'ClassOrInterfaceType:AllBinaryLayerManager')
TestingInputSingleton.paint = (graphics) =>
  self.testInputPaintable_pTestingInputSingleton\paint(graphics)
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(TestingInputSingleton, 'paint', 1, jm_fn_18, 'ClassOrInterfaceType:Graphics')
TestingInputSingleton.implmentsGameInputInterface = =>
  return true
java_overload(TestingInputSingleton, 'implmentsGameInputInterface', 0, nil, '')
TestingInputSingleton.instance_f = TestingInputSingleton.new()
return TestingInputSingleton

