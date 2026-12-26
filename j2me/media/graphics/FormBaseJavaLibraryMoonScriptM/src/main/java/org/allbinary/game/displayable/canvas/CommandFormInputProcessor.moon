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
CommandFormInputProcessor = {}
package.loaded['org.allbinary.game.displayable.canvas.CommandFormInputProcessor'] = CommandFormInputProcessor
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
Command = java_lazy('javax.microedition.lcdui.Command')
GameCommandsFactory = java_lazy('org.allbinary.game.commands.GameCommandsFactory')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
InputFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.InputFeatureFactory')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
GameKeyEventFactory = java_lazy('org.allbinary.game.input.event.GameKeyEventFactory')
SWTUtil = java_lazy('org.allbinary.game.layer.SWTUtil')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
MyCanvas = java_lazy('org.allbinary.graphics.displayable.MyCanvas')
CommandCurrentSelectionForm = java_lazy('org.allbinary.graphics.form.CommandCurrentSelectionForm')
ScrollSelectionForm = java_lazy('org.allbinary.graphics.form.ScrollSelectionForm')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
MotionGestureInput = java_lazy('org.allbinary.input.motion.gesture.MotionGestureInput')
TouchMotionGestureFactory = java_lazy('org.allbinary.input.motion.gesture.TouchMotionGestureFactory')
MotionGestureEvent = java_lazy('org.allbinary.input.motion.gesture.observer.MotionGestureEvent')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
PrimaryPlayerQueueFactory = java_lazy('org.allbinary.media.audio.PrimaryPlayerQueueFactory')
SelectSound = java_lazy('org.allbinary.media.audio.SelectSound')
PrimaryThreadPool = java_lazy('org.allbinary.thread.PrimaryThreadPool')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicMenuInputProcessor = require('org.allbinary.game.displayable.canvas.BasicMenuInputProcessor')
CommandRunnable = java_lazy('org.allbinary.game.displayable.canvas.CommandRunnable')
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
CommandFormInputProcessor.__index = CommandFormInputProcessor
CommandFormInputProcessor.className = 'CommandFormInputProcessor'
CommandFormInputProcessor.javaClassName = 'org.allbinary.game.displayable.canvas.CommandFormInputProcessor'
setmetatable(CommandFormInputProcessor, {__index: BasicMenuInputProcessor})
CommandFormInputProcessor._init_fields = =>
  self.MOTION_GESTURE_SOURCE_ID_pCommandFormInputProcessor = GameKeyEventFactory.getInstance().MOTION_GESTURE_SOURCE_ID
  self.CLICK_DELAY_pCommandFormInputProcessor = 150
  self.clickTimeHelper_pCommandFormInputProcessor = TimeDelayHelper.new(self.CLICK_DELAY_pCommandFormInputProcessor)
  self.DOUBLE_CLICK_DELAY_pCommandFormInputProcessor = 1200
  self.doubleClickTimeHelper_pCommandFormInputProcessor = TimeDelayHelper.new(self.DOUBLE_CLICK_DELAY_pCommandFormInputProcessor)
  self.isSingleKeyProcessing = InputFeatureFactory.getInstance()\isSingleKeyProcessing()
  if self.form_pCommandFormInputProcessor == nil
    self.form_pCommandFormInputProcessor = nil
  self.hasPressed_pCommandFormInputProcessor = false
  self.PROCESS_COMMAND_pCommandFormInputProcessor = 'processCommand'
  self.NAME_LABEL_pCommandFormInputProcessor = ' ScrollSelectionForm: '
  return
CommandFormInputProcessor._jinit = (self, gameKeyEventList, playerInputId, gameCanvas, form) ->
  java_super_init(BasicMenuInputProcessor, self, gameKeyEventList, playerInputId, gameCanvas)
  CommandFormInputProcessor._init_fields(self)
  self.form_pCommandFormInputProcessor = form
  return self
CommandFormInputProcessor.new = (...) ->
  self = setmetatable({}, CommandFormInputProcessor)
  CommandFormInputProcessor._jinit(self, ...)
  return self
