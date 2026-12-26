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
PreGameSelectionGameInputProcessor = {}
package.loaded['org.allbinary.game.input.PreGameSelectionGameInputProcessor'] = PreGameSelectionGameInputProcessor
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
LockedFeatureNotificationUtil = java_lazy('org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil')
LockedUtil = java_lazy('org.allbinary.logic.system.security.licensing.LockedUtil')
Processor = require('org.allbinary.canvas.Processor')
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
PreGameSelectorPaintable = java_lazy('org.allbinary.game.displayable.canvas.PreGameSelectorPaintable')
GameKeyEventHandler = java_lazy('org.allbinary.game.input.event.GameKeyEventHandler')
GameKeyEventUtil = java_lazy('org.allbinary.game.input.event.GameKeyEventUtil')
GameState = java_lazy('org.allbinary.game.state.GameState')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
SecondaryPlayerQueueFactory = java_lazy('org.allbinary.media.audio.SecondaryPlayerQueueFactory')
SelectSound = java_lazy('org.allbinary.media.audio.SelectSound')
ABRunnable = require('org.allbinary.thread.ABRunnable')
ThreadObjectUtil = java_lazy('org.allbinary.thread.ThreadObjectUtil')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
GameInputProcessorInterface = require('org.allbinary.game.input.GameInputProcessorInterface')
PlayerGameInputCompositeInterface = require('org.allbinary.game.input.PlayerGameInputCompositeInterface')
GameInputProcessorComposite = java_lazy('org.allbinary.game.input.GameInputProcessorComposite')
PlayerGameInput = java_lazy('org.allbinary.game.input.PlayerGameInput')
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
PreGameSelectionGameInputProcessor.__index = PreGameSelectionGameInputProcessor
PreGameSelectionGameInputProcessor.className = 'PreGameSelectionGameInputProcessor'
PreGameSelectionGameInputProcessor.javaClassName = 'org.allbinary.game.input.PreGameSelectionGameInputProcessor'
setmetatable(PreGameSelectionGameInputProcessor, {__index: Processor})
PreGameSelectionGameInputProcessor.java_implements = ' GameInputProcessorInterface PlayerGameInputCompositeInterface '
PreGameSelectionGameInputProcessor.java_interfaces = ->
  return {GameInputProcessorInterface, PlayerGameInputCompositeInterface}
PreGameSelectionRunnable = {}
PreGameSelectionRunnable.__index = PreGameSelectionRunnable
PreGameSelectionRunnable.className = 'PreGameSelectionRunnable'
PreGameSelectionRunnable.javaClassName = 'org.allbinary.game.input.PreGameSelectionGameInputProcessor$PreGameSelectionRunnable'
setmetatable(PreGameSelectionRunnable, {__index: ABRunnable})
PreGameSelectionGameInputProcessor.PreGameSelectionRunnable = PreGameSelectionRunnable
PreGameSelectionRunnable._init_fields = =>
  if self.inputProcessor_pPreGameSelectionRunnable == nil
    self.inputProcessor_pPreGameSelectionRunnable = nil
  return
PreGameSelectionRunnable._jinit = (self, inputProcessor) ->
  java_super_init(ABRunnable, self)
  PreGameSelectionRunnable._init_fields(self)
  self.inputProcessor_pPreGameSelectionRunnable = inputProcessor
  return self
PreGameSelectionRunnable.new = (...) ->
  self = setmetatable({}, PreGameSelectionRunnable)
  PreGameSelectionRunnable._jinit(self, ...)
  return self
PreGameSelectionRunnable.newEnclosed = (outer, ...) ->
  self = setmetatable({__javaOuter: outer}, PreGameSelectionRunnable)
  PreGameSelectionRunnable._jinit(self, ...)
  return self
