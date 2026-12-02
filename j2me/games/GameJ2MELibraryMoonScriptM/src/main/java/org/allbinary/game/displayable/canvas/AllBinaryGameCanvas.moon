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
AllBinaryGameCanvas = {}
package.loaded['org.allbinary.game.displayable.canvas.AllBinaryGameCanvas'] = AllBinaryGameCanvas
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
ChoiceGroup = java_lazy('javax.microedition.lcdui.ChoiceGroup')
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
Font = java_lazy('javax.microedition.lcdui.Font')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Item = java_lazy('javax.microedition.lcdui.Item')
NullCommandListener = java_lazy('javax.microedition.lcdui.NullCommandListener')
AndroidUtil = java_lazy('org.allbinary.AndroidUtil')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
GameAdStateFactory = java_lazy('org.allbinary.business.advertisement.GameAdStateFactory')
BaseGameStatistics = java_lazy('org.allbinary.canvas.BaseGameStatistics')
GameStatisticsFactory = java_lazy('org.allbinary.canvas.GameStatisticsFactory')
Processor = java_lazy('org.allbinary.canvas.Processor')
RunnableCanvas = require('org.allbinary.canvas.RunnableCanvas')
DebugFactory = java_lazy('org.allbinary.debug.DebugFactory')
NoDebug = java_lazy('org.allbinary.debug.NoDebug')
GameAdState = java_lazy('org.allbinary.game.GameAdState')
GameInfo = java_lazy('org.allbinary.game.GameInfo')
GameStrings = java_lazy('org.allbinary.game.GameStrings')
GameTypeFactory = java_lazy('org.allbinary.game.GameTypeFactory')
Intermission = java_lazy('org.allbinary.game.Intermission')
IntermissionCompositeInterface = java_lazy('org.allbinary.game.IntermissionCompositeInterface')
IntermissionEnableListenerInterface = java_lazy('org.allbinary.game.IntermissionEnableListenerInterface')
IntermissionInterface = java_lazy('org.allbinary.game.IntermissionInterface')
PlayerTypesFactory = java_lazy('org.allbinary.game.PlayerTypesFactory')
GameCommandsFactory = java_lazy('org.allbinary.game.commands.GameCommandsFactory')
InGameFeatures = java_lazy('org.allbinary.game.configuration.InGameFeatures')
InGameOptionsForm = java_lazy('org.allbinary.game.configuration.InGameOptionsForm')
ChangedGameFeatureListener = java_lazy('org.allbinary.game.configuration.event.ChangedGameFeatureListener')
GameInitializedEvent = java_lazy('org.allbinary.game.configuration.event.GameInitializedEvent')
GameInitializedEventHandler = java_lazy('org.allbinary.game.configuration.event.GameInitializedEventHandler')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
GameFeatureUtil = java_lazy('org.allbinary.game.configuration.feature.GameFeatureUtil')
InputFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.InputFeatureFactory')
MainFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.MainFeatureFactory')
SensorFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.SensorFeatureFactory')
TouchFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.TouchFeatureFactory')
GameLevelDisplayChangeEventListenersFactory = java_lazy('org.allbinary.game.displayable.GameLevelDisplayChangeEventListenersFactory')
BasicBuildGameInitializerFactory = java_lazy('org.allbinary.game.init.BasicBuildGameInitializerFactory')
GameInitializationUtil = java_lazy('org.allbinary.game.init.GameInitializationUtil')
GameInputStrings = java_lazy('org.allbinary.game.input.GameInputStrings')
InputProcessor = java_lazy('org.allbinary.game.input.InputProcessor')
NoPlayerGameInput = java_lazy('org.allbinary.game.input.NoPlayerGameInput')
PlayerGameInput = java_lazy('org.allbinary.game.input.PlayerGameInput')
GameKeyEventHandler = java_lazy('org.allbinary.game.input.event.GameKeyEventHandler')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
SWTUtil = java_lazy('org.allbinary.game.layer.SWTUtil')
ColorFillBasePaintable = java_lazy('org.allbinary.game.paint.ColorFillBasePaintable')
ColorFillPaintableFactory = java_lazy('org.allbinary.game.paint.ColorFillPaintableFactory')
ResourceLoadingLevel = java_lazy('org.allbinary.game.resource.ResourceLoadingLevel')
ResourceLoadingLevelFactory = java_lazy('org.allbinary.game.resource.ResourceLoadingLevelFactory')
HighScore = java_lazy('org.allbinary.game.score.HighScore')
HighScoresHelperBaseInterface = java_lazy('org.allbinary.game.score.HighScoresHelperBaseInterface')
HighScoresFactoryInterface = java_lazy('org.allbinary.game.score.HighScoresFactoryInterface')
HighScoresPaintable = java_lazy('org.allbinary.game.score.HighScoresPaintable')
NullHighScoresSingletonFactory = java_lazy('org.allbinary.game.score.NullHighScoresSingletonFactory')
HighScoreTextBox = java_lazy('org.allbinary.game.score.displayable.HighScoreTextBox')
GameState = java_lazy('org.allbinary.game.state.GameState')
GameStateFactory = java_lazy('org.allbinary.game.state.GameStateFactory')
GraphicsStrings = java_lazy('org.allbinary.graphics.GraphicsStrings')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
ScreenCapture = java_lazy('org.allbinary.graphics.ScreenCapture')
ScreenCaptureFactory = java_lazy('org.allbinary.graphics.ScreenCaptureFactory')
ProgressCanvas = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
BasicColorSetUtil = java_lazy('org.allbinary.graphics.color.BasicColorSetUtil')
CanvasStrings = java_lazy('org.allbinary.graphics.displayable.CanvasStrings')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
GameTickDisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton')
MyCommandsFactory = java_lazy('org.allbinary.graphics.displayable.command.MyCommandsFactory')
DisplayChangeEvent = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEvent')
DisplayChangeEventHandler = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEventHandler')
DisplayChangeEventListener = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEventListener')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
CommandCurrentSelectionFormFactory = java_lazy('org.allbinary.graphics.form.CommandCurrentSelectionFormFactory')
FormPaintable = java_lazy('org.allbinary.graphics.form.FormPaintable')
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
NullInitUpdatePaintable = java_lazy('org.allbinary.graphics.paint.NullInitUpdatePaintable')
NullPaintable = java_lazy('org.allbinary.graphics.paint.NullPaintable')
Paintable = java_lazy('org.allbinary.graphics.paint.Paintable')
PaintableInterface = java_lazy('org.allbinary.graphics.paint.PaintableInterface')
OpenGLImageSpecificFactory = java_lazy('org.allbinary.image.opengles.OpenGLImageSpecificFactory')
SensorGameUpdateProcessor = java_lazy('org.allbinary.input.gyro.SensorGameUpdateProcessor')
SingleSensorGameUpdateProcessor = java_lazy('org.allbinary.input.gyro.SingleSensorGameUpdateProcessor')
BaseTouchInput = java_lazy('org.allbinary.input.motion.button.BaseTouchInput')
NoButtonsTouchInputFactory = java_lazy('org.allbinary.input.motion.button.NoButtonsTouchInputFactory')
TouchButtonFactory = java_lazy('org.allbinary.input.motion.button.TouchButtonFactory')
TouchButtonsPaintableFactory = java_lazy('org.allbinary.input.motion.button.TouchButtonsPaintableFactory')
TouchScreenFactory = java_lazy('org.allbinary.input.motion.button.TouchScreenFactory')
BasicMotionGesturesHandler = java_lazy('org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler')
ABSystemWrapper = java_lazy('org.allbinary.logic.ABSystemWrapper')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
OperatingSystemFactory = java_lazy('org.allbinary.logic.system.os.OperatingSystemFactory')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
AllBinaryMediaManager = java_lazy('org.allbinary.media.audio.AllBinaryMediaManager')
PlayerQueue = java_lazy('org.allbinary.media.audio.PlayerQueue')
PrimaryPlayerQueueFactory = java_lazy('org.allbinary.media.audio.PrimaryPlayerQueueFactory')
SecondaryPlayerQueueFactory = java_lazy('org.allbinary.media.audio.SecondaryPlayerQueueFactory')
SelectSound = java_lazy('org.allbinary.media.audio.SelectSound')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
SecondaryThreadPool = java_lazy('org.allbinary.thread.SecondaryThreadPool')
GameTickTimeDelayHelper = java_lazy('org.allbinary.time.GameTickTimeDelayHelper')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
AllBinaryGameCanvasInterface = require('org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface')
GameCanvasRunnableInterface = require('org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface')
MenuListener = require('org.allbinary.game.displayable.canvas.MenuListener')
PopupMenuInterface = require('org.allbinary.game.displayable.canvas.PopupMenuInterface')
BaseGameBehavior = java_lazy('org.allbinary.game.displayable.canvas.BaseGameBehavior')
BaseMenuBehavior = java_lazy('org.allbinary.game.displayable.canvas.BaseMenuBehavior')
BasicMenuInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.BasicMenuInputProcessor')
BasicPopupMenuPaintable = java_lazy('org.allbinary.game.displayable.canvas.BasicPopupMenuPaintable')
CheatGameInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.CheatGameInputProcessor')
DemoGameBehavior = java_lazy('org.allbinary.game.displayable.canvas.DemoGameBehavior')
DemoPaintableInterface = java_lazy('org.allbinary.game.displayable.canvas.DemoPaintableInterface')
EndGameInfo = java_lazy('org.allbinary.game.displayable.canvas.EndGameInfo')
EndGamePaintable = java_lazy('org.allbinary.game.displayable.canvas.EndGamePaintable')
EndGameProcessor = java_lazy('org.allbinary.game.displayable.canvas.EndGameProcessor')
FormInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.FormInputProcessor')
FormUtil = java_lazy('org.allbinary.game.displayable.canvas.FormUtil')
GameCanvasInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.GameCanvasInputProcessor')
GameCanvasPauseRunnable = java_lazy('org.allbinary.game.displayable.canvas.GameCanvasPauseRunnable')
GameCanvasRunnable = java_lazy('org.allbinary.game.displayable.canvas.GameCanvasRunnable')
GameLimitedCommandTextItemArrayFactory = java_lazy('org.allbinary.game.displayable.canvas.GameLimitedCommandTextItemArrayFactory')
GameProcessor = java_lazy('org.allbinary.game.displayable.canvas.GameProcessor')
InGameMenuBehavior = java_lazy('org.allbinary.game.displayable.canvas.InGameMenuBehavior')
MyFormUtil = java_lazy('org.allbinary.game.displayable.canvas.MyFormUtil')
NoMenuInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.NoMenuInputProcessor')
NullDemoPaintable = java_lazy('org.allbinary.game.displayable.canvas.NullDemoPaintable')
NullWaitGameRunnable = java_lazy('org.allbinary.game.displayable.canvas.NullWaitGameRunnable')
PopupCommandFormInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.PopupCommandFormInputProcessor')
PopupMenuInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.PopupMenuInputProcessor')
SaveHighScoreRunnable = java_lazy('org.allbinary.game.displayable.canvas.SaveHighScoreRunnable')
StartIntermissionProcessor = java_lazy('org.allbinary.game.displayable.canvas.StartIntermissionProcessor')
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
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    parent = getmetatable(metatable)
    metatable = parent and parent.__index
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
local java_sleep
java_sleep = (milliseconds) ->
  finish = os.clock() + milliseconds / 1000
  while os.clock() < finish
    nil
  return
