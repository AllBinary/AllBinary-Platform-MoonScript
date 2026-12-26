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
StartCanvas = {}
package.loaded['org.allbinary.game.displayable.canvas.StartCanvas'] = StartCanvas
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
HighScoresPaintable = java_lazy('org.allbinary.game.score.HighScoresPaintable')
NullHighScoresSingletonFactory = java_lazy('org.allbinary.game.score.NullHighScoresSingletonFactory')
GameState = java_lazy('org.allbinary.game.state.GameState')
GameStateFactory = java_lazy('org.allbinary.game.state.GameStateFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
ResizableListenerHandler = java_lazy('org.allbinary.graphics.ResizableListenerHandler')
ProgressCanvas = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas')
ProgressCanvasFactory = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
MyCommandsFactory = java_lazy('org.allbinary.graphics.displayable.command.MyCommandsFactory')
DisplayChangeEvent = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEvent')
DisplayChangeEventHandler = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEventHandler')
DisplayChangeEventListener = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEventListener')
FormType = java_lazy('org.allbinary.graphics.form.FormType')
FormTypeFactory = java_lazy('org.allbinary.graphics.form.FormTypeFactory')
ScrollSelectionForm = java_lazy('org.allbinary.graphics.form.ScrollSelectionForm')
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
OperatingSystemFactory = java_lazy('org.allbinary.logic.system.os.OperatingSystemFactory')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
InApplicationPurchaseFactory = java_lazy('org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory')
LockableFeature = java_lazy('org.allbinary.logic.system.security.licensing.LockableFeature')
LockableFeatureFactory = java_lazy('org.allbinary.logic.system.security.licensing.LockableFeatureFactory')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
AllBinaryMediaManager = java_lazy('org.allbinary.media.audio.AllBinaryMediaManager')
EarlySoundsFactory = java_lazy('org.allbinary.media.audio.EarlySoundsFactory')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
GameCanvasRunnableInterface = require('org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface')
MenuListener = require('org.allbinary.game.displayable.canvas.MenuListener')
BasicMenuInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.BasicMenuInputProcessor')
FormUtil = java_lazy('org.allbinary.game.displayable.canvas.FormUtil')
GameInputMappingCanvas = java_lazy('org.allbinary.game.displayable.canvas.GameInputMappingCanvas')
GameRunnable = java_lazy('org.allbinary.game.displayable.canvas.GameRunnable')
NoMenuInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.NoMenuInputProcessor')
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
StartCanvas.__index = StartCanvas
StartCanvas.className = 'StartCanvas'
StartCanvas.javaClassName = 'org.allbinary.game.displayable.canvas.StartCanvas'
setmetatable(StartCanvas, {__index: RunnableCanvas})
StartCanvas.java_implements = ' GameCanvasRunnableInterface MenuListener DisplayChangeEventListener '
StartCanvas.java_interfaces = ->
  return {GameCanvasRunnableInterface, MenuListener, DisplayChangeEventListener}
StartCanvas._init_fields = =>
  self.basicColorFactory = BasicColorFactory.getInstance()
  self.features = Features.getInstance()
  self.openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
  self.myCommandsFactory = MyCommandsFactory.getInstance()
  self.gameAdStateFactory = GameAdStateFactory.getInstance()
  self.gameStateFactory = GameStateFactory.getInstance()
  self.gameInputStrings = GameInputStrings.getInstance()
  self.formUtil = FormUtil.getInstance()
  self.basicGameDemoPaintable_pStartCanvas = StatePaintableFactory.getInstance()
  self.specialAnimationInterface_pStartCanvas = SpecialAnimation.getInstance()
  self.paintedSpecialAnimationInterface = SpecialAnimation.getInstance()
  self.fullScreenUtil_pStartCanvas = FullScreenUtil.getInstance()
  self.highScoresHelper_pStartCanvas = HighScoresHelper.new()
  self.realHighScoresPaintable_pStartCanvas = HighScoresPaintable.new()
  self.highScoresPaintable_pStartCanvas = NullPaintable.getInstance()
  self.state_pStartCanvas = 0
  self.timeDelayHelper_pStartCanvas = TimeDelayHelper.new(6000)
  if self.highScoresFactoryInterface_pStartCanvas == nil
    self.highScoresFactoryInterface_pStartCanvas = nil
  self.menuInputProcessor_pStartCanvas = NoMenuInputProcessor.getInstance()
  self.menuForm_pStartCanvas = ScrollSelectionForm.getNullScrollSelectionForm()
  if self.gameInitializationInterfaceFactoryInterface_pStartCanvas == nil
    self.gameInitializationInterfaceFactoryInterface_pStartCanvas = nil
  if self.initialized_pStartCanvas == nil
    self.initialized_pStartCanvas = false
  self.defaultPaintableInterface_pStartCanvas = NullPaintable.getInstance()
  self.paintableInterface_pStartCanvas = NullPaintable.getInstance()
  if self.overlayPaintable_pStartCanvas == nil
    self.overlayPaintable_pStartCanvas = nil
  self.tempWait_pStartCanvas = NullWaitGameRunnable.getInstance().WAIT
  self.inputToGameKeyMapping_pStartCanvas = PlatformInputMappingFactory.getInstance()\getPersistentInputMappingInstance()\getInputMapping()
  self.gameRunnable = NullWaitGameRunnable.getInstance()
  self.progressPaintable_pStartCanvas = ProgressCanvasFactory.getLazyInstance()
  self.isSingleKeyRepeatableProcessing_pStartCanvas = self.features\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS)
  self.NONE_pStartCanvas = GameKeyFactory.getInstance().NONE
  self.gameKeyEventFactory_pStartCanvas = GameKeyEventFactory.getInstance()
  self.SET_STATE_pStartCanvas = 'setState'
  self.baseGameStatistics_pStartCanvas = GameStatisticsFactory.getInstance()
  return