PreGameSelectionRunnable.run = =>
  jm_fn_3 = ->
    self\setRunning(true)
    SecondaryPlayerQueueFactory.getInstance()\add(SelectSound.getInstance())
    self.inputProcessor_pPreGameSelectionRunnable.gameCanvas_pPreGameSelectionGameInputProcessor\setGameState(self.inputProcessor_pPreGameSelectionRunnable.nextGameState_pPreGameSelectionGameInputProcessor)
    GameKeyEventHandler.getInstance()\removeListener(self.inputProcessor_pPreGameSelectionRunnable\getPlayerGameInput())
    self\setRunning(false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self\setRunning(false)
      logUtil = LogUtil.getInstance()
      commonStrings = CommonStrings.getInstance()
      logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(PreGameSelectionRunnable, 'run', 0, nil, '')
PreGameSelectionGameInputProcessor._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.gameCanvas_pPreGameSelectionGameInputProcessor == nil
    self.gameCanvas_pPreGameSelectionGameInputProcessor = nil
  if self.preGameSelectorPaintable_pPreGameSelectionGameInputProcessor == nil
    self.preGameSelectorPaintable_pPreGameSelectionGameInputProcessor = nil
  self.inputTimeHelper_pPreGameSelectionGameInputProcessor = TimeDelayHelper.new(650)
  if self.nextGameState_pPreGameSelectionGameInputProcessor == nil
    self.nextGameState_pPreGameSelectionGameInputProcessor = nil
  if self.playerGameInput_pPreGameSelectionGameInputProcessor == nil
    self.playerGameInput_pPreGameSelectionGameInputProcessor = nil
  if self.lockedIndex_pPreGameSelectionGameInputProcessor == nil
    self.lockedIndex_pPreGameSelectionGameInputProcessor = 0
  self.abRunnable_pPreGameSelectionGameInputProcessor = PreGameSelectionRunnable.newEnclosed(self, self)
  return
PreGameSelectionGameInputProcessor._jinit = (self, gameCanvas, preGameSelectorPaintable, nextGameState, lockedIndex) ->
  java_super_init(Processor, self)
  PreGameSelectionGameInputProcessor._init_fields(self)
  self.gameCanvas_pPreGameSelectionGameInputProcessor = gameCanvas
  self.preGameSelectorPaintable_pPreGameSelectionGameInputProcessor = preGameSelectorPaintable
  self.nextGameState_pPreGameSelectionGameInputProcessor = nextGameState
  self.playerGameInput_pPreGameSelectionGameInputProcessor = GameInputProcessorComposite.new('Pre Game Selection', self)
  self.lockedIndex_pPreGameSelectionGameInputProcessor = lockedIndex
  return self
PreGameSelectionGameInputProcessor.new = (...) ->
  self = setmetatable({}, PreGameSelectionGameInputProcessor)
  PreGameSelectionGameInputProcessor._jinit(self, ...)
  return self
PreGameSelectionGameInputProcessor.process = =>
  self\getPlayerGameInput()\update()
  return
java_overload(PreGameSelectionGameInputProcessor, 'process', 0, nil, '')
PreGameSelectionGameInputProcessor.onInput = (list) =>
  size = list\size()
  for index = 0, size - 1
    anyType = list\get(index)
    key = GameKeyEventUtil.getKey(anyType)
    if rawequal(key, Canvas.LEFT) or rawequal(key, Canvas.RIGHT) or rawequal(key, Canvas.UP) or rawequal(key, Canvas.DOWN)
      if self.inputTimeHelper_pPreGameSelectionGameInputProcessor\isTimeTNT()
        SecondaryPlayerQueueFactory.getInstance()\add(SelectSound.getInstance())
        self\getPreGameSelectorPaintable()\getPreGameSelectionForm()\processInputKey(key)
        break
    elseif rawequal(key, Canvas.KEY_NUM0)
      selectedIndex = self.preGameSelectorPaintable_pPreGameSelectionGameInputProcessor\getPreGameSelectionForm()\getSelectedIndex()
      if selectedIndex < self.lockedIndex_pPreGameSelectionGameInputProcessor or (not (LockedUtil.getInstance()\isLocked()))
        if not (self.abRunnable_pPreGameSelectionGameInputProcessor\isRunning())
          self.abRunnable_pPreGameSelectionGameInputProcessor\setRunning(true)
          ThreadObjectUtil.getInstance()\processThread(self.abRunnable_pPreGameSelectionGameInputProcessor)
        break
      else
        LockedFeatureNotificationUtil.getInstance()\fire()
  list\clear()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(PreGameSelectionGameInputProcessor, 'onInput', 1, jm_fn_4, 'ClassOrInterfaceType:BasicArrayList')
PreGameSelectionGameInputProcessor.getPreGameSelectorPaintable = =>
  return self.preGameSelectorPaintable_pPreGameSelectionGameInputProcessor
java_overload(PreGameSelectionGameInputProcessor, 'getPreGameSelectorPaintable', 0, nil, '')
PreGameSelectionGameInputProcessor.processInput = (layerManager) =>
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(PreGameSelectionGameInputProcessor, 'processInput', 1, jm_fn_5, 'ClassOrInterfaceType:AllBinaryLayerManager')
PreGameSelectionGameInputProcessor.initInputProcessors = =>
  return
java_overload(PreGameSelectionGameInputProcessor, 'initInputProcessors', 0, nil, '')
PreGameSelectionGameInputProcessor.getName = =>
  return require('allbinary_java').to_string(self)
java_overload(PreGameSelectionGameInputProcessor, 'getName', 0, nil, '')
PreGameSelectionGameInputProcessor.getPlayerGameInput = =>
  return self.playerGameInput_pPreGameSelectionGameInputProcessor
java_overload(PreGameSelectionGameInputProcessor, 'getPlayerGameInput', 0, nil, '')
return PreGameSelectionGameInputProcessor