AllBinaryGameCanvas.__index = AllBinaryGameCanvas
AllBinaryGameCanvas.className = 'AllBinaryGameCanvas'
AllBinaryGameCanvas.javaClassName = 'org.allbinary.game.displayable.canvas.AllBinaryGameCanvas'
setmetatable(AllBinaryGameCanvas, {__index: RunnableCanvas})
AllBinaryGameCanvas.java_implements = ' AllBinaryGameCanvasInterface GameCanvasRunnableInterface MenuListener IntermissionCompositeInterface IntermissionEnableListenerInterface PopupMenuInterface DisplayChangeEventListener UpdateMyFontInterface '
AllBinaryGameCanvas.java_interfaces = ->
  return {AllBinaryGameCanvasInterface, GameCanvasRunnableInterface, MenuListener, IntermissionCompositeInterface, IntermissionEnableListenerInterface, PopupMenuInterface, DisplayChangeEventListener, UpdateMyFontInterface}
AllBinaryGameCanvas._init_fields = =>
  self.basicColorFactory = BasicColorFactory.getInstance()
  self.basicSetColorUtil = BasicColorSetUtil.getInstance()
  self.touchFeatureFactory = TouchFeatureFactory.getInstance()
  self.openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
  self.touchButtonFactory = TouchButtonFactory.getInstance()
  self.gameAdStateFactory = GameAdStateFactory.getInstance()
  self.gameStrings = GameStrings.getInstance()
  self.gameInputStrings = GameInputStrings.getInstance()
  self.gameStateFactory = GameStateFactory.getInstance()
  self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
  self.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance()
  self.gameRunnable = GameCanvasRunnable.new(self)
  self.gamePauseRunnable = GameCanvasPauseRunnable.new(self)
  self.formUtil = FormUtil.getInstance()
  self.myFormUtil = MyFormUtil.getInstance()
  self.updateMyFontProcessor = UpdateMyFontProcessor.new(self)
  self.myFontProcessor = self.updateMyFontProcessor
  self.gameSpecificPaintable = NullPaintable.getInstance()
  self.sensorGameUpdateProcessor = SingleSensorGameUpdateProcessor.new()
  self.endGameInfo = EndGameInfo.new()
  self.startIntermissionInterface = Intermission.new()
  self.endLevelIntermissionInterface = Intermission.new()
  self.gameLayerManager = AllBinaryGameLayerManager.getNullInstance()
  self.gameState = self.gameStateFactory.NO_GAME_STATE
  if self.gameOver == nil
    self.gameOver = false
  if self.initialized == nil
    self.initialized = false
  self.gameStateTimeHelper = TimeDelayHelper.new(0)
  if self.highScoresHelper == nil
    self.highScoresHelper = nil
  if self.highScoreSubmitted == nil
    self.highScoreSubmitted = false
  self.realHighScoresPaintable = HighScoresPaintable.new()
  self.highScoresPaintable = NullPaintable.getInstance()
  self.localPlayerGameInputList = BasicArrayListD.new()
  if self.isCheating == nil
    self.isCheating = false
  self.hashtable = self.stdUtil.NULL_TABLE
  if self.isSingleKeyRepeatableProcessing == nil
    self.isSingleKeyRepeatableProcessing = false
  self.gameInitializationInterfaceFactoryInterface = BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY
  self.touchButtonsPaintable = NullPaintable.getInstance()
  self.touchPaintable = NullPaintable.getInstance()
  self.cheatProcessor = NoPlayerGameInput.getInstance()
  self.gameInputProcessor = Processor.getInstance()
  self.endGameProcessor = Processor.getInstance()
  self.realEndGameProcessor = Processor.getInstance()
  self.startIntermissionProcessor = Processor.getInstance()
  self.realStartIntermissionProcessor = Processor.getInstance()
  self.endGamePaintable = NullPaintable.getInstance()
  self.endGameStatePaintable = NullPaintable.getInstance()
  self.nonBotPaintable = NullPaintable.getInstance()
  self.intermissionPaintable = NullPaintable.getInstance()
  self.startIntermissionPaintable = NullInitUpdatePaintable.getInstance()
  self.mainStateProcessor = Processor.getInstance()
  self.processGameProcessor = Processor.getInstance()
  if self.highScoresFactoryInterface == nil
    self.highScoresFactoryInterface = nil
  if self.startLevel == nil
    self.startLevel = 0
  self.mainMenuInputProcessor = NoMenuInputProcessor.getInstance()
  self.popupMenuInputProcessor = NoMenuInputProcessor.getInstance()
  self.menuInputProcessor = NoMenuInputProcessor.getInstance()
  self.menuForm = ScrollSelectionForm.getNullScrollSelectionForm()
  self.formPaintable = NullPaintable.getInstance()
  self.openMenuPaintable = NullPaintable.getInstance()
  self.menuPaintable = NullPaintable.getInstance()
  self.currentTouchInputFactory = NoButtonsTouchInputFactory.getInstance()
  self.colorFillPaintable = ColorFillPaintableFactory.getInstance()\getInstance(self.basicColorFactory.BLACK, true)
  self.baseGameStatistics = GameStatisticsFactory.getInstance()
  self.primaryPlayerQueue = PrimaryPlayerQueueFactory.getInstance()
  self.secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance()
  self.BUILD_GAME = 'buildGame'
  self.gameTypeFactory = GameTypeFactory.getInstance()
  self.screenCapture = ScreenCaptureFactory.getInstance()
  self.basicMotionGesturesHandler = BasicMotionGesturesHandler.getInstance()
  self.gameKeyEventHandler = GameKeyEventHandler.getInstance()
  if self.gameBehavior == nil
    self.gameBehavior = nil
  if self.menuBehavior == nil
    self.menuBehavior = nil
  self.progressPaintable = ProgressCanvasFactory.getLazyInstance()
  if self.fontHeightP == nil
    self.fontHeightP = 0
  self.gameCanvasStartListener = NullDemoPaintable.NULL_DEMO_PAINTABLE
  self.rawGameInputProcessor = GameCanvasInputProcessor.new(self)
  self.rawInputProcessor = FormInputProcessor.new(self)
  self.inputProcessor = self\getRawGameInputProcessor()
  self.YIELD_SLEEP = 100
  return
AllBinaryGameCanvas._jinit = (self, commandListener, gameLayerManager, highScoresFactoryInterface, gameInitializationInterfaceFactoryInterface, buffered) ->
  java_super_init(RunnableCanvas, self, commandListener, CanvasStrings.getInstance().EMPTY_CHILD_NAME_LIST, true)
  AllBinaryGameCanvas._init_fields(self)
  self.highScoresHelper = highScoresFactoryInterface\createHighScoresHelper()
  self.gameInitializationInterfaceFactoryInterface = gameInitializationInterfaceFactoryInterface
  self\init(gameLayerManager, buffered)
  self.highScoresFactoryInterface = highScoresFactoryInterface
  if rawequal(self.gameLayerManager\getGameInfo()\getGameType(), self.gameTypeFactory.BOT) or rawequal(self.gameLayerManager\getGameInfo()\getGameType(), self.gameTypeFactory.NONE)
    self.gameBehavior = DemoGameBehavior.getInstance()
    self.menuBehavior = BaseMenuBehavior.getInstance()
  else
    self.gameBehavior = BaseGameBehavior.getInstance()
    self.menuBehavior = self\getInGameMenuBehavior()
  self\initPopupMenu()
  self\initMenu()
  self\initSpecialPaint()
  DisplayChangeEventHandler.getInstance()\addListenerInterface(self)
  return self
AllBinaryGameCanvas.new = (...) ->
  self = setmetatable({}, AllBinaryGameCanvas)
  AllBinaryGameCanvas._jinit(self, ...)
  return self
AllBinaryGameCanvas.updateMeasurement = (graphics) =>
  jm_fn_4 = ->
    font = graphics\getFont()
    self.logUtil\putF(tostring(StringMaker.new()\append(self.commonStrings.START)\append(self.canvasStrings.FD_WIDTH)\appendint(java_int(MyFontProcessor.defaultCharWidth(font)))\append(self.canvasStrings.FD_HEIGHT)\appendint(java_int(font\getHeight()))), self, self.canvasStrings.UPDATE_MEASUREMENT)
    self.fontHeightP = font\getHeight()
    self.myFormUtil\updateMeasurement(graphics)
    popupMenuRectangle = self.myFormUtil\getPopupMenuRectangle()
    basicPopupMenuPaintable = (self\getOpenMenuPaintable())
    basicPopupMenuPaintable\init(popupMenuRectangle)
    if not rawequal(self\getPopupMenuInputProcessor(), NoMenuInputProcessor.getInstance())
      popupMenuInputProcessor = (self\getPopupMenuInputProcessor())
      popupMenuInputProcessor\init(popupMenuRectangle)
    self.myFontProcessor = MyFontProcessor.getInstance()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'updateMeasurement', 1, jm_fn_5)
