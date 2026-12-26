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
  self.gameTickTimeDelayHelper_pAllBinaryGameCanvas = GameTickTimeDelayHelperFactory.getInstance()
  self.gameTickDisplayInfoSingleton_pAllBinaryGameCanvas = GameTickDisplayInfoSingleton.getInstance()
  self.gameRunnable = GameCanvasRunnable.new(self)
  self.gamePauseRunnable = GameCanvasPauseRunnable.new(self)
  self.formUtil = FormUtil.getInstance()
  self.myFormUtil = MyFormUtil.getInstance()
  self.updateMyFontProcessor_pAllBinaryGameCanvas = UpdateMyFontProcessor.new(self)
  self.myFontProcessor_pAllBinaryGameCanvas = self.updateMyFontProcessor_pAllBinaryGameCanvas
  self.gameSpecificPaintable = NullPaintable.getInstance()
  self.sensorGameUpdateProcessor_pAllBinaryGameCanvas = SingleSensorGameUpdateProcessor.new()
  self.endGameInfo = EndGameInfo.new()
  self.startIntermissionInterface_pAllBinaryGameCanvas = Intermission.new()
  self.endLevelIntermissionInterface_pAllBinaryGameCanvas = Intermission.new()
  self.gameLayerManager = AllBinaryGameLayerManager.getNullInstance()
  self.gameState_pAllBinaryGameCanvas = self.gameStateFactory.NO_GAME_STATE
  if self.gameOver_pAllBinaryGameCanvas == nil
    self.gameOver_pAllBinaryGameCanvas = false
  if self.initialized_pAllBinaryGameCanvas == nil
    self.initialized_pAllBinaryGameCanvas = false
  self.gameStateTimeHelper_pAllBinaryGameCanvas = TimeDelayHelper.new(0)
  if self.highScoresHelper == nil
    self.highScoresHelper = nil
  if self.highScoreSubmitted_pAllBinaryGameCanvas == nil
    self.highScoreSubmitted_pAllBinaryGameCanvas = false
  self.realHighScoresPaintable_pAllBinaryGameCanvas = HighScoresPaintable.new()
  self.highScoresPaintable_pAllBinaryGameCanvas = NullPaintable.getInstance()
  self.localPlayerGameInputList_pAllBinaryGameCanvas = BasicArrayListD.new()
  if self.isCheating_pAllBinaryGameCanvas == nil
    self.isCheating_pAllBinaryGameCanvas = false
  self.hashtable_pAllBinaryGameCanvas = self.stdUtil.NULL_TABLE
  if self.isSingleKeyRepeatableProcessing_pAllBinaryGameCanvas == nil
    self.isSingleKeyRepeatableProcessing_pAllBinaryGameCanvas = false
  self.gameInitializationInterfaceFactoryInterface_pAllBinaryGameCanvas = BasicBuildGameInitializerFactory.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY
  self.touchButtonsPaintable_pAllBinaryGameCanvas = NullPaintable.getInstance()
  self.touchPaintable = NullPaintable.getInstance()
  self.cheatProcessor_pAllBinaryGameCanvas = NoPlayerGameInput.getInstance()
  self.gameInputProcessor_pAllBinaryGameCanvas = Processor.getInstance()
  self.endGameProcessor_pAllBinaryGameCanvas = Processor.getInstance()
  self.realEndGameProcessor_pAllBinaryGameCanvas = Processor.getInstance()
  self.startIntermissionProcessor_pAllBinaryGameCanvas = Processor.getInstance()
  self.realStartIntermissionProcessor_pAllBinaryGameCanvas = Processor.getInstance()
  self.endGamePaintable_pAllBinaryGameCanvas = NullPaintable.getInstance()
  self.endGameStatePaintable_pAllBinaryGameCanvas = NullPaintable.getInstance()
  self.nonBotPaintable = NullPaintable.getInstance()
  self.intermissionPaintable_pAllBinaryGameCanvas = NullPaintable.getInstance()
  self.startIntermissionPaintable_pAllBinaryGameCanvas = NullInitUpdatePaintable.getInstance()
  self.mainStateProcessor_pAllBinaryGameCanvas = Processor.getInstance()
  self.processGameProcessor_pAllBinaryGameCanvas = Processor.getInstance()
  if self.highScoresFactoryInterface_pAllBinaryGameCanvas == nil
    self.highScoresFactoryInterface_pAllBinaryGameCanvas = nil
  if self.startLevel_pAllBinaryGameCanvas == nil
    self.startLevel_pAllBinaryGameCanvas = 0
  self.mainMenuInputProcessor_pAllBinaryGameCanvas = NoMenuInputProcessor.getInstance()
  self.popupMenuInputProcessor_pAllBinaryGameCanvas = NoMenuInputProcessor.getInstance()
  self.menuInputProcessor_pAllBinaryGameCanvas = NoMenuInputProcessor.getInstance()
  self.menuForm_pAllBinaryGameCanvas = ScrollSelectionForm.getNullScrollSelectionForm()
  self.formPaintable_pAllBinaryGameCanvas = NullPaintable.getInstance()
  self.openMenuPaintable_pAllBinaryGameCanvas = NullPaintable.getInstance()
  self.menuPaintable_pAllBinaryGameCanvas = NullPaintable.getInstance()
  self.currentTouchInputFactory_pAllBinaryGameCanvas = NoButtonsTouchInputFactory.getInstance()
  self.colorFillPaintable = ColorFillPaintableFactory.getInstance()\getInstance(self.basicColorFactory.BLACK, true)
  self.baseGameStatistics_pAllBinaryGameCanvas = GameStatisticsFactory.getInstance()
  self.primaryPlayerQueue_pAllBinaryGameCanvas = PrimaryPlayerQueueFactory.getInstance()
  self.secondaryPlayerQueue_pAllBinaryGameCanvas = SecondaryPlayerQueueFactory.getInstance()
  self.BUILD_GAME = 'buildGame'
  self.gameTypeFactory = GameTypeFactory.getInstance()
  self.screenCapture = ScreenCaptureFactory.getInstance()
  self.basicMotionGesturesHandler_pAllBinaryGameCanvas = BasicMotionGesturesHandler.getInstance()
  self.gameKeyEventHandler_pAllBinaryGameCanvas = GameKeyEventHandler.getInstance()
  if self.gameBehavior_pAllBinaryGameCanvas == nil
    self.gameBehavior_pAllBinaryGameCanvas = nil
  if self.menuBehavior_pAllBinaryGameCanvas == nil
    self.menuBehavior_pAllBinaryGameCanvas = nil
  self.progressPaintable_pAllBinaryGameCanvas = ProgressCanvasFactory.getLazyInstance()
  if self.fontHeightP == nil
    self.fontHeightP = 0
  self.gameCanvasStartListener_pAllBinaryGameCanvas = NullDemoPaintable.NULL_DEMO_PAINTABLE
  self.rawGameInputProcessor_pAllBinaryGameCanvas = GameCanvasInputProcessor.new(self)
  self.rawInputProcessor_pAllBinaryGameCanvas = FormInputProcessor.new(self)
  self.inputProcessor_pAllBinaryGameCanvas = self\getRawGameInputProcessor()
  self.YIELD_SLEEP_pAllBinaryGameCanvas = 100
  return
AllBinaryGameCanvas._jinit = (self, commandListener, gameLayerManager, highScoresFactoryInterface, gameInitializationInterfaceFactoryInterface, buffered) ->
  java_super_init(RunnableCanvas, self, commandListener, CanvasStrings.getInstance().EMPTY_CHILD_NAME_LIST, true)
  AllBinaryGameCanvas._init_fields(self)
  self.highScoresHelper = highScoresFactoryInterface\createHighScoresHelper()
  self.gameInitializationInterfaceFactoryInterface_pAllBinaryGameCanvas = gameInitializationInterfaceFactoryInterface
  self\init(gameLayerManager, buffered)
  self.highScoresFactoryInterface_pAllBinaryGameCanvas = highScoresFactoryInterface
  if rawequal(self.gameLayerManager\getGameInfo()\getGameType(), self.gameTypeFactory.BOT) or rawequal(self.gameLayerManager\getGameInfo()\getGameType(), self.gameTypeFactory.NONE)
    self.gameBehavior_pAllBinaryGameCanvas = DemoGameBehavior.getInstance()
    self.menuBehavior_pAllBinaryGameCanvas = BaseMenuBehavior.getInstance()
  else
    self.gameBehavior_pAllBinaryGameCanvas = BaseGameBehavior.getInstance()
    self.menuBehavior_pAllBinaryGameCanvas = self\getInGameMenuBehavior()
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
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings.START)\append(self.canvasStrings.FD_WIDTH)\appendint(MyFontProcessor.defaultCharWidth(font))\append(self.canvasStrings.FD_HEIGHT)\appendint(font\getHeight())), self, self.canvasStrings.UPDATE_MEASUREMENT)
    self.fontHeightP = font\getHeight()
    self.myFormUtil\updateMeasurement(graphics)
    popupMenuRectangle = self.myFormUtil\getPopupMenuRectangle()
    basicPopupMenuPaintable = (self\getOpenMenuPaintable())
    basicPopupMenuPaintable\init(popupMenuRectangle)
    if not rawequal(self\getPopupMenuInputProcessor(), NoMenuInputProcessor.getInstance())
      popupMenuInputProcessor = (self\getPopupMenuInputProcessor())
      popupMenuInputProcessor\init(popupMenuRectangle)
    self.myFontProcessor_pAllBinaryGameCanvas = MyFontProcessor.getInstance()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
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
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'updateMeasurement', 1, jm_fn_5, 'ClassOrInterfaceType:Graphics')
AllBinaryGameCanvas.getInGameMenuBehavior = =>
  return InGameMenuBehavior.getInstance()
