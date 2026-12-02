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
  self.threadFactoryUtil = ThreadFactoryUtil.getInstance()
  self.formUtil = FormUtil.getInstance()
  self.fullscreenPaintable = FullScreenPaintableFactory.getInstance().paintable
  self.basicGameDemoPaintable = StatePaintableFactory.getInstance()
  self.specialAnimationInterface = SpecialAnimation.getInstance()
  self.paintedSpecialAnimationInterface = SpecialAnimation.getInstance()
  self.fullScreenUtil = FullScreenUtil.getInstance()
  self.gameCanvas = NullGameCanvas.getInstance()
  self.highScoresHelper = HighScoresHelper.new()
  self.realHighScoresPaintable = HighScoresPaintable.new()
  self.highScoresPaintable = NullPaintable.getInstance()
  self.state = 0
  self.canvasThread = NullThread.NULL_THREAD
  self.timeDelayHelper = TimeDelayHelper.new(6000)
  self.basicColor = self.basicColorFactory.RED
  if self.abeClientInformation == nil
    self.abeClientInformation = nil
  if self.highScoresFactoryInterface == nil
    self.highScoresFactoryInterface = nil
  self.menuInputProcessor = NoMenuInputProcessor.getInstance()
  self.menuForm = ScrollSelectionForm.getNullScrollSelectionForm()
  if self.gameInitializationInterfaceFactoryInterface == nil
    self.gameInitializationInterfaceFactoryInterface = nil
  if self.initialized == nil
    self.initialized = false
  if self.demoGameRunnable == nil
    self.demoGameRunnable = nil
  self.defaultPaintableInterface = NullPaintable.getInstance()
  self.paintableInterface = NullPaintable.getInstance()
  if self.overlayPaintable == nil
    self.overlayPaintable = nil
  self.progressPaintable = ProgressCanvasFactory.getLazyInstance()
  self.tempWait = NullWaitGameRunnable.getInstance().WAIT
  self.inputToGameKeyMapping = PlatformInputMappingFactory.getInstance()\getPersistentInputMappingInstance()\getInputMapping()
  self.gameRunnable = NullWaitGameRunnable.getInstance()
  self.isSingleKeyRepeatableProcessing = Features.getInstance()\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS)
  self.NONE = GameKeyFactory.getInstance().NONE
  self.gameKeyEventFactory = GameKeyEventFactory.getInstance()
  self.lastKeyNotMapped = -1
  self.SET_STATE = 'setState'
  self.baseGameStatistics = GameStatisticsFactory.getInstance()
  return
DemoCanvas._jinit = (self, abeClientInformation, commandListener, highScoresFactoryInterface, paintable, overlayPaintable, gameInitializationInterfaceFactoryInterface, isContinue) ->
  java_super_init(RunnableCanvas, self, commandListener, CurrentDisplayableFactory.getInstance().DEFAULT_CHILD_NAME_LIST, true)
  DemoCanvas._init_fields(self)
  self.abeClientInformation = abeClientInformation
  self\setWait(NullWaitGameRunnable.getInstance().WAIT)
  self.gameInitializationInterfaceFactoryInterface = gameInitializationInterfaceFactoryInterface
  GameInitializationUtil.getInstance()\initDemo(abeClientInformation, self, gameInitializationInterfaceFactoryInterface)
  ResizableListenerHandler.getInstance()\fireEvent(false)
  self.overlayPaintable = overlayPaintable
  self.highScoresFactoryInterface = highScoresFactoryInterface
  self\setDefaultPaintableInterface(paintable)
  self\setPaintableInterface(self\getDefaultPaintableInterface())
  if isContinue
    self\addCommand(GameCommandsFactory.getInstance().CONTINUE_COMMAND)
  if ChangedGameFeatureListener.getInstance()\isChangedFeature(GameFeatureFactory.getInstance().SOUND)
    self\mediaInit()
  self.demoGameRunnable = DemoGameStartupRunnable.new(self)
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
  java_overload(DemoCanvas, 'onEvent', 1, jm_fn_4)