AllBinaryGameCanvas.getInGameMenuBehavior = =>
  return InGameMenuBehavior.getInstance()
java_overload(AllBinaryGameCanvas, 'getInGameMenuBehavior', 0)
AllBinaryGameCanvas.setCurrentThread = =>
  if J2MEUtil.isHTML()
    java_super(RunnableCanvas, 'setCurrentThreadFake', 0)(self)
  else
    java_super(RunnableCanvas, 'setCurrentThread', 0)(self)
  return
java_overload(AllBinaryGameCanvas, 'setCurrentThread', 0)
AllBinaryGameCanvas.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(AllBinaryGameCanvas, 'onEvent', 1, jm_fn_6)
AllBinaryGameCanvas.onDisplayChangeEvent = (displayChangeEvent) =>
  jm_fn_7 = ->
    self.logUtil\putF(tostring(StringMaker.new()\append(self.commonStrings.START)\append(tostring(DisplayInfoSingleton.getInstance()))), self, self.canvasStrings.UPDATE_MEASUREMENT)
    self.myFontProcessor = self.updateMyFontProcessor
    self.menuBehavior\onDisplayChangeEvent(self, displayChangeEvent)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DisplayChangeEvent'))
  java_overload(AllBinaryGameCanvas, 'onDisplayChangeEvent', 1, jm_fn_8)
AllBinaryGameCanvas.updateMenuFromEvent = (displayChangeEvent) =>
  formType = FormTypeFactory.getInstance()\getFormType()
  rectangle = self.formUtil\createFormRectangle()
  self.menuForm\init(rectangle, formType)
  if not rawequal(self.currentTouchInputFactory, NoButtonsTouchInputFactory.getInstance())
    self.touchButtonFactory\toggle(self\isPaused(), self.currentTouchInputFactory\getList())
  self.myFontProcessor = self.updateMyFontProcessor
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DisplayChangeEvent'))
  java_overload(AllBinaryGameCanvas, 'updateMenuFromEvent', 1, jm_fn_9)
AllBinaryGameCanvas.processSleep = =>
  java_super(RunnableCanvas, 'processSleep', 0)(self)
  if AllBinaryMediaManager.update()
    if not (self.primaryPlayerQueue\process())
      self.secondaryPlayerQueue\process()
  if not rawequal(self.menuInputProcessor\processInputList(), -1)
    self.runnableCanvasRefreshHelper\process()
  return
java_overload(AllBinaryGameCanvas, 'processSleep', 0)
AllBinaryGameCanvas.initPopupMenu = =>
  if rawequal(self.popupMenuInputProcessor, NoMenuInputProcessor.getInstance())
    features = Features.getInstance()
    popupMenuRectangle = self.myFormUtil\getPopupMenuRectangle()
    if features\isFeature(self.touchFeatureFactory.TOUCH_ENABLED)
      self\setOpenMenuPaintable(BasicPopupMenuPaintable.new(popupMenuRectangle, self.gameLayerManager\getBackgroundBasicColor(), self.gameLayerManager\getForegroundBasicColor()))
      self\setPopupMenuInputProcessor(PopupMenuInputProcessor.new(BasicArrayListD.new(), -1, self, popupMenuRectangle))
  else
    nil
  return
java_overload(AllBinaryGameCanvas, 'initPopupMenu', 0)
AllBinaryGameCanvas.initMenu = =>
  jm_fn_10 = ->
    self.menuBehavior\initMenu(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'initMenu', e)
  return
java_overload(AllBinaryGameCanvas, 'initMenu', 0)
AllBinaryGameCanvas.initMenu2 = =>
  self\closeMenu()
  formType = FormTypeFactory.getInstance()\getFormType()
  gameLimitedCommandTextItemArrayFactory = GameLimitedCommandTextItemArrayFactory.getInstance()
  commandTextItemArrayFactory = gameLimitedCommandTextItemArrayFactory\getCommandTextItemArrayFactory()
  items = commandTextItemArrayFactory\getInstance(self\getCommandStack(), self.gameLayerManager\getBackgroundBasicColor(), self.gameLayerManager\getForegroundBasicColor())
  rectangle = self.formUtil\createFormRectangle()
  self\setMenuForm(CommandCurrentSelectionFormFactory.getInstance(StringUtil.getInstance().EMPTY_STRING, items, rectangle, formType, 25, false, self.gameLayerManager\getBackgroundBasicColor(), self.gameLayerManager\getForegroundBasicColor()))
  scrollSelectionForm = self\getMenuForm()
  features = Features.getInstance()
  if features\isFeature(self.touchFeatureFactory.TOUCH_ENABLED)
    self.mainMenuInputProcessor = PopupCommandFormInputProcessor.new(BasicArrayListD.new(), -1, self, scrollSelectionForm, self\getPopupMenuInputProcessor())
  else
    nil
  self\setMenuInputProcessor(self\getPopupMenuInputProcessor())
  if not rawequal(scrollSelectionForm, ScrollSelectionFormNoneFactory.getInstance())
    self\setFormPaintable(FormPaintable.new(scrollSelectionForm))
  else
    nil
  self\closeMenu()
  return
java_overload(AllBinaryGameCanvas, 'initMenu2', 0)
AllBinaryGameCanvas.updateMenu = =>
  jm_fn_11 = ->
    self.menuBehavior\updateMenu(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'initMenu', e)
  return
