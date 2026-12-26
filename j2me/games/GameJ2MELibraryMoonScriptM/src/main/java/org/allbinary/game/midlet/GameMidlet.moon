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
-- package org.allbinary.game.midlet
GameMidlet = {}
package.loaded['org.allbinary.game.midlet.GameMidlet'] = GameMidlet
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
Enumeration = java_lazy('java.util.Enumeration')
Canvas = java_lazy('javax.microedition.lcdui.Canvas')
Command = java_lazy('javax.microedition.lcdui.Command')
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
Displayable = java_lazy('javax.microedition.lcdui.Displayable')
NullCanvas = java_lazy('javax.microedition.lcdui.NullCanvas')
MIDletStateChangeException = java_lazy('javax.microedition.midlet.MIDletStateChangeException')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
TsUtil = java_lazy('org.allbinary.TsUtil')
GameAdStateFactory = java_lazy('org.allbinary.business.advertisement.GameAdStateFactory')
FullScreenUtil = java_lazy('org.allbinary.canvas.FullScreenUtil')
GameStatisticsFactory = java_lazy('org.allbinary.canvas.GameStatisticsFactory')
DebugFactory = java_lazy('org.allbinary.debug.DebugFactory')
DebugInterface = java_lazy('org.allbinary.debug.DebugInterface')
GameAdState = java_lazy('org.allbinary.game.GameAdState')
GameInfo = java_lazy('org.allbinary.game.GameInfo')
GameMode = java_lazy('org.allbinary.game.GameMode')
GameStrings = java_lazy('org.allbinary.game.GameStrings')
GameTypeFactory = java_lazy('org.allbinary.game.GameTypeFactory')
PlayerTypesFactory = java_lazy('org.allbinary.game.PlayerTypesFactory')
GameCommandsFactory = java_lazy('org.allbinary.game.commands.GameCommandsFactory')
GameOptionsForm = java_lazy('org.allbinary.game.configuration.GameOptionsForm')
GameOptionsFormFactory = java_lazy('org.allbinary.game.configuration.GameOptionsFormFactory')
InGameFeatures = java_lazy('org.allbinary.game.configuration.InGameFeatures')
InGameOptionsForm = java_lazy('org.allbinary.game.configuration.InGameOptionsForm')
InGameOptionsFormFactory = java_lazy('org.allbinary.game.configuration.InGameOptionsFormFactory')
LoadGameForm = java_lazy('org.allbinary.game.configuration.LoadGameForm')
ChangedGameFeatureListener = java_lazy('org.allbinary.game.configuration.event.ChangedGameFeatureListener')
GameFeatureEventHandler = java_lazy('org.allbinary.game.configuration.event.GameFeatureEventHandler')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFormUtil = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFormUtil')
MainFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.MainFeatureFactory')
GamePersistanceSingleton = java_lazy('org.allbinary.game.configuration.persistance.GamePersistanceSingleton')
KeyValuePersistance = java_lazy('org.allbinary.game.configuration.persistance.KeyValuePersistance')
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
BasicPaintablesCanvas = java_lazy('org.allbinary.game.displayable.canvas.BasicPaintablesCanvas')
DemoCanvas = java_lazy('org.allbinary.game.displayable.canvas.DemoCanvas')
GameCanvasRunnableInterface = java_lazy('org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface')
GameEventHandlerUtil = java_lazy('org.allbinary.game.displayable.canvas.GameEventHandlerUtil')
GameInputMappingCanvas = java_lazy('org.allbinary.game.displayable.canvas.GameInputMappingCanvas')
GameInputMappingInstructionsCanvas = java_lazy('org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas')
MenuListener = java_lazy('org.allbinary.game.displayable.canvas.MenuListener')
NullGameCanvasRunnable = java_lazy('org.allbinary.game.displayable.canvas.NullGameCanvasRunnable')
TextNotificationUtil = java_lazy('org.allbinary.game.input.TextNotificationUtil')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
GameNotificationEventHandler = java_lazy('org.allbinary.game.layer.hud.event.GameNotificationEventHandler')
HelpPaintable = java_lazy('org.allbinary.game.paint.help.HelpPaintable')
HighScoreCommands = java_lazy('org.allbinary.game.score.HighScoreCommands')
HighScoreCommandsFactory = java_lazy('org.allbinary.game.score.HighScoreCommandsFactory')
HighScoreTextBox = java_lazy('org.allbinary.game.score.displayable.HighScoreTextBox')
HighScoreUtil = java_lazy('org.allbinary.game.score.displayable.HighScoreUtil')
HighScoresCanvas = java_lazy('org.allbinary.game.score.displayable.HighScoresCanvas')
GameStateFactory = java_lazy('org.allbinary.game.state.GameStateFactory')
ResizableListenerHandler = java_lazy('org.allbinary.graphics.ResizableListenerHandler')
ProgressCanvas = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
ColorChangeEventHandler = java_lazy('org.allbinary.graphics.color.ColorChangeEventHandler')
CanvasStrings = java_lazy('org.allbinary.graphics.displayable.CanvasStrings')
MyCanvas = java_lazy('org.allbinary.graphics.displayable.MyCanvas')
MyCommandsFactory = java_lazy('org.allbinary.graphics.displayable.command.MyCommandsFactory')
AboutCommandProcessor = java_lazy('org.allbinary.graphics.displayable.screen.AboutCommandProcessor')
AboutPaintableFactory = java_lazy('org.allbinary.graphics.displayable.screen.AboutPaintableFactory')
CommandForm = java_lazy('org.allbinary.graphics.displayable.screen.CommandForm')
WebCommandProcessor = java_lazy('org.allbinary.graphics.displayable.screen.WebCommandProcessor')
AllBinarySensorManager = java_lazy('org.allbinary.input.AllBinarySensorManager')
VirtualKeyboardEventHandler = java_lazy('org.allbinary.input.event.VirtualKeyboardEventHandler')
BasicMotionGesturesHandler = java_lazy('org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
ClientInformationFactory = java_lazy('org.allbinary.logic.system.security.licensing.ClientInformationFactory')
InApplicationPurchaseFactory = java_lazy('org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory')
LockableFeature = java_lazy('org.allbinary.logic.system.security.licensing.LockableFeature')
LockableFeatureFactory = java_lazy('org.allbinary.logic.system.security.licensing.LockableFeatureFactory')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
AllBinaryMediaManager = java_lazy('org.allbinary.media.audio.AllBinaryMediaManager')
MidletStrings = java_lazy('org.allbinary.midlet.MidletStrings')
ProgressMidlet = require('org.allbinary.midlet.ProgressMidlet')
NullThread = java_lazy('org.allbinary.thread.NullThread')
ThreadFactoryUtil = java_lazy('org.allbinary.thread.ThreadFactoryUtil')
ThreadUtil = java_lazy('org.allbinary.thread.ThreadUtil')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
EnumerationUtil = java_lazy('org.allbinary.util.EnumerationUtil')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
DemoGameMidletEvent = java_lazy('org.allbinary.game.midlet.DemoGameMidletEvent')
DemoGameMidletStateFactory = java_lazy('org.allbinary.game.midlet.DemoGameMidletStateFactory')
GameMidletEventHandler = java_lazy('org.allbinary.game.midlet.GameMidletEventHandler')
GameMidletStateFactory = java_lazy('org.allbinary.game.midlet.GameMidletStateFactory')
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
local java_instanceof_interface
java_instanceof_interface = (interface, wanted, depth) ->
  interface = java_real(interface)
  if interface == wanted
    return true
  if type(interface) != 'table' or depth > 32
    return false
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_instanceof_interface(each, wanted, depth + 1)
        return true
  return false
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    interfaces = rawget(metatable, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_instanceof_interface(each, class_jm, 0)
          return true
    parent = getmetatable(metatable)
    metatable = parent and java_real(parent.__index)
  return false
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
GameMidlet.__index = GameMidlet
GameMidlet.className = 'GameMidlet'
GameMidlet.javaClassName = 'org.allbinary.game.midlet.GameMidlet'
setmetatable(GameMidlet, {__index: ProgressMidlet})
GameMidlet.java_implements = ' CommandListener '
GameMidlet.java_interfaces = ->
  return {CommandListener}
GameMidlet._init_fields = =>
  self.enumerationUtil_pGameMidlet = EnumerationUtil.getInstance()
  self.basicColorFactory = BasicColorFactory.getInstance()
  self.features = Features.getInstance()
  self.midletStrings = MidletStrings.getInstance()
  self.myCommandsFactory = MyCommandsFactory.getInstance()
  self.gameStrings = GameStrings.getInstance()
  self.gameAdStateFactory = GameAdStateFactory.getInstance()
  self.gameStateFactory = GameStateFactory.getInstance()
  self.tsUtil = TsUtil.getInstance()
  self.DISPLAYABLE_pGameMidlet = ' Displayable: '
  self.COMMAND_NAME_pGameMidlet = 'command Name/Label: '
  self.NO_COMMAND_pGameMidlet = 'No Command'
  self.NO_DISPLAYABLE_pGameMidlet = 'No Displayable'
  self.COMMAND_ACTION_pGameMidlet = require('allbinary_java').to_string(StringMaker.new()\append('GameMidlet::')\append(self.midletStrings.COMMAND_ACTION))
  self.PAUSE_APP_BACKGROUND_pGameMidlet = 'pauseAppBackground'
  self.UN_PAUSE_APP_BACKGROUND_pGameMidlet = 'unPauseAppBackground'
  self.aboutCommandProcessor_pGameMidlet = AboutCommandProcessor.getInstance()
  self.webCommandProcessor_pGameMidlet = WebCommandProcessor.getInstance()
  self.gameMidletStateFactory_pGameMidlet = GameMidletStateFactory.getInstance()
  self.gameStartTimeHelper = TimeDelayHelper.new(240)
  self.fullScreenUtil_pGameMidlet = FullScreenUtil.getInstance()
  if self.debugInterface_pGameMidlet == nil
    self.debugInterface_pGameMidlet = nil
  self.allbinaryGameCanvasRunnableInterface_pGameMidlet = NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE
  self.thread_pGameMidlet = NullThread.NULL_THREAD
  if self.loadGameForm_pGameMidlet == nil
    self.loadGameForm_pGameMidlet = nil
  if self.isFullScreen_pGameMidlet == nil
    self.isFullScreen_pGameMidlet = false
  if self.resized_pGameMidlet == nil
    self.resized_pGameMidlet = false
  self.startedBefore_pGameMidlet = false
  return
GameMidlet._jinit = (self, clientInformationFactory) ->
  java_super_init(ProgressMidlet, self, clientInformationFactory)
  GameMidlet._init_fields(self)
  SmallIntegerSingletonFactory.getInstance()\initWithRange(0x291, 6)
  self.loadGameForm_pGameMidlet = CommandForm.getNullCommandForm()
  progressCanvas = ProgressCanvasFactory.getInstance()
  progressCanvas\init(self)
  GameFeatureEventHandler.getInstance()\addListenerInterface(ChangedGameFeatureListener.getInstance())
  GamePersistanceSingleton.getInstance()\clear()
  self.debugInterface_pGameMidlet = DebugFactory.getInstance()
  self\init()
  return self
GameMidlet.new = (...) ->
  self = setmetatable({}, GameMidlet)
  GameMidlet._jinit(self, ...)
  return self
GameMidlet.init = =>
  return
java_overload(GameMidlet, 'init', 0, nil, '')
GameMidlet.setDemo = =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
java_overload(GameMidlet, 'setDemo', 0, nil, '')
GameMidlet.createGame = =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
java_overload(GameMidlet, 'createGame', 0, nil, '')
GameMidlet.mediaShutdown = =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
java_overload(GameMidlet, 'mediaShutdown', 0, nil, '')
GameMidlet.stopAll = =>
  return
java_overload(GameMidlet, 'stopAll', 0, nil, '')
GameMidlet.pauseApp = =>
  self\pauseAppBackground(true)
  gameAdState = self.gameAdStateFactory\getCurrentInstance()
  gameAdState\getAdvertisements()\stopAll()
  return
java_overload(GameMidlet, 'pauseApp', 0, nil, '')
GameMidlet.pauseAppBackground = (background) =>
  self.logUtil\putF(self.commonStrings.START, self, self.PAUSE_APP_BACKGROUND_pGameMidlet)
  if not rawequal(self.allbinaryGameCanvasRunnableInterface_pGameMidlet, NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
    self.allbinaryGameCanvasRunnableInterface_pGameMidlet\pause()
  else
    self.logUtil\putF('<<<<<< Null', self, self.PAUSE_APP_BACKGROUND_pGameMidlet)
  AllBinarySensorManager.getInstance()\shutdown()
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(GameMidlet, 'pauseAppBackground', 1, jm_fn_4, 'BOOLEAN:')
GameMidlet.unPauseApp = =>
  self\unPauseAppBackground(true)
  gameAdState = self.gameAdStateFactory\getCurrentInstance()
  gameAdState\getAdvertisements()\startAll()
  return
java_overload(GameMidlet, 'unPauseApp', 0, nil, '')
GameMidlet.unPauseAppBackground = (background) =>
  self.logUtil\putF(self.commonStrings.START, self, self.UN_PAUSE_APP_BACKGROUND_pGameMidlet)
  AllBinarySensorManager.getInstance()\init()
  gameCanvasRunnableInterface = self.allbinaryGameCanvasRunnableInterface_pGameMidlet
  if not rawequal(gameCanvasRunnableInterface, NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
    gameCanvasRunnableInterface\unPause()
  else
    self.logUtil\putF('<<<<<< Null', self, self.UN_PAUSE_APP_BACKGROUND_pGameMidlet)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(GameMidlet, 'unPauseAppBackground', 1, jm_fn_5, 'BOOLEAN:')
GameMidlet.destroyAppInRunnable = (unconditional, isProgress) =>
  progressCanvas = ProgressCanvasFactory.getInstance()
  if isProgress
    progressCanvas\start()
    self\commandAction(self.myCommandsFactory.SET_DISPLAYABLE, progressCanvas)
  self\destroyApp(unconditional)
  if isProgress
    progressCanvas\end_()
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'boolean' and type(java_a2) == 'boolean'
  java_overload(GameMidlet, 'destroyAppInRunnable', 2, jm_fn_6, 'BOOLEAN:,BOOLEAN:')
GameMidlet.destroyApp = (unconditional) =>
  METHOD_NAME = 'GameMidlet::destroyApp'
  jm_fn_7 = ->
    PreLogUtil.put(require('allbinary_java').to_string(GameStatisticsFactory.getInstance()), self, METHOD_NAME)
    gameAdState = self.gameAdStateFactory\getCurrentInstance()
    gameAdState\getAdvertisements()\stopAll()
    if not (self\isDestroyed())
      self\stopGameCanvasRunnableInterface()
      self\setGameCanvasRunnableInterface(NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
      self\mediaShutdown()
    else
      self.logUtil\putF('Midlet Managment Error: Midlet Should Only Be Destroyed Once', self, METHOD_NAME)
    java_super(ProgressMidlet, 'destroyApp', 1)(self, true)
    PreLogUtil.put(self.commonStrings.END, self, METHOD_NAME)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, METHOD_NAME, e)
  if not try_ok
    error(try_error, 0)
  self.logUtil\putF(self.commonStrings.END, self, METHOD_NAME)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(GameMidlet, 'destroyApp', 1, jm_fn_8, 'BOOLEAN:')
GameMidlet.startApp = =>
  jm_fn_9 = ->
    gameAdState = self.gameAdStateFactory\getCurrentInstance()
    gameAdState\getAdvertisements()\startAll()
    START_APP = 'startApp'
    self.logUtil\putF(self.commonStrings.START, self, START_APP)
    gameCanvasRunnableInterface = self.allbinaryGameCanvasRunnableInterface_pGameMidlet
    if rawequal(gameCanvasRunnableInterface, NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
      self.gameMidletStateFactory_pGameMidlet\setCurrentGameState(self.gameStateFactory.NO_GAME_STATE)
      self\setDemo()
    else
      self.logUtil\putF('GameCanvasRunnableInterface is available', self, START_APP)
      if rawequal(gameCanvasRunnableInterface, self\getCurrentDisplayable())
        self\unPauseAppBackground(false)
      else
        self.logUtil\putF('GameCanvasRunnableInterface is not current displayable', self, START_APP)
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'startApp', e)
      self\destroyApp(false)
      self\notifyDestroyed()
  if not try_ok
    error(try_error, 0)
  return
java_overload(GameMidlet, 'startApp', 0, nil, '')
GameMidlet.commandAction = (command, displayable) =>
  jm_fn_10 = ->
    displayableAsString = self.NO_DISPLAYABLE_pGameMidlet
    if not rawequal(displayable, nil)
      displayableAsString = require('allbinary_java').to_string(displayable)
    label = self.NO_COMMAND_pGameMidlet
    if not rawequal(command, nil)
      label = command\getLabel()
    PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.COMMAND_NAME_pGameMidlet)\append(label)\append(self.DISPLAYABLE_pGameMidlet)\append(displayableAsString)), self, self.COMMAND_ACTION_pGameMidlet)
    gameCommandsFactory = GameCommandsFactory.getInstance()
    allbinaryGameCanvasRunnableInterface = self.allbinaryGameCanvasRunnableInterface_pGameMidlet
    gameCanvasRunnableInterface = allbinaryGameCanvasRunnableInterface
    if rawequal(command, gameCommandsFactory.SHOW_GAME_CANVAS)
      if (not rawequal(self\getDisplay()\getCurrent(), gameCanvasRunnableInterface)) and (not rawequal(allbinaryGameCanvasRunnableInterface\getType(), NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE\getType()))
        self\setDisplay(gameCanvasRunnableInterface)
      self\unPauseAppBackground(false)
    elseif rawequal(command, gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
      menuListener = displayable
      menuListener\close()
      self\setDisplay(gameCanvasRunnableInterface)
      self\unPauseAppBackground(false)
    elseif rawequal(command, gameCommandsFactory.EXIT_COMMAND)
      if rawequal(GameMidletEventHandler.getInstance()\getEventListenerInterfaceListP()\size(), 0)
        self\exitProgress(true)
      GameMidletEventHandler.getInstance()\fireEvent(DemoGameMidletEvent.new(self, DemoGameMidletStateFactory.getInstance().NONE))
    elseif rawequal(command, gameCommandsFactory.EXIT_WITHOUT_PROGRESS_COMMAND)
      self\exitProgress(false)
    elseif rawequal(command, gameCommandsFactory.START_COMMAND) or rawequal(command, gameCommandsFactory.RESTART_COMMAND) or rawequal(command, gameCommandsFactory.CONTINUE_COMMAND)
      if (not rawequal(self.gameMidletStateFactory_pGameMidlet\getCurrentGameState(), self.gameStateFactory.PLAYING_GAME_STATE)) or rawequal(command, gameCommandsFactory.RESTART_COMMAND)
        if self.gameStartTimeHelper\isTimeTNT()
          if rawequal(command, gameCommandsFactory.START_COMMAND) and self\isDemoLoading()
            self.logUtil\putF('Trying to Start Game Before Loading Complete', self, self.midletStrings.COMMAND_ACTION)
          else
            self.startedBefore_pGameMidlet = true
            self\createGame()
            self.gameMidletStateFactory_pGameMidlet\setCurrentGameState(self.gameStateFactory.PLAYING_GAME_STATE)
        else
          self.logUtil\putF('Starting Game Too Often', self, self.midletStrings.COMMAND_ACTION)
      else
        self.logUtil\putF('Already in playing state', self, self.COMMAND_ACTION_pGameMidlet)
    elseif rawequal(command, gameCommandsFactory.BUY_COMMAND)
      inApplicationPurchaseFactory = InApplicationPurchaseFactory.getInstance()
      list = LockableFeatureFactory.getInstance()\getList()
      lockableFeature = list\get(0)
      if list\size() > 0 and (not (inApplicationPurchaseFactory\isPurchased(lockableFeature)))
        inApplicationPurchaseFactory\purchase(lockableFeature)
      else
        TextNotificationUtil.getInstance()\fireSuccess('Already Purchased')
    elseif rawequal(command, gameCommandsFactory.QUIT_COMMAND)
      if self.gameStartTimeHelper\isTimeTNT()
        if java_instanceof(displayable, HighScoreTextBox)
          menuListener = displayable
          menuListener\close()
        self\stopGameCanvasRunnableInterface()
        self.gameMidletStateFactory_pGameMidlet\setCurrentGameState(self.gameStateFactory.NO_GAME_STATE)
        self\setDemo()
    elseif rawequal(command, self.myCommandsFactory.RESUME_COMMAND)
      self\unPauseAppBackground(false)
    elseif rawequal(command, self.myCommandsFactory.PAUSE_COMMAND)
      self\pauseAppBackground(false)
    elseif rawequal(command, self.myCommandsFactory.SET_DISPLAYABLE)
      self\pauseAppBackground(false)
      self\setDisplay(displayable)
    elseif rawequal(command, gameCommandsFactory.SET_MENU_DISPLAYABLE)
      self\pauseAppBackground(false)
      menuListener = displayable
      menuListener\open()
      self\setDisplay(displayable)
    elseif rawequal(command, gameCommandsFactory.START_TRACE)
      self.debugInterface_pGameMidlet\start()
      gameCanvas = allbinaryGameCanvasRunnableInterface
      gameCanvas\addCommand(gameCommandsFactory.STOP_TRACE)
      gameCanvas\removeCommand(gameCommandsFactory.START_TRACE)
    elseif rawequal(command, gameCommandsFactory.STOP_TRACE)
      self\pauseAppBackground(false)
      self.debugInterface_pGameMidlet\stop()
      self\unPauseAppBackground(false)
      gameCanvas = allbinaryGameCanvasRunnableInterface
      gameCanvas\addCommand(gameCommandsFactory.START_TRACE)
      gameCanvas\removeCommand(gameCommandsFactory.STOP_TRACE)
    elseif rawequal(command, gameCommandsFactory.DEFAULT_OPTIONS)
      tempDisplayable = displayable
      if java_instanceof(tempDisplayable, GameOptionsForm)
        GameFeatureFormUtil.getInstance()\setDefault(tempDisplayable)
    elseif rawequal(command, GameInputMappingInstructionsCanvas.DISPLAY)
      tempDisplayable = displayable
      if java_instanceof(tempDisplayable, GameInputMappingCanvas)
        gameInputMappingCanvas = tempDisplayable
        gameInputMappingCanvas\update()
      self\commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, self\getInputMappingInstructionsCanvas())
    elseif HighScoreCommandsFactory.getInstance()\isHighScoreCommand(command)
      tempDisplayable = displayable
      if java_instanceof(tempDisplayable, HighScoresCanvas)
        highScoresCanvas = tempDisplayable
        highScoresCanvas\updateCommand(command)
    elseif rawequal(command, HighScoreCommands.getInstance().DISPLAY)
      self\commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, self\createHighScoresCanvas())
    elseif rawequal(command, GameInputMappingInstructionsCanvas.CLOSE)
      menuListener = displayable
      menuListener\close()
      self\commandAction(GameInputMappingCanvas.DISPLAY, NullCanvas.NULL_CANVAS)
    elseif rawequal(command, GameInputMappingCanvas.DISPLAY)
      if J2MEUtil.isHTML()
        self\pauseAppBackground(false)
      self\commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, self\getInputMappingCanvas())
    elseif rawequal(command, GameInputMappingCanvas.DEFAULT)
      tempDisplayable = displayable
      if java_instanceof(tempDisplayable, GameInputMappingCanvas)
        gameInputMappingCanvas = tempDisplayable
        gameInputMappingCanvas\setDefault()
    elseif rawequal(command, InGameOptionsForm.DISPLAY)
      self\pauseAppBackground(false)
      progressCanvas = ProgressCanvasFactory.getInstance()
      progressCanvas\addNormalPortion(50, 'In Game Options')
      layerManager = self\createGameLayerManager()
      inGameOptionsFormFactory = InGameOptionsFormFactory.getInstance()
      inGameOptionsFormFactory\init(self, InGameFeatures.new(), 'Options In Game', layerManager\getBackgroundBasicColor(), layerManager\getForegroundBasicColor())
      inGameOptionsForm = inGameOptionsFormFactory\get()
      inGameOptionsForm\setItemStateListener(allbinaryGameCanvasRunnableInterface)
      self\commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, inGameOptionsForm)
    elseif rawequal(command, InGameOptionsForm.DEFAULT)
      inGameOptionsForm = InGameOptionsFormFactory.getInstance()\get()
      GameFeatureFormUtil.getInstance()\setDefault(inGameOptionsForm)
    elseif rawequal(command, gameCommandsFactory.DISPLAY_OPTIONS)
      AllBinaryMediaManager.setMuted(true)
      self\stopAll()
      mainFeatureFactory = MainFeatureFactory.getInstance()
      self.isFullScreen_pGameMidlet = self.features\isFeature(mainFeatureFactory.FULL_SCREEN)
      ResizableListenerHandler.getInstance()\fireEvent(true)
      self\setResized(false)
      self\commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, self\getGameOptionsForm())
    elseif rawequal(command, gameCommandsFactory.CLOSE_OPTIONS)
      ResizableListenerHandler.getInstance()\fireEvent(false)
      self\commandAction(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS, displayable)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Close isFullScreen/change: ')
      stringBuffer\appendboolean(self.isFullScreen_pGameMidlet)
      stringBuffer\appendboolean(self.fullScreenUtil_pGameMidlet\isScreenChange(self.isFullScreen_pGameMidlet))
      stringBuffer\append(' isResized: ')
      stringBuffer\appendboolean(self\isResized())
      PreLogUtil.put(require('allbinary_java').to_string(stringBuffer), self, self.COMMAND_ACTION_pGameMidlet)
      if self\isResized() or self.fullScreenUtil_pGameMidlet\isScreenChange(self.isFullScreen_pGameMidlet)
        self\updateFullScreen()
      AllBinaryMediaManager.setMuted(false)
    elseif rawequal(command, gameCommandsFactory.DISPLAY_LOAD_FORM)
      self\pauseAppBackground(false)
      keyValuePersistance = GamePersistanceSingleton.getInstance()
      keyValuePersistance\clear()
      keyValuePersistance\loadAll(self.abeClientInformation)
      if rawequal(self\getLoadGameForm(), CommandForm.getNullCommandForm())
        layerManager = self\createGameLayerManager()
        self\setLoadGameForm(LoadGameForm.new(self, 'Load Game', layerManager\getBackgroundBasicColor(), layerManager\getForegroundBasicColor()))
      else
        self\getLoadGameForm()\update()
      self\commandAction(gameCommandsFactory.SET_MENU_DISPLAYABLE, self\getLoadGameForm())
    elseif rawequal(command, gameCommandsFactory.LOAD_FILE)
      loadGameForm = self\getLoadGameForm()
      index = loadGameForm\getSelectedId()
      if not rawequal(index, -(1))
        keyValuePersistance = GamePersistanceSingleton.getInstance()
        self\setStartStateHashtable(keyValuePersistance\get(index))
        menuListener = self\getLoadGameForm()
        menuListener\close()
        PreLogUtil.put(require('allbinary_java').to_string(BasicMotionGesturesHandler.getInstance()), self, self.COMMAND_ACTION_pGameMidlet)
        self\commandAction(gameCommandsFactory.START_COMMAND, NullCanvas.NULL_CANVAS)
        PreLogUtil.put(require('allbinary_java').to_string(BasicMotionGesturesHandler.getInstance()), self, self.COMMAND_ACTION_pGameMidlet)
    elseif rawequal(command, gameCommandsFactory.DELETE_FILE)
      loadGameForm = self\getLoadGameForm()
      index = loadGameForm\getSelectedText()
      if not rawequal(index, -(1))
        keyValuePersistance = GamePersistanceSingleton.getInstance()
        keyValuePersistance\delete(self.abeClientInformation, index)
        keyValuePersistance\clear()
        keyValuePersistance\loadAllSize(self.abeClientInformation, 1)
        self\getLoadGameForm()\update()
    elseif rawequal(command, gameCommandsFactory.SAVE)
      keyValuePersistance = GamePersistanceSingleton.getInstance()
      self\pauseAppBackground(false)
      keyValuePersistance\save(self.abeClientInformation, self\getCurrentStateHashtable())
      self\unPauseAppBackground(false)
    elseif rawequal(command, HighScoreUtil.SUBMIT_TEXTBOX_COMMAND)
      self.logUtil\putF('Submitted Score', self, self.COMMAND_ACTION_pGameMidlet)
      if java_instanceof(displayable, HighScoreTextBox)
        highScoreTextBox = displayable
        highScoreTextBox.submitted = true
      allbinaryGameCanvasRunnableInterface\setHighScoreSubmitted(true)
      self\commandAction(gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS, displayable)
    elseif rawequal(command, gameCommandsFactory.DISPLAY_ABOUT)
      self.aboutCommandProcessor_pGameMidlet\process(self, gameCommandsFactory.SET_MENU_DISPLAYABLE, self\getAboutCanvas())
    elseif rawequal(command, gameCommandsFactory.OPEN_WEB_URL)
      self.webCommandProcessor_pGameMidlet\process(self, gameCommandsFactory.OPEN_WEB_URL, NullCanvas.NULL_CANVAS)
    elseif rawequal(command, gameCommandsFactory.TOGGLE_KEYBOARD)
      virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance()
      virtualKeyboardEventHandler\fireEvent(virtualKeyboardEventHandler.SHOW_EVENT)
    elseif rawequal(self.tsUtil\compareTo(command\getLabel(), gameCommandsFactory.TOGGLE_FULLSCREEN\getLabel()), 0)
      mainFeatureFactory = MainFeatureFactory.getInstance()
      isFullScreen = self.features\isFeature(mainFeatureFactory.FULL_SCREEN)
      if isFullScreen
        self.features\removeDefault(mainFeatureFactory.FULL_SCREEN)
      else
        self.features\addDefault(mainFeatureFactory.FULL_SCREEN)
      self\updateFullScreen()
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings.EXCEPTION_LABEL)\append(command\getLabel())), self, self.midletStrings.COMMAND_ACTION, e)
      if not rawequal(command, GameCommandsFactory.getInstance().EXIT_COMMAND)
        self\exitProgress(false)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_11 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Command')) and (java_a2 == nil or java_is(java_a2, 'Displayable'))
  java_overload(GameMidlet, 'commandAction', 2, jm_fn_11, 'ClassOrInterfaceType:Command,ClassOrInterfaceType:Displayable')