DemoCanvas.onDisplayChangeEvent = (displayChangeEvent) =>
  jm_fn_5 = ->
    self.logUtil\putF(tostring(StringMaker.new()\append(self.commonLabels.START_LABEL)\append(tostring(self.displayInfo))), self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
    scrollSelectionForm = self\getMenuForm()
    if not rawequal(scrollSelectionForm, nil)
      formType = FormTypeFactory.getInstance()\getFormType()
      rectangle = self.formUtil\createFormRectangle()
      scrollSelectionForm\init(rectangle, formType)
    self.overlayPaintable\init()
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DisplayChangeEvent'))
  java_overload(DemoCanvas, 'onDisplayChangeEvent', 1, jm_fn_6)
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
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
    commandList\add(gameCommandsFactory.DISPLAY_ABOUT)
    commandArray = commandList\toArray()
    return commandArray
  return
java_overload(DemoCanvas, 'getCustomCommands', 0)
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
  java_overload(DemoCanvas, 'initCommands', 1, jm_fn_8)
DemoCanvas.initPostPaint = =>
  return
java_overload(DemoCanvas, 'initPostPaint', 0)
DemoCanvas.mediaInit = =>
  AllBinaryMediaManager.init(EarlySoundsFactory.getInstance())
  return
java_overload(DemoCanvas, 'mediaInit', 0)
DemoCanvas.itemStateChanged = (item) =>
  ForcedLogUtil.log(self.commonStrings.NOT_IMPLEMENTED, self)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Item'))
  java_overload(DemoCanvas, 'itemStateChanged', 1, jm_fn_9)
DemoCanvas.initMenu = =>
  self\close()
  commandTextItemArrayFactory = DemoLimitedCommandTextItemArrayFactory.getInstance()\getCommandTextItemArrayFactory()
  items = commandTextItemArrayFactory\getInstance(self\getCommandStack(), self.basicColorFactory.BLACK, self.basicColorFactory.WHITE)
  formType = FormTypeFactory.getInstance()\getFormType()
  rectangle = self.formUtil\createFormRectangle()
  PreLogUtil.put(tostring(StringMaker.new()\append(self.commonLabels.START_LABEL)\append(tostring(self.displayInfo))), self, 'initMenu')
  scrollSelectionForm = CommandCurrentSelectionFormFactory.getInstance(StringUtil.getInstance().EMPTY_STRING, items, rectangle, formType, 15, true, self.basicColorFactory.BLACK, self.basicColorFactory.WHITE)
  self\setMenuForm(scrollSelectionForm)
  formType2 = FormTypeFactory.getInstance()\getFormType()
  rectangle2 = self.formUtil\createFormRectangle()
  scrollSelectionForm\init(rectangle2, formType2)
  if not rawequal(self\getMenuForm(), ScrollSelectionFormNoneFactory.getInstance())
    self\setMenuInputProcessor(CommandFormInputProcessor.new(BasicArrayListD.new(), -1, self, self\getMenuForm()))
  self\open()
  return
java_overload(DemoCanvas, 'initMenu', 0)
DemoCanvas.open = =>
  BasicMotionGesturesHandler.getInstance()\addListenerInterface(self\getMenuInputProcessor())
  GameKeyEventHandler.getInstance()\addListener(self\getMenuInputProcessor())
  return
java_overload(DemoCanvas, 'open', 0)
DemoCanvas.close = =>
  BasicMotionGesturesHandler.getInstance()\removeListener(self\getMenuInputProcessor())
  GameKeyEventHandler.getInstance()\removeListener(self\getMenuInputProcessor())
  return
java_overload(DemoCanvas, 'close', 0)
DemoCanvas.getSourceId = =>
  return DemoCanvas.id
java_overload(DemoCanvas, 'getSourceId', 0)
DemoCanvas.keyPressed = (keyCode) =>
  self\keyPressedByDevice(keyCode, 0)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DemoCanvas, 'keyPressed', 1, jm_fn_10)
DemoCanvas.keyReleased = (keyCode) =>
  self\keyReleasedByDevice(keyCode, 0)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DemoCanvas, 'keyReleased', 1, jm_fn_11)
DemoCanvas.keyRepeated = (keyCode) =>
  self\keyRepeatedByDevice(keyCode, 0)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DemoCanvas, 'keyRepeated', 1, jm_fn_12)
DemoCanvas.keyPressedByDevice = (keyCode, deviceId) =>
  self\addGameKeyEvent(keyCode, false)
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(DemoCanvas, 'keyPressedByDevice', 2, jm_fn_13)
DemoCanvas.keyReleasedByDevice = (keyCode, deviceId) =>
  self\removeGameKeyEvent(keyCode, false)
  return