java_overload(AllBinaryGameCanvas, 'getInGameMenuBehavior', 0, nil, '')
AllBinaryGameCanvas.setCurrentThread = =>
  if J2MEUtil.isHTML()
    java_super(RunnableCanvas, 'setCurrentThreadFake', 0)(self)
  else
    java_super(RunnableCanvas, 'setCurrentThread', 0)(self)
  return
java_overload(AllBinaryGameCanvas, 'setCurrentThread', 0, nil, '')
AllBinaryGameCanvas.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(AllBinaryGameCanvas, 'onEvent', 1, jm_fn_6, 'ClassOrInterfaceType:AllBinaryEventObject')
AllBinaryGameCanvas.onDisplayChangeEvent = (displayChangeEvent) =>
  jm_fn_7 = ->
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings.START)\append(require('allbinary_java').to_string(DisplayInfoSingleton.getInstance()))), self, self.canvasStrings.UPDATE_MEASUREMENT)
    self.myFontProcessor_pAllBinaryGameCanvas = self.updateMyFontProcessor_pAllBinaryGameCanvas
    self.menuBehavior_pAllBinaryGameCanvas\onDisplayChangeEvent(self, displayChangeEvent)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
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
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DisplayChangeEvent'))
  java_overload(AllBinaryGameCanvas, 'onDisplayChangeEvent', 1, jm_fn_8, 'ClassOrInterfaceType:DisplayChangeEvent')
AllBinaryGameCanvas.updateMenuFromEvent = (displayChangeEvent) =>
  formType = FormTypeFactory.getInstance()\getFormType()
  rectangle = self.formUtil\createFormRectangle()
  self.menuForm_pAllBinaryGameCanvas\init(rectangle, formType)
  if not rawequal(self.currentTouchInputFactory_pAllBinaryGameCanvas, NoButtonsTouchInputFactory.getInstance())
    self.touchButtonFactory\toggle(self\isPaused(), self.currentTouchInputFactory_pAllBinaryGameCanvas\getList())
  self.myFontProcessor_pAllBinaryGameCanvas = self.updateMyFontProcessor_pAllBinaryGameCanvas
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DisplayChangeEvent'))
  java_overload(AllBinaryGameCanvas, 'updateMenuFromEvent', 1, jm_fn_9, 'ClassOrInterfaceType:DisplayChangeEvent')
AllBinaryGameCanvas.processSleep = =>
  java_super(RunnableCanvas, 'processSleep', 0)(self)
  if AllBinaryMediaManager.update()
    if not (self.primaryPlayerQueue_pAllBinaryGameCanvas\process())
      self.secondaryPlayerQueue_pAllBinaryGameCanvas\process()
  if not rawequal(self.menuInputProcessor_pAllBinaryGameCanvas\processInputList(), -(1))
    self.runnableCanvasRefreshHelper\process()
  return
java_overload(AllBinaryGameCanvas, 'processSleep', 0, nil, '')
AllBinaryGameCanvas.initPopupMenu = =>
  if rawequal(self.popupMenuInputProcessor_pAllBinaryGameCanvas, NoMenuInputProcessor.getInstance())
    features = Features.getInstance()
    popupMenuRectangle = self.myFormUtil\getPopupMenuRectangle()
    if features\isFeature(self.touchFeatureFactory.TOUCH_ENABLED)
      self\setOpenMenuPaintable(BasicPopupMenuPaintable.new(popupMenuRectangle, self.gameLayerManager\getBackgroundBasicColor(), self.gameLayerManager\getForegroundBasicColor()))
      self\setPopupMenuInputProcessor(PopupMenuInputProcessor.new(BasicArrayListD.new(), -(1), self, popupMenuRectangle))
  else
    nil
  return