java_overload(AllBinaryGameCanvas, 'updateMenu', 0)
AllBinaryGameCanvas.updateMenu2 = =>
  scrollSelectionForm = self\getMenuForm()
  scrollSelectionForm\deleteAll()
  gameLimitedCommandTextItemArrayFactory = GameLimitedCommandTextItemArrayFactory.getInstance()
  commandTextItemArrayFactory = gameLimitedCommandTextItemArrayFactory\getCommandTextItemArrayFactory()
  items = commandTextItemArrayFactory\getInstance(self\getCommandStack(), self.gameLayerManager\getBackgroundBasicColor(), self.gameLayerManager\getForegroundBasicColor())
  size = (items.n or (#items))
  for index = 0, size - 1
    scrollSelectionForm\append(items[index + 1])
  formType = FormTypeFactory.getInstance()\getFormType()
  rectangle = self.formUtil\createFormRectangle()
  scrollSelectionForm\init(rectangle, formType)
  return
java_overload(AllBinaryGameCanvas, 'updateMenu2', 0)
AllBinaryGameCanvas.pause = =>
  self.gameBehavior\pause(self)
  self\closeMenu()
  java_super(RunnableCanvas, 'pause', 0)(self)
  self.touchButtonFactory\toggle(self\isPaused(), BasicArrayListUtil.getInstance()\getImmutableInstance())
  self.tsUtil\gc()
  return
java_overload(AllBinaryGameCanvas, 'pause', 0)
AllBinaryGameCanvas.unPause = =>
  self.logUtil\putF(self.commonStrings.START, self, self.gameStrings.UNPAUSE)
  self\closeMenu()
  self.tsUtil\gc()
  java_super(RunnableCanvas, 'unPause', 0)(self)
  self.touchButtonFactory\toggle(self\isPaused(), BasicArrayListUtil.getInstance()\getImmutableInstance())
  self.gameBehavior\unPause(self)
  return
java_overload(AllBinaryGameCanvas, 'unPause', 0)
AllBinaryGameCanvas.isPausable = =>
  if rawequal(CurrentDisplayableFactory.getInstance()\getUsedRunnable(), NullWaitGameRunnable.getInstance())
    return true
  else
    return false
  return
java_overload(AllBinaryGameCanvas, 'isPausable', 0)
AllBinaryGameCanvas.popupMenu = =>
  self.menuBehavior\popupMenu(self)
  return
java_overload(AllBinaryGameCanvas, 'popupMenu', 0)
AllBinaryGameCanvas.popupMenu2 = =>
  self.primaryPlayerQueue\add(SelectSound.getInstance())
  self\setMenuPaintable(self\getFormPaintable())
  self\setMenuInputProcessor(self.mainMenuInputProcessor)
  self.basicMotionGesturesHandler\addListenerInterface(self.mainMenuInputProcessor)
  self.gameKeyEventHandler\addListener(self.mainMenuInputProcessor)
  return
java_overload(AllBinaryGameCanvas, 'popupMenu2', 0)
AllBinaryGameCanvas.toggleMenu = =>
  self.logUtil\putF(self.commonStrings.START, self, self.gameStrings.TOGGLE_MENU)
  if rawequal(self\getMenuPaintable(), self\getOpenMenuPaintable())
    self\pause()
    self\updateMenu()
    self\popupMenu()
  elseif rawequal(self\getMenuPaintable(), self\getFormPaintable())
    self.primaryPlayerQueue\add(SelectSound.getInstance())
    self\unPause()
  return
java_overload(AllBinaryGameCanvas, 'toggleMenu', 0)
AllBinaryGameCanvas.closeMenu = =>
  self.menuBehavior\closeMenu(self)
  return
java_overload(AllBinaryGameCanvas, 'closeMenu', 0)
AllBinaryGameCanvas.closeMenu2 = =>
  self\setMenuPaintable(self\getOpenMenuPaintable())
  self.basicMotionGesturesHandler\removeListener(self.mainMenuInputProcessor)
  self.gameKeyEventHandler\removeListener(self.mainMenuInputProcessor)
  self\setMenuInputProcessor(self\getPopupMenuInputProcessor())
  return
java_overload(AllBinaryGameCanvas, 'closeMenu2', 0)
AllBinaryGameCanvas.open = =>
  self.basicMotionGesturesHandler\addListenerInterface(self.menuInputProcessor)
  self.gameKeyEventHandler\addListener(self.menuInputProcessor)
  return
java_overload(AllBinaryGameCanvas, 'open', 0)
AllBinaryGameCanvas.close = =>
  self.basicMotionGesturesHandler\removeListener(self.menuInputProcessor)
  self.gameKeyEventHandler\removeListener(self.menuInputProcessor)
  self.primaryPlayerQueue\clear()
  self.secondaryPlayerQueue\clear()
  return
java_overload(AllBinaryGameCanvas, 'close', 0)
AllBinaryGameCanvas.processorInit = =>
  self\setMainStateProcessor(Processor.getInstance())
  self\setProcessGameProcessorInit()
  return
java_overload(AllBinaryGameCanvas, 'processorInit', 0)
AllBinaryGameCanvas.setProcessGameProcessorInit = =>
  self\setProcessGameProcessor(GameProcessor.new(self))
  return
java_overload(AllBinaryGameCanvas, 'setProcessGameProcessorInit', 0)
AllBinaryGameCanvas.initSpecialPaint = =>
  self.menuBehavior\initSpecialPaint(self)
  return
java_overload(AllBinaryGameCanvas, 'initSpecialPaint', 0)
AllBinaryGameCanvas.init = (gameLayerManager, buffered) =>
  self.gameStateTimeHelper\setStartTimeTNT()
  self\setHighScoreSubmitted(false)
  self\setLayerManager(gameLayerManager)
  if not (buffered)
    BUFF_MESSAGE = 'XXX Not Buffering Causes Concurrency Issues XXX'
    self.logUtil\putF(BUFF_MESSAGE, self, self.commonStrings.CONSTRUCTOR)
  else
    error(require('java.lang.Exception').new('Buffering is disabled'), 0)
  self\setGameInputProcessor(Processor.getInstance())
  features = Features.getInstance()
  if features\isFeature(GameFeatureFactory.getInstance().CHEATING)
    self.isCheating = true
    self.cheatProcessor = CheatGameInputProcessor.new(self)
    self.gameKeyEventHandler\addListener(self.cheatProcessor)
  else
    self.isCheating = false
    self.cheatProcessor = NoPlayerGameInput.getInstance()
  self.realEndGameProcessor = EndGameProcessor.new(self)
  self\setEndGameProcessor(Processor.getInstance())
  self.realStartIntermissionProcessor = StartIntermissionProcessor.new(self)
  self.startIntermissionProcessor = Processor.getInstance()
  self\setEndGameStatePaintable(EndGamePaintable.new(self))
  self\setEndGamePaintable(NullPaintable.getInstance())
  self\setIntermissionPaintable(NullPaintable.getInstance())
  self\getStartIntermissionInterface()\setListener(self)
  return
do
  jm_fn_12 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager')) and type(java_a2) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'init', 2, jm_fn_12)
AllBinaryGameCanvas.notifyIntermission = (enable) =>
  if enable
    self.startIntermissionProcessor = self.realStartIntermissionProcessor
  else
    self.startIntermissionProcessor = Processor.getInstance()
  if enable
    self\setIntermissionPaintable(self\getStartIntermissionPaintable())
  else
    self\setIntermissionPaintable(NullPaintable.getInstance())
  return
do
  jm_fn_13 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'notifyIntermission', 1, jm_fn_13)
AllBinaryGameCanvas.mediaInit = =>
  ForcedLogUtil.log(self.commonStrings.NOT_IMPLEMENTED, self)
  return
java_overload(AllBinaryGameCanvas, 'mediaInit', 0)
AllBinaryGameCanvas.initConfigurable = (abeClientInformation) =>
  progressCanvas = ProgressCanvasFactory.getInstance()
  progressCanvas\addNormalPortion(50, 'Setting Configurables')
  GameInitializationUtil.getInstance()\initGame(abeClientInformation, self, self.gameInitializationInterfaceFactoryInterface)
  gameFeatureFactory = GameFeatureFactory.getInstance()
  changedGameFeatureListener = ChangedGameFeatureListener.getInstance()
  if changedGameFeatureListener\isChangedFeature(gameFeatureFactory.SOUND)
    features = Features.getInstance()
    self.logUtil\putF(tostring(StringMaker.new()\append('Sound Changing To: ')\appendboolean(features\isFeature(gameFeatureFactory.SOUND))), self, 'initConfigurable')
    self\mediaInit()
    changedGameFeatureListener\remove(gameFeatureFactory.SOUND)
  sensorFeatureFactory = SensorFeatureFactory.getInstance()
  if changedGameFeatureListener\isChangedFeature(sensorFeatureFactory.ORIENTATION_SENSORS) or changedGameFeatureListener\isChangedFeature(sensorFeatureFactory.NO_ORIENTATION) or changedGameFeatureListener\isChangedFeature(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)
    changedGameFeatureListener\remove(sensorFeatureFactory.NO_ORIENTATION)
    changedGameFeatureListener\remove(sensorFeatureFactory.ORIENTATION_SENSORS)
    changedGameFeatureListener\remove(sensorFeatureFactory.SIMULATED_ORIENTATION_SENSORS)
  resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance()
  self\loadResourceLoadingLevel(resourceLoadingLevelFactory.LOAD_GAME)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface'))
  java_overload(AllBinaryGameCanvas, 'initConfigurable', 1, jm_fn_14)
AllBinaryGameCanvas.initApp = (abeClientInformation) =>
  self\initConfigurable(abeClientInformation)
  self\processorInit()
  self.sensorGameUpdateProcessor\process(self.gameLayerManager)
  self.sensorGameUpdateProcessor\sendNotifications(self.gameLayerManager)
  self\initTouch()
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface'))
  java_overload(AllBinaryGameCanvas, 'initApp', 1, jm_fn_15)
AllBinaryGameCanvas.initTouch = =>
  gameInitializedEvent = GameInitializationUtil.getInstance().EVENT
  resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance()
  gameInitializedEvent\setResourceLoadingLevel(resourceLoadingLevelFactory.LOAD_TOUCH)
  GameInitializedEventHandler.getInstance()\fireEvent(gameInitializedEvent)
  self.touchButtonFactory\defaultList()
  self\updateTouch()
  self\postInitTouch()
  return
java_overload(AllBinaryGameCanvas, 'initTouch', 0)
AllBinaryGameCanvas.updateCurrentTouchInputFactory = (nextTouchInput) =>
  if not rawequal(nextTouchInput, self.currentTouchInputFactory)
    self.currentTouchInputFactory = nextTouchInput
    PreLogUtil.put(tostring(self.currentTouchInputFactory), self, self.gameInputStrings.UDPATE_CURRENT_TOUCH_INPUT_FACTORY)
    self.touchButtonFactory\toggle(self\isPaused(), self.currentTouchInputFactory\getList())
  return
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BaseTouchInput'))
  java_overload(AllBinaryGameCanvas, 'updateCurrentTouchInputFactory', 1, jm_fn_16)
AllBinaryGameCanvas.updateTouch = =>
  self.gameBehavior\updateTouch(self)
  return
java_overload(AllBinaryGameCanvas, 'updateTouch', 0)
AllBinaryGameCanvas.updateTouch2 = =>
  features = Features.getInstance()
  if features\isFeature(self.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)
    if rawequal(self.gameLayerManager\getGameInfo()\getCurrentLevel() - self\getStartLevel(), 1)
      self\setTouchPaintableP(NullPaintable.getInstance())
  return
java_overload(AllBinaryGameCanvas, 'updateTouch2', 0)
AllBinaryGameCanvas.postInitTouch = =>
  self\setTouchButtonsPaintable(TouchButtonsPaintableFactory.getInstance(self.gameLayerManager\getForegroundBasicColor()))
  self\updateScreenButtonPaintable()
  return
java_overload(AllBinaryGameCanvas, 'postInitTouch', 0)
AllBinaryGameCanvas.initCommands = (cmdListener) =>
  self\removeAllCommands()
  self\addCommands()
  self\setCommandListener(cmdListener)
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(AllBinaryGameCanvas, 'initCommands', 1, jm_fn_17)
AllBinaryGameCanvas.addCommands = =>
  gameCommandsFactory = GameCommandsFactory.getInstance()
  myCommandsFactory = MyCommandsFactory.getInstance()
  if not rawequal(DebugFactory.getInstance(), NoDebug.getInstance())
    self\addCommand(gameCommandsFactory.START_TRACE)
  self\addCommand(gameCommandsFactory.RESTART_COMMAND)
  self\addCommand(myCommandsFactory.PAUSE_COMMAND)
  self\addCommand(gameCommandsFactory.QUIT_COMMAND)
  isOverScan = OperatingSystemFactory.getInstance()\getOperatingSystemInstance()\isOverScan()
  if J2MEUtil.isHTML()
    nil
  elseif SWTUtil.isSWT
    nil
  elseif not (isOverScan)
    if TouchScreenFactory.getInstance()\isTouch() and InGameFeatures.new()\isAny()
      self\addCommand(InGameOptionsForm.DISPLAY)
    self\addCommand(gameCommandsFactory.SAVE)
    self\addCommand(gameCommandsFactory.DISPLAY_LOAD_FORM)
  return
java_overload(AllBinaryGameCanvas, 'addCommands', 0)
AllBinaryGameCanvas.itemStateChanged = (item) =>
  jm_fn_18 = ->
    itemLabel = item\getLabel()
    self.logUtil\putF(tostring(StringMaker.new()\append(self.commonLabels.ITEM_LABEL)\append(itemLabel)), self, 'itemStateChanged')
    if java_instanceof(item, ChoiceGroup)
      gameFeatureUtil = GameFeatureUtil.getInstance()
      if gameFeatureUtil\isExclusive(itemLabel)
        gameFeatureUtil\updateExclusiveForChoiceGroup(item)
      else
        gameFeatureUtil\updateMultiple(item)
    self.sensorGameUpdateProcessor\process(self.gameLayerManager)
    self\updateTouch()
    self\updateScreenButtonPaintable()
    self.sensorGameUpdateProcessor\sendNotifications(self.gameLayerManager)
    return
  try_ok, try_error, try_value = pcall(jm_fn_18)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'itemStateChanged', e)
  return