do
  jm_fn_14 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(DemoCanvas, 'keyReleasedByDevice', 2, jm_fn_14)
DemoCanvas.keyRepeatedByDevice = (keyCode, deviceId) =>
  if self.isSingleKeyRepeatableProcessing
    self\addGameKeyEvent(keyCode, true)
  return
do
  jm_fn_15 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(DemoCanvas, 'keyRepeatedByDevice', 2, jm_fn_15)
DemoCanvas.addGameKeyEvent = (keyCode, repeated) =>
  jm_fn_16 = ->
    gameKey = self.inputToGameKeyMapping\getInstanceForCanvas(self, keyCode)
    if not rawequal(gameKey, self.NONE)
      gameKeyEvent = self.gameKeyEventFactory\getInstanceForInput(self, gameKey)
      DownGameKeyEventHandler.getInstance()\fireEvent(gameKeyEvent)
    else
      if not rawequal(self.lastKeyNotMapped, keyCode)
        self.lastKeyNotMapped = keyCode
        self.logUtil\putF(tostring(StringMaker.new()\append(self.gameInputStrings.NO_KEY)\appendint(keyCode)), self, self.gameInputStrings.ADD_KEY_EVENT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_16)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Key Event Error', self, self.gameInputStrings.ADD_KEY_EVENT, e)
  return
do
  jm_fn_17 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'boolean'
  java_overload(DemoCanvas, 'addGameKeyEvent', 2, jm_fn_17)
DemoCanvas.removeGameKeyEvent = (keyCode, repeated) =>
  jm_fn_18 = ->
    gameKey = self.inputToGameKeyMapping\getInstanceForCanvas(self, keyCode)
    if not rawequal(gameKey, self.NONE)
      gameKeyEvent = self.gameKeyEventFactory\getInstanceForInput(self, gameKey)
      UpGameKeyEventHandler.getInstance()\fireEvent(gameKeyEvent)
    else
      self.logUtil\putF(tostring(StringMaker.new()\append(self.gameInputStrings.NO_KEY)\appendint(keyCode)), self, self.gameInputStrings.REMOVE_KEY_EVENT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_18)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Key Event Error', self, self.gameInputStrings.REMOVE_KEY_EVENT, e)
  return
do
  jm_fn_19 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'boolean'
  java_overload(DemoCanvas, 'removeGameKeyEvent', 2, jm_fn_19)
DemoCanvas.pause = =>
  self\close()
  self\setPaused(true)
  self.gameRunnable = NullWaitGameRunnable.getInstance()
  self.gameCanvas\pause()
  return
java_overload(DemoCanvas, 'pause', 0)
DemoCanvas.unPause = =>
  self\open()
  self.gameCanvas\unPause()
  self.gameRunnable = self.gameCanvas.gameRunnable
  self\setPaused(false)
  return
java_overload(DemoCanvas, 'unPause', 0)
DemoCanvas.isPausable = =>
  if rawequal(CurrentDisplayableFactory.getInstance()\getUsedRunnable(), NullWaitGameRunnable.getInstance())
    return true
  else
    return false
  return
java_overload(DemoCanvas, 'isPausable', 0)
DemoCanvas.isGameOver = =>
  self.logUtil\putF(tostring(StringMaker.new()\append(self.commonStrings.NOT_IMPLEMENTED)\append(' since not a game')), self, 'isGameOver')
  return false
java_overload(DemoCanvas, 'isGameOver', 0)
DemoCanvas.setLoadStateHashtable = (hashtable) =>
  self.logUtil\putF('Trying to continue a demo lol - only continue a game canvas not the demo', self, 'setLoadStateHashtable')
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABHashtable'))
  java_overload(DemoCanvas, 'setLoadStateHashtable', 1, jm_fn_20)
DemoCanvas.getLoadStateHashtable = =>
  self.logUtil\putF('Trying to continue a demo lol - only continue a game canvas not the demo', self, 'getLoadStateHashtable')
  return self.stdUtil.NULL_TABLE
java_overload(DemoCanvas, 'getLoadStateHashtable', 0)
DemoCanvas.getCurrentStateHashtable = =>
  self.logUtil\putF('Trying to save the AI lol', self, 'getCurrentStateHashtable')
  return self.stdUtil.NULL_TABLE