GameMidlet.updateFullScreen = =>
  mainFeatureFactory = MainFeatureFactory.getInstance()
  isFullScreen = self.features\isFeature(mainFeatureFactory.FULL_SCREEN)
  displayable = self\getDisplay()\getCurrent()
  if java_instanceof(displayable, Canvas)
    canvas = displayable
    canvas\setFullScreenMode(isFullScreen)
  return
java_overload(GameMidlet, 'updateFullScreen', 0, nil, '')
GameMidlet.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(GameMidlet, 'onEvent', 1, jm_fn_12, 'ClassOrInterfaceType:AllBinaryEventObject')
GameMidlet.getInputMappingInstructionsCanvas = =>
  return GameInputMappingInstructionsCanvas.new(self, self\createGameLayerManager())
java_overload(GameMidlet, 'getInputMappingInstructionsCanvas', 0, nil, '')
GameMidlet.getInputMappingCanvas = =>
  return GameInputMappingCanvas.new(self.abeClientInformation, self, self\createGameLayerManager(), self\getHelpPaintable())
java_overload(GameMidlet, 'getInputMappingCanvas', 0, nil, '')
GameMidlet.getAboutCanvas = =>
  return BasicPaintablesCanvas.new(self, CanvasStrings.getInstance().ABOUT, self\createGameLayerManager(), AboutPaintableFactory.getInstance().paintableArray)