StartCanvas._jinit = (self, abeClientInformation, commandListener, highScoresFactoryInterface, paintable, overlayPaintable, gameInitializationInterfaceFactoryInterface, isContinue) ->
  java_super_init(RunnableCanvas, self, commandListener, CurrentDisplayableFactory.getInstance().DEFAULT_CHILD_NAME_LIST, true)
  StartCanvas._init_fields(self)
  self\setWait(NullWaitGameRunnable.getInstance().WAIT)
  self.gameInitializationInterfaceFactoryInterface_pStartCanvas = gameInitializationInterfaceFactoryInterface
  GameInitializationUtil.getInstance()\initDemo(abeClientInformation, self, gameInitializationInterfaceFactoryInterface)
  ResizableListenerHandler.getInstance()\fireEvent(false)
  self.overlayPaintable_pStartCanvas = overlayPaintable
  self.highScoresFactoryInterface_pStartCanvas = highScoresFactoryInterface
  self\setDefaultPaintableInterface(paintable)
  self\setPaintableInterface(self\getDefaultPaintableInterface())
  if isContinue
    self\addCommand(GameCommandsFactory.getInstance().CONTINUE_COMMAND)
  if ChangedGameFeatureListener.getInstance()\isChangedFeature(GameFeatureFactory.getInstance().SOUND)
    self\mediaInit()
  DisplayChangeEventHandler.getInstance()\addListenerInterface(self)
  return self
StartCanvas.new = (...) ->
  self = setmetatable({}, StartCanvas)
  StartCanvas._jinit(self, ...)
  return self
StartCanvas.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(StartCanvas, 'onEvent', 1, jm_fn_4, 'ClassOrInterfaceType:AllBinaryEventObject')
StartCanvas.onDisplayChangeEvent = (displayChangeEvent) =>
  jm_fn_5 = ->
    scrollSelectionForm = self\getMenuForm()
    if not rawequal(scrollSelectionForm, nil)
      formType = FormTypeFactory.getInstance()\getFormType()
      rectangle = self.formUtil\createFormRectangle()
      scrollSelectionForm\init(rectangle, formType)
    self.overlayPaintable_pStartCanvas\init()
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
  java_overload(StartCanvas, 'onDisplayChangeEvent', 1, jm_fn_6, 'ClassOrInterfaceType:DisplayChangeEvent')