java_overload(DemoCanvas, 'getCurrentStateHashtable', 0)
DemoCanvas.setHighScoreSubmitted = (isNotUsed) =>
  return
do
  jm_fn_21 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(DemoCanvas, 'setHighScoreSubmitted', 1, jm_fn_21)
DemoCanvas.paint = (graphics) =>
  self.paintableInterface\paint(graphics)
  self.paintedSpecialAnimationInterface\paintXY(graphics, 0, 0)
  self.highScoresPaintable\paint(graphics)
  self\getBasicGameDemoPaintable()\paint(graphics)
  self.overlayPaintable\paint(graphics)
  self.fullscreenPaintable\paint(graphics)
  self.progressPaintable\paint(graphics)
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(DemoCanvas, 'paint', 1, jm_fn_22)
DemoCanvas.paintThreed = (graphics) =>
  self.paintableInterface\paintThreed(graphics)
  self.paintedSpecialAnimationInterface\paintThreedXYZ(graphics, 0, 0, 0)
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(DemoCanvas, 'paintThreed', 1, jm_fn_23)
DemoCanvas.processGameOver = =>
  self.logUtil\putF('Not Implemented since not a game', self, 'setGameOver')
  return
java_overload(DemoCanvas, 'processGameOver', 0)
DemoCanvas.demoStateChange = =>
  newState = self.state + 1
  if newState > 2
    newState = 0
  elseif rawequal(newState, 2)
    if not (self.highScoresHelper\isAnyHighScores())
      newState = 0
    else
      highScores = self.highScoresHelper\getNextHighScores()
      if rawequal(highScores, NullHighScoresSingletonFactory.getInstance())
        newState = 0
      else
        self\getRealHighScoresPaintable()\setHighScores(highScores)
  self\setState(newState)
  self\updateDemoState()
  return
java_overload(DemoCanvas, 'demoStateChange', 0)
DemoCanvas.updateDemoState = =>
  PreLogUtil.put(tostring(SmallIntegerSingletonFactory.getInstance()\createInstance(self.state)), self, self.SET_STATE)
  self\getBasicGameDemoPaintable()\setState(self.state)
  if rawequal(self.state, 0)
    self.highScoresPaintable = NullPaintable.getInstance()
    self.paintedSpecialAnimationInterface = self\getSpecialAnimationInterface()
    if (not (self.demoGameRunnable\isRunning())) and self.gameCanvas\isInitialized()
      self\getSpecialAnimationInterface()\reset()
  elseif rawequal(self.state, 1)
    self.paintedSpecialAnimationInterface = SpecialAnimation.getInstance()
  elseif rawequal(self.state, 2)
    self.highScoresPaintable = self\getRealHighScoresPaintable()
  gameAdState = self.gameAdStateFactory\getCurrentInstance()
  gameAdState\processPageAdState()
  return
java_overload(DemoCanvas, 'updateDemoState', 0)
DemoCanvas.getNextRandom = =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
java_overload(DemoCanvas, 'getNextRandom', 0)
DemoCanvas.createGameLayerManager = (randomValue) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
do
  jm_fn_24 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DemoCanvas, 'createGameLayerManager', 1, jm_fn_24)
DemoCanvas.createRunnable = (randomLevel) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
do
  jm_fn_25 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DemoCanvas, 'createRunnable', 1, jm_fn_25)
DemoCanvas.create = =>
  PreLogUtil.put(self.commonStrings.START, self, 'create')
  self.highScoresPaintable = NullPaintable.getInstance()
  randomLevel = self\getNextRandom()
  self.gameCanvas = self\createRunnable(randomLevel)
  self.basicColor = self.gameCanvas\getLayerManager()\getForegroundBasicColor()
  self\getRealHighScoresPaintable()\setBasicColorP(self.basicColor)
  self.gameCanvas\setGameCanvasStartListener(self)
  gameInfo = self.gameCanvas\getLayerManager()\getGameInfo()
  self\getHighScoresFactoryInterface()\fetchHighScores(gameInfo, self.highScoresHelper)
  return