java_overload(AllBinaryGameCanvas, 'initPopupMenu', 0, nil, '')
AllBinaryGameCanvas.initMenu = =>
  jm_fn_10 = ->
    self.menuBehavior_pAllBinaryGameCanvas\initMenu(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'initMenu', e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(AllBinaryGameCanvas, 'initMenu', 0, nil, '')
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
    self.mainMenuInputProcessor_pAllBinaryGameCanvas = PopupCommandFormInputProcessor.new(BasicArrayListD.new(), -(1), self, scrollSelectionForm, self\getPopupMenuInputProcessor())
  else
    nil
  self\setMenuInputProcessor(self\getPopupMenuInputProcessor())
  if not rawequal(scrollSelectionForm, ScrollSelectionFormNoneFactory.getInstance())
    self\setFormPaintable(FormPaintable.new(scrollSelectionForm))
  else
    nil
  self\closeMenu()
  return
java_overload(AllBinaryGameCanvas, 'initMenu2', 0, nil, '')
AllBinaryGameCanvas.updateMenu = =>
  jm_fn_11 = ->
    self.menuBehavior_pAllBinaryGameCanvas\updateMenu(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'initMenu', e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(AllBinaryGameCanvas, 'updateMenu', 0, nil, '')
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
java_overload(AllBinaryGameCanvas, 'updateMenu2', 0, nil, '')
AllBinaryGameCanvas.pause = =>
  self.gameBehavior_pAllBinaryGameCanvas\pause(self)
  self\closeMenu()
  java_super(RunnableCanvas, 'pause', 0)(self)
  self.touchButtonFactory\toggle(self\isPaused(), BasicArrayListUtil.getInstance()\getImmutableInstance())
  self.tsUtil\gc()
  return
java_overload(AllBinaryGameCanvas, 'pause', 0, nil, '')
AllBinaryGameCanvas.unPause = =>
  self.logUtil\putF(self.commonStrings.START, self, self.gameStrings.UNPAUSE)
  self\closeMenu()
  self.tsUtil\gc()
  java_super(RunnableCanvas, 'unPause', 0)(self)
  self.touchButtonFactory\toggle(self\isPaused(), BasicArrayListUtil.getInstance()\getImmutableInstance())
  self.gameBehavior_pAllBinaryGameCanvas\unPause(self)
  return
java_overload(AllBinaryGameCanvas, 'unPause', 0, nil, '')
AllBinaryGameCanvas.isPausable = =>
  if rawequal(CurrentDisplayableFactory.getInstance()\getUsedRunnable(), NullWaitGameRunnable.getInstance())
    return true
  else
    return false
  return
java_overload(AllBinaryGameCanvas, 'isPausable', 0, nil, '')
AllBinaryGameCanvas.popupMenu = =>
  self.menuBehavior_pAllBinaryGameCanvas\popupMenu(self)
  return
java_overload(AllBinaryGameCanvas, 'popupMenu', 0, nil, '')
AllBinaryGameCanvas.popupMenu2 = =>
  self.primaryPlayerQueue_pAllBinaryGameCanvas\add(SelectSound.getInstance())
  self\setMenuPaintable(self\getFormPaintable())
  self\setMenuInputProcessor(self.mainMenuInputProcessor_pAllBinaryGameCanvas)
  self.basicMotionGesturesHandler_pAllBinaryGameCanvas\addListenerInterface(self.mainMenuInputProcessor_pAllBinaryGameCanvas)
  self.gameKeyEventHandler_pAllBinaryGameCanvas\addListener(self.mainMenuInputProcessor_pAllBinaryGameCanvas)
  return
java_overload(AllBinaryGameCanvas, 'popupMenu2', 0, nil, '')
AllBinaryGameCanvas.toggleMenu = =>
  self.logUtil\putF(self.commonStrings.START, self, self.gameStrings.TOGGLE_MENU)
  if rawequal(self\getMenuPaintable(), self\getOpenMenuPaintable())
    self\pause()
    self\updateMenu()
    self\popupMenu()
  elseif rawequal(self\getMenuPaintable(), self\getFormPaintable())
    self.primaryPlayerQueue_pAllBinaryGameCanvas\add(SelectSound.getInstance())
    self\unPause()
  return
java_overload(AllBinaryGameCanvas, 'toggleMenu', 0, nil, '')
AllBinaryGameCanvas.closeMenu = =>
  self.menuBehavior_pAllBinaryGameCanvas\closeMenu(self)
  return
java_overload(AllBinaryGameCanvas, 'closeMenu', 0, nil, '')
AllBinaryGameCanvas.closeMenu2 = =>
  self\setMenuPaintable(self\getOpenMenuPaintable())
  self.basicMotionGesturesHandler_pAllBinaryGameCanvas\removeListener(self.mainMenuInputProcessor_pAllBinaryGameCanvas)
  self.gameKeyEventHandler_pAllBinaryGameCanvas\removeListener(self.mainMenuInputProcessor_pAllBinaryGameCanvas)
  self\setMenuInputProcessor(self\getPopupMenuInputProcessor())
  return
java_overload(AllBinaryGameCanvas, 'closeMenu2', 0, nil, '')
AllBinaryGameCanvas.open = =>
  self.basicMotionGesturesHandler_pAllBinaryGameCanvas\addListenerInterface(self.menuInputProcessor_pAllBinaryGameCanvas)
  self.gameKeyEventHandler_pAllBinaryGameCanvas\addListener(self.menuInputProcessor_pAllBinaryGameCanvas)
  return
java_overload(AllBinaryGameCanvas, 'open', 0, nil, '')
AllBinaryGameCanvas.close = =>
  self.basicMotionGesturesHandler_pAllBinaryGameCanvas\removeListener(self.menuInputProcessor_pAllBinaryGameCanvas)
  self.gameKeyEventHandler_pAllBinaryGameCanvas\removeListener(self.menuInputProcessor_pAllBinaryGameCanvas)
  self.primaryPlayerQueue_pAllBinaryGameCanvas\clear()
  self.secondaryPlayerQueue_pAllBinaryGameCanvas\clear()
  return
java_overload(AllBinaryGameCanvas, 'close', 0, nil, '')
AllBinaryGameCanvas.processorInit = =>
  self\setMainStateProcessor(Processor.getInstance())
  self\setProcessGameProcessorInit()
  return
java_overload(AllBinaryGameCanvas, 'processorInit', 0, nil, '')
AllBinaryGameCanvas.setProcessGameProcessorInit = =>
  self\setProcessGameProcessor(GameProcessor.new(self))
  return
java_overload(AllBinaryGameCanvas, 'setProcessGameProcessorInit', 0, nil, '')
AllBinaryGameCanvas.initSpecialPaint = =>
  self.menuBehavior_pAllBinaryGameCanvas\initSpecialPaint(self)
  return
java_overload(AllBinaryGameCanvas, 'initSpecialPaint', 0, nil, '')
AllBinaryGameCanvas.init = (gameLayerManager, buffered) =>
  self.gameStateTimeHelper_pAllBinaryGameCanvas\setStartTimeTNT()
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
    self.isCheating_pAllBinaryGameCanvas = true
    self.cheatProcessor_pAllBinaryGameCanvas = CheatGameInputProcessor.new(self)
    self.gameKeyEventHandler_pAllBinaryGameCanvas\addListener(self.cheatProcessor_pAllBinaryGameCanvas)
  else
    self.isCheating_pAllBinaryGameCanvas = false
    self.cheatProcessor_pAllBinaryGameCanvas = NoPlayerGameInput.getInstance()
  self.realEndGameProcessor_pAllBinaryGameCanvas = EndGameProcessor.new(self)
  self\setEndGameProcessor(Processor.getInstance())
  self.realStartIntermissionProcessor_pAllBinaryGameCanvas = StartIntermissionProcessor.new(self)
  self.startIntermissionProcessor_pAllBinaryGameCanvas = Processor.getInstance()
  self\setEndGameStatePaintable(EndGamePaintable.new(self))
  self\setEndGamePaintable(NullPaintable.getInstance())
  self\setIntermissionPaintable(NullPaintable.getInstance())
  self\getStartIntermissionInterface()\setListener(self)
  return
do
  jm_fn_12 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager')) and type(java_a2) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'init', 2, jm_fn_12, 'ClassOrInterfaceType:AllBinaryGameLayerManager,BOOLEAN:')
AllBinaryGameCanvas.notifyIntermission = (enable) =>
  if enable
    self.startIntermissionProcessor_pAllBinaryGameCanvas = self.realStartIntermissionProcessor_pAllBinaryGameCanvas
  else
    self.startIntermissionProcessor_pAllBinaryGameCanvas = Processor.getInstance()
  if enable
    self\setIntermissionPaintable(self\getStartIntermissionPaintable())
  else
    self\setIntermissionPaintable(NullPaintable.getInstance())
  return
do
  jm_fn_13 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'notifyIntermission', 1, jm_fn_13, 'BOOLEAN:')
AllBinaryGameCanvas.mediaInit = =>
  ForcedLogUtil.log(self.commonStrings.NOT_IMPLEMENTED, self)
  return
java_overload(AllBinaryGameCanvas, 'mediaInit', 0, nil, '')
AllBinaryGameCanvas.initConfigurable = (abeClientInformation) =>
  progressCanvas = ProgressCanvasFactory.getInstance()
  progressCanvas\addNormalPortion(50, 'Setting Configurables')
  GameInitializationUtil.getInstance()\initGame(abeClientInformation, self, self.gameInitializationInterfaceFactoryInterface_pAllBinaryGameCanvas)
  gameFeatureFactory = GameFeatureFactory.getInstance()
  changedGameFeatureListener = ChangedGameFeatureListener.getInstance()
  if changedGameFeatureListener\isChangedFeature(gameFeatureFactory.SOUND)
    features = Features.getInstance()
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Sound Changing To: ')\appendboolean(features\isFeature(gameFeatureFactory.SOUND))), self, 'initConfigurable')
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
  java_overload(AllBinaryGameCanvas, 'initConfigurable', 1, jm_fn_14, 'ClassOrInterfaceType:AbeClientInformationInterface')
AllBinaryGameCanvas.initApp = (abeClientInformation) =>
  self\initConfigurable(abeClientInformation)
  self\processorInit()
  self.sensorGameUpdateProcessor_pAllBinaryGameCanvas\process(self.gameLayerManager)
  self.sensorGameUpdateProcessor_pAllBinaryGameCanvas\sendNotifications(self.gameLayerManager)
  self\initTouch()
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface'))
  java_overload(AllBinaryGameCanvas, 'initApp', 1, jm_fn_15, 'ClassOrInterfaceType:AbeClientInformationInterface')
AllBinaryGameCanvas.initTouch = =>
  gameInitializedEvent = GameInitializationUtil.getInstance().EVENT
  resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance()
  gameInitializedEvent\setResourceLoadingLevel(resourceLoadingLevelFactory.LOAD_TOUCH)
  GameInitializedEventHandler.getInstance()\fireEvent(gameInitializedEvent)
  self.touchButtonFactory\defaultList()
  self\updateTouch()
  self\postInitTouch()
  return
java_overload(AllBinaryGameCanvas, 'initTouch', 0, nil, '')
AllBinaryGameCanvas.updateCurrentTouchInputFactory = (nextTouchInput) =>
  if not rawequal(nextTouchInput, self.currentTouchInputFactory_pAllBinaryGameCanvas)
    self.currentTouchInputFactory_pAllBinaryGameCanvas = nextTouchInput
    PreLogUtil.put(require('allbinary_java').to_string(self.currentTouchInputFactory_pAllBinaryGameCanvas), self, self.gameInputStrings.UDPATE_CURRENT_TOUCH_INPUT_FACTORY)
    self.touchButtonFactory\toggle(self\isPaused(), self.currentTouchInputFactory_pAllBinaryGameCanvas\getList())
  return
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BaseTouchInput'))
  java_overload(AllBinaryGameCanvas, 'updateCurrentTouchInputFactory', 1, jm_fn_16, 'ClassOrInterfaceType:BaseTouchInput')
AllBinaryGameCanvas.updateTouch = =>
  self.gameBehavior_pAllBinaryGameCanvas\updateTouch(self)
  return
java_overload(AllBinaryGameCanvas, 'updateTouch', 0, nil, '')
AllBinaryGameCanvas.updateTouch2 = =>
  features = Features.getInstance()
  if features\isFeature(self.touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)
    if rawequal((((self.gameLayerManager\getGameInfo()\getCurrentLevel() - self\getStartLevel()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 1)
      self\setTouchPaintableP(NullPaintable.getInstance())
  return
java_overload(AllBinaryGameCanvas, 'updateTouch2', 0, nil, '')
AllBinaryGameCanvas.postInitTouch = =>
  self\setTouchButtonsPaintable(TouchButtonsPaintableFactory.getInstance(self.gameLayerManager\getForegroundBasicColor()))
  self\updateScreenButtonPaintable()
  return
java_overload(AllBinaryGameCanvas, 'postInitTouch', 0, nil, '')
AllBinaryGameCanvas.initCommands = (cmdListener) =>
  self\removeAllCommands()
  self\addCommands()
  self\setCommandListener(cmdListener)
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(AllBinaryGameCanvas, 'initCommands', 1, jm_fn_17, 'ClassOrInterfaceType:CommandListener')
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
java_overload(AllBinaryGameCanvas, 'addCommands', 0, nil, '')
AllBinaryGameCanvas.itemStateChanged = (item) =>
  jm_fn_18 = ->
    itemLabel = item\getLabel()
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.commonLabels.ITEM_LABEL)\append(itemLabel)), self, 'itemStateChanged')
    if java_instanceof(item, ChoiceGroup)
      gameFeatureUtil = GameFeatureUtil.getInstance()
      if gameFeatureUtil\isExclusive(itemLabel)
        gameFeatureUtil\updateExclusiveForChoiceGroup(item)
      else
        gameFeatureUtil\updateMultiple(item)
    self.sensorGameUpdateProcessor_pAllBinaryGameCanvas\process(self.gameLayerManager)
    self\updateTouch()
    self\updateScreenButtonPaintable()
    self.sensorGameUpdateProcessor_pAllBinaryGameCanvas\sendNotifications(self.gameLayerManager)
    return
  try_ok, try_error, try_value = pcall(jm_fn_18)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'itemStateChanged', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_19 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Item'))
  java_overload(AllBinaryGameCanvas, 'itemStateChanged', 1, jm_fn_19, 'ClassOrInterfaceType:Item')
AllBinaryGameCanvas.updateScreenButtonPaintable = =>
  self.gameBehavior_pAllBinaryGameCanvas\updateScreenButtonPaintable(self)
  return
java_overload(AllBinaryGameCanvas, 'updateScreenButtonPaintable', 0, nil, '')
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
java_overload(AllBinaryGameCanvas, 'updateScreenButtonPaintable2', 0, nil, '')
AllBinaryGameCanvas.getLayerManager = =>
  return self.gameLayerManager
java_overload(AllBinaryGameCanvas, 'getLayerManager', 0, nil, '')
AllBinaryGameCanvas.setLayerManager = (layerManager) =>
  self.gameLayerManager = layerManager
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(AllBinaryGameCanvas, 'setLayerManager', 1, jm_fn_20, 'ClassOrInterfaceType:AllBinaryGameLayerManager')
AllBinaryGameCanvas.isGameOver = =>
  return self.gameOver_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'isGameOver', 0, nil, '')