StartCanvas.getCustomCommands = =>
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
java_overload(StartCanvas, 'getCustomCommands', 0, nil, '')
StartCanvas.initCommands = (cmdListener) =>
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
  java_overload(StartCanvas, 'initCommands', 1, jm_fn_8, 'ClassOrInterfaceType:CommandListener')
StartCanvas.initPostPaint = =>
  return
java_overload(StartCanvas, 'initPostPaint', 0, nil, '')
StartCanvas.mediaInit = =>
  AllBinaryMediaManager.init(EarlySoundsFactory.getInstance())
  return
java_overload(StartCanvas, 'mediaInit', 0, nil, '')
StartCanvas.itemStateChanged = (item) =>
  ForcedLogUtil.log(self.commonStrings.NOT_IMPLEMENTED, self)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Item'))
  java_overload(StartCanvas, 'itemStateChanged', 1, jm_fn_9, 'ClassOrInterfaceType:Item')
StartCanvas.initMenu = =>
  self\close()
  self\open()
  return
java_overload(StartCanvas, 'initMenu', 0, nil, '')
StartCanvas.open = =>
  BasicMotionGesturesHandler.getInstance()\addListenerInterface(self\getMenuInputProcessor())
  GameKeyEventHandler.getInstance()\addListener(self\getMenuInputProcessor())
  return
java_overload(StartCanvas, 'open', 0, nil, '')
StartCanvas.close = =>
  BasicMotionGesturesHandler.getInstance()\removeListener(self\getMenuInputProcessor())
  GameKeyEventHandler.getInstance()\removeListener(self\getMenuInputProcessor())
  return
java_overload(StartCanvas, 'close', 0, nil, '')
StartCanvas.getSourceId = =>
  return StartCanvas.id
java_overload(StartCanvas, 'getSourceId', 0, nil, '')
StartCanvas.keyPressed = (keyCode) =>
  self\keyPressedByDevice(keyCode, 0)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(StartCanvas, 'keyPressed', 1, jm_fn_10, 'INT:')
StartCanvas.keyReleased = (keyCode) =>
  self\keyReleasedByDevice(keyCode, 0)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(StartCanvas, 'keyReleased', 1, jm_fn_11, 'INT:')
StartCanvas.keyRepeated = (keyCode) =>
  self\keyRepeatedByDevice(keyCode, 0)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(StartCanvas, 'keyRepeated', 1, jm_fn_12, 'INT:')
StartCanvas.keyPressedByDevice = (keyCode, deviceId) =>
  self\addGameKeyEvent(keyCode, false)
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(StartCanvas, 'keyPressedByDevice', 2, jm_fn_13, 'INT:,INT:')
StartCanvas.keyReleasedByDevice = (keyCode, deviceId) =>
  self\removeGameKeyEvent(keyCode, false)
  return
do
  jm_fn_14 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(StartCanvas, 'keyReleasedByDevice', 2, jm_fn_14, 'INT:,INT:')
StartCanvas.keyRepeatedByDevice = (keyCode, deviceId) =>
  if self.isSingleKeyRepeatableProcessing_pStartCanvas
    self\addGameKeyEvent(keyCode, true)
  return
do
  jm_fn_15 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(StartCanvas, 'keyRepeatedByDevice', 2, jm_fn_15, 'INT:,INT:')
StartCanvas.addGameKeyEvent = (keyCode, repeated) =>
  jm_fn_16 = ->
    gameKey = self.inputToGameKeyMapping_pStartCanvas\getInstanceForCanvas(self, keyCode)
    if not rawequal(gameKey, self.NONE_pStartCanvas)
      gameKeyEvent = self.gameKeyEventFactory_pStartCanvas\getInstanceForInput(self, gameKey)
      DownGameKeyEventHandler.getInstance()\fireEvent(gameKeyEvent)
    else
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
  java_overload(StartCanvas, 'addGameKeyEvent', 2, jm_fn_17, 'INT:,BOOLEAN:')
