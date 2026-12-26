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
DemoCanvas = {}
package.loaded['org.allbinary.game.displayable.canvas.DemoCanvas'] = DemoCanvas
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
Command = java_lazy('javax.microedition.lcdui.Command')
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Item = java_lazy('javax.microedition.lcdui.Item')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
Animation = java_lazy('org.allbinary.animation.Animation')
IndexedAnimationBehavior = java_lazy('org.allbinary.animation.IndexedAnimationBehavior')
SpecialAnimation = java_lazy('org.allbinary.animation.special.SpecialAnimation')
GameAdStateFactory = java_lazy('org.allbinary.business.advertisement.GameAdStateFactory')
BaseGameStatistics = java_lazy('org.allbinary.canvas.BaseGameStatistics')
CustomGameMenuUtil = java_lazy('org.allbinary.canvas.CustomGameMenuUtil')
FullScreenUtil = java_lazy('org.allbinary.canvas.FullScreenUtil')
GameStatisticsFactory = java_lazy('org.allbinary.canvas.GameStatisticsFactory')
RunnableCanvas = require('org.allbinary.canvas.RunnableCanvas')
GameAdState = java_lazy('org.allbinary.game.GameAdState')
GameInfo = java_lazy('org.allbinary.game.GameInfo')
GameCommandsFactory = java_lazy('org.allbinary.game.commands.GameCommandsFactory')
ChangedGameFeatureListener = java_lazy('org.allbinary.game.configuration.event.ChangedGameFeatureListener')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
InputFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.InputFeatureFactory')
MainFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.MainFeatureFactory')
BasicBuildGameInitializerFactory = java_lazy('org.allbinary.game.init.BasicBuildGameInitializerFactory')
GameInitializationUtil = java_lazy('org.allbinary.game.init.GameInitializationUtil')
GameInputStrings = java_lazy('org.allbinary.game.input.GameInputStrings')
GameKey = java_lazy('org.allbinary.game.input.GameKey')
GameKeyFactory = java_lazy('org.allbinary.game.input.GameKeyFactory')
PlatformInputMappingFactory = java_lazy('org.allbinary.game.input.PlatformInputMappingFactory')
DownGameKeyEventHandler = java_lazy('org.allbinary.game.input.event.DownGameKeyEventHandler')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
GameKeyEventFactory = java_lazy('org.allbinary.game.input.event.GameKeyEventFactory')
GameKeyEventHandler = java_lazy('org.allbinary.game.input.event.GameKeyEventHandler')
UpGameKeyEventHandler = java_lazy('org.allbinary.game.input.event.UpGameKeyEventHandler')
InputToGameKeyMapping = java_lazy('org.allbinary.game.input.mapping.InputToGameKeyMapping')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
SWTUtil = java_lazy('org.allbinary.game.layer.SWTUtil')
DemoGameMidlet = java_lazy('org.allbinary.game.midlet.DemoGameMidlet')
HighScoreCommands = java_lazy('org.allbinary.game.score.HighScoreCommands')
HighScores = java_lazy('org.allbinary.game.score.HighScores')
HighScoresFactoryInterface = java_lazy('org.allbinary.game.score.HighScoresFactoryInterface')
HighScoresHelper = java_lazy('org.allbinary.game.score.HighScoresHelper')
HighScoresHelperBase = java_lazy('org.allbinary.game.score.HighScoresHelperBase')
HighScoresPaintable = java_lazy('org.allbinary.game.score.HighScoresPaintable')
NullHighScoresSingletonFactory = java_lazy('org.allbinary.game.score.NullHighScoresSingletonFactory')
GameState = java_lazy('org.allbinary.game.state.GameState')
GameStateFactory = java_lazy('org.allbinary.game.state.GameStateFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
ResizableListenerHandler = java_lazy('org.allbinary.graphics.ResizableListenerHandler')
ProgressCanvas = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
MyCommandsFactory = java_lazy('org.allbinary.graphics.displayable.command.MyCommandsFactory')
DisplayChangeEvent = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEvent')
DisplayChangeEventHandler = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEventHandler')
DisplayChangeEventListener = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEventListener')
FullScreenPaintableFactory = java_lazy('org.allbinary.graphics.displayable.screen.FullScreenPaintableFactory')
CommandCurrentSelectionFormFactory = java_lazy('org.allbinary.graphics.form.CommandCurrentSelectionFormFactory')
FormType = java_lazy('org.allbinary.graphics.form.FormType')
FormTypeFactory = java_lazy('org.allbinary.graphics.form.FormTypeFactory')
ScrollSelectionForm = java_lazy('org.allbinary.graphics.form.ScrollSelectionForm')
ScrollSelectionFormNoneFactory = java_lazy('org.allbinary.graphics.form.ScrollSelectionFormNoneFactory')
CommandTextItemArrayFactory = java_lazy('org.allbinary.graphics.form.item.CommandTextItemArrayFactory')
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
CurrentDisplayableFactory = java_lazy('org.allbinary.graphics.opengles.CurrentDisplayableFactory')
OpenGLFeatureFactory = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureFactory')
OpenGLFeatureUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureUtil')
OpenGLThreadUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLThreadUtil')
InitUpdatePaintable = java_lazy('org.allbinary.graphics.paint.InitUpdatePaintable')
NullPaintable = java_lazy('org.allbinary.graphics.paint.NullPaintable')
Paintable = java_lazy('org.allbinary.graphics.paint.Paintable')
PaintableInterface = java_lazy('org.allbinary.graphics.paint.PaintableInterface')
StatePaintable = java_lazy('org.allbinary.graphics.paint.StatePaintable')
StatePaintableFactory = java_lazy('org.allbinary.graphics.paint.StatePaintableFactory')
BasicMotionGesturesHandler = java_lazy('org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
OperatingSystemFactory = java_lazy('org.allbinary.logic.system.os.OperatingSystemFactory')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
InApplicationPurchaseFactory = java_lazy('org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory')
LockableFeature = java_lazy('org.allbinary.logic.system.security.licensing.LockableFeature')
LockableFeatureFactory = java_lazy('org.allbinary.logic.system.security.licensing.LockableFeatureFactory')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
AllBinaryMediaManager = java_lazy('org.allbinary.media.audio.AllBinaryMediaManager')
EarlySoundsFactory = java_lazy('org.allbinary.media.audio.EarlySoundsFactory')
PrimaryPlayerQueueFactory = java_lazy('org.allbinary.media.audio.PrimaryPlayerQueueFactory')
SecondaryPlayerQueueFactory = java_lazy('org.allbinary.media.audio.SecondaryPlayerQueueFactory')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
NullThread = java_lazy('org.allbinary.thread.NullThread')
ThreadFactoryUtil = java_lazy('org.allbinary.thread.ThreadFactoryUtil')
ThreadUtil = java_lazy('org.allbinary.thread.ThreadUtil')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
GameCanvasRunnableInterface = require('org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface')
MenuListener = require('org.allbinary.game.displayable.canvas.MenuListener')
DemoPaintableInterface = require('org.allbinary.game.displayable.canvas.DemoPaintableInterface')
AllBinaryGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.AllBinaryGameCanvas')
BasicMenuInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.BasicMenuInputProcessor')
CommandFormInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.CommandFormInputProcessor')
DemoCanvasProgressUtil = java_lazy('org.allbinary.game.displayable.canvas.DemoCanvasProgressUtil')
DemoGameRunnable = java_lazy('org.allbinary.game.displayable.canvas.DemoGameRunnable')
DemoGameStartupRunnable = java_lazy('org.allbinary.game.displayable.canvas.DemoGameStartupRunnable')
DemoLimitedCommandTextItemArrayFactory = java_lazy('org.allbinary.game.displayable.canvas.DemoLimitedCommandTextItemArrayFactory')
FormUtil = java_lazy('org.allbinary.game.displayable.canvas.FormUtil')
GameInputMappingCanvas = java_lazy('org.allbinary.game.displayable.canvas.GameInputMappingCanvas')
GameRunnable = java_lazy('org.allbinary.game.displayable.canvas.GameRunnable')
NoMenuInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.NoMenuInputProcessor')
NullGameCanvas = java_lazy('org.allbinary.game.displayable.canvas.NullGameCanvas')
NullWaitGameRunnable = java_lazy('org.allbinary.game.displayable.canvas.NullWaitGameRunnable')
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
DemoCanvas.__index = DemoCanvas
DemoCanvas.className = 'DemoCanvas'
DemoCanvas.javaClassName = 'org.allbinary.game.displayable.canvas.DemoCanvas'
setmetatable(DemoCanvas, {__index: RunnableCanvas})
DemoCanvas.java_implements = ' GameCanvasRunnableInterface MenuListener DisplayChangeEventListener DemoPaintableInterface '
DemoCanvas.java_interfaces = ->
  return {GameCanvasRunnableInterface, MenuListener, DisplayChangeEventListener, DemoPaintableInterface}
DemoCanvas._init_fields = =>
  self.basicColorFactory = BasicColorFactory.getInstance()
  self.myCommandsFactory = MyCommandsFactory.getInstance()
  self.gameAdStateFactory = GameAdStateFactory.getInstance()
  self.gameInputStrings = GameInputStrings.getInstance()
  self.gameStateFactory = GameStateFactory.getInstance()
  self.threadFactoryUtil_pDemoCanvas = ThreadFactoryUtil.getInstance()
  self.formUtil = FormUtil.getInstance()
  self.fullscreenPaintable = FullScreenPaintableFactory.getInstance().paintable
  self.basicGameDemoPaintable_pDemoCanvas = StatePaintableFactory.getInstance()
  self.specialAnimationInterface_pDemoCanvas = SpecialAnimation.getInstance()
  self.paintedSpecialAnimationInterface_pDemoCanvas = SpecialAnimation.getInstance()
  self.fullScreenUtil_pDemoCanvas = FullScreenUtil.getInstance()
  self.gameCanvas_pDemoCanvas = NullGameCanvas.getInstance()
  self.highScoresHelper_pDemoCanvas = HighScoresHelper.new()
  self.realHighScoresPaintable_pDemoCanvas = HighScoresPaintable.new()
  self.highScoresPaintable_pDemoCanvas = NullPaintable.getInstance()
  self.state_pDemoCanvas = 0
  self.canvasThread_pDemoCanvas = NullThread.NULL_THREAD
  self.timeDelayHelper_pDemoCanvas = TimeDelayHelper.new(6000)
  self.basicColor_pDemoCanvas = self.basicColorFactory.RED
  if self.abeClientInformation == nil
    self.abeClientInformation = nil
  if self.highScoresFactoryInterface_pDemoCanvas == nil
    self.highScoresFactoryInterface_pDemoCanvas = nil
  self.menuInputProcessor_pDemoCanvas = NoMenuInputProcessor.getInstance()
  self.menuForm_pDemoCanvas = ScrollSelectionForm.getNullScrollSelectionForm()
  if self.gameInitializationInterfaceFactoryInterface_pDemoCanvas == nil
    self.gameInitializationInterfaceFactoryInterface_pDemoCanvas = nil
  if self.initialized_pDemoCanvas == nil
    self.initialized_pDemoCanvas = false
  if self.demoGameRunnable_pDemoCanvas == nil
    self.demoGameRunnable_pDemoCanvas = nil
  self.defaultPaintableInterface_pDemoCanvas = NullPaintable.getInstance()
  self.paintableInterface_pDemoCanvas = NullPaintable.getInstance()
  if self.overlayPaintable_pDemoCanvas == nil
    self.overlayPaintable_pDemoCanvas = nil
  self.progressPaintable_pDemoCanvas = ProgressCanvasFactory.getLazyInstance()
  self.tempWait_pDemoCanvas = NullWaitGameRunnable.getInstance().WAIT
  self.inputToGameKeyMapping_pDemoCanvas = PlatformInputMappingFactory.getInstance()\getPersistentInputMappingInstance()\getInputMapping()
  self.gameRunnable = NullWaitGameRunnable.getInstance()
  self.isSingleKeyRepeatableProcessing_pDemoCanvas = Features.getInstance()\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS)
  self.NONE_pDemoCanvas = GameKeyFactory.getInstance().NONE
  self.gameKeyEventFactory_pDemoCanvas = GameKeyEventFactory.getInstance()
  self.lastKeyNotMapped_pDemoCanvas = -(1)
  self.SET_STATE_pDemoCanvas = 'setState'
  self.baseGameStatistics_pDemoCanvas = GameStatisticsFactory.getInstance()
  return
DemoCanvas._jinit = (self, abeClientInformation, commandListener, highScoresFactoryInterface, paintable, overlayPaintable, gameInitializationInterfaceFactoryInterface, isContinue) ->
  java_super_init(RunnableCanvas, self, commandListener, CurrentDisplayableFactory.getInstance().DEFAULT_CHILD_NAME_LIST, true)
  DemoCanvas._init_fields(self)
  self.abeClientInformation = abeClientInformation
  self\setWait(NullWaitGameRunnable.getInstance().WAIT)
  self.gameInitializationInterfaceFactoryInterface_pDemoCanvas = gameInitializationInterfaceFactoryInterface
  GameInitializationUtil.getInstance()\initDemo(abeClientInformation, self, gameInitializationInterfaceFactoryInterface)
  ResizableListenerHandler.getInstance()\fireEvent(false)
  self.overlayPaintable_pDemoCanvas = overlayPaintable
  self.highScoresFactoryInterface_pDemoCanvas = highScoresFactoryInterface
  self\setDefaultPaintableInterface(paintable)
  self\setPaintableInterface(self\getDefaultPaintableInterface())
  if isContinue
    self\addCommand(GameCommandsFactory.getInstance().CONTINUE_COMMAND)
  if ChangedGameFeatureListener.getInstance()\isChangedFeature(GameFeatureFactory.getInstance().SOUND)
    self\mediaInit()
  self.demoGameRunnable_pDemoCanvas = DemoGameStartupRunnable.new(self)
  DisplayChangeEventHandler.getInstance()\addListenerInterface(self)
  return self
DemoCanvas.new = (...) ->
  self = setmetatable({}, DemoCanvas)
  DemoCanvas._jinit(self, ...)
  return self
DemoCanvas.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(DemoCanvas, 'onEvent', 1, jm_fn_4, 'ClassOrInterfaceType:AllBinaryEventObject')
DemoCanvas.onDisplayChangeEvent = (displayChangeEvent) =>
  jm_fn_5 = ->
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.commonLabels.START_LABEL)\append(require('allbinary_java').to_string(self.displayInfo))), self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
    scrollSelectionForm = self\getMenuForm()
    if not rawequal(scrollSelectionForm, nil)
      formType = FormTypeFactory.getInstance()\getFormType()
      rectangle = self.formUtil\createFormRectangle()
      scrollSelectionForm\init(rectangle, formType)
    self.overlayPaintable_pDemoCanvas\init()
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DisplayChangeEvent'))
  java_overload(DemoCanvas, 'onDisplayChangeEvent', 1, jm_fn_6, 'ClassOrInterfaceType:DisplayChangeEvent')
