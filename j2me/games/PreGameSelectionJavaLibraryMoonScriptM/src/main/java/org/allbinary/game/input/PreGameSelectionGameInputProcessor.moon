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
  if self.inputProcessor == nil
    self.inputProcessor = nil
  return
PreGameSelectionRunnable._jinit = (self, inputProcessor) ->
  java_super_init(ABRunnable, self)
  PreGameSelectionRunnable._init_fields(self)
  self.inputProcessor = inputProcessor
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
    self.inputProcessor.gameCanvas\setGameState(self.inputProcessor.nextGameState)
    GameKeyEventHandler.getInstance()\removeListener(self.inputProcessor\getPlayerGameInput())
    self\setRunning(false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self\setRunning(false)
    logUtil = LogUtil.getInstance()
    commonStrings = CommonStrings.getInstance()
    logUtil\put(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
  return
java_overload(PreGameSelectionRunnable, 'run', 0)
PreGameSelectionGameInputProcessor._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.gameCanvas == nil
    self.gameCanvas = nil
  if self.preGameSelectorPaintable == nil
    self.preGameSelectorPaintable = nil
  self.inputTimeHelper = TimeDelayHelper.new(650)
  if self.nextGameState == nil
    self.nextGameState = nil
  if self.playerGameInput == nil
    self.playerGameInput = nil
  if self.lockedIndex == nil
    self.lockedIndex = 0
  self.abRunnable = PreGameSelectionRunnable.newEnclosed(self, self)
  return
PreGameSelectionGameInputProcessor._jinit = (self, gameCanvas, preGameSelectorPaintable, nextGameState, lockedIndex) ->
  java_super_init(Processor, self)
  PreGameSelectionGameInputProcessor._init_fields(self)
  self.gameCanvas = gameCanvas
  self.preGameSelectorPaintable = preGameSelectorPaintable
  self.nextGameState = nextGameState
  self.playerGameInput = GameInputProcessorComposite.new('Pre Game Selection', self)
  self.lockedIndex = lockedIndex
  return self
PreGameSelectionGameInputProcessor.new = (...) ->
  self = setmetatable({}, PreGameSelectionGameInputProcessor)
  PreGameSelectionGameInputProcessor._jinit(self, ...)
  return self
PreGameSelectionGameInputProcessor.process = =>
  self\getPlayerGameInput()\update()
  return
java_overload(PreGameSelectionGameInputProcessor, 'process', 0)
PreGameSelectionGameInputProcessor.onInput = (list) =>
  size = list\size()
  for index = 0, size - 1
    anyType = list\get(index)
    key = GameKeyEventUtil.getKey(anyType)
    if rawequal(key, Canvas.LEFT) or rawequal(key, Canvas.RIGHT) or rawequal(key, Canvas.UP) or rawequal(key, Canvas.DOWN)
      if self.inputTimeHelper\isTimeTNT()
        SecondaryPlayerQueueFactory.getInstance()\add(SelectSound.getInstance())
        self\getPreGameSelectorPaintable()\getPreGameSelectionForm()\processInputKey(key)
        break
    elseif rawequal(key, Canvas.KEY_NUM0)
      selectedIndex = self.preGameSelectorPaintable\getPreGameSelectionForm()\getSelectedIndex()
      if selectedIndex < self.lockedIndex or (not (LockedUtil.getInstance()\isLocked()))
        if not (self.abRunnable\isRunning())
          self.abRunnable\setRunning(true)
          ThreadObjectUtil.getInstance()\processThread(self.abRunnable)
        break
      else
        LockedFeatureNotificationUtil.getInstance()\fire()
  list\clear()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(PreGameSelectionGameInputProcessor, 'onInput', 1, jm_fn_4)
PreGameSelectionGameInputProcessor.getPreGameSelectorPaintable = =>
  return self.preGameSelectorPaintable
java_overload(PreGameSelectionGameInputProcessor, 'getPreGameSelectorPaintable', 0)
PreGameSelectionGameInputProcessor.processInput = (layerManager) =>
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(PreGameSelectionGameInputProcessor, 'processInput', 1, jm_fn_5)
PreGameSelectionGameInputProcessor.initInputProcessors = =>
  return
java_overload(PreGameSelectionGameInputProcessor, 'initInputProcessors', 0)
PreGameSelectionGameInputProcessor.getName = =>
  return tostring(self)
java_overload(PreGameSelectionGameInputProcessor, 'getName', 0)
PreGameSelectionGameInputProcessor.getPlayerGameInput = =>
  return self.playerGameInput
java_overload(PreGameSelectionGameInputProcessor, 'getPlayerGameInput', 0)
return PreGameSelectionGameInputProcessor