StartCanvas.removeGameKeyEvent = (keyCode, repeated) =>
  jm_fn_18 = ->
    gameKey = self.inputToGameKeyMapping_pStartCanvas\getInstanceForCanvas(self, keyCode)
    if not rawequal(gameKey, self.NONE_pStartCanvas)
      gameKeyEvent = self.gameKeyEventFactory_pStartCanvas\getInstanceForInput(self, gameKey)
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
  java_overload(StartCanvas, 'removeGameKeyEvent', 2, jm_fn_19, 'INT:,BOOLEAN:')
StartCanvas.pause = =>
  self\close()
  self\setPaused(true)
  return
java_overload(StartCanvas, 'pause', 0, nil, '')
StartCanvas.unPause = =>
  self\open()
  self\setPaused(false)
  return
java_overload(StartCanvas, 'unPause', 0, nil, '')
StartCanvas.isPausable = =>
  if rawequal(CurrentDisplayableFactory.getInstance()\getUsedRunnable(), NullWaitGameRunnable.getInstance())
    return true
  else
    return false
  return
java_overload(StartCanvas, 'isPausable', 0, nil, '')
StartCanvas.isGameOver = =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings.NOT_IMPLEMENTED)\append(' since not a game')), self, 'isGameOver')
  return false
java_overload(StartCanvas, 'isGameOver', 0, nil, '')
StartCanvas.setLoadStateHashtable = (hashtable) =>
  self.logUtil\putF('Trying to continue a demo lol - only continue a game canvas not the demo', self, 'setLoadStateHashtable')
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABHashtable'))
  java_overload(StartCanvas, 'setLoadStateHashtable', 1, jm_fn_20, 'ClassOrInterfaceType:ABHashtable')
StartCanvas.getLoadStateHashtable = =>
  self.logUtil\putF('Trying to continue a demo lol - only continue a game canvas not the demo', self, 'getLoadStateHashtable')
  return self.stdUtil.NULL_TABLE
java_overload(StartCanvas, 'getLoadStateHashtable', 0, nil, '')
StartCanvas.getCurrentStateHashtable = =>
  self.logUtil\putF('Trying to save the AI lol', self, 'getCurrentStateHashtable')
  return self.stdUtil.NULL_TABLE
java_overload(StartCanvas, 'getCurrentStateHashtable', 0, nil, '')
StartCanvas.setHighScoreSubmitted = (isNotUsed) =>
  return
do
  jm_fn_21 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(StartCanvas, 'setHighScoreSubmitted', 1, jm_fn_21, 'BOOLEAN:')
StartCanvas.paint = (graphics) =>
  self.paintableInterface_pStartCanvas\paint(graphics)
  self.paintedSpecialAnimationInterface\paintXY(graphics, 0, 0)
  self.highScoresPaintable_pStartCanvas\paint(graphics)
  self\getBasicGameDemoPaintable()\paint(graphics)
  self.overlayPaintable_pStartCanvas\paint(graphics)
  self.progressPaintable_pStartCanvas\paint(graphics)
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(StartCanvas, 'paint', 1, jm_fn_22, 'ClassOrInterfaceType:Graphics')
StartCanvas.paintThreed = (graphics) =>
  self.paintableInterface_pStartCanvas\paintThreed(graphics)
  self.paintedSpecialAnimationInterface\paintThreedXYZ(graphics, 0, 0, 0)
  return
do
  jm_fn_23 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(StartCanvas, 'paintThreed', 1, jm_fn_23, 'ClassOrInterfaceType:Graphics')
StartCanvas.processGameOver = =>
  self.logUtil\putF('Not Implemented since not a game', self, 'setGameOver')
  return