DemoCanvas.getCustomCommands = =>
  gameCommandsFactory = GameCommandsFactory.getInstance()
  if J2MEUtil.isHTML()
    commandArray = {gameCommandsFactory.START_COMMAND, HighScoreCommands.getInstance().DISPLAY, GameInputMappingCanvas.DISPLAY, gameCommandsFactory.DISPLAY_ABOUT}
    return commandArray
  else
    commandList = BasicArrayListD.new()
    commandList\add(gameCommandsFactory.START_COMMAND)
    inApplicationPurchaseFactory = InApplicationPurchaseFactory.getInstance()
    if inApplicationPurchaseFactory\isEnabled()
      list = LockableFeatureFactory.getInstance()\getList()
      if list\size() > 0 and (not (inApplicationPurchaseFactory\isPurchased(list\get(0))))
        commandList\add(gameCommandsFactory.BUY_COMMAND)
    commandList\add(HighScoreCommands.getInstance().DISPLAY)
    jm_fn_7 = ->
      isOverScan = OperatingSystemFactory.getInstance()\getOperatingSystemInstance()\isOverScan()
      if SWTUtil.isSWT
        commandList\add(GameInputMappingCanvas.DISPLAY)
      elseif not (isOverScan)
        commandList\add(gameCommandsFactory.DISPLAY_OPTIONS)
        commandList\add(gameCommandsFactory.DISPLAY_LOAD_FORM)
        commandList\add(GameInputMappingCanvas.DISPLAY)
      return
    try_ok, try_error, try_value = pcall(jm_fn_7)
    if not try_ok
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
    if not try_ok
      error(try_error, 0)
    commandList\add(gameCommandsFactory.DISPLAY_ABOUT)
    commandArray = commandList\toArray()
    return commandArray
  return