AllBinaryGameCanvas.setGameOver = (gameOver) =>
  self.gameOver_pAllBinaryGameCanvas = gameOver
  return
do
  jm_fn_21 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'setGameOver', 1, jm_fn_21, 'BOOLEAN:')
AllBinaryGameCanvas.processGameOver = =>
  PreLogUtil.put(self.commonStrings.START, self, self.gameStrings.SET_GAME_OVER)
  self\setGameOver(true)
  self\removePauseCommand()
  self\setGameState(self.gameStateFactory.SHOW_END_RESULT_GAME_STATE)
  self\setEndGamePaintable(self\getEndGameStatePaintable())
  return
java_overload(AllBinaryGameCanvas, 'processGameOver', 0, nil, '')
AllBinaryGameCanvas.isHighScoreSubmitted = =>
  return self.highScoreSubmitted_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'isHighScoreSubmitted', 0, nil, '')
AllBinaryGameCanvas.setHighScoreSubmitted = (highScoreSubmitted) =>
  self.highScoreSubmitted_pAllBinaryGameCanvas = highScoreSubmitted
  if highScoreSubmitted
    self.highScoresHelper\setSelectedHighScores(NullHighScoresSingletonFactory.getInstance())
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('isHighScoreSubmitted: ')\appendboolean(highScoreSubmitted)), self, 'setHighScoreSubmitted')
  return
do
  jm_fn_22 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'setHighScoreSubmitted', 1, jm_fn_22, 'BOOLEAN:')
AllBinaryGameCanvas.getGameState = =>
  return self.gameState_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getGameState', 0, nil, '')
AllBinaryGameCanvas.setGameState = (gameState) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.gameStrings.GAME_STATE)\append(self.stringUtil\toString(gameState))), self, self.gameStrings.SET_GAME_STATE)
  self.gameState_pAllBinaryGameCanvas = gameState
  self.gameStateTimeHelper_pAllBinaryGameCanvas\setStartTimeTNT()
  self\updateEndGameProcessor()
  self\updateGameKeyEventProcessor()
  self.gameBehavior_pAllBinaryGameCanvas\setGameState(self)
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameState'))
  java_overload(AllBinaryGameCanvas, 'setGameState', 1, jm_fn_23, 'ClassOrInterfaceType:GameState')
AllBinaryGameCanvas.updateGameState = =>
  gameAdState = self.gameAdStateFactory\getCurrentInstance()
  gameAdState\processAdState(self.gameState_pAllBinaryGameCanvas, self.gameLayerManager\getGameInfo()\getGameType())
  if not rawequal(self.gameState_pAllBinaryGameCanvas, self.gameStateFactory.PLAYING_GAME_STATE)
    gameAdState\processPageAdState()
  return
java_overload(AllBinaryGameCanvas, 'updateGameState', 0, nil, '')
AllBinaryGameCanvas.updateGameKeyEventProcessor = =>
  if (not rawequal(self\getGameState(), self.gameStateFactory.PLAYING_GAME_STATE)) or self.isCheating_pAllBinaryGameCanvas
    nil
  else
    nil
  return
java_overload(AllBinaryGameCanvas, 'updateGameKeyEventProcessor', 0, nil, '')
AllBinaryGameCanvas.removeAllGameKeyInputListenersOnBuild = =>
  self\removeAllGameKeyInputListeners()
  return
java_overload(AllBinaryGameCanvas, 'removeAllGameKeyInputListenersOnBuild', 0, nil, '')
AllBinaryGameCanvas.removeAllGameKeyInputListeners = =>
  self.gameBehavior_pAllBinaryGameCanvas\removeAllGameKeyInputListeners(self)
  return
java_overload(AllBinaryGameCanvas, 'removeAllGameKeyInputListeners', 0, nil, '')
AllBinaryGameCanvas.removeAllGameKeyInputListeners2 = =>
  self.logUtil\putF('Remove PlayerInput Listeners', self, 'removeAllGameKeyInputListeners')
  for index = self.localPlayerGameInputList_pAllBinaryGameCanvas\size() - 1, 0, -1
    playerGameInput = self.localPlayerGameInputList_pAllBinaryGameCanvas\get(index)
    self\removeKeyInputListener(playerGameInput)
    playerGameInput\removeNonAIInputGameKeyEvents()
  return
java_overload(AllBinaryGameCanvas, 'removeAllGameKeyInputListeners2', 0, nil, '')
AllBinaryGameCanvas.removeKeyInputListener = (playerGameInput) =>
  self.gameKeyEventHandler_pAllBinaryGameCanvas\removeListener(playerGameInput)
  return
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PlayerGameInput'))
  java_overload(AllBinaryGameCanvas, 'removeKeyInputListener', 1, jm_fn_24, 'ClassOrInterfaceType:PlayerGameInput')
AllBinaryGameCanvas.updateEndGameProcessor = =>
  self.gameBehavior_pAllBinaryGameCanvas\updateEndGameProcessor(self)
  return
java_overload(AllBinaryGameCanvas, 'updateEndGameProcessor', 0, nil, '')
AllBinaryGameCanvas.updateEndGameProcessor2 = =>
  if rawequal(self\getGameState(), self.gameStateFactory.SHOW_END_RESULT_GAME_STATE) or rawequal(self\getGameState(), self.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE)
    self\setEndGameProcessor(self.realEndGameProcessor_pAllBinaryGameCanvas)
  else
    self\setEndGameProcessor(Processor.getInstance())
  return