java_overload(StartCanvas, 'processGameOver', 0, nil, '')
StartCanvas.demoStateChange = =>
  newState = (((self.state_pStartCanvas + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  if newState > 2
    newState = 0
  elseif rawequal(newState, 2)
    if not (self.highScoresHelper_pStartCanvas\isAnyHighScores())
      newState = 0
    else
      highScores = self.highScoresHelper_pStartCanvas\getNextHighScores()
      if rawequal(highScores, NullHighScoresSingletonFactory.getInstance())
        newState = 0
      else
        self\getRealHighScoresPaintable()\setHighScores(highScores)
  self\setState(newState)
  self\updateDemoState()
  return
java_overload(StartCanvas, 'demoStateChange', 0, nil, '')
StartCanvas.updateDemoState = =>
  PreLogUtil.put(require('allbinary_java').to_string(SmallIntegerSingletonFactory.getInstance()\createInstance(self.state_pStartCanvas)), self, self.SET_STATE_pStartCanvas)
  self\getBasicGameDemoPaintable()\setState(self.state_pStartCanvas)
  if rawequal(self.state_pStartCanvas, 0)
    self.highScoresPaintable_pStartCanvas = NullPaintable.getInstance()
    self.paintedSpecialAnimationInterface = self\getSpecialAnimationInterface()
    self\getSpecialAnimationInterface()\reset()
  elseif rawequal(self.state_pStartCanvas, 1)
    self.paintedSpecialAnimationInterface = SpecialAnimation.getInstance()
  elseif rawequal(self.state_pStartCanvas, 2)
    self.highScoresPaintable_pStartCanvas = self\getRealHighScoresPaintable()
  gameAdState = self.gameAdStateFactory\getCurrentInstance()
  gameAdState\processPageAdState()
  return
java_overload(StartCanvas, 'updateDemoState', 0, nil, '')
StartCanvas.getNextRandom = =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
java_overload(StartCanvas, 'getNextRandom', 0, nil, '')
StartCanvas.createGameLayerManager = (randomValue) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
do
  jm_fn_24 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(StartCanvas, 'createGameLayerManager', 1, jm_fn_24, 'INT:')
StartCanvas.createRunnable = (randomLevel) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
do
  jm_fn_25 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(StartCanvas, 'createRunnable', 1, jm_fn_25, 'INT:')
StartCanvas.createCanvas = =>
  self.highScoresPaintable_pStartCanvas = NullPaintable.getInstance()
  randomLevel = self\getNextRandom()
  return
java_overload(StartCanvas, 'createCanvas', 0, nil, '')
StartCanvas.start = =>
  return
java_overload(StartCanvas, 'start', 0, nil, '')
StartCanvas.preDemoProcess = =>
  self.overlayPaintable_pStartCanvas\update()
  return
java_overload(StartCanvas, 'preDemoProcess', 0, nil, '')
StartCanvas.process = =>
  self\getMenuInputProcessor()\processInputList()
  self\preDemoProcess()
  if rawequal(self.state_pStartCanvas, 0)
    indexedAnimationBehavior = self\getSpecialAnimationInterface()\getAnimationBehavior()
    if indexedAnimationBehavior.loopIndex < 1
      self.timeDelayHelper_pStartCanvas\setStartTimeTNT()
    demoGameMidlet = self\getCustomCommandListener()
  return
java_overload(StartCanvas, 'process', 0, nil, '')
StartCanvas.startDemoGame = =>
  return
java_overload(StartCanvas, 'startDemoGame', 0, nil, '')
StartCanvas.processGame = =>
  self.gameRunnable\run()
  self.specialAnimationInterface_pStartCanvas\nextFrame()
  self\process()
  return
java_overload(StartCanvas, 'processGame', 0, nil, '')
StartCanvas.run = =>
  self.logUtil\putF(self.commonStrings.START_RUNNABLE, self, self.commonStrings.RUN)
  jm_fn_26 = ->
    progressCanvas = ProgressCanvasFactory.getInstance()
    progressCanvas\addNormalPortion(50, 'Demo Thread')
    self\setCurrentThread()
    self\setRunning(true)
    if self.features\isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND)
      progressCanvas\end_()
    else
      progressCanvas\addNormalPortion(50, 'Demo Thread Running')
    self.fullScreenUtil_pStartCanvas\initOnRun(self, self\getCustomCommandListener())
    self\initMenu()
    self\initPostPaint()
    self\updateDemoState()
    if self.features\isDefault(self.openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
      OpenGLThreadUtil.getInstance()\onResume()
    if self.features\isDefault(self.openGLFeatureFactory.OPENGL_AS_GAME_THREAD) or J2MEUtil.isHTML()
      nil
    else
      while self\isRunning()
        self.loopTimeHelper\setStartTimeTNT()
        self\processGame()
        self\processLoopSleep()
      self\end_()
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
java_overload(StartCanvas, 'run', 0, nil, '')
StartCanvas.setRunning = (running) =>
  java_super(RunnableCanvas, 'setRunning', 1)(self, running)
  jm_fn_27 = ->
    if (self.features\isDefault(self.openGLFeatureFactory.OPENGL) or J2MEUtil.isHTML()) and (not (running))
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
  java_overload(StartCanvas, 'setRunning', 1, jm_fn_28, 'BOOLEAN:')
StartCanvas.end_ = =>
  progressCanvas = ProgressCanvasFactory.getInstance()
  self.baseGameStatistics_pStartCanvas\add(require('allbinary_java').to_string(StringMaker.new()\append(StartCanvas.BOT_GAME_STATS)\append(require('allbinary_java').to_string(self.baseGameStatistics_pStartCanvas))\append(CommonSeps.getInstance().NEW_LINE)))
  self.baseGameStatistics_pStartCanvas\init()
  if self.features\isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND)
    progressCanvas\start()
  self.logUtil\putF('Demo End', self, self.commonStrings.RUN)
  self\close()
  DisplayChangeEventHandler.getInstance()\removeListener(self)
  return
java_overload(StartCanvas, 'end_', 0, nil, '')
StartCanvas.setGameState = (gameState) =>
  return
do
  jm_fn_29 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameState'))
  java_overload(StartCanvas, 'setGameState', 1, jm_fn_29, 'ClassOrInterfaceType:GameState')
StartCanvas.getGameState = =>
  return self.gameStateFactory.PLAYING_GAME_STATE
java_overload(StartCanvas, 'getGameState', 0, nil, '')
StartCanvas.getState = =>
  return self.state_pStartCanvas
java_overload(StartCanvas, 'getState', 0, nil, '')
StartCanvas.setState = (state) =>
  self.state_pStartCanvas = state
  return
do
  jm_fn_30 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(StartCanvas, 'setState', 1, jm_fn_30, 'INT:')
StartCanvas.isHighScoreSubmitted = =>
  self.logUtil\putF('Wow the AI got a high score!', self, 'isHighScoreSubmitted')
  return false
java_overload(StartCanvas, 'isHighScoreSubmitted', 0, nil, '')
StartCanvas.getRealHighScoresPaintable = =>
  return self.realHighScoresPaintable_pStartCanvas
java_overload(StartCanvas, 'getRealHighScoresPaintable', 0, nil, '')
StartCanvas.setSpecialAnimationInterface = (specialAnimationInterface) =>
  specialAnimationInterface\setFrame(0)
  self.specialAnimationInterface_pStartCanvas = specialAnimationInterface
  return
do
  jm_fn_31 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'SpecialAnimation'))
  java_overload(StartCanvas, 'setSpecialAnimationInterface', 1, jm_fn_31, 'ClassOrInterfaceType:SpecialAnimation')