java_overload(DemoCanvas, 'getCustomCommands', 0, nil, '')
DemoCanvas.initCommands = (cmdListener) =>
  self\removeAllCommands()
  commandArray = self\getCustomCommands()
  size = (commandArray.n or (#commandArray))
  for index = 0, size - 1
    self\addCommand(commandArray[index + 1])
  CustomGameMenuUtil.add(self)
  self\setCommandListener(cmdListener)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(DemoCanvas, 'initCommands', 1, jm_fn_8, 'ClassOrInterfaceType:CommandListener')
DemoCanvas.initPostPaint = =>
  return
java_overload(DemoCanvas, 'initPostPaint', 0, nil, '')
DemoCanvas.mediaInit = =>
  AllBinaryMediaManager.init(EarlySoundsFactory.getInstance())
  return
java_overload(DemoCanvas, 'mediaInit', 0, nil, '')
DemoCanvas.itemStateChanged = (item) =>
  ForcedLogUtil.log(self.commonStrings.NOT_IMPLEMENTED, self)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Item'))
  java_overload(DemoCanvas, 'itemStateChanged', 1, jm_fn_9, 'ClassOrInterfaceType:Item')
DemoCanvas.initMenu = =>
  self\close()
  commandTextItemArrayFactory = DemoLimitedCommandTextItemArrayFactory.getInstance()\getCommandTextItemArrayFactory()
  items = commandTextItemArrayFactory\getInstance(self\getCommandStack(), self.basicColorFactory.BLACK, self.basicColorFactory.WHITE)
  formType = FormTypeFactory.getInstance()\getFormType()
  rectangle = self.formUtil\createFormRectangle()
  PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.commonLabels.START_LABEL)\append(require('allbinary_java').to_string(self.displayInfo))), self, 'initMenu')
  scrollSelectionForm = CommandCurrentSelectionFormFactory.getInstance(StringUtil.getInstance().EMPTY_STRING, items, rectangle, formType, 15, true, self.basicColorFactory.BLACK, self.basicColorFactory.WHITE)
  self\setMenuForm(scrollSelectionForm)
  formType2 = FormTypeFactory.getInstance()\getFormType()
  rectangle2 = self.formUtil\createFormRectangle()
  scrollSelectionForm\init(rectangle2, formType2)
  if not rawequal(self\getMenuForm(), ScrollSelectionFormNoneFactory.getInstance())
    self\setMenuInputProcessor(CommandFormInputProcessor.new(BasicArrayListD.new(), -(1), self, self\getMenuForm()))
  self\open()
  return