CommandFormInputProcessor.processInput = (key) =>
  if rawequal(key, Canvas.LEFT) or rawequal(key, Canvas.RIGHT) or rawequal(key, Canvas.UP) or rawequal(key, Canvas.DOWN)
    PrimaryPlayerQueueFactory.getInstance()\add(SelectSound.getInstance())
    self.form_pCommandFormInputProcessor\processInputKey(key)
    return 1
  elseif rawequal(key, Canvas.FIRE)
    PrimaryPlayerQueueFactory.getInstance()\add(SelectSound.getInstance())
    return self\processCommand()
  return 0
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CommandFormInputProcessor, 'processInput', 1, jm_fn_3, 'INT:')
CommandFormInputProcessor.processCommand = =>
  commandCurrentSelectionForm = self.form_pCommandFormInputProcessor
  command = commandCurrentSelectionForm\getSelectedCommand()
  self.logUtil\putF(require('allbinary_java').to_string(command), self, self.PROCESS_COMMAND_pCommandFormInputProcessor)
  features = Features.getInstance()
  openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
  if SWTUtil.isSWT and features\isFeature(openGLFeatureFactory.OPENGL) and (not rawequal(command, GameCommandsFactory.getInstance().EXIT_COMMAND))
    CommandRunnable.new(self, command)\run()
  else
    PrimaryThreadPool.getInstance()\runTask(CommandRunnable.new(self, command))
  if rawequal(command, GameCommandsFactory.getInstance().QUIT_COMMAND)
    return -(1)
  else
    return 1
  return
java_overload(CommandFormInputProcessor, 'processCommand', 0, nil, '')
CommandFormInputProcessor.processInputList = =>
  jm_fn_4 = ->
    motionInputsIndex = self\processMotionInputs()
    list = self\getGameKeyEventList()
    size = list\size()
    key = 0
    gameKeyEvent = nil
    for index = 0, size - 1
      gameKeyEvent = list.objectArray[index + 1]
      key = gameKeyEvent\getKey()
      if not rawequal(gameKeyEvent\getSourceId(), self.MOTION_GESTURE_SOURCE_ID_pCommandFormInputProcessor)
        if rawequal(self\processInput(key), 1)
          break
    self\clear()
    if size > 0 or motionInputsIndex >= 0
      do
        return '__jreturn', 1
    else
      do
        return '__jreturn', -(1)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.gameInputStrings.PROCESS_INPUT, e)
      return -(1)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(CommandFormInputProcessor, 'processInputList', 0, nil, '')
CommandFormInputProcessor.processMotionInputs = =>
  lastIndex = self.motionGestureEventList\size() - 1
  if lastIndex >= 0
    motionGestureEvent = self.motionGestureEventList.objectArray[lastIndex + 1]
    self\processMotionInput(motionGestureEvent)
  self.motionGestureEventList\clear()
  return lastIndex
java_overload(CommandFormInputProcessor, 'processMotionInputs', 0, nil, '')
CommandFormInputProcessor.processMotionInput = (motionGestureEvent) =>
  touchMotionGestureFactory = TouchMotionGestureFactory.getInstance()
  motionGestureInput = motionGestureEvent\getMotionGesture()
  if rawequal(motionGestureInput, touchMotionGestureFactory.RELEASED)
    point = motionGestureEvent\getCurrentPoint()
    if self.form_pCommandFormInputProcessor\isInForm(point)
      index = self.form_pCommandFormInputProcessor\getSelectedIndexForPoint(point)
      if not rawequal(index, -(1))
        PrimaryPlayerQueueFactory.getInstance()\add(SelectSound.getInstance())
        if rawequal(index, self.form_pCommandFormInputProcessor\getSelectedIndex())
          if self.clickTimeHelper_pCommandFormInputProcessor\isTimeTNT()
            self\processCommand()
        else
          self.form_pCommandFormInputProcessor\setSelectedIndex(index)
      else
        nil
    if self.hasPressed_pCommandFormInputProcessor
      if not (self.doubleClickTimeHelper_pCommandFormInputProcessor\isTimeTNT())
        self.logUtil\putF('Double Press', self, self.gameInputStrings.PROCESS_MOTION_INPUT)
        self\processCommand()
      self.doubleClickTimeHelper_pCommandFormInputProcessor.delay = self.DOUBLE_CLICK_DELAY_pCommandFormInputProcessor
      self.doubleClickTimeHelper_pCommandFormInputProcessor\setStartTimeTNT()
    self.hasPressed_pCommandFormInputProcessor = false
  elseif rawequal(motionGestureInput, touchMotionGestureFactory.PRESSED)
    self.doubleClickTimeHelper_pCommandFormInputProcessor.delay = 0
    self.hasPressed_pCommandFormInputProcessor = true
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MotionGestureEvent'))
  java_overload(CommandFormInputProcessor, 'processMotionInput', 1, jm_fn_5, 'ClassOrInterfaceType:MotionGestureEvent')
CommandFormInputProcessor.toString = =>
  return require('allbinary_java').to_string(StringMaker.new()\append(tostring(BasicMenuInputProcessor))\append(self.NAME_LABEL_pCommandFormInputProcessor)\append(require('allbinary_java').to_string(self.form_pCommandFormInputProcessor)))
java_overload(CommandFormInputProcessor, 'toString', 0, nil, '')
CommandFormInputProcessor.__tostring = (self) ->
  return self\toString()
return CommandFormInputProcessor