do
  jm_fn_19 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Item'))
  java_overload(AllBinaryGameCanvas, 'itemStateChanged', 1, jm_fn_19)
AllBinaryGameCanvas.updateScreenButtonPaintable = =>
  self.gameBehavior\updateScreenButtonPaintable(self)
  return
java_overload(AllBinaryGameCanvas, 'updateScreenButtonPaintable', 0)
AllBinaryGameCanvas.updateScreenButtonPaintable2 = =>
  features = Features.getInstance()
  if features\isFeature(self.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)
    self\setTouchPaintableP(self\getTouchButtonsPaintable())
    self\setStartLevel(self.gameLayerManager\getGameInfo()\getCurrentLevel())
  elseif features\isFeature(self.touchFeatureFactory.SHOW_SCREEN_BUTTONS)
    self\setTouchPaintableP(self\getTouchButtonsPaintable())
  elseif features\isFeature(self.touchFeatureFactory.HIDE_SCREEN_BUTTONS)
    self\setTouchPaintableP(NullPaintable.getInstance())
  else
    self\setTouchPaintableP(NullPaintable.getInstance())
  return
java_overload(AllBinaryGameCanvas, 'updateScreenButtonPaintable2', 0)
AllBinaryGameCanvas.getLayerManager = =>
  return self.gameLayerManager
java_overload(AllBinaryGameCanvas, 'getLayerManager', 0)
AllBinaryGameCanvas.setLayerManager = (layerManager) =>
  self.gameLayerManager = layerManager
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(AllBinaryGameCanvas, 'setLayerManager', 1, jm_fn_20)
AllBinaryGameCanvas.isGameOver = =>
  return self.gameOver
java_overload(AllBinaryGameCanvas, 'isGameOver', 0)
AllBinaryGameCanvas.setGameOver = (gameOver) =>
  self.gameOver = gameOver
  return
do
  jm_fn_21 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'setGameOver', 1, jm_fn_21)
AllBinaryGameCanvas.processGameOver = =>
  PreLogUtil.put(self.commonStrings.START, self, self.gameStrings.SET_GAME_OVER)
  self\setGameOver(true)
  self\removePauseCommand()
  self\setGameState(self.gameStateFactory.SHOW_END_RESULT_GAME_STATE)
  self\setEndGamePaintable(self\getEndGameStatePaintable())
  return
java_overload(AllBinaryGameCanvas, 'processGameOver', 0)
AllBinaryGameCanvas.isHighScoreSubmitted = =>
  return self.highScoreSubmitted
java_overload(AllBinaryGameCanvas, 'isHighScoreSubmitted', 0)
AllBinaryGameCanvas.setHighScoreSubmitted = (highScoreSubmitted) =>
  self.highScoreSubmitted = highScoreSubmitted
  if highScoreSubmitted
    self.highScoresHelper\setSelectedHighScores(NullHighScoresSingletonFactory.getInstance())
  self.logUtil\putF(tostring(StringMaker.new()\append('isHighScoreSubmitted: ')\appendboolean(highScoreSubmitted)), self, 'setHighScoreSubmitted')
  return
do
  jm_fn_22 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'setHighScoreSubmitted', 1, jm_fn_22)
AllBinaryGameCanvas.getGameState = =>
  return self.gameState
java_overload(AllBinaryGameCanvas, 'getGameState', 0)
AllBinaryGameCanvas.setGameState = (gameState) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(self.gameStrings.GAME_STATE)\append(self.stringUtil\toString(gameState))), self, self.gameStrings.SET_GAME_STATE)
  self.gameState = gameState
  self.gameStateTimeHelper\setStartTimeTNT()
  self\updateEndGameProcessor()
  self\updateGameKeyEventProcessor()
  self.gameBehavior\setGameState(self)
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameState'))
  java_overload(AllBinaryGameCanvas, 'setGameState', 1, jm_fn_23)
AllBinaryGameCanvas.updateGameState = =>
  gameAdState = self.gameAdStateFactory\getCurrentInstance()
  gameAdState\processAdState(self.gameState, self.gameLayerManager\getGameInfo()\getGameType())
  if not rawequal(self.gameState, self.gameStateFactory.PLAYING_GAME_STATE)
    gameAdState\processPageAdState()
  return
java_overload(AllBinaryGameCanvas, 'updateGameState', 0)
AllBinaryGameCanvas.updateGameKeyEventProcessor = =>
  if (not rawequal(self\getGameState(), self.gameStateFactory.PLAYING_GAME_STATE)) or self.isCheating
    nil
  else
    nil
  return
java_overload(AllBinaryGameCanvas, 'updateGameKeyEventProcessor', 0)
AllBinaryGameCanvas.removeAllGameKeyInputListenersOnBuild = =>
  self\removeAllGameKeyInputListeners()
  return
java_overload(AllBinaryGameCanvas, 'removeAllGameKeyInputListenersOnBuild', 0)
AllBinaryGameCanvas.removeAllGameKeyInputListeners = =>
  self.gameBehavior\removeAllGameKeyInputListeners(self)
  return
java_overload(AllBinaryGameCanvas, 'removeAllGameKeyInputListeners', 0)
AllBinaryGameCanvas.removeAllGameKeyInputListeners2 = =>
  self.logUtil\putF('Remove PlayerInput Listeners', self, 'removeAllGameKeyInputListeners')
  for index = self.localPlayerGameInputList\size() - 1, 0, -1
    playerGameInput = self.localPlayerGameInputList\get(index)
    self\removeKeyInputListener(playerGameInput)
    playerGameInput\removeNonAIInputGameKeyEvents()
  return
java_overload(AllBinaryGameCanvas, 'removeAllGameKeyInputListeners2', 0)
AllBinaryGameCanvas.removeKeyInputListener = (playerGameInput) =>
  self.gameKeyEventHandler\removeListener(playerGameInput)
  return
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PlayerGameInput'))
  java_overload(AllBinaryGameCanvas, 'removeKeyInputListener', 1, jm_fn_24)
AllBinaryGameCanvas.updateEndGameProcessor = =>
  self.gameBehavior\updateEndGameProcessor(self)
  return
java_overload(AllBinaryGameCanvas, 'updateEndGameProcessor', 0)
AllBinaryGameCanvas.updateEndGameProcessor2 = =>
  if rawequal(self\getGameState(), self.gameStateFactory.SHOW_END_RESULT_GAME_STATE) or rawequal(self\getGameState(), self.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE)
    self\setEndGameProcessor(self.realEndGameProcessor)
  else
    self\setEndGameProcessor(Processor.getInstance())
  return
java_overload(AllBinaryGameCanvas, 'updateEndGameProcessor2', 0)
AllBinaryGameCanvas.buildGameInit = (isPortion) =>
  return
do
  jm_fn_25 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'buildGameInit', 1, jm_fn_25)
AllBinaryGameCanvas.cleanupGame = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CLEANUP)
  progressCanvas = ProgressCanvasFactory.getInstance()
  progressCanvas\addNormalPortion(10, 'Cleaning Up')
  self.primaryPlayerQueue\clear()
  self.secondaryPlayerQueue\clear()
  GameLevelDisplayChangeEventListenersFactory.getInstance()\clear()
  return
java_overload(AllBinaryGameCanvas, 'cleanupGame', 0)
AllBinaryGameCanvas.loadResourceLoadingLevel = (resourceLoadingLevel) =>
  gameInitializedEvent = GameInitializationUtil.getInstance().EVENT
  gameInitializedEvent\setResourceLoadingLevel(resourceLoadingLevel)
  GameInitializedEventHandler.getInstance()\fireEvent(gameInitializedEvent)
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ResourceLoadingLevel'))
  java_overload(AllBinaryGameCanvas, 'loadResourceLoadingLevel', 1, jm_fn_26)
AllBinaryGameCanvas.loadResources = (level) =>
  gameInitializedEvent = GameInitializationUtil.getInstance().EVENT
  gameInitializedEvent\setLevel(level)
  GameInitializedEventHandler.getInstance()\fireEvent(gameInitializedEvent)
  return
do
  jm_fn_27 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameCanvas, 'loadResources', 1, jm_fn_27)
AllBinaryGameCanvas.updateColor = =>
  return
java_overload(AllBinaryGameCanvas, 'updateColor', 0)
AllBinaryGameCanvas.buildGame = (portion) =>
  self.screenCapture\endRecording()
  self.screenCapture\startRecording()
  progressCanvas = ProgressCanvasFactory.getInstance()
  features = Features.getInstance()
  progressCanvas\addNormalPortion(portion, 'Generic Build')
  self\removeAllGameKeyInputListenersOnBuild()
  self\updateTouch()
  progressCanvas\addNormalPortion(portion, 'High Scores')
  self.highScoresFactoryInterface\fetchHighScores(self.gameLayerManager\getGameInfo(), self.highScoresHelper)
  self\setHighScoresPaintable(NullPaintable.getInstance())
  progressCanvas\addNormalPortion(portion, 'Finishing.')
  self\getEndGameInfoP()\update(self\getLayerManager()\getGameInfo(), self)
  self.isSingleKeyRepeatableProcessing = features\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS)
  self\setGameOver(false)
  progressCanvas\addNormalPortion(portion, 'Finishing..')
  self\updateColor()
  self\getStartIntermissionPaintable()\update()
  if not (self\isRunningInAnotherThread())
    return
  progressCanvas\addNormalPortion(portion, 'Finishing...')
  if self\isMainCanvas() or (not (self\isInitialized()))
    if features\isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND)
      if not rawequal(self\getCustomCommandListener(), nil)
        progressCanvas\end_()
    else
      progressCanvas\end_()
    self\setInitialized(true)
  if rawequal(self\getCustomCommandListener(), NullCommandListener.NULL_COMMAND_LISTENER)
    self.logUtil\putF('Show Game Paintable in DemoCanvas Thread', self, self.BUILD_GAME)
    self.gameCanvasStartListener\showGamePaintable()
  else
    self.logUtil\putF('No GameCanvasStartListener', self, self.BUILD_GAME)
  self.colorFillPaintable\setBasicColorP(self.gameLayerManager\getBackgroundBasicColor())
  self.gameBehavior\buildGame(self)
  return