java_overload(GameMidlet, 'getAboutCanvas', 0, nil, '')
GameMidlet.getHelpPaintable = =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
java_overload(GameMidlet, 'getHelpPaintable', 0, nil, '')
GameMidlet.createHighScoresCanvas = =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
java_overload(GameMidlet, 'createHighScoresCanvas', 0, nil, '')
GameMidlet.startGameCanvasRunnableInterface = =>
  threadFactoryUtil = ThreadFactoryUtil.getInstance()
  self.thread_pGameMidlet = threadFactoryUtil\getInstanceGameCanvasRunnable(self.allbinaryGameCanvasRunnableInterface_pGameMidlet)
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Thread Priority: ')\appendint(java_int(self.thread_pGameMidlet\getPriority()))), self, 'startGameCanvasRunnableInterface')
  self.allbinaryGameCanvasRunnableInterface_pGameMidlet\setThread(self.thread_pGameMidlet)
  threadFactoryUtil\start(self.thread_pGameMidlet)
  return
java_overload(GameMidlet, 'startGameCanvasRunnableInterface', 0, nil, '')
GameMidlet.stopGameCanvasRunnableInterface = =>
  self.logUtil\putF(self.commonStrings.START, self, self.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
  GameNotificationEventHandler.getInstance()\removeAllListeners()
  ColorChangeEventHandler.getInstance()\removeAllListeners()
  GameEventHandlerUtil.removeAllListeners()
  gameCanvasRunnableInterface = self.allbinaryGameCanvasRunnableInterface_pGameMidlet
  if not rawequal(gameCanvasRunnableInterface, NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Set Running False: ')\append(require('allbinary_java').to_string(gameCanvasRunnableInterface))), self, self.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
    gameCanvasRunnableInterface\setRunning(false)
  else
    self.logUtil\putF('StopGame - Could Not Stop', self, self.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
  ThreadUtil.getInstance()\join(self.thread_pGameMidlet)
  progressCanvas = ProgressCanvasFactory.getInstance()
  if self.features\isFeature(MainFeatureFactory.getInstance().LOAD_ALL)
    progressCanvas\addNormalPortion(50, 'Stopped Game Runnable')
  else
    progressCanvas\addNormalPortion(50, 'Stopped Main Runnable')
  self.logUtil\putF(self.commonStrings.END, self, self.gameStrings.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
  return
java_overload(GameMidlet, 'stopGameCanvasRunnableInterface', 0, nil, '')
GameMidlet.getGameCanvasRunnableInterface = =>
  return self.allbinaryGameCanvasRunnableInterface_pGameMidlet
java_overload(GameMidlet, 'getGameCanvasRunnableInterface', 0, nil, '')
GameMidlet.setGameCanvasRunnableInterface = (gameCanvasRunnableInterface) =>
  self.allbinaryGameCanvasRunnableInterface_pGameMidlet = gameCanvasRunnableInterface
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameCanvasRunnableInterface'))
  java_overload(GameMidlet, 'setGameCanvasRunnableInterface', 1, jm_fn_13, 'ClassOrInterfaceType:GameCanvasRunnableInterface')
GameMidlet.createGameLayerManager = =>
  gameInfo = GameInfo.new(GameTypeFactory.getInstance().SINGLE_PLAYER, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, 1, 1)
  return AllBinaryGameLayerManager.new(self.basicColorFactory.BLACK, self.basicColorFactory.WHITE, gameInfo)
java_overload(GameMidlet, 'createGameLayerManager', 0, nil, '')
GameMidlet.getGameOptionsForm = =>
  layerManager = self\createGameLayerManager()
  return GameOptionsFormFactory.getInstance()\init(self, 'Game Options', layerManager\getBackgroundBasicColor(), layerManager\getForegroundBasicColor())
java_overload(GameMidlet, 'getGameOptionsForm', 0, nil, '')
GameMidlet.save = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.SAVE)
  hashtable = self\getCurrentStateHashtable()
  GamePersistanceSingleton.getInstance()\save(self.abeClientInformation, hashtable)
  return
java_overload(GameMidlet, 'save', 0, nil, '')
GameMidlet.getCurrentStateHashtable = =>
  self.logUtil\putF(self.commonStrings.START, self, 'getCurrentStateHashtable')
  hashtable = StdUtil.getInstance()\createHashtable()
  if not rawequal(self.allbinaryGameCanvasRunnableInterface_pGameMidlet, NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE)
    currentHashtable = self.allbinaryGameCanvasRunnableInterface_pGameMidlet\getCurrentStateHashtable()
    enumeration = currentHashtable\keys()
    key = nil
    while self.enumerationUtil_pGameMidlet\hasMoreElements(enumeration)
      key = self.enumerationUtil_pGameMidlet\nextElement(enumeration)
      hashtable\put(key, currentHashtable\get(key))
  return hashtable
java_overload(GameMidlet, 'getCurrentStateHashtable', 0, nil, '')
GameMidlet.setLoadGameForm = (loadGameForm) =>
  self.loadGameForm_pGameMidlet = loadGameForm
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'LoadGameForm'))
  java_overload(GameMidlet, 'setLoadGameForm', 1, jm_fn_14, 'ClassOrInterfaceType:LoadGameForm')
GameMidlet.getLoadGameForm = =>
  return self.loadGameForm_pGameMidlet
java_overload(GameMidlet, 'getLoadGameForm', 0, nil, '')
GameMidlet.setResized = (resized) =>
  self.resized_pGameMidlet = resized
  return
do
  jm_fn_15 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(GameMidlet, 'setResized', 1, jm_fn_15, 'BOOLEAN:')
GameMidlet.isResized = =>
  return self.resized_pGameMidlet
java_overload(GameMidlet, 'isResized', 0, nil, '')
GameMidlet.isDemoLoading = =>
  if self.startedBefore_pGameMidlet
    return false
  displayable = self\getDisplay()\getCurrent()
  if java_instanceof(displayable, DemoCanvas)
    demoCanvas = displayable
    if demoCanvas\isDemoLoading()
      return true
  return false
java_overload(GameMidlet, 'isDemoLoading', 0, nil, '')
return GameMidlet