java_overload(AllBinaryGameCanvas, 'updateEndGameProcessor2', 0, nil, '')
AllBinaryGameCanvas.buildGameInit = (isPortion) =>
  return
do
  jm_fn_25 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'buildGameInit', 1, jm_fn_25, 'BOOLEAN:')
AllBinaryGameCanvas.cleanupGame = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CLEANUP)
  progressCanvas = ProgressCanvasFactory.getInstance()
  progressCanvas\addNormalPortion(10, 'Cleaning Up')
  self.primaryPlayerQueue_pAllBinaryGameCanvas\clear()
  self.secondaryPlayerQueue_pAllBinaryGameCanvas\clear()
  GameLevelDisplayChangeEventListenersFactory.getInstance()\clear()
  return
java_overload(AllBinaryGameCanvas, 'cleanupGame', 0, nil, '')
AllBinaryGameCanvas.loadResourceLoadingLevel = (resourceLoadingLevel) =>
  gameInitializedEvent = GameInitializationUtil.getInstance().EVENT
  gameInitializedEvent\setResourceLoadingLevel(resourceLoadingLevel)
  GameInitializedEventHandler.getInstance()\fireEvent(gameInitializedEvent)
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ResourceLoadingLevel'))
  java_overload(AllBinaryGameCanvas, 'loadResourceLoadingLevel', 1, jm_fn_26, 'ClassOrInterfaceType:ResourceLoadingLevel')
AllBinaryGameCanvas.loadResources = (level) =>
  gameInitializedEvent = GameInitializationUtil.getInstance().EVENT
  gameInitializedEvent\setLevel(level)
  GameInitializedEventHandler.getInstance()\fireEvent(gameInitializedEvent)
  return
do
  jm_fn_27 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameCanvas, 'loadResources', 1, jm_fn_27, 'INT:')
AllBinaryGameCanvas.updateColor = =>
  return
java_overload(AllBinaryGameCanvas, 'updateColor', 0, nil, '')
AllBinaryGameCanvas.buildGame = (portion) =>
  self.screenCapture\endRecording()
  self.screenCapture\startRecording()
  progressCanvas = ProgressCanvasFactory.getInstance()
  features = Features.getInstance()
  progressCanvas\addNormalPortion(portion, 'Generic Build')
  self\removeAllGameKeyInputListenersOnBuild()
  self\updateTouch()
  progressCanvas\addNormalPortion(portion, 'High Scores')
  self.highScoresFactoryInterface_pAllBinaryGameCanvas\fetchHighScores(self.gameLayerManager\getGameInfo(), self.highScoresHelper)
  self\setHighScoresPaintable(NullPaintable.getInstance())
  progressCanvas\addNormalPortion(portion, 'Finishing.')
  self\getEndGameInfoP()\update(self\getLayerManager()\getGameInfo(), self)
  self.isSingleKeyRepeatableProcessing_pAllBinaryGameCanvas = features\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS)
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
    self.gameCanvasStartListener_pAllBinaryGameCanvas\showGamePaintable()
  else
    self.logUtil\putF('No GameCanvasStartListener', self, self.BUILD_GAME)
  self.colorFillPaintable\setBasicColorP(self.gameLayerManager\getBackgroundBasicColor())
  self.gameBehavior_pAllBinaryGameCanvas\buildGame(self)
  return
do
  jm_fn_28 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameCanvas, 'buildGame', 1, jm_fn_28, 'INT:')
AllBinaryGameCanvas.buildGame2 = =>
  PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.gameInputStrings.ENABLE_PLAYER_GAME_INPUTS)\appendint(self.localPlayerGameInputList_pAllBinaryGameCanvas\size())), self, self.BUILD_GAME)
  playerGameInput = nil
  for index = self.localPlayerGameInputList_pAllBinaryGameCanvas\size() - 1, 0, -1
    playerGameInput = self.localPlayerGameInputList_pAllBinaryGameCanvas\get(index)
    PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.gameInputStrings.ENABLE_PLAYER_GAME_INPUT)\append(require('allbinary_java').to_string(playerGameInput))), self, self.BUILD_GAME)
    playerGameInput\removeNonAIInputGameKeyEvents()
    self\addKeyInputListener(playerGameInput)
  return
java_overload(AllBinaryGameCanvas, 'buildGame2', 0, nil, '')
AllBinaryGameCanvas.addKeyInputListener = (playerGameInput) =>
  GameKeyEventHandler.getInstance()\addListenerForPlayer(playerGameInput, playerGameInput\getPlayerInputId())
  return
do
  jm_fn_29 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PlayerGameInput'))
  java_overload(AllBinaryGameCanvas, 'addKeyInputListener', 1, jm_fn_29, 'ClassOrInterfaceType:PlayerGameInput')
AllBinaryGameCanvas.setGameCanvasStartListener = (gameCanvasStartListener) =>
  self.gameCanvasStartListener_pAllBinaryGameCanvas = gameCanvasStartListener
  return
do
  jm_fn_30 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DemoPaintableInterface'))
  java_overload(AllBinaryGameCanvas, 'setGameCanvasStartListener', 1, jm_fn_30, 'ClassOrInterfaceType:DemoPaintableInterface')
AllBinaryGameCanvas.loadState = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.LOAD)
  hashtable = self\getLoadStateHashtable()
  if (not rawequal(hashtable, nil)) and hashtable\size() > 0
    levelAsString = hashtable\get(GameInfo.LEVEL_NAME)
    level = require('allbinary_java').number_value(require('java.lang.Integer').valueOf(levelAsString), 'intValue')
    gameInfo = self.gameLayerManager\getGameInfo()
    gameInfo\setCurrentLevel(level)
  return
java_overload(AllBinaryGameCanvas, 'loadState', 0, nil, '')
AllBinaryGameCanvas.getLoadStateHashtable = =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.commonLabels.START_LABEL)\append(self.stringUtil\toString(self.hashtable_pAllBinaryGameCanvas))), self, 'getLoadStateHashtable')
  return self.hashtable_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getLoadStateHashtable', 0, nil, '')
AllBinaryGameCanvas.setLoadStateHashtable = (hashtable) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.commonLabels.START_LABEL)\append(self.stringUtil\toString(hashtable))), self, 'setLoadStateHashtable')
  self.hashtable_pAllBinaryGameCanvas = hashtable
  return
do
  jm_fn_31 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABHashtable'))
  java_overload(AllBinaryGameCanvas, 'setLoadStateHashtable', 1, jm_fn_31, 'ClassOrInterfaceType:ABHashtable')
AllBinaryGameCanvas.getCurrentStateHashtable = =>
  hashtable = self.stdUtil\createHashtable()
  level = self.gameLayerManager\getGameInfo()\getCurrentLevel()
  hashtable\put(GameInfo.LEVEL_NAME, require('java.lang.Integer').toString(level))
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('End: ')\append(self.stringUtil\toString(hashtable))), self, 'getCurrentStateHashtable')
  return hashtable
java_overload(AllBinaryGameCanvas, 'getCurrentStateHashtable', 0, nil, '')
AllBinaryGameCanvas.paintGameOver = (graphics) =>
  ForcedLogUtil.log(self.commonStrings.NOT_IMPLEMENTED, self)
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'paintGameOver', 1, jm_fn_32, 'ClassOrInterfaceType:Graphics')
AllBinaryGameCanvas.draw = (graphics) =>
  self.colorFillPaintable\paint(graphics)
  self.basicSetColorUtil\setBasicColorP(graphics, self.gameLayerManager\getForegroundBasicColor())
  self.gameSpecificPaintable\paint(graphics)
  return
do
  jm_fn_33 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'draw', 1, jm_fn_33, 'ClassOrInterfaceType:Graphics')
AllBinaryGameCanvas.clear = (graphics) =>
  self.colorFillPaintable\paint(graphics)
  return
do
  jm_fn_34 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'clear', 1, jm_fn_34, 'ClassOrInterfaceType:Graphics')
AllBinaryGameCanvas.paint = (graphics) =>
  self.myFontProcessor_pAllBinaryGameCanvas\process(graphics)
  self.baseGameStatistics_pAllBinaryGameCanvas\nextRefresh()
  self\draw(graphics)
  self.menuPaintable_pAllBinaryGameCanvas\paint(graphics)
  self.progressPaintable_pAllBinaryGameCanvas\paint(graphics)
  return