java_overload(DemoCanvas, 'create', 0)
DemoCanvas.start = =>
  gameCanvas = self.gameCanvas
  PreLogUtil.put(tostring(StringMaker.new()\append('Game Thread in DemoCanvas: ')\append(self.stringUtil\toString(gameCanvas))), self, self.commonStrings.START)
  self.canvasThread = self.threadFactoryUtil\getInstanceGameCanvasRunnable(gameCanvas)
  self.gameCanvas\setThread(self.canvasThread)
  self.threadFactoryUtil\start(self.canvasThread)
  if rawequal(self\getWait(), NullWaitGameRunnable.getInstance().WAIT)
    self\setWait(self\getTempWait())
  return
java_overload(DemoCanvas, 'start', 0)
DemoCanvas.preDemoProcess = =>
  if (not (self.gameCanvas\isInitialized())) or rawequal(self.gameCanvas\getTitle(), NullGameCanvas.NO_GAME)
    if AllBinaryMediaManager.update()
      if not (PrimaryPlayerQueueFactory.getInstance()\process())
        SecondaryPlayerQueueFactory.getInstance()\process()
  self.overlayPaintable\update()
  return
java_overload(DemoCanvas, 'preDemoProcess', 0)
DemoCanvas.process = =>
  java_super(RunnableCanvas, 'process', 0)(self)
  self\getMenuInputProcessor()\processInputList()
  self\preDemoProcess()
  if rawequal(self.state, 0)
    indexedAnimationBehavior = (self\getSpecialAnimationInterface()\getAnimationBehavior())
    if indexedAnimationBehavior.loopIndex < 1
      self.timeDelayHelper\setStartTimeTNT()
    demoGameMidlet = self\getCustomCommandListener()
    if (not rawequal(self.gameCanvas, NullGameCanvas.getInstance())) and self.gameCanvas\isGameOver()
      self\stopGameDemo()
      randomLevel = self\getNextRandom()
      gameInfo = self.gameCanvas\getLayerManager()\getGameInfo()
      gameInfo\setCurrentLevel(randomLevel)
      self.gameCanvas\setGameOver(false)
      self\start()
    elseif rawequal(self.gameCanvas, NullGameCanvas.getInstance()) and demoGameMidlet\isReady()
      if not (self.demoGameRunnable\isRunning())
        self\startDemoGame()
        self.demoGameRunnable\setRunning(true)
        thread = self.threadFactoryUtil\getInstanceForRunnable(self.demoGameRunnable)
        self.demoGameRunnable\setThread(thread)
        self.threadFactoryUtil\start(thread)
  return
java_overload(DemoCanvas, 'process', 0)
DemoCanvas.startDemoGame = =>
  DemoCanvasProgressUtil.showProgress(self)
  return
java_overload(DemoCanvas, 'startDemoGame', 0)
DemoCanvas.stopGameDemo = =>
  if not rawequal(self.gameCanvas, NullGameCanvas.getInstance())
    self.logUtil\putF('Set Running False', self, 'stopGameDemo')
    self.gameCanvas\setRunning(false)
  ThreadUtil.getInstance()\join(self.canvasThread)
  return
java_overload(DemoCanvas, 'stopGameDemo', 0)
DemoCanvas.showGamePaintable = =>
  METHOD_NAME = 'showGamePaintable'
  PreLogUtil.put(self.commonStrings.START, self, METHOD_NAME)
  isDefault = J2MEUtil.isHTML()
  if (not rawequal(self.gameCanvas, NullGameCanvas.getInstance())) and (self.gameCanvas\isRunning() or isDefault or SWTUtil.isSWT) and (not (rawequal(self.gameCanvas\getType(), NullGameCanvas.TYPE)))
    self.gameRunnable = self.gameCanvas.gameRunnable
    PreLogUtil.put('Showing Game', self, METHOD_NAME)
    self\setPaintableInterface(self.gameCanvas)
  else
    self.gameRunnable = NullWaitGameRunnable.getInstance()
    PreLogUtil.put('Not Showing Game', self, METHOD_NAME)
    self\setPaintableInterface(self\getDefaultPaintableInterface())
  return
java_overload(DemoCanvas, 'showGamePaintable', 0)
DemoCanvas.isReadyForStateChange = =>
  return (not (self.demoGameRunnable\isRunning())) and self.gameCanvas\isInitialized()