StartCanvas.getSpecialAnimationInterface = =>
  return self.specialAnimationInterface_pStartCanvas
java_overload(StartCanvas, 'getSpecialAnimationInterface', 0, nil, '')
StartCanvas.setPaintableInterface = (paintableInterface) =>
  self.paintableInterface_pStartCanvas = paintableInterface
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PaintableInterface'))
  java_overload(StartCanvas, 'setPaintableInterface', 1, jm_fn_32, 'ClassOrInterfaceType:PaintableInterface')
StartCanvas.getPaintableInterface = =>
  return self.paintableInterface_pStartCanvas
java_overload(StartCanvas, 'getPaintableInterface', 0, nil, '')
StartCanvas.setDefaultPaintableInterface = (defaultPaintableInterface) =>
  self.defaultPaintableInterface_pStartCanvas = defaultPaintableInterface
  return
do
  jm_fn_33 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Paintable'))
  java_overload(StartCanvas, 'setDefaultPaintableInterface', 1, jm_fn_33, 'ClassOrInterfaceType:Paintable')
StartCanvas.getDefaultPaintableInterface = =>
  return self.defaultPaintableInterface_pStartCanvas
java_overload(StartCanvas, 'getDefaultPaintableInterface', 0, nil, '')
StartCanvas.getHighScoresFactoryInterface = =>
  return self.highScoresFactoryInterface_pStartCanvas