java_overload(DemoCanvas, 'initMenu', 0, nil, '')
DemoCanvas.open = =>
  BasicMotionGesturesHandler.getInstance()\addListenerInterface(self\getMenuInputProcessor())
  GameKeyEventHandler.getInstance()\addListener(self\getMenuInputProcessor())
  return
java_overload(DemoCanvas, 'open', 0, nil, '')
DemoCanvas.close = =>
  BasicMotionGesturesHandler.getInstance()\removeListener(self\getMenuInputProcessor())
  GameKeyEventHandler.getInstance()\removeListener(self\getMenuInputProcessor())
  return
java_overload(DemoCanvas, 'close', 0, nil, '')
DemoCanvas.getSourceId = =>
  return DemoCanvas.id
java_overload(DemoCanvas, 'getSourceId', 0, nil, '')
DemoCanvas.keyPressed = (keyCode) =>
  self\keyPressedByDevice(keyCode, 0)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DemoCanvas, 'keyPressed', 1, jm_fn_10, 'INT:')
DemoCanvas.keyReleased = (keyCode) =>
  self\keyReleasedByDevice(keyCode, 0)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DemoCanvas, 'keyReleased', 1, jm_fn_11, 'INT:')
DemoCanvas.keyRepeated = (keyCode) =>
  self\keyRepeatedByDevice(keyCode, 0)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DemoCanvas, 'keyRepeated', 1, jm_fn_12, 'INT:')
DemoCanvas.keyPressedByDevice = (keyCode, deviceId) =>
  self\addGameKeyEvent(keyCode, false)
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(DemoCanvas, 'keyPressedByDevice', 2, jm_fn_13, 'INT:,INT:')
DemoCanvas.keyReleasedByDevice = (keyCode, deviceId) =>
  self\removeGameKeyEvent(keyCode, false)
  return
do
  jm_fn_14 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(DemoCanvas, 'keyReleasedByDevice', 2, jm_fn_14, 'INT:,INT:')
DemoCanvas.keyRepeatedByDevice = (keyCode, deviceId) =>
  if self.isSingleKeyRepeatableProcessing_pDemoCanvas
    self\addGameKeyEvent(keyCode, true)
  return
do
  jm_fn_15 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(DemoCanvas, 'keyRepeatedByDevice', 2, jm_fn_15, 'INT:,INT:')
DemoCanvas.addGameKeyEvent = (keyCode, repeated) =>
  jm_fn_16 = ->
    gameKey = self.inputToGameKeyMapping_pDemoCanvas\getInstanceForCanvas(self, keyCode)
    if not rawequal(gameKey, self.NONE_pDemoCanvas)
      gameKeyEvent = self.gameKeyEventFactory_pDemoCanvas\getInstanceForInput(self, gameKey)
      DownGameKeyEventHandler.getInstance()\fireEvent(gameKeyEvent)
    else
      if not rawequal(self.lastKeyNotMapped_pDemoCanvas, keyCode)
        self.lastKeyNotMapped_pDemoCanvas = keyCode
        self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.gameInputStrings.NO_KEY)\appendint(keyCode)), self, self.gameInputStrings.ADD_KEY_EVENT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_16)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('Key Event Error', self, self.gameInputStrings.ADD_KEY_EVENT, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_17 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'boolean'
  java_overload(DemoCanvas, 'addGameKeyEvent', 2, jm_fn_17, 'INT:,BOOLEAN:')
DemoCanvas.removeGameKeyEvent = (keyCode, repeated) =>
  jm_fn_18 = ->
    gameKey = self.inputToGameKeyMapping_pDemoCanvas\getInstanceForCanvas(self, keyCode)
    if not rawequal(gameKey, self.NONE_pDemoCanvas)
      gameKeyEvent = self.gameKeyEventFactory_pDemoCanvas\getInstanceForInput(self, gameKey)
      UpGameKeyEventHandler.getInstance()\fireEvent(gameKeyEvent)
    else
      self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.gameInputStrings.NO_KEY)\appendint(keyCode)), self, self.gameInputStrings.REMOVE_KEY_EVENT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_18)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('Key Event Error', self, self.gameInputStrings.REMOVE_KEY_EVENT, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_19 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'boolean'
  java_overload(DemoCanvas, 'removeGameKeyEvent', 2, jm_fn_19, 'INT:,BOOLEAN:')
DemoCanvas.pause = =>
  self\close()
  self\setPaused(true)
  self.gameRunnable = NullWaitGameRunnable.getInstance()
  self.gameCanvas_pDemoCanvas\pause()
  return
java_overload(DemoCanvas, 'pause', 0, nil, '')
DemoCanvas.unPause = =>
  self\open()
  self.gameCanvas_pDemoCanvas\unPause()
  self.gameRunnable = self.gameCanvas_pDemoCanvas.gameRunnable
  self\setPaused(false)
  return
java_overload(DemoCanvas, 'unPause', 0, nil, '')
DemoCanvas.isPausable = =>
  if rawequal(CurrentDisplayableFactory.getInstance()\getUsedRunnable(), NullWaitGameRunnable.getInstance())
    return true
  else
    return false
  return
java_overload(DemoCanvas, 'isPausable', 0, nil, '')
DemoCanvas.isGameOver = =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings.NOT_IMPLEMENTED)\append(' since not a game')), self, 'isGameOver')
  return false