java_overload(DemoCanvas, 'isReadyForStateChange', 0)
DemoCanvas.processGame = =>
  self.gameRunnable\run()
  if (not (self.specialAnimationInterface\isComplete())) and self\isReadyForStateChange()
    self.specialAnimationInterface\nextFrame()
  if self.timeDelayHelper\isTimeTNT() and self\isReadyForStateChange()
    self\demoStateChange()
  else
    self\process()
  return
java_overload(DemoCanvas, 'processGame', 0)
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
    self.fullScreenUtil\initOnRun(self, self\getCustomCommandListener())
    self\initMenu()
    self\initPostPaint()
    self\updateDemoState()
    if features\isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
      while rawequal(self.gameCanvas, NullGameCanvas.getInstance()) or (not (self.gameCanvas\isInitialized()))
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
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  self.logUtil\putF(self.commonStrings.END_RUNNABLE, self, self.commonStrings.RUN)
  return
java_overload(DemoCanvas, 'run', 0)
DemoCanvas.runCanvasLoop = =>
  while self\isRunning()
    self\run3()
  self\end_()
  return
java_overload(DemoCanvas, 'runCanvasLoop', 0)
DemoCanvas.run3 = =>
  self.loopTimeHelper\setStartTimeTNT()
  self\processGame()
  self\processLoopSleep()
  return
java_overload(DemoCanvas, 'run3', 0)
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
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.SET_RUNNING, e)
  return
do
  jm_fn_28 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(DemoCanvas, 'setRunning', 1, jm_fn_28)
DemoCanvas.end_ = =>
  progressCanvas = ProgressCanvasFactory.getInstance()
  features = Features.getInstance()
  self.baseGameStatistics\add(tostring(StringMaker.new()\append(DemoCanvas.BOT_GAME_STATS)\append(tostring(self.baseGameStatistics))\append(CommonSeps.getInstance().NEW_LINE)))
  self.baseGameStatistics\init()
  if features\isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND)
    progressCanvas\start()
  self.logUtil\putF('Demo End', self, self.commonStrings.RUN)
  self\close()
  DisplayChangeEventHandler.getInstance()\removeListener(self)
  self\stopGameDemo()
  return
java_overload(DemoCanvas, 'end_', 0)
DemoCanvas.setGameState = (gameState) =>
  return
do
  jm_fn_29 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameState'))
  java_overload(DemoCanvas, 'setGameState', 1, jm_fn_29)
DemoCanvas.getGameState = =>
  return self.gameStateFactory.PLAYING_GAME_STATE
java_overload(DemoCanvas, 'getGameState', 0)
DemoCanvas.getGameCanvasRunnableInterface = =>
  return self.gameCanvas
java_overload(DemoCanvas, 'getGameCanvasRunnableInterface', 0)
DemoCanvas.isDemoLoading = =>
  gameCanvas = self.gameCanvas
  if rawequal(gameCanvas, NullGameCanvas.getInstance())
    return true
  elseif gameCanvas\isInitialized()
    return false
  return true
java_overload(DemoCanvas, 'isDemoLoading', 0)
DemoCanvas.getState = =>
  return self.state
java_overload(DemoCanvas, 'getState', 0)
DemoCanvas.setState = (state) =>
  self.state = state
  return
do
  jm_fn_30 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DemoCanvas, 'setState', 1, jm_fn_30)
DemoCanvas.isHighScoreSubmitted = =>
  self.logUtil\putF('Wow the AI got a high score!', self, 'isHighScoreSubmitted')
  return false
java_overload(DemoCanvas, 'isHighScoreSubmitted', 0)
DemoCanvas.getRealHighScoresPaintable = =>
  return self.realHighScoresPaintable
java_overload(DemoCanvas, 'getRealHighScoresPaintable', 0)
DemoCanvas.setSpecialAnimationInterface = (specialAnimationInterface) =>
  specialAnimationInterface\setFrame(0)
  self.specialAnimationInterface = specialAnimationInterface
  return
do
  jm_fn_31 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'SpecialAnimation'))
  java_overload(DemoCanvas, 'setSpecialAnimationInterface', 1, jm_fn_31)
DemoCanvas.getSpecialAnimationInterface = =>
  return self.specialAnimationInterface