do
  jm_fn_28 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameCanvas, 'buildGame', 1, jm_fn_28)
AllBinaryGameCanvas.buildGame2 = =>
  PreLogUtil.put(tostring(StringMaker.new()\append(self.gameInputStrings.ENABLE_PLAYER_GAME_INPUTS)\appendint(self.localPlayerGameInputList\size())), self, self.BUILD_GAME)
  playerGameInput = nil
  for index = self.localPlayerGameInputList\size() - 1, 0, -1
    playerGameInput = self.localPlayerGameInputList\get(index)
    PreLogUtil.put(tostring(StringMaker.new()\append(self.gameInputStrings.ENABLE_PLAYER_GAME_INPUT)\append(tostring(playerGameInput))), self, self.BUILD_GAME)
    playerGameInput\removeNonAIInputGameKeyEvents()
    self\addKeyInputListener(playerGameInput)
  return
java_overload(AllBinaryGameCanvas, 'buildGame2', 0)
AllBinaryGameCanvas.addKeyInputListener = (playerGameInput) =>
  GameKeyEventHandler.getInstance()\addListenerForPlayer(playerGameInput, playerGameInput\getPlayerInputId())
  return
do
  jm_fn_29 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PlayerGameInput'))
  java_overload(AllBinaryGameCanvas, 'addKeyInputListener', 1, jm_fn_29)
AllBinaryGameCanvas.setGameCanvasStartListener = (gameCanvasStartListener) =>
  self.gameCanvasStartListener = gameCanvasStartListener
  return
do
  jm_fn_30 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DemoPaintableInterface'))
  java_overload(AllBinaryGameCanvas, 'setGameCanvasStartListener', 1, jm_fn_30)
AllBinaryGameCanvas.loadState = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.LOAD)
  hashtable = self\getLoadStateHashtable()
  if (not rawequal(hashtable, nil)) and hashtable\size() > 0
    levelAsString = hashtable\get(GameInfo.LEVEL_NAME)
    level = require('allbinary_java').number_value(tostring(levelAsString), 'intValue')
    gameInfo = self.gameLayerManager\getGameInfo()
    gameInfo\setCurrentLevel(level)
  return
java_overload(AllBinaryGameCanvas, 'loadState', 0)
AllBinaryGameCanvas.getLoadStateHashtable = =>
  self.logUtil\putF(tostring(StringMaker.new()\append(self.commonLabels.START_LABEL)\append(self.stringUtil\toString(self.hashtable))), self, 'getLoadStateHashtable')
  return self.hashtable
java_overload(AllBinaryGameCanvas, 'getLoadStateHashtable', 0)
AllBinaryGameCanvas.setLoadStateHashtable = (hashtable) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(self.commonLabels.START_LABEL)\append(self.stringUtil\toString(hashtable))), self, 'setLoadStateHashtable')
  self.hashtable = hashtable
  return
do
  jm_fn_31 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABHashtable'))
  java_overload(AllBinaryGameCanvas, 'setLoadStateHashtable', 1, jm_fn_31)
AllBinaryGameCanvas.getCurrentStateHashtable = =>
  hashtable = self.stdUtil\createHashtable()
  level = self.gameLayerManager\getGameInfo()\getCurrentLevel()
  hashtable\put(tostring(GameInfo.LEVEL_NAME), tostring(level))
  self.logUtil\putF(tostring(StringMaker.new()\append('End: ')\append(self.stringUtil\toString(hashtable))), self, 'getCurrentStateHashtable')
  return hashtable
java_overload(AllBinaryGameCanvas, 'getCurrentStateHashtable', 0)
AllBinaryGameCanvas.paintGameOver = (graphics) =>
  ForcedLogUtil.log(self.commonStrings.NOT_IMPLEMENTED, self)
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'paintGameOver', 1, jm_fn_32)
AllBinaryGameCanvas.draw = (graphics) =>
  self.colorFillPaintable\paint(graphics)
  self.basicSetColorUtil\setBasicColorP(graphics, self.gameLayerManager\getForegroundBasicColor())
  self.gameSpecificPaintable\paint(graphics)
  return
do
  jm_fn_33 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'draw', 1, jm_fn_33)
AllBinaryGameCanvas.clear = (graphics) =>
  self.colorFillPaintable\paint(graphics)
  return
do
  jm_fn_34 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'clear', 1, jm_fn_34)
AllBinaryGameCanvas.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  self.baseGameStatistics\nextRefresh()
  self\draw(graphics)
  self.menuPaintable\paint(graphics)
  self.progressPaintable\paint(graphics)
  return
do
  jm_fn_35 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'paint', 1, jm_fn_35)
AllBinaryGameCanvas.paintThreed = (graphics) =>
  return
do
  jm_fn_36 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'paintThreed', 1, jm_fn_36)
AllBinaryGameCanvas.processEndLevelIntermissionGameState = =>
  return
java_overload(AllBinaryGameCanvas, 'processEndLevelIntermissionGameState', 0)
AllBinaryGameCanvas.nonBotPaint = (graphics) =>
  self.endGamePaintable\paint(graphics)
  self.intermissionPaintable\paint(graphics)
  self\paintIntermission(graphics)
  self.touchPaintable\paint(graphics)
  return
do
  jm_fn_37 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'nonBotPaint', 1, jm_fn_37)
AllBinaryGameCanvas.paintIntermission = (graphics) =>
  return
do
  jm_fn_38 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'paintIntermission', 1, jm_fn_38)
AllBinaryGameCanvas.keyPressed = (keyCode) =>
  self\keyPressedByDevice(keyCode, 0)
  return
do
  jm_fn_39 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameCanvas, 'keyPressed', 1, jm_fn_39)
AllBinaryGameCanvas.keyReleased = (keyCode) =>
  self\keyReleasedByDevice(keyCode, 0)
  return
do
  jm_fn_40 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameCanvas, 'keyReleased', 1, jm_fn_40)
AllBinaryGameCanvas.keyRepeated = (keyCode) =>
  self\keyRepeatedByDevice(keyCode, 0)
  return
do
  jm_fn_41 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameCanvas, 'keyRepeated', 1, jm_fn_41)
AllBinaryGameCanvas.keyPressedByDevice = (keyCode, deviceId) =>
  self.inputProcessor\keyPressedByDevice(keyCode, deviceId)
  return
do
  jm_fn_42 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryGameCanvas, 'keyPressedByDevice', 2, jm_fn_42)
AllBinaryGameCanvas.keyRepeatedByDevice = (keyCode, deviceId) =>
  if self.isSingleKeyRepeatableProcessing
    self.inputProcessor\keyPressedByDevice(keyCode, deviceId)
  return
do
  jm_fn_43 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryGameCanvas, 'keyRepeatedByDevice', 2, jm_fn_43)
AllBinaryGameCanvas.keyReleasedByDevice = (keyCode, deviceId) =>
  self.inputProcessor\keyReleasedByDevice(self, keyCode, deviceId)
  return
do
  jm_fn_44 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryGameCanvas, 'keyReleasedByDevice', 2, jm_fn_44)
AllBinaryGameCanvas.handleRawKey = (keyCode, deviceId, repeated) =>
  return
do
  jm_fn_45 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'handleRawKey', 3, jm_fn_45)
AllBinaryGameCanvas.endProgress = (isProgress) =>
  portion = 30
  if isProgress and self\isMainCanvas()
    myCommandsFactory = MyCommandsFactory.getInstance()
    progressCanvas = ProgressCanvasFactory.getInstance()
    progressCanvas\start()
    self\getCustomCommandListener()\commandAction(myCommandsFactory.SET_DISPLAYABLE, progressCanvas)
    portion = 4
  return portion
do
  jm_fn_46 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'endProgress', 1, jm_fn_46)
AllBinaryGameCanvas.processPlayingGame = =>
  self.cheatProcessor\update()
  self.sensorGameUpdateProcessor\getInputSensor()\update()
  self.gameInputProcessor\process()
  self.gameLayerManager\process()
  self.startIntermissionProcessor\process()
  return
java_overload(AllBinaryGameCanvas, 'processPlayingGame', 0)
AllBinaryGameCanvas.threadInit = =>
  return
java_overload(AllBinaryGameCanvas, 'threadInit', 0)
AllBinaryGameCanvas.processGame = =>
  java_super(RunnableCanvas, 'process', 0)(self)
  if AllBinaryMediaManager.update()
    if not (self.primaryPlayerQueue\process())
      self.secondaryPlayerQueue\process()
  self.mainStateProcessor\process()
  self.menuInputProcessor\processInputList()
  self.endGameProcessor\process()
  self.baseGameStatistics\nextFrame()
  return
java_overload(AllBinaryGameCanvas, 'processGame', 0)
AllBinaryGameCanvas.notifyDonePainting = =>
  do
    self.threadObjectUtil\notifyObject(self)
  return
java_overload(AllBinaryGameCanvas, 'notifyDonePainting', 0)
AllBinaryGameCanvas.shouldWait = =>
  features = Features.getInstance()
  if AndroidUtil.isAndroid()
    nil
  elseif features\isFeature(self.openGLFeatureFactory.OPENGL_2D)
    nil
  else
    if features\isDefault(self.openGLFeatureFactory.OPENGL)
      openGLImageSpecificFactory = OpenGLImageSpecificFactory.getInstance()
      while openGLImageSpecificFactory.updating
        require('java.lang.Thread').sleep(self.YIELD_SLEEP)
  return