java_overload(StartCanvas, 'getHighScoresFactoryInterface', 0, nil, '')
StartCanvas.setMenuInputProcessor = (menuInputProcessor) =>
  self.menuInputProcessor_pStartCanvas = menuInputProcessor
  return
do
  jm_fn_34 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicMenuInputProcessor'))
  java_overload(StartCanvas, 'setMenuInputProcessor', 1, jm_fn_34, 'ClassOrInterfaceType:BasicMenuInputProcessor')
StartCanvas.getMenuInputProcessor = =>
  return self.menuInputProcessor_pStartCanvas
java_overload(StartCanvas, 'getMenuInputProcessor', 0, nil, '')
StartCanvas.getMenuForm = =>
  return self.menuForm_pStartCanvas
java_overload(StartCanvas, 'getMenuForm', 0, nil, '')
StartCanvas.setMenuForm = (menuForm) =>
  self.menuForm_pStartCanvas = menuForm
  return
do
  jm_fn_35 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ScrollSelectionForm'))
  java_overload(StartCanvas, 'setMenuForm', 1, jm_fn_35, 'ClassOrInterfaceType:ScrollSelectionForm')
StartCanvas.isInitialized = =>
  return self.initialized_pStartCanvas
java_overload(StartCanvas, 'isInitialized', 0, nil, '')
StartCanvas.getOverlayPaintable = =>
  return self.overlayPaintable_pStartCanvas
java_overload(StartCanvas, 'getOverlayPaintable', 0, nil, '')
StartCanvas.setBasicGameDemoPaintable = (basicGameDemoPaintable) =>
  self.basicGameDemoPaintable_pStartCanvas = basicGameDemoPaintable
  return
do
  jm_fn_36 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StatePaintable'))
  java_overload(StartCanvas, 'setBasicGameDemoPaintable', 1, jm_fn_36, 'ClassOrInterfaceType:StatePaintable')
StartCanvas.getBasicGameDemoPaintable = =>
  return self.basicGameDemoPaintable_pStartCanvas
java_overload(StartCanvas, 'getBasicGameDemoPaintable', 0, nil, '')
StartCanvas.setTempWait = (tempWait) =>
  self.tempWait_pStartCanvas = tempWait
  return
do
  jm_fn_37 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(StartCanvas, 'setTempWait', 1, jm_fn_37, 'INT:')
StartCanvas.getTempWait = =>
  return self.tempWait_pStartCanvas
java_overload(StartCanvas, 'getTempWait', 0, nil, '')
StartCanvas.isSingleThread = =>
  return OpenGLFeatureUtil.getInstance()\isAnyThreed() or SWTUtil.isSWT
java_overload(StartCanvas, 'isSingleThread', 0, nil, '')
StartCanvas.isRunningInAnotherThread = =>
  features = Features.getInstance()
  openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
  if features\isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
    return true
  else
    return self\isRunning()
  return
java_overload(StartCanvas, 'isRunningInAnotherThread', 0, nil, '')
StartCanvas.getGameInitializationInterfaceFactoryInterface = =>
  return self.gameInitializationInterfaceFactoryInterface_pStartCanvas
java_overload(StartCanvas, 'getGameInitializationInterfaceFactoryInterface', 0, nil, '')
StartCanvas.getTitle = =>
  return java_super(RunnableCanvas, 'getTitle', 0)(self)
java_overload(StartCanvas, 'getTitle', 0, nil, '')
StartCanvas.isPaused = =>
  return java_super(RunnableCanvas, 'isPaused', 0)(self)
java_overload(StartCanvas, 'isPaused', 0, nil, '')
StartCanvas.getType = =>
  return java_super(RunnableCanvas, 'getType', 0)(self)
java_overload(StartCanvas, 'getType', 0, nil, '')
StartCanvas.id = 0
StartCanvas.BOT_GAME_STATS = 'Bot Game Statistics: '
return StartCanvas