java_overload(DemoCanvas, 'getSpecialAnimationInterface', 0)
DemoCanvas.setPaintableInterface = (paintableInterface) =>
  self.paintableInterface = paintableInterface
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PaintableInterface'))
  java_overload(DemoCanvas, 'setPaintableInterface', 1, jm_fn_32)
DemoCanvas.getPaintableInterface = =>
  return self.paintableInterface
java_overload(DemoCanvas, 'getPaintableInterface', 0)
DemoCanvas.setDefaultPaintableInterface = (defaultPaintableInterface) =>
  self.defaultPaintableInterface = defaultPaintableInterface
  return
do
  jm_fn_33 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(DemoCanvas, 'setDefaultPaintableInterface', 1, jm_fn_33)
DemoCanvas.getDefaultPaintableInterface = =>
  return self.defaultPaintableInterface
java_overload(DemoCanvas, 'getDefaultPaintableInterface', 0)
DemoCanvas.getHighScoresFactoryInterface = =>
  return self.highScoresFactoryInterface
java_overload(DemoCanvas, 'getHighScoresFactoryInterface', 0)
DemoCanvas.setMenuInputProcessor = (menuInputProcessor) =>
  self.menuInputProcessor = menuInputProcessor
  return
do
  jm_fn_34 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicMenuInputProcessor'))
  java_overload(DemoCanvas, 'setMenuInputProcessor', 1, jm_fn_34)
DemoCanvas.getMenuInputProcessor = =>
  return self.menuInputProcessor
java_overload(DemoCanvas, 'getMenuInputProcessor', 0)
DemoCanvas.getMenuForm = =>
  return self.menuForm
java_overload(DemoCanvas, 'getMenuForm', 0)
DemoCanvas.setMenuForm = (menuForm) =>
  self.menuForm = menuForm
  return
do
  jm_fn_35 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ScrollSelectionForm'))
  java_overload(DemoCanvas, 'setMenuForm', 1, jm_fn_35)
DemoCanvas.isInitialized = =>
  return self.initialized
java_overload(DemoCanvas, 'isInitialized', 0)
DemoCanvas.getOverlayPaintable = =>
  return self.overlayPaintable
java_overload(DemoCanvas, 'getOverlayPaintable', 0)
DemoCanvas.setBasicGameDemoPaintable = (basicGameDemoPaintable) =>
  self.basicGameDemoPaintable = basicGameDemoPaintable
  return
do
  jm_fn_36 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StatePaintable'))
  java_overload(DemoCanvas, 'setBasicGameDemoPaintable', 1, jm_fn_36)
DemoCanvas.getBasicGameDemoPaintable = =>
  return self.basicGameDemoPaintable
java_overload(DemoCanvas, 'getBasicGameDemoPaintable', 0)
DemoCanvas.setTempWait = (tempWait) =>
  self.tempWait = tempWait
  return
do
  jm_fn_37 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DemoCanvas, 'setTempWait', 1, jm_fn_37)
DemoCanvas.getTempWait = =>
  return self.tempWait
java_overload(DemoCanvas, 'getTempWait', 0)
DemoCanvas.isSingleThread = =>
  return OpenGLFeatureUtil.getInstance()\isAnyThreed() or SWTUtil.isSWT
java_overload(DemoCanvas, 'isSingleThread', 0)
DemoCanvas.isRunningInAnotherThread = =>
  features = Features.getInstance()
  openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
  if features\isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
    return true
  else
    return self\isRunning()
  return
java_overload(DemoCanvas, 'isRunningInAnotherThread', 0)
DemoCanvas.getGameInitializationInterfaceFactoryInterface = =>
  return self.gameInitializationInterfaceFactoryInterface
java_overload(DemoCanvas, 'getGameInitializationInterfaceFactoryInterface', 0)
DemoCanvas.getType = =>
  return DemoCanvas.TYPE
java_overload(DemoCanvas, 'getType', 0)
DemoCanvas.getTitle = =>
  return java_super(RunnableCanvas, 'getTitle', 0)(self)
java_overload(DemoCanvas, 'getTitle', 0)
DemoCanvas.isPaused = =>
  return java_super(RunnableCanvas, 'isPaused', 0)(self)
java_overload(DemoCanvas, 'isPaused', 0)
DemoCanvas.id = 0
DemoCanvas.BOT_GAME_STATS = 'Bot Game Statistics: '
DemoCanvas.TYPE = 3
return DemoCanvas