java_overload(AllBinaryGameCanvas, 'shouldWait', 0)
AllBinaryGameCanvas.run = =>
  jm_fn_47 = ->
    self.logUtil\putF(self.commonStrings.START_RUNNABLE, self, self.commonStrings.RUN)
    progressCanvas = ProgressCanvasFactory.getInstance()
    progressCanvas\addNormalPortion(50, 'Game Thread')
    self\setCurrentThread()
    self\setRunning(true)
    if rawequal(self\getCustomCommandListener(), NullCommandListener.NULL_COMMAND_LISTENER)
      require('java.lang.Thread').sleep(self.YIELD_SLEEP)
    self\shouldWait()
    self\threadInit()
    if rawequal(self\getCustomCommandListener(), NullCommandListener.NULL_COMMAND_LISTENER)
      require('java.lang.Thread').sleep(self.YIELD_SLEEP)
    self\open()
    gameAdState = self.gameAdStateFactory\getCurrentInstance()
    gameAdState\init()
    gameAdState\setGameIsReady(true)
    self.gameBehavior\run(self)
    self.logUtil\putF(self.commonStrings.END_RUNNABLE, self, self.commonStrings.RUN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_47)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  return
java_overload(AllBinaryGameCanvas, 'run', 0)
AllBinaryGameCanvas.run2 = =>
  features = Features.getInstance()
  if features\isDefault(self.openGLFeatureFactory.OPENGL_AS_GAME_THREAD) or J2MEUtil.isHTML()
    if features\isDefault(self.openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
      self.logUtil\putF(self.openGLFeatureFactory.OPENGL_AS_GAME_THREAD\getName(), self, self.commonStrings.RUN)
    if J2MEUtil.isHTML()
      self.logUtil\putF(GraphicsStrings.getInstance().HTML, self, self.commonStrings.RUN)
    currentDisplayableFactory = CurrentDisplayableFactory.getInstance()
    currentDisplayableFactory\setRunnable(self.gameRunnable)
    currentDisplayableFactory\setDisplayable(self)
    OpenGLThreadUtil.getInstance()\onResume()
  elseif features\isDefault(self.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)
    self.logUtil\putF(self.openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS\getName(), self, self.commonStrings.RUN)
    OpenGLThreadUtil.getInstance()\onResume()
    while self\isRunning()
      self\run3()
    self\end_()
  else
    self.logUtil\putF('this thread', self, self.commonStrings.RUN)
    while self\isRunning()
      self\run3()
    self\end_()
  return
java_overload(AllBinaryGameCanvas, 'run2', 0)
AllBinaryGameCanvas.run3 = =>
  self.loopTimeHelper\setStartTime(self.gameTickTimeDelayHelper\setStartTime())
  self.gameTickDisplayInfoSingleton\update()
  self\processGame()
  self\processLoopSleep()
  return
java_overload(AllBinaryGameCanvas, 'run3', 0)
AllBinaryGameCanvas.setRunning = (running) =>
  java_super(RunnableCanvas, 'setRunning', 1)(self, running)
  jm_fn_48 = ->
    features = Features.getInstance()
    if running
      nil
    else
      if features\isDefault(self.openGLFeatureFactory.OPENGL) or SWTUtil.isSWT
        if not rawequal(self.gameLayerManager\getGameInfo()\getGameType(), self.gameTypeFactory.BOT)
          currentDisplayableFactory = CurrentDisplayableFactory.getInstance()
          currentDisplayableFactory\clearRunnable()
        self\end_()
    return
  try_ok, try_error, try_value = pcall(jm_fn_48)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.SET_RUNNING, e)
  return
do
  jm_fn_49 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'setRunning', 1, jm_fn_49)
AllBinaryGameCanvas.end_ = =>
  self.screenCapture\endRecording()
  self.baseGameStatistics\add(tostring(StringMaker.new()\append(tostring(self.baseGameStatistics))\append(CommonSeps.getInstance().NEW_LINE)))
  self.baseGameStatistics\init()
  self.gameKeyEventHandler\removeListener(self.cheatProcessor)
  self\close()
  self\removeAllGameKeyInputListeners()
  self\endGameThread()
  return
java_overload(AllBinaryGameCanvas, 'end_', 0)
AllBinaryGameCanvas.endGameThread = =>
  DisplayChangeEventHandler.getInstance()\removeListener(self)
  GameLevelDisplayChangeEventListenersFactory.getInstance()\clear()
  gameAdState = self.gameAdStateFactory\getCurrentInstance()
  gameAdState\notPlayingAdState()
  return
java_overload(AllBinaryGameCanvas, 'endGameThread', 0)
AllBinaryGameCanvas.createHighScore = (score) =>
  gameInfo = self.gameLayerManager\getGameInfo()
  return HighScore.new(0, 'NONE', GameInfo.new(gameInfo\getGameType(), gameInfo\getGameMode(), PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, 0, 0), score)
do
  jm_fn_50 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameCanvas, 'createHighScore', 1, jm_fn_50)
AllBinaryGameCanvas.setHighScore = (abeClientInformation, name, score, autoSubmit, isLast) =>
  self.gameBehavior\setHighScore(abeClientInformation, self, name, score, autoSubmit, isLast)
  return
do
  jm_fn_51 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface')) and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number' and type(java_a4) == 'boolean' and type(java_a5) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'setHighScore', 5, jm_fn_51)
AllBinaryGameCanvas.setHighScore2 = (abeClientInformation, name, score, autoSubmit, isLast) =>
  highScore = self\createHighScore(score)
  textBox = HighScoreTextBox.new(self.highScoresFactoryInterface, self.highScoresHelper, abeClientInformation, self.gameLayerManager\getGameInfo(), self\getCustomCommandListener(), name, highScore, self.gameLayerManager\getBackgroundBasicColor(), self.gameLayerManager\getForegroundBasicColor())
  if isLast
    self\getCustomCommandListener()\commandAction(GameCommandsFactory.getInstance().SET_MENU_DISPLAYABLE, textBox)
  if autoSubmit
    SecondaryThreadPool.getInstance()\runTask(SaveHighScoreRunnable.new(isLast, textBox))
  return
do
  jm_fn_52 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface')) and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number' and type(java_a4) == 'boolean' and type(java_a5) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'setHighScore2', 5, jm_fn_52)
AllBinaryGameCanvas.getGameStateTimeHelper = =>
  return self.gameStateTimeHelper
java_overload(AllBinaryGameCanvas, 'getGameStateTimeHelper', 0)
AllBinaryGameCanvas.setInitialized = (initialized) =>
  self.initialized = initialized
  return
do
  jm_fn_53 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'setInitialized', 1, jm_fn_53)
AllBinaryGameCanvas.isInitialized = =>
  return self.initialized
java_overload(AllBinaryGameCanvas, 'isInitialized', 0)
AllBinaryGameCanvas.getSourceId = =>
  return AllBinaryGameCanvas.id
java_overload(AllBinaryGameCanvas, 'getSourceId', 0)
AllBinaryGameCanvas.setProgressPaintable = (paintable) =>
  self.progressPaintable = paintable
  return
do
  jm_fn_54 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PaintableInterface'))
  java_overload(AllBinaryGameCanvas, 'setProgressPaintable', 1, jm_fn_54)
AllBinaryGameCanvas.getStartIntermissionInterface = =>
  return self.startIntermissionInterface
java_overload(AllBinaryGameCanvas, 'getStartIntermissionInterface', 0)
AllBinaryGameCanvas.getEndLevelIntermissionInterface = =>
  return self.endLevelIntermissionInterface
java_overload(AllBinaryGameCanvas, 'getEndLevelIntermissionInterface', 0)
AllBinaryGameCanvas.setTouchPaintableP = (paintable) =>
  self.touchPaintable = paintable
  return
do
  jm_fn_55 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setTouchPaintableP', 1, jm_fn_55)
AllBinaryGameCanvas.getTouchPaintableP = =>
  return self.touchPaintable
java_overload(AllBinaryGameCanvas, 'getTouchPaintableP', 0)
AllBinaryGameCanvas.setEndGamePaintable = (endGamePaintable) =>
  self.endGamePaintable = endGamePaintable
  return
do
  jm_fn_56 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setEndGamePaintable', 1, jm_fn_56)
AllBinaryGameCanvas.getEndGamePaintable = =>
  return self.endGamePaintable
java_overload(AllBinaryGameCanvas, 'getEndGamePaintable', 0)
AllBinaryGameCanvas.setIntermissionPaintable = (intermissionPaintable) =>
  self.intermissionPaintable = intermissionPaintable
  return
do
  jm_fn_57 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setIntermissionPaintable', 1, jm_fn_57)
AllBinaryGameCanvas.getIntermissionPaintable = =>
  return self.intermissionPaintable
java_overload(AllBinaryGameCanvas, 'getIntermissionPaintable', 0)
AllBinaryGameCanvas.getEndGameInfoP = =>
  return self.endGameInfo
java_overload(AllBinaryGameCanvas, 'getEndGameInfoP', 0)
AllBinaryGameCanvas.setHighScoresPaintable = (highScoresPaintable) =>
  self.highScoresPaintable = highScoresPaintable
  return
do
  jm_fn_58 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setHighScoresPaintable', 1, jm_fn_58)
AllBinaryGameCanvas.getHighScoresPaintable = =>
  return self.highScoresPaintable
java_overload(AllBinaryGameCanvas, 'getHighScoresPaintable', 0)
AllBinaryGameCanvas.getRealHighScoresPaintable = =>
  return self.realHighScoresPaintable
java_overload(AllBinaryGameCanvas, 'getRealHighScoresPaintable', 0)
AllBinaryGameCanvas.clearPlayerGameInputList = =>
  playerGameInput = nil
  for index = self.localPlayerGameInputList\size() - 1, 0, -1
    playerGameInput = self.localPlayerGameInputList\get(index)
    self.gameKeyEventHandler\removeListener(playerGameInput)
  self.localPlayerGameInputList\clear()
  return