do
  jm_fn_35 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'paint', 1, jm_fn_35, 'ClassOrInterfaceType:Graphics')
AllBinaryGameCanvas.paintThreed = (graphics) =>
  return
do
  jm_fn_36 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'paintThreed', 1, jm_fn_36, 'ClassOrInterfaceType:Graphics')
AllBinaryGameCanvas.processEndLevelIntermissionGameState = =>
  return
java_overload(AllBinaryGameCanvas, 'processEndLevelIntermissionGameState', 0, nil, '')
AllBinaryGameCanvas.nonBotPaint = (graphics) =>
  self.endGamePaintable_pAllBinaryGameCanvas\paint(graphics)
  self.intermissionPaintable_pAllBinaryGameCanvas\paint(graphics)
  self\paintIntermission(graphics)
  self.touchPaintable\paint(graphics)
  return
do
  jm_fn_37 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'nonBotPaint', 1, jm_fn_37, 'ClassOrInterfaceType:Graphics')
AllBinaryGameCanvas.paintIntermission = (graphics) =>
  return
do
  jm_fn_38 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(AllBinaryGameCanvas, 'paintIntermission', 1, jm_fn_38, 'ClassOrInterfaceType:Graphics')
AllBinaryGameCanvas.keyPressed = (keyCode) =>
  self\keyPressedByDevice(keyCode, 0)
  return
do
  jm_fn_39 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameCanvas, 'keyPressed', 1, jm_fn_39, 'INT:')
AllBinaryGameCanvas.keyReleased = (keyCode) =>
  self\keyReleasedByDevice(keyCode, 0)
  return
do
  jm_fn_40 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameCanvas, 'keyReleased', 1, jm_fn_40, 'INT:')
AllBinaryGameCanvas.keyRepeated = (keyCode) =>
  self\keyRepeatedByDevice(keyCode, 0)
  return
do
  jm_fn_41 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameCanvas, 'keyRepeated', 1, jm_fn_41, 'INT:')
AllBinaryGameCanvas.keyPressedByDevice = (keyCode, deviceId) =>
  self.inputProcessor_pAllBinaryGameCanvas\keyPressedByDevice(keyCode, deviceId)
  return
do
  jm_fn_42 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryGameCanvas, 'keyPressedByDevice', 2, jm_fn_42, 'INT:,INT:')
AllBinaryGameCanvas.keyRepeatedByDevice = (keyCode, deviceId) =>
  if self.isSingleKeyRepeatableProcessing_pAllBinaryGameCanvas
    self.inputProcessor_pAllBinaryGameCanvas\keyPressedByDevice(keyCode, deviceId)
  return
do
  jm_fn_43 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryGameCanvas, 'keyRepeatedByDevice', 2, jm_fn_43, 'INT:,INT:')
AllBinaryGameCanvas.keyReleasedByDevice = (keyCode, deviceId) =>
  self.inputProcessor_pAllBinaryGameCanvas\keyReleasedByDevice(self, keyCode, deviceId)
  return
do
  jm_fn_44 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AllBinaryGameCanvas, 'keyReleasedByDevice', 2, jm_fn_44, 'INT:,INT:')
AllBinaryGameCanvas.handleRawKey = (keyCode, deviceId, repeated) =>
  return
do
  jm_fn_45 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'handleRawKey', 3, jm_fn_45, 'INT:,INT:,BOOLEAN:')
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
  java_overload(AllBinaryGameCanvas, 'endProgress', 1, jm_fn_46, 'BOOLEAN:')
AllBinaryGameCanvas.processPlayingGame = =>
  self.cheatProcessor_pAllBinaryGameCanvas\update()
  self.sensorGameUpdateProcessor_pAllBinaryGameCanvas\getInputSensor()\update()
  self.gameInputProcessor_pAllBinaryGameCanvas\process()
  self.gameLayerManager\process()
  self.startIntermissionProcessor_pAllBinaryGameCanvas\process()
  return
java_overload(AllBinaryGameCanvas, 'processPlayingGame', 0, nil, '')
AllBinaryGameCanvas.threadInit = =>
  return
java_overload(AllBinaryGameCanvas, 'threadInit', 0, nil, '')
AllBinaryGameCanvas.processGame = =>
  java_super(RunnableCanvas, 'process', 0)(self)
  if AllBinaryMediaManager.update()
    if not (self.primaryPlayerQueue_pAllBinaryGameCanvas\process())
      self.secondaryPlayerQueue_pAllBinaryGameCanvas\process()
  self.mainStateProcessor_pAllBinaryGameCanvas\process()
  self.menuInputProcessor_pAllBinaryGameCanvas\processInputList()
  self.endGameProcessor_pAllBinaryGameCanvas\process()
  self.baseGameStatistics_pAllBinaryGameCanvas\nextFrame()
  return
java_overload(AllBinaryGameCanvas, 'processGame', 0, nil, '')
AllBinaryGameCanvas.notifyDonePainting = =>
  do
    self.threadObjectUtil\notifyObject(self)
  return
java_overload(AllBinaryGameCanvas, 'notifyDonePainting', 0, nil, '')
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
        require('java.lang.Thread').sleep(self.YIELD_SLEEP_pAllBinaryGameCanvas)
  return
java_overload(AllBinaryGameCanvas, 'shouldWait', 0, nil, '')
AllBinaryGameCanvas.run = =>
  jm_fn_47 = ->
    self.logUtil\putF(self.commonStrings.START_RUNNABLE, self, self.commonStrings.RUN)
    progressCanvas = ProgressCanvasFactory.getInstance()
    progressCanvas\addNormalPortion(50, 'Game Thread')
    self\setCurrentThread()
    self\setRunning(true)
    if rawequal(self\getCustomCommandListener(), NullCommandListener.NULL_COMMAND_LISTENER)
      require('java.lang.Thread').sleep(self.YIELD_SLEEP_pAllBinaryGameCanvas)
    self\shouldWait()
    self\threadInit()
    if rawequal(self\getCustomCommandListener(), NullCommandListener.NULL_COMMAND_LISTENER)
      require('java.lang.Thread').sleep(self.YIELD_SLEEP_pAllBinaryGameCanvas)
    self\open()
    gameAdState = self.gameAdStateFactory\getCurrentInstance()
    gameAdState\init()
    gameAdState\setGameIsReady(true)
    self.gameBehavior_pAllBinaryGameCanvas\run(self)
    self.logUtil\putF(self.commonStrings.END_RUNNABLE, self, self.commonStrings.RUN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_47)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(AllBinaryGameCanvas, 'run', 0, nil, '')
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
java_overload(AllBinaryGameCanvas, 'run2', 0, nil, '')
AllBinaryGameCanvas.run3 = =>
  self.loopTimeHelper\setStartTime(self.gameTickTimeDelayHelper_pAllBinaryGameCanvas\setStartTime())
  self.gameTickDisplayInfoSingleton_pAllBinaryGameCanvas\update()
  self\processGame()
  self\processLoopSleep()
  return
java_overload(AllBinaryGameCanvas, 'run3', 0, nil, '')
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.SET_RUNNING, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_49 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'setRunning', 1, jm_fn_49, 'BOOLEAN:')
AllBinaryGameCanvas.end_ = =>
  self.screenCapture\endRecording()
  self.baseGameStatistics_pAllBinaryGameCanvas\add(require('allbinary_java').to_string(StringMaker.new()\append(require('allbinary_java').to_string(self.baseGameStatistics_pAllBinaryGameCanvas))\append(CommonSeps.getInstance().NEW_LINE)))
  self.baseGameStatistics_pAllBinaryGameCanvas\init()
  self.gameKeyEventHandler_pAllBinaryGameCanvas\removeListener(self.cheatProcessor_pAllBinaryGameCanvas)
  self\close()
  self\removeAllGameKeyInputListeners()
  self\endGameThread()
  return
java_overload(AllBinaryGameCanvas, 'end_', 0, nil, '')
AllBinaryGameCanvas.endGameThread = =>
  DisplayChangeEventHandler.getInstance()\removeListener(self)
  GameLevelDisplayChangeEventListenersFactory.getInstance()\clear()
  gameAdState = self.gameAdStateFactory\getCurrentInstance()
  gameAdState\notPlayingAdState()
  return
java_overload(AllBinaryGameCanvas, 'endGameThread', 0, nil, '')
AllBinaryGameCanvas.createHighScore = (score) =>
  gameInfo = self.gameLayerManager\getGameInfo()
  return HighScore.new(0, 'NONE', GameInfo.new(gameInfo\getGameType(), gameInfo\getGameMode(), PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, 0, 0), score)