java_overload(DemoCanvas, 'isGameOver', 0, nil, '')
DemoCanvas.setLoadStateHashtable = (hashtable) =>
  self.logUtil\putF('Trying to continue a demo lol - only continue a game canvas not the demo', self, 'setLoadStateHashtable')
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABHashtable'))
  java_overload(DemoCanvas, 'setLoadStateHashtable', 1, jm_fn_20, 'ClassOrInterfaceType:ABHashtable')
DemoCanvas.getLoadStateHashtable = =>
  self.logUtil\putF('Trying to continue a demo lol - only continue a game canvas not the demo', self, 'getLoadStateHashtable')
  return self.stdUtil.NULL_TABLE
java_overload(DemoCanvas, 'getLoadStateHashtable', 0, nil, '')
DemoCanvas.getCurrentStateHashtable = =>
  self.logUtil\putF('Trying to save the AI lol', self, 'getCurrentStateHashtable')
  return self.stdUtil.NULL_TABLE
java_overload(DemoCanvas, 'getCurrentStateHashtable', 0, nil, '')
DemoCanvas.setHighScoreSubmitted = (isNotUsed) =>
  return
do
  jm_fn_21 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(DemoCanvas, 'setHighScoreSubmitted', 1, jm_fn_21, 'BOOLEAN:')
DemoCanvas.paint = (graphics) =>
  self.paintableInterface_pDemoCanvas\paint(graphics)
  self.paintedSpecialAnimationInterface_pDemoCanvas\paintXY(graphics, 0, 0)
  self.highScoresPaintable_pDemoCanvas\paint(graphics)
  self\getBasicGameDemoPaintable()\paint(graphics)
  self.overlayPaintable_pDemoCanvas\paint(graphics)
  self.fullscreenPaintable\paint(graphics)
  self.progressPaintable_pDemoCanvas\paint(graphics)
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(DemoCanvas, 'paint', 1, jm_fn_22, 'ClassOrInterfaceType:Graphics')
DemoCanvas.paintThreed = (graphics) =>
  self.paintableInterface_pDemoCanvas\paintThreed(graphics)
  self.paintedSpecialAnimationInterface_pDemoCanvas\paintThreedXYZ(graphics, 0, 0, 0)
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(DemoCanvas, 'paintThreed', 1, jm_fn_23, 'ClassOrInterfaceType:Graphics')
DemoCanvas.processGameOver = =>
  self.logUtil\putF('Not Implemented since not a game', self, 'setGameOver')
  return
java_overload(DemoCanvas, 'processGameOver', 0, nil, '')
DemoCanvas.demoStateChange = =>
  newState = (((self.state_pDemoCanvas + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if newState > 2
    newState = 0
  elseif rawequal(newState, 2)
    if not (self.highScoresHelper_pDemoCanvas\isAnyHighScores())
      newState = 0
    else
      highScores = self.highScoresHelper_pDemoCanvas\getNextHighScores()
      if rawequal(highScores, NullHighScoresSingletonFactory.getInstance())
        newState = 0
      else
        self\getRealHighScoresPaintable()\setHighScores(highScores)
  self\setState(newState)
  self\updateDemoState()
  return
java_overload(DemoCanvas, 'demoStateChange', 0, nil, '')
DemoCanvas.updateDemoState = =>
  PreLogUtil.put(require('allbinary_java').to_string(SmallIntegerSingletonFactory.getInstance()\createInstance(self.state_pDemoCanvas)), self, self.SET_STATE_pDemoCanvas)
  self\getBasicGameDemoPaintable()\setState(self.state_pDemoCanvas)
  if rawequal(self.state_pDemoCanvas, 0)
    self.highScoresPaintable_pDemoCanvas = NullPaintable.getInstance()
    self.paintedSpecialAnimationInterface_pDemoCanvas = self\getSpecialAnimationInterface()
    if (not (self.demoGameRunnable_pDemoCanvas\isRunning())) and self.gameCanvas_pDemoCanvas\isInitialized()
      self\getSpecialAnimationInterface()\reset()
  elseif rawequal(self.state_pDemoCanvas, 1)
    self.paintedSpecialAnimationInterface_pDemoCanvas = SpecialAnimation.getInstance()
  elseif rawequal(self.state_pDemoCanvas, 2)
    self.highScoresPaintable_pDemoCanvas = self\getRealHighScoresPaintable()
  gameAdState = self.gameAdStateFactory\getCurrentInstance()
  gameAdState\processPageAdState()
  return
java_overload(DemoCanvas, 'updateDemoState', 0, nil, '')
DemoCanvas.getNextRandom = =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
java_overload(DemoCanvas, 'getNextRandom', 0, nil, '')
DemoCanvas.createGameLayerManager = (randomValue) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
do
  jm_fn_24 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DemoCanvas, 'createGameLayerManager', 1, jm_fn_24, 'INT:')
DemoCanvas.createRunnable = (randomLevel) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
do
  jm_fn_25 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DemoCanvas, 'createRunnable', 1, jm_fn_25, 'INT:')
DemoCanvas.create = =>
  PreLogUtil.put(self.commonStrings.START, self, 'create')
  self.highScoresPaintable_pDemoCanvas = NullPaintable.getInstance()
  randomLevel = self\getNextRandom()
  self.gameCanvas_pDemoCanvas = self\createRunnable(randomLevel)
  self.basicColor_pDemoCanvas = self.gameCanvas_pDemoCanvas\getLayerManager()\getForegroundBasicColor()
  self\getRealHighScoresPaintable()\setBasicColorP(self.basicColor_pDemoCanvas)
  self.gameCanvas_pDemoCanvas\setGameCanvasStartListener(self)
  gameInfo = self.gameCanvas_pDemoCanvas\getLayerManager()\getGameInfo()
  self\getHighScoresFactoryInterface()\fetchHighScores(gameInfo, self.highScoresHelper_pDemoCanvas)
  return
java_overload(DemoCanvas, 'create', 0, nil, '')
DemoCanvas.start = =>
  gameCanvas = self.gameCanvas_pDemoCanvas
  PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append('Game Thread in DemoCanvas: ')\append(self.stringUtil\toString(gameCanvas))), self, self.commonStrings.START)
  self.canvasThread_pDemoCanvas = self.threadFactoryUtil_pDemoCanvas\getInstanceGameCanvasRunnable(gameCanvas)
  self.gameCanvas_pDemoCanvas\setThread(self.canvasThread_pDemoCanvas)
  self.threadFactoryUtil_pDemoCanvas\start(self.canvasThread_pDemoCanvas)
  if rawequal(self\getWait(), NullWaitGameRunnable.getInstance().WAIT)
    self\setWait(self\getTempWait())
  return