java_overload(AllBinaryGameCanvas, 'clearPlayerGameInputList', 0)
AllBinaryGameCanvas.addPlayerGameInput = (playerGameInput) =>
  self.localPlayerGameInputList\add(playerGameInput)
  return
do
  jm_fn_59 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PlayerGameInput'))
  java_overload(AllBinaryGameCanvas, 'addPlayerGameInput', 1, jm_fn_59)
AllBinaryGameCanvas.setMenuInputProcessor = (menuInputProcessor) =>
  self.menuInputProcessor = menuInputProcessor
  return
do
  jm_fn_60 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicMenuInputProcessor'))
  java_overload(AllBinaryGameCanvas, 'setMenuInputProcessor', 1, jm_fn_60)
AllBinaryGameCanvas.getMenuInputProcessor = =>
  return self.menuInputProcessor
java_overload(AllBinaryGameCanvas, 'getMenuInputProcessor', 0)
AllBinaryGameCanvas.getMenuForm = =>
  return self.menuForm
java_overload(AllBinaryGameCanvas, 'getMenuForm', 0)
AllBinaryGameCanvas.setMenuForm = (menuForm) =>
  self.menuForm = menuForm
  return
do
  jm_fn_61 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ScrollSelectionForm'))
  java_overload(AllBinaryGameCanvas, 'setMenuForm', 1, jm_fn_61)
AllBinaryGameCanvas.getStartLevel = =>
  return self.startLevel
java_overload(AllBinaryGameCanvas, 'getStartLevel', 0)
AllBinaryGameCanvas.setStartLevel = (startLevel) =>
  self.startLevel = startLevel
  return
do
  jm_fn_62 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameCanvas, 'setStartLevel', 1, jm_fn_62)
AllBinaryGameCanvas.setTouchButtonsPaintable = (touchButtonsPaintable) =>
  self.touchButtonsPaintable = touchButtonsPaintable
  return
do
  jm_fn_63 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setTouchButtonsPaintable', 1, jm_fn_63)
AllBinaryGameCanvas.getTouchButtonsPaintable = =>
  return self.touchButtonsPaintable
java_overload(AllBinaryGameCanvas, 'getTouchButtonsPaintable', 0)
AllBinaryGameCanvas.setGameInputProcessor = (gameInputProcessor) =>
  self.gameInputProcessor = gameInputProcessor
  return
do
  jm_fn_64 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Processor'))
  java_overload(AllBinaryGameCanvas, 'setGameInputProcessor', 1, jm_fn_64)
AllBinaryGameCanvas.getGameInputProcessor = =>
  return self.gameInputProcessor
java_overload(AllBinaryGameCanvas, 'getGameInputProcessor', 0)
AllBinaryGameCanvas.setEndGameProcessor = (endGameProcessor) =>
  self.endGameProcessor = endGameProcessor
  return
do
  jm_fn_65 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Processor'))
  java_overload(AllBinaryGameCanvas, 'setEndGameProcessor', 1, jm_fn_65)
AllBinaryGameCanvas.getEndGameProcessor = =>
  return self.endGameProcessor
java_overload(AllBinaryGameCanvas, 'getEndGameProcessor', 0)
AllBinaryGameCanvas.setEndGameStatePaintable = (endGameStatePaintable) =>
  self.endGameStatePaintable = endGameStatePaintable
  return
do
  jm_fn_66 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setEndGameStatePaintable', 1, jm_fn_66)
AllBinaryGameCanvas.getEndGameStatePaintable = =>
  return self.endGameStatePaintable
java_overload(AllBinaryGameCanvas, 'getEndGameStatePaintable', 0)
AllBinaryGameCanvas.setNonBotPaintableP = (nonBotPaintable) =>
  self.nonBotPaintable = nonBotPaintable
  return
do
  jm_fn_67 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setNonBotPaintableP', 1, jm_fn_67)
AllBinaryGameCanvas.getNonBotPaintableP = =>
  return self.nonBotPaintable
java_overload(AllBinaryGameCanvas, 'getNonBotPaintableP', 0)
AllBinaryGameCanvas.setStartIntermissionPaintable = (startIntermissionPaintable) =>
  self.startIntermissionPaintable = startIntermissionPaintable
  return
do
  jm_fn_68 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'InitUpdatePaintable'))
  java_overload(AllBinaryGameCanvas, 'setStartIntermissionPaintable', 1, jm_fn_68)
AllBinaryGameCanvas.getStartIntermissionPaintable = =>
  return self.startIntermissionPaintable
java_overload(AllBinaryGameCanvas, 'getStartIntermissionPaintable', 0)
AllBinaryGameCanvas.setMainStateProcessor = (mainStateProcessor) =>
  self.mainStateProcessor = mainStateProcessor
  return
do
  jm_fn_69 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Processor'))
  java_overload(AllBinaryGameCanvas, 'setMainStateProcessor', 1, jm_fn_69)
AllBinaryGameCanvas.getMainStateProcessor = =>
  return self.mainStateProcessor
java_overload(AllBinaryGameCanvas, 'getMainStateProcessor', 0)
AllBinaryGameCanvas.setProcessGameProcessor = (processGameProcessor) =>
  self.processGameProcessor = processGameProcessor
  return
do
  jm_fn_70 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Processor'))
  java_overload(AllBinaryGameCanvas, 'setProcessGameProcessor', 1, jm_fn_70)
AllBinaryGameCanvas.getProcessGameProcessor = =>
  return self.processGameProcessor
java_overload(AllBinaryGameCanvas, 'getProcessGameProcessor', 0)
AllBinaryGameCanvas.setOpenMenuPaintable = (openMenuPaintable) =>
  self.openMenuPaintable = openMenuPaintable
  return
do
  jm_fn_71 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setOpenMenuPaintable', 1, jm_fn_71)
AllBinaryGameCanvas.getOpenMenuPaintable = =>
  return self.openMenuPaintable
java_overload(AllBinaryGameCanvas, 'getOpenMenuPaintable', 0)
AllBinaryGameCanvas.setPopupMenuInputProcessor = (popupMenuInputProcessor) =>
  self.popupMenuInputProcessor = popupMenuInputProcessor
  return
do
  jm_fn_72 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicMenuInputProcessor'))
  java_overload(AllBinaryGameCanvas, 'setPopupMenuInputProcessor', 1, jm_fn_72)
AllBinaryGameCanvas.getPopupMenuInputProcessor = =>
  return self.popupMenuInputProcessor
java_overload(AllBinaryGameCanvas, 'getPopupMenuInputProcessor', 0)
AllBinaryGameCanvas.getSensorGameUpdateProcessor = =>
  return self.sensorGameUpdateProcessor
java_overload(AllBinaryGameCanvas, 'getSensorGameUpdateProcessor', 0)
AllBinaryGameCanvas.getRawGameInputProcessor = =>
  return self.rawGameInputProcessor
java_overload(AllBinaryGameCanvas, 'getRawGameInputProcessor', 0)
AllBinaryGameCanvas.getRawInputProcessor = =>
  return self.rawInputProcessor
java_overload(AllBinaryGameCanvas, 'getRawInputProcessor', 0)
AllBinaryGameCanvas.setInputProcessor = (inputProcessor) =>
  self.inputProcessor = inputProcessor
  return
do
  jm_fn_73 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'InputProcessor'))
  java_overload(AllBinaryGameCanvas, 'setInputProcessor', 1, jm_fn_73)
AllBinaryGameCanvas.getInputProcessor = =>
  return self.inputProcessor
java_overload(AllBinaryGameCanvas, 'getInputProcessor', 0)
AllBinaryGameCanvas.setMenuPaintable = (menuPaintable) =>
  self.menuPaintable = menuPaintable
  return
do
  jm_fn_74 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setMenuPaintable', 1, jm_fn_74)
AllBinaryGameCanvas.getMenuPaintable = =>
  return self.menuPaintable
java_overload(AllBinaryGameCanvas, 'getMenuPaintable', 0)
AllBinaryGameCanvas.setFormPaintable = (formPaintable) =>
  self.formPaintable = formPaintable
  return
do
  jm_fn_75 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setFormPaintable', 1, jm_fn_75)
AllBinaryGameCanvas.getFormPaintable = =>
  return self.formPaintable
java_overload(AllBinaryGameCanvas, 'getFormPaintable', 0)
AllBinaryGameCanvas.setGameSpecificPaintableP = (gameSpecificPaintable) =>
  self.gameSpecificPaintable = gameSpecificPaintable
  return
do
  jm_fn_76 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setGameSpecificPaintableP', 1, jm_fn_76)
AllBinaryGameCanvas.getGameSpecificPaintableP = =>
  return self.gameSpecificPaintable
java_overload(AllBinaryGameCanvas, 'getGameSpecificPaintableP', 0)
AllBinaryGameCanvas.isSingleThread = =>
  return OpenGLFeatureUtil.getInstance()\isAnyThreed() or SWTUtil.isSWT
java_overload(AllBinaryGameCanvas, 'isSingleThread', 0)
AllBinaryGameCanvas.isRunningInAnotherThread = =>
  features = Features.getInstance()
  openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
  if features\isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
    return true
  else
    return self\isRunning()
  return
java_overload(AllBinaryGameCanvas, 'isRunningInAnotherThread', 0)
AllBinaryGameCanvas.getType = =>
  return AllBinaryGameCanvas.TYPE
java_overload(AllBinaryGameCanvas, 'getType', 0)
AllBinaryGameCanvas.getTitle = =>
  return java_super(RunnableCanvas, 'getTitle', 0)(self)
java_overload(AllBinaryGameCanvas, 'getTitle', 0)
AllBinaryGameCanvas.isPaused = =>
  return java_super(RunnableCanvas, 'isPaused', 0)(self)
java_overload(AllBinaryGameCanvas, 'isPaused', 0)
AllBinaryGameCanvas.id = 0
AllBinaryGameCanvas.TYPE = 2
return AllBinaryGameCanvas