do
  jm_fn_50 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameCanvas, 'createHighScore', 1, jm_fn_50, 'LONG:')
AllBinaryGameCanvas.setHighScore = (abeClientInformation, name, score, autoSubmit, isLast) =>
  self.gameBehavior_pAllBinaryGameCanvas\setHighScore(abeClientInformation, self, name, score, autoSubmit, isLast)
  return
do
  jm_fn_51 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface')) and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number' and type(java_a4) == 'boolean' and type(java_a5) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'setHighScore', 5, jm_fn_51, 'ClassOrInterfaceType:AbeClientInformationInterface,ClassOrInterfaceType:String,LONG:,BOOLEAN:,BOOLEAN:')
AllBinaryGameCanvas.setHighScore2 = (abeClientInformation, name, score, autoSubmit, isLast) =>
  highScore = self\createHighScore(score)
  textBox = HighScoreTextBox.new(self.highScoresFactoryInterface_pAllBinaryGameCanvas, self.highScoresHelper, abeClientInformation, self.gameLayerManager\getGameInfo(), self\getCustomCommandListener(), name, highScore, self.gameLayerManager\getBackgroundBasicColor(), self.gameLayerManager\getForegroundBasicColor())
  if isLast
    self\getCustomCommandListener()\commandAction(GameCommandsFactory.getInstance().SET_MENU_DISPLAYABLE, textBox)
  if autoSubmit
    SecondaryThreadPool.getInstance()\runTask(SaveHighScoreRunnable.new(isLast, textBox))
  return
do
  jm_fn_52 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AbeClientInformationInterface')) and (java_a2 == nil or type(java_a2) == 'string') and type(java_a3) == 'number' and type(java_a4) == 'boolean' and type(java_a5) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'setHighScore2', 5, jm_fn_52, 'ClassOrInterfaceType:AbeClientInformationInterface,ClassOrInterfaceType:String,LONG:,BOOLEAN:,BOOLEAN:')
AllBinaryGameCanvas.getGameStateTimeHelper = =>
  return self.gameStateTimeHelper_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getGameStateTimeHelper', 0, nil, '')
AllBinaryGameCanvas.setInitialized = (initialized) =>
  self.initialized_pAllBinaryGameCanvas = initialized
  return
do
  jm_fn_53 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AllBinaryGameCanvas, 'setInitialized', 1, jm_fn_53, 'BOOLEAN:')
AllBinaryGameCanvas.isInitialized = =>
  return self.initialized_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'isInitialized', 0, nil, '')
AllBinaryGameCanvas.getSourceId = =>
  return AllBinaryGameCanvas.id
java_overload(AllBinaryGameCanvas, 'getSourceId', 0, nil, '')
AllBinaryGameCanvas.setProgressPaintable = (paintable) =>
  self.progressPaintable_pAllBinaryGameCanvas = paintable
  return
do
  jm_fn_54 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PaintableInterface'))
  java_overload(AllBinaryGameCanvas, 'setProgressPaintable', 1, jm_fn_54, 'ClassOrInterfaceType:PaintableInterface')
AllBinaryGameCanvas.getStartIntermissionInterface = =>
  return self.startIntermissionInterface_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getStartIntermissionInterface', 0, nil, '')
AllBinaryGameCanvas.getEndLevelIntermissionInterface = =>
  return self.endLevelIntermissionInterface_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getEndLevelIntermissionInterface', 0, nil, '')
AllBinaryGameCanvas.setTouchPaintableP = (paintable) =>
  self.touchPaintable = paintable
  return
do
  jm_fn_55 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setTouchPaintableP', 1, jm_fn_55, 'ClassOrInterfaceType:Paintable')
AllBinaryGameCanvas.getTouchPaintableP = =>
  return self.touchPaintable
java_overload(AllBinaryGameCanvas, 'getTouchPaintableP', 0, nil, '')
AllBinaryGameCanvas.setEndGamePaintable = (endGamePaintable) =>
  self.endGamePaintable_pAllBinaryGameCanvas = endGamePaintable
  return
do
  jm_fn_56 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setEndGamePaintable', 1, jm_fn_56, 'ClassOrInterfaceType:Paintable')
AllBinaryGameCanvas.getEndGamePaintable = =>
  return self.endGamePaintable_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getEndGamePaintable', 0, nil, '')
AllBinaryGameCanvas.setIntermissionPaintable = (intermissionPaintable) =>
  self.intermissionPaintable_pAllBinaryGameCanvas = intermissionPaintable
  return
do
  jm_fn_57 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setIntermissionPaintable', 1, jm_fn_57, 'ClassOrInterfaceType:Paintable')
AllBinaryGameCanvas.getIntermissionPaintable = =>
  return self.intermissionPaintable_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getIntermissionPaintable', 0, nil, '')
AllBinaryGameCanvas.getEndGameInfoP = =>
  return self.endGameInfo
java_overload(AllBinaryGameCanvas, 'getEndGameInfoP', 0, nil, '')
AllBinaryGameCanvas.setHighScoresPaintable = (highScoresPaintable) =>
  self.highScoresPaintable_pAllBinaryGameCanvas = highScoresPaintable
  return
do
  jm_fn_58 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setHighScoresPaintable', 1, jm_fn_58, 'ClassOrInterfaceType:Paintable')
AllBinaryGameCanvas.getHighScoresPaintable = =>
  return self.highScoresPaintable_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getHighScoresPaintable', 0, nil, '')
AllBinaryGameCanvas.getRealHighScoresPaintable = =>
  return self.realHighScoresPaintable_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getRealHighScoresPaintable', 0, nil, '')
AllBinaryGameCanvas.clearPlayerGameInputList = =>
  playerGameInput = nil
  for index = self.localPlayerGameInputList_pAllBinaryGameCanvas\size() - 1, 0, -1
    playerGameInput = self.localPlayerGameInputList_pAllBinaryGameCanvas\get(index)
    self.gameKeyEventHandler_pAllBinaryGameCanvas\removeListener(playerGameInput)
  self.localPlayerGameInputList_pAllBinaryGameCanvas\clear()
  return
java_overload(AllBinaryGameCanvas, 'clearPlayerGameInputList', 0, nil, '')
AllBinaryGameCanvas.addPlayerGameInput = (playerGameInput) =>
  self.localPlayerGameInputList_pAllBinaryGameCanvas\add(playerGameInput)
  return
do
  jm_fn_59 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PlayerGameInput'))
  java_overload(AllBinaryGameCanvas, 'addPlayerGameInput', 1, jm_fn_59, 'ClassOrInterfaceType:PlayerGameInput')
AllBinaryGameCanvas.setMenuInputProcessor = (menuInputProcessor) =>
  self.menuInputProcessor_pAllBinaryGameCanvas = menuInputProcessor
  return
do
  jm_fn_60 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicMenuInputProcessor'))
  java_overload(AllBinaryGameCanvas, 'setMenuInputProcessor', 1, jm_fn_60, 'ClassOrInterfaceType:BasicMenuInputProcessor')
AllBinaryGameCanvas.getMenuInputProcessor = =>
  return self.menuInputProcessor_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getMenuInputProcessor', 0, nil, '')
AllBinaryGameCanvas.getMenuForm = =>
  return self.menuForm_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getMenuForm', 0, nil, '')
AllBinaryGameCanvas.setMenuForm = (menuForm) =>
  self.menuForm_pAllBinaryGameCanvas = menuForm
  return
do
  jm_fn_61 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ScrollSelectionForm'))
  java_overload(AllBinaryGameCanvas, 'setMenuForm', 1, jm_fn_61, 'ClassOrInterfaceType:ScrollSelectionForm')
AllBinaryGameCanvas.getStartLevel = =>
  return self.startLevel_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getStartLevel', 0, nil, '')
AllBinaryGameCanvas.setStartLevel = (startLevel) =>
  self.startLevel_pAllBinaryGameCanvas = startLevel
  return
do
  jm_fn_62 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AllBinaryGameCanvas, 'setStartLevel', 1, jm_fn_62, 'INT:')
AllBinaryGameCanvas.setTouchButtonsPaintable = (touchButtonsPaintable) =>
  self.touchButtonsPaintable_pAllBinaryGameCanvas = touchButtonsPaintable
  return
do
  jm_fn_63 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setTouchButtonsPaintable', 1, jm_fn_63, 'ClassOrInterfaceType:Paintable')
AllBinaryGameCanvas.getTouchButtonsPaintable = =>
  return self.touchButtonsPaintable_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getTouchButtonsPaintable', 0, nil, '')