java_overload(DemoCanvas, 'start', 0, nil, '')
DemoCanvas.preDemoProcess = =>
  if (not (self.gameCanvas_pDemoCanvas\isInitialized())) or rawequal(self.gameCanvas_pDemoCanvas\getTitle(), NullGameCanvas.NO_GAME)
    if AllBinaryMediaManager.update()
      if not (PrimaryPlayerQueueFactory.getInstance()\process())
        SecondaryPlayerQueueFactory.getInstance()\process()
  self.overlayPaintable_pDemoCanvas\update()
  return
java_overload(DemoCanvas, 'preDemoProcess', 0, nil, '')
DemoCanvas.process = =>
  java_super(RunnableCanvas, 'process', 0)(self)
  self\getMenuInputProcessor()\processInputList()
  self\preDemoProcess()
  if rawequal(self.state_pDemoCanvas, 0)
    indexedAnimationBehavior = (self\getSpecialAnimationInterface()\getAnimationBehavior())
    if indexedAnimationBehavior.loopIndex < 1
      self.timeDelayHelper_pDemoCanvas\setStartTimeTNT()
    demoGameMidlet = self\getCustomCommandListener()
    if (not rawequal(self.gameCanvas_pDemoCanvas, NullGameCanvas.getInstance())) and self.gameCanvas_pDemoCanvas\isGameOver()
      self\stopGameDemo()
      randomLevel = self\getNextRandom()
      gameInfo = self.gameCanvas_pDemoCanvas\getLayerManager()\getGameInfo()
      gameInfo\setCurrentLevel(randomLevel)
      self.gameCanvas_pDemoCanvas\setGameOver(false)
      self\start()
    elseif rawequal(self.gameCanvas_pDemoCanvas, NullGameCanvas.getInstance()) and demoGameMidlet\isReady()
      if not (self.demoGameRunnable_pDemoCanvas\isRunning())
        self\startDemoGame()
        self.demoGameRunnable_pDemoCanvas\setRunning(true)
        thread = self.threadFactoryUtil_pDemoCanvas\getInstanceForRunnable(self.demoGameRunnable_pDemoCanvas)
        self.demoGameRunnable_pDemoCanvas\setThread(thread)
        self.threadFactoryUtil_pDemoCanvas\start(thread)
  return
java_overload(DemoCanvas, 'process', 0, nil, '')
DemoCanvas.startDemoGame = =>
  DemoCanvasProgressUtil.showProgress(self)
  return
java_overload(DemoCanvas, 'startDemoGame', 0, nil, '')
DemoCanvas.stopGameDemo = =>
  if not rawequal(self.gameCanvas_pDemoCanvas, NullGameCanvas.getInstance())
    self.logUtil\putF('Set Running False', self, 'stopGameDemo')
    self.gameCanvas_pDemoCanvas\setRunning(false)
  ThreadUtil.getInstance()\join(self.canvasThread_pDemoCanvas)
  return
java_overload(DemoCanvas, 'stopGameDemo', 0, nil, '')
DemoCanvas.showGamePaintable = =>
  METHOD_NAME = 'showGamePaintable'
  PreLogUtil.put(self.commonStrings.START, self, METHOD_NAME)
  isDefault = J2MEUtil.isHTML()
  if (not rawequal(self.gameCanvas_pDemoCanvas, NullGameCanvas.getInstance())) and (self.gameCanvas_pDemoCanvas\isRunning() or isDefault or SWTUtil.isSWT) and (not (rawequal(self.gameCanvas_pDemoCanvas\getType(), NullGameCanvas.TYPE)))
    self.gameRunnable = self.gameCanvas_pDemoCanvas.gameRunnable
    PreLogUtil.put('Showing Game', self, METHOD_NAME)
    self\setPaintableInterface(self.gameCanvas_pDemoCanvas)
  else
    self.gameRunnable = NullWaitGameRunnable.getInstance()
    PreLogUtil.put('Not Showing Game', self, METHOD_NAME)
    self\setPaintableInterface(self\getDefaultPaintableInterface())
  return
java_overload(DemoCanvas, 'showGamePaintable', 0, nil, '')
DemoCanvas.isReadyForStateChange = =>
  return (not (self.demoGameRunnable_pDemoCanvas\isRunning())) and self.gameCanvas_pDemoCanvas\isInitialized()