AllBinaryGameCanvas.setGameInputProcessor = (gameInputProcessor) =>
  self.gameInputProcessor_pAllBinaryGameCanvas = gameInputProcessor
  return
do
  jm_fn_64 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Processor'))
  java_overload(AllBinaryGameCanvas, 'setGameInputProcessor', 1, jm_fn_64, 'ClassOrInterfaceType:Processor')
AllBinaryGameCanvas.getGameInputProcessor = =>
  return self.gameInputProcessor_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getGameInputProcessor', 0, nil, '')
AllBinaryGameCanvas.setEndGameProcessor = (endGameProcessor) =>
  self.endGameProcessor_pAllBinaryGameCanvas = endGameProcessor
  return
do
  jm_fn_65 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Processor'))
  java_overload(AllBinaryGameCanvas, 'setEndGameProcessor', 1, jm_fn_65, 'ClassOrInterfaceType:Processor')
AllBinaryGameCanvas.getEndGameProcessor = =>
  return self.endGameProcessor_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getEndGameProcessor', 0, nil, '')
AllBinaryGameCanvas.setEndGameStatePaintable = (endGameStatePaintable) =>
  self.endGameStatePaintable_pAllBinaryGameCanvas = endGameStatePaintable
  return
do
  jm_fn_66 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setEndGameStatePaintable', 1, jm_fn_66, 'ClassOrInterfaceType:Paintable')
AllBinaryGameCanvas.getEndGameStatePaintable = =>
  return self.endGameStatePaintable_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getEndGameStatePaintable', 0, nil, '')
AllBinaryGameCanvas.setNonBotPaintableP = (nonBotPaintable) =>
  self.nonBotPaintable = nonBotPaintable
  return
do
  jm_fn_67 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setNonBotPaintableP', 1, jm_fn_67, 'ClassOrInterfaceType:Paintable')
AllBinaryGameCanvas.getNonBotPaintableP = =>
  return self.nonBotPaintable
java_overload(AllBinaryGameCanvas, 'getNonBotPaintableP', 0, nil, '')
AllBinaryGameCanvas.setStartIntermissionPaintable = (startIntermissionPaintable) =>
  self.startIntermissionPaintable_pAllBinaryGameCanvas = startIntermissionPaintable
  return
do
  jm_fn_68 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'InitUpdatePaintable'))
  java_overload(AllBinaryGameCanvas, 'setStartIntermissionPaintable', 1, jm_fn_68, 'ClassOrInterfaceType:InitUpdatePaintable')
AllBinaryGameCanvas.getStartIntermissionPaintable = =>
  return self.startIntermissionPaintable_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getStartIntermissionPaintable', 0, nil, '')
AllBinaryGameCanvas.setMainStateProcessor = (mainStateProcessor) =>
  self.mainStateProcessor_pAllBinaryGameCanvas = mainStateProcessor
  return
do
  jm_fn_69 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Processor'))
  java_overload(AllBinaryGameCanvas, 'setMainStateProcessor', 1, jm_fn_69, 'ClassOrInterfaceType:Processor')
AllBinaryGameCanvas.getMainStateProcessor = =>
  return self.mainStateProcessor_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getMainStateProcessor', 0, nil, '')
AllBinaryGameCanvas.setProcessGameProcessor = (processGameProcessor) =>
  self.processGameProcessor_pAllBinaryGameCanvas = processGameProcessor
  return
do
  jm_fn_70 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Processor'))
  java_overload(AllBinaryGameCanvas, 'setProcessGameProcessor', 1, jm_fn_70, 'ClassOrInterfaceType:Processor')
AllBinaryGameCanvas.getProcessGameProcessor = =>
  return self.processGameProcessor_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getProcessGameProcessor', 0, nil, '')
AllBinaryGameCanvas.setOpenMenuPaintable = (openMenuPaintable) =>
  self.openMenuPaintable_pAllBinaryGameCanvas = openMenuPaintable
  return
do
  jm_fn_71 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setOpenMenuPaintable', 1, jm_fn_71, 'ClassOrInterfaceType:Paintable')
AllBinaryGameCanvas.getOpenMenuPaintable = =>
  return self.openMenuPaintable_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getOpenMenuPaintable', 0, nil, '')
AllBinaryGameCanvas.setPopupMenuInputProcessor = (popupMenuInputProcessor) =>
  self.popupMenuInputProcessor_pAllBinaryGameCanvas = popupMenuInputProcessor
  return
do
  jm_fn_72 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicMenuInputProcessor'))
  java_overload(AllBinaryGameCanvas, 'setPopupMenuInputProcessor', 1, jm_fn_72, 'ClassOrInterfaceType:BasicMenuInputProcessor')
AllBinaryGameCanvas.getPopupMenuInputProcessor = =>
  return self.popupMenuInputProcessor_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getPopupMenuInputProcessor', 0, nil, '')
AllBinaryGameCanvas.getSensorGameUpdateProcessor = =>
  return self.sensorGameUpdateProcessor_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getSensorGameUpdateProcessor', 0, nil, '')
AllBinaryGameCanvas.getRawGameInputProcessor = =>
  return self.rawGameInputProcessor_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getRawGameInputProcessor', 0, nil, '')
AllBinaryGameCanvas.getRawInputProcessor = =>
  return self.rawInputProcessor_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getRawInputProcessor', 0, nil, '')
AllBinaryGameCanvas.setInputProcessor = (inputProcessor) =>
  self.inputProcessor_pAllBinaryGameCanvas = inputProcessor
  return
do
  jm_fn_73 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'InputProcessor'))
  java_overload(AllBinaryGameCanvas, 'setInputProcessor', 1, jm_fn_73, 'ClassOrInterfaceType:InputProcessor')
AllBinaryGameCanvas.getInputProcessor = =>
  return self.inputProcessor_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getInputProcessor', 0, nil, '')
AllBinaryGameCanvas.setMenuPaintable = (menuPaintable) =>
  self.menuPaintable_pAllBinaryGameCanvas = menuPaintable
  return
do
  jm_fn_74 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setMenuPaintable', 1, jm_fn_74, 'ClassOrInterfaceType:Paintable')
AllBinaryGameCanvas.getMenuPaintable = =>
  return self.menuPaintable_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getMenuPaintable', 0, nil, '')
AllBinaryGameCanvas.setFormPaintable = (formPaintable) =>
  self.formPaintable_pAllBinaryGameCanvas = formPaintable
  return
do
  jm_fn_75 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setFormPaintable', 1, jm_fn_75, 'ClassOrInterfaceType:Paintable')
AllBinaryGameCanvas.getFormPaintable = =>
  return self.formPaintable_pAllBinaryGameCanvas
java_overload(AllBinaryGameCanvas, 'getFormPaintable', 0, nil, '')
AllBinaryGameCanvas.setGameSpecificPaintableP = (gameSpecificPaintable) =>
  self.gameSpecificPaintable = gameSpecificPaintable
  return
do
  jm_fn_76 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(AllBinaryGameCanvas, 'setGameSpecificPaintableP', 1, jm_fn_76, 'ClassOrInterfaceType:Paintable')
AllBinaryGameCanvas.getGameSpecificPaintableP = =>
  return self.gameSpecificPaintable
java_overload(AllBinaryGameCanvas, 'getGameSpecificPaintableP', 0, nil, '')
AllBinaryGameCanvas.isSingleThread = =>
  return OpenGLFeatureUtil.getInstance()\isAnyThreed() or SWTUtil.isSWT
java_overload(AllBinaryGameCanvas, 'isSingleThread', 0, nil, '')
AllBinaryGameCanvas.isRunningInAnotherThread = =>
  features = Features.getInstance()
  openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
  if features\isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
    return true
  else
    return self\isRunning()
  return
java_overload(AllBinaryGameCanvas, 'isRunningInAnotherThread', 0, nil, '')
AllBinaryGameCanvas.getType = =>
  return AllBinaryGameCanvas.TYPE
java_overload(AllBinaryGameCanvas, 'getType', 0, nil, '')
AllBinaryGameCanvas.getTitle = =>
  return java_super(RunnableCanvas, 'getTitle', 0)(self)
java_overload(AllBinaryGameCanvas, 'getTitle', 0, nil, '')
AllBinaryGameCanvas.isPaused = =>
  return java_super(RunnableCanvas, 'isPaused', 0)(self)
java_overload(AllBinaryGameCanvas, 'isPaused', 0, nil, '')
AllBinaryGameCanvas.id = 0
AllBinaryGameCanvas.TYPE = 2
return AllBinaryGameCanvas