java_overload(DemoCanvas, 'isReadyForStateChange', 0, nil, '')
DemoCanvas.processGame = =>
  self.gameRunnable\run()
  if (not (self.specialAnimationInterface_pDemoCanvas\isComplete())) and self\isReadyForStateChange()
    self.specialAnimationInterface_pDemoCanvas\nextFrame()
  if self.timeDelayHelper_pDemoCanvas\isTimeTNT() and self\isReadyForStateChange()
    self\demoStateChange()
  else
    self\process()
  return
java_overload(DemoCanvas, 'processGame', 0, nil, '')
DemoCanvas.run = =>
  self.logUtil\putF(self.commonStrings.START_RUNNABLE, self, self.commonStrings.RUN)
  jm_fn_26 = ->
    progressCanvas = ProgressCanvasFactory.getInstance()
    features = Features.getInstance()
    openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
    progressCanvas\addNormalPortion(50, 'Demo Thread')
    self\setCurrentThread()
    self\setRunning(true)
    if features\isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND)
      progressCanvas\end_()
    else
      progressCanvas\addNormalPortion(50, 'Demo Thread Running')
    self.fullScreenUtil_pDemoCanvas\initOnRun(self, self\getCustomCommandListener())
    self\initMenu()
    self\initPostPaint()
    self\updateDemoState()
    if features\isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
      while rawequal(self.gameCanvas_pDemoCanvas, NullGameCanvas.getInstance()) or (not (self.gameCanvas_pDemoCanvas\isInitialized()))
        self.loopTimeHelper\setStartTimeTNT()
        self\processGame()
        self\processLoopSleep()
      demoGameRunnable = DemoGameRunnable.new(self)
      currentDisplayableFactory = CurrentDisplayableFactory.getInstance()
      currentDisplayableFactory\setRunnable(demoGameRunnable)
      currentDisplayableFactory\setMyCanvas(self)
      OpenGLThreadUtil.getInstance()\onResume()
    if features\isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD) or J2MEUtil.isHTML()
      demoGameRunnable = DemoGameRunnable.new(self)
      currentDisplayableFactory = CurrentDisplayableFactory.getInstance()
      currentDisplayableFactory\setRunnable(demoGameRunnable)
      currentDisplayableFactory\setMyCanvas(self)
    else
      self\runCanvasLoop()
    return
  try_ok, try_error, try_value = pcall(jm_fn_26)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  if not try_ok
    error(try_error, 0)
  self.logUtil\putF(self.commonStrings.END_RUNNABLE, self, self.commonStrings.RUN)
  return
java_overload(DemoCanvas, 'run', 0, nil, '')
DemoCanvas.runCanvasLoop = =>
  while self\isRunning()
    self\run3()
  self\end_()
  return
java_overload(DemoCanvas, 'runCanvasLoop', 0, nil, '')
DemoCanvas.run3 = =>
  self.loopTimeHelper\setStartTimeTNT()
  self\processGame()
  self\processLoopSleep()
  return
java_overload(DemoCanvas, 'run3', 0, nil, '')
DemoCanvas.setRunning = (running) =>
  java_super(RunnableCanvas, 'setRunning', 1)(self, running)
  jm_fn_27 = ->
    features = Features.getInstance()
    openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
    if running
      nil
    else
      if (features\isDefault(openGLFeatureFactory.OPENGL) or J2MEUtil.isHTML()) or SWTUtil.isSWT
        currentDisplayableFactory = CurrentDisplayableFactory.getInstance()
        currentDisplayableFactory\clearRunnable()
        self\end_()
    return
  try_ok, try_error, try_value = pcall(jm_fn_27)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.SET_RUNNING, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_28 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(DemoCanvas, 'setRunning', 1, jm_fn_28, 'BOOLEAN:')
DemoCanvas.end_ = =>
  progressCanvas = ProgressCanvasFactory.getInstance()
  features = Features.getInstance()
  self.baseGameStatistics_pDemoCanvas\add(require('allbinary_java').to_string(StringMaker.new()\append(DemoCanvas.BOT_GAME_STATS)\append(require('allbinary_java').to_string(self.baseGameStatistics_pDemoCanvas))\append(CommonSeps.getInstance().NEW_LINE)))
  self.baseGameStatistics_pDemoCanvas\init()
  if features\isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND)
    progressCanvas\start()
  self.logUtil\putF('Demo End', self, self.commonStrings.RUN)
  self\close()
  DisplayChangeEventHandler.getInstance()\removeListener(self)
  self\stopGameDemo()
  return
java_overload(DemoCanvas, 'end_', 0, nil, '')
DemoCanvas.setGameState = (gameState) =>
  return
do
  jm_fn_29 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameState'))
  java_overload(DemoCanvas, 'setGameState', 1, jm_fn_29, 'ClassOrInterfaceType:GameState')
DemoCanvas.getGameState = =>
  return self.gameStateFactory.PLAYING_GAME_STATE
java_overload(DemoCanvas, 'getGameState', 0, nil, '')
DemoCanvas.getGameCanvasRunnableInterface = =>
  return self.gameCanvas_pDemoCanvas
java_overload(DemoCanvas, 'getGameCanvasRunnableInterface', 0, nil, '')
DemoCanvas.isDemoLoading = =>
  gameCanvas = self.gameCanvas_pDemoCanvas
  if rawequal(gameCanvas, NullGameCanvas.getInstance())
    return true
  elseif gameCanvas\isInitialized()
    return false
  return true
java_overload(DemoCanvas, 'isDemoLoading', 0, nil, '')
DemoCanvas.getState = =>
  return self.state_pDemoCanvas
java_overload(DemoCanvas, 'getState', 0, nil, '')
DemoCanvas.setState = (state) =>
  self.state_pDemoCanvas = state
  return
do
  jm_fn_30 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DemoCanvas, 'setState', 1, jm_fn_30, 'INT:')
DemoCanvas.isHighScoreSubmitted = =>
  self.logUtil\putF('Wow the AI got a high score!', self, 'isHighScoreSubmitted')
  return false
java_overload(DemoCanvas, 'isHighScoreSubmitted', 0, nil, '')
DemoCanvas.getRealHighScoresPaintable = =>
  return self.realHighScoresPaintable_pDemoCanvas
java_overload(DemoCanvas, 'getRealHighScoresPaintable', 0, nil, '')
DemoCanvas.setSpecialAnimationInterface = (specialAnimationInterface) =>
  specialAnimationInterface\setFrame(0)
  self.specialAnimationInterface_pDemoCanvas = specialAnimationInterface
  return
do
  jm_fn_31 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'SpecialAnimation'))
  java_overload(DemoCanvas, 'setSpecialAnimationInterface', 1, jm_fn_31, 'ClassOrInterfaceType:SpecialAnimation')
DemoCanvas.getSpecialAnimationInterface = =>
  return self.specialAnimationInterface_pDemoCanvas
java_overload(DemoCanvas, 'getSpecialAnimationInterface', 0, nil, '')
DemoCanvas.setPaintableInterface = (paintableInterface) =>
  self.paintableInterface_pDemoCanvas = paintableInterface
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PaintableInterface'))
  java_overload(DemoCanvas, 'setPaintableInterface', 1, jm_fn_32, 'ClassOrInterfaceType:PaintableInterface')
DemoCanvas.getPaintableInterface = =>
  return self.paintableInterface_pDemoCanvas
java_overload(DemoCanvas, 'getPaintableInterface', 0, nil, '')
DemoCanvas.setDefaultPaintableInterface = (defaultPaintableInterface) =>
  self.defaultPaintableInterface_pDemoCanvas = defaultPaintableInterface
  return
do
  jm_fn_33 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(DemoCanvas, 'setDefaultPaintableInterface', 1, jm_fn_33, 'ClassOrInterfaceType:Paintable')
DemoCanvas.getDefaultPaintableInterface = =>
  return self.defaultPaintableInterface_pDemoCanvas
java_overload(DemoCanvas, 'getDefaultPaintableInterface', 0, nil, '')
DemoCanvas.getHighScoresFactoryInterface = =>
  return self.highScoresFactoryInterface_pDemoCanvas
java_overload(DemoCanvas, 'getHighScoresFactoryInterface', 0, nil, '')
DemoCanvas.setMenuInputProcessor = (menuInputProcessor) =>
  self.menuInputProcessor_pDemoCanvas = menuInputProcessor
  return
do
  jm_fn_34 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicMenuInputProcessor'))
  java_overload(DemoCanvas, 'setMenuInputProcessor', 1, jm_fn_34, 'ClassOrInterfaceType:BasicMenuInputProcessor')
DemoCanvas.getMenuInputProcessor = =>
  return self.menuInputProcessor_pDemoCanvas
java_overload(DemoCanvas, 'getMenuInputProcessor', 0, nil, '')
DemoCanvas.getMenuForm = =>
  return self.menuForm_pDemoCanvas
java_overload(DemoCanvas, 'getMenuForm', 0, nil, '')
DemoCanvas.setMenuForm = (menuForm) =>
  self.menuForm_pDemoCanvas = menuForm
  return
do
  jm_fn_35 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ScrollSelectionForm'))
  java_overload(DemoCanvas, 'setMenuForm', 1, jm_fn_35, 'ClassOrInterfaceType:ScrollSelectionForm')
DemoCanvas.isInitialized = =>
  return self.initialized_pDemoCanvas
java_overload(DemoCanvas, 'isInitialized', 0, nil, '')
DemoCanvas.getOverlayPaintable = =>
  return self.overlayPaintable_pDemoCanvas
java_overload(DemoCanvas, 'getOverlayPaintable', 0, nil, '')
DemoCanvas.setBasicGameDemoPaintable = (basicGameDemoPaintable) =>
  self.basicGameDemoPaintable_pDemoCanvas = basicGameDemoPaintable
  return
do
  jm_fn_36 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StatePaintable'))
  java_overload(DemoCanvas, 'setBasicGameDemoPaintable', 1, jm_fn_36, 'ClassOrInterfaceType:StatePaintable')
DemoCanvas.getBasicGameDemoPaintable = =>
  return self.basicGameDemoPaintable_pDemoCanvas
java_overload(DemoCanvas, 'getBasicGameDemoPaintable', 0, nil, '')
DemoCanvas.setTempWait = (tempWait) =>
  self.tempWait_pDemoCanvas = tempWait
  return
do
  jm_fn_37 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DemoCanvas, 'setTempWait', 1, jm_fn_37, 'INT:')
DemoCanvas.getTempWait = =>
  return self.tempWait_pDemoCanvas
java_overload(DemoCanvas, 'getTempWait', 0, nil, '')
DemoCanvas.isSingleThread = =>
  return OpenGLFeatureUtil.getInstance()\isAnyThreed() or SWTUtil.isSWT
java_overload(DemoCanvas, 'isSingleThread', 0, nil, '')
DemoCanvas.isRunningInAnotherThread = =>
  features = Features.getInstance()
  openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
  if features\isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
    return true
  else
    return self\isRunning()
  return
java_overload(DemoCanvas, 'isRunningInAnotherThread', 0, nil, '')
DemoCanvas.getGameInitializationInterfaceFactoryInterface = =>
  return self.gameInitializationInterfaceFactoryInterface_pDemoCanvas
java_overload(DemoCanvas, 'getGameInitializationInterfaceFactoryInterface', 0, nil, '')
DemoCanvas.getType = =>
  return DemoCanvas.TYPE
java_overload(DemoCanvas, 'getType', 0, nil, '')
DemoCanvas.getTitle = =>
  return java_super(RunnableCanvas, 'getTitle', 0)(self)
java_overload(DemoCanvas, 'getTitle', 0, nil, '')
DemoCanvas.isPaused = =>
  return java_super(RunnableCanvas, 'isPaused', 0)(self)
java_overload(DemoCanvas, 'isPaused', 0, nil, '')
DemoCanvas.id = 0
DemoCanvas.BOT_GAME_STATS = 'Bot Game Statistics: '
DemoCanvas.TYPE = 3
return DemoCanvas

