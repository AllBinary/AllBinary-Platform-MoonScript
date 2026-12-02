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
GameCommandCanvas = {}
package.loaded['org.allbinary.game.displayable.canvas.GameCommandCanvas'] = GameCommandCanvas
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
CommandListener = java_lazy('javax.microedition.lcdui.CommandListener')
Font = java_lazy('javax.microedition.lcdui.Font')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
NullCommandListener = java_lazy('javax.microedition.lcdui.NullCommandListener')
Processor = java_lazy('org.allbinary.canvas.Processor')
GameCommandsFactory = java_lazy('org.allbinary.game.commands.GameCommandsFactory')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
InputFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.InputFeatureFactory')
RepaintBehavior = java_lazy('org.allbinary.game.displayable.RepaintBehavior')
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
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
CanvasStrings = java_lazy('org.allbinary.graphics.displayable.CanvasStrings')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
MyCanvas = require('org.allbinary.graphics.displayable.MyCanvas')
DisplayChangeEvent = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEvent')
DisplayChangeEventHandler = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEventHandler')
DisplayChangeEventListener = java_lazy('org.allbinary.graphics.displayable.event.DisplayChangeEventListener')
ScreenRepaintProcessorFactory = java_lazy('org.allbinary.graphics.displayable.screen.ScreenRepaintProcessorFactory')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
UpdateMyFontInterface = java_lazy('org.allbinary.graphics.font.UpdateMyFontInterface')
UpdateMyFontProcessor = java_lazy('org.allbinary.graphics.font.UpdateMyFontProcessor')
CommandCurrentSelectionFormFactory = java_lazy('org.allbinary.graphics.form.CommandCurrentSelectionFormFactory')
FormPaintable = java_lazy('org.allbinary.graphics.form.FormPaintable')
FormTypeFactory = java_lazy('org.allbinary.graphics.form.FormTypeFactory')
PaintableForm = java_lazy('org.allbinary.graphics.form.PaintableForm')
ScrollSelectionForm = java_lazy('org.allbinary.graphics.form.ScrollSelectionForm')
ScrollSelectionFormNoneFactory = java_lazy('org.allbinary.graphics.form.ScrollSelectionFormNoneFactory')
CommandTextItemArrayFactory = java_lazy('org.allbinary.graphics.form.item.CommandTextItemArrayFactory')
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
AllCommandsVisitor = java_lazy('org.allbinary.graphics.form.item.validation.AllCommandsVisitor')
NullPaintable = java_lazy('org.allbinary.graphics.paint.NullPaintable')
Paintable = java_lazy('org.allbinary.graphics.paint.Paintable')
BasicMotionGesturesHandler = java_lazy('org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
MenuListener = require('org.allbinary.game.displayable.canvas.MenuListener')
BasicMenuInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.BasicMenuInputProcessor')
ImmediateCommandFormInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.ImmediateCommandFormInputProcessor')
NoMenuInputProcessor = java_lazy('org.allbinary.game.displayable.canvas.NoMenuInputProcessor')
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
GameCommandCanvas.__index = GameCommandCanvas
GameCommandCanvas.className = 'GameCommandCanvas'
GameCommandCanvas.javaClassName = 'org.allbinary.game.displayable.canvas.GameCommandCanvas'
setmetatable(GameCommandCanvas, {__index: MyCanvas})
GameCommandCanvas.java_implements = ' MenuListener DisplayChangeEventListener UpdateMyFontInterface '
GameCommandCanvas.java_interfaces = ->
  return {MenuListener, DisplayChangeEventListener, UpdateMyFontInterface}
GameCommandCanvas._init_fields = =>
  self.repaintProcessor = ScreenRepaintProcessorFactory.getInstance()\create(self)
  self.gameInputStrings = GameInputStrings.getInstance()
  if self.foregroundBasicColor == nil
    self.foregroundBasicColor = nil
  if self.backgroundBasicColor == nil
    self.backgroundBasicColor = nil
  self.inputToGameKeyMapping = PlatformInputMappingFactory.getInstance()\getPersistentInputMappingInstance()\getInputMapping()
  self.gameKeyFactory = GameKeyFactory.getInstance()
  self.gameKeyEventFactory = GameKeyEventFactory.getInstance()
  self.downGameKeyEventHandler = DownGameKeyEventHandler.getInstance()
  self.upGameKeyEventHandler = UpGameKeyEventHandler.getInstance()
  if self.repaintBehavior == nil
    self.repaintBehavior = nil
  self.updateMyFontProcessor = UpdateMyFontProcessor.new(self)
  self.myFontProcessor = self.updateMyFontProcessor
  if self.foregroundColor == nil
    self.foregroundColor = 0
  if self.backgroundColor == nil
    self.backgroundColor = 0
  self.menuInputProcessor = NoMenuInputProcessor.getInstance()
  self.menuPaintable = NullPaintable.getInstance()
  self.menuForm = PaintableForm.getNullPaintableForm()
  self.isSingleKeyRepeatableProcessing = Features.getInstance()\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS)
  self.fontHeight = 0
  return
GameCommandCanvas._jinit = (self, cmdListener, name, backgroundBasicColor, foregroundBasicColor) ->
  java_super_init(MyCanvas, self, name, CanvasStrings.getInstance().EMPTY_CHILD_NAME_LIST)
  GameCommandCanvas._init_fields(self)
  self.repaintBehavior = RepaintBehavior.getInstance()
  self.foregroundBasicColor = foregroundBasicColor
  self.backgroundBasicColor = backgroundBasicColor
  self.foregroundColor = require('allbinary_java').number_value(self.foregroundBasicColor, 'intValue')
  self.backgroundColor = require('allbinary_java').number_value(self.backgroundBasicColor, 'intValue')
  self\initCommands(cmdListener)
  if not rawequal(cmdListener, NullCommandListener.NULL_COMMAND_LISTENER)
    jm_fn_4 = ->
      self\initMenu()
      self.repaintProcessor\process()
      return
    try_ok, try_error, try_value = pcall(jm_fn_4)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      error(require('java.lang.RuntimeException').new(), 0)
  return self
GameCommandCanvas.new = (...) ->
  self = setmetatable({}, GameCommandCanvas)
  GameCommandCanvas._jinit(self, ...)
  return self
GameCommandCanvas.updateMeasurement = (graphics) =>
  jm_fn_5 = ->
    font = graphics\getFont()
    self.logUtil\putF(tostring(StringMaker.new()\append(self.commonStrings.START)\append(self.canvasStrings.FD_WIDTH)\appendint(java_int(MyFontProcessor.defaultCharWidth(font)))\append(self.canvasStrings.FD_HEIGHT)\appendint(java_int(font\getHeight()))), self, self.canvasStrings.UPDATE_MEASUREMENT)
    self.fontHeight = font\getHeight()
    rectangle = self\createRectangle(self.menuForm\size())
    self.menuForm\init(rectangle, FormTypeFactory.getInstance().VERTICAL_CENTER_FORM)
    self\update()
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e)
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(GameCommandCanvas, 'updateMeasurement', 1, jm_fn_6)
GameCommandCanvas.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(GameCommandCanvas, 'onEvent', 1, jm_fn_7)
GameCommandCanvas.onDisplayChangeEvent = (displayChangeEvent) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(self.commonStrings.START)\append(tostring(DisplayInfoSingleton.getInstance()))), self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
  self.myFontProcessor = self.updateMyFontProcessor
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DisplayChangeEvent'))
  java_overload(GameCommandCanvas, 'onDisplayChangeEvent', 1, jm_fn_8)
GameCommandCanvas.initCommands = (cmdListener) =>
  self\removeAllCommands()
  self\addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS)
  self\setCommandListener(cmdListener)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(GameCommandCanvas, 'initCommands', 1, jm_fn_9)
GameCommandCanvas.initMenu = =>
  form = self\createForm()
  self.menuForm = form
  if not rawequal(form, ScrollSelectionFormNoneFactory.getInstance())
    self\setMenuInputProcessor(ImmediateCommandFormInputProcessor.new(BasicArrayListD.new(), -1, self, form))
    self.menuPaintable = FormPaintable.new(form)
  self.repaintBehavior\onChangeRepaint(self)
  return
java_overload(GameCommandCanvas, 'initMenu', 0)
GameCommandCanvas.createForm = =>
  items = CommandTextItemArrayFactory.new(AllCommandsVisitor.new())\getInstance(self\getCommandStack(), self.backgroundBasicColor, self.foregroundBasicColor)
  rectangle = self\createRectangle((items.n or (#items)))
  return CommandCurrentSelectionFormFactory.getInstance(StringUtil.getInstance().EMPTY_STRING, items, rectangle, FormTypeFactory.getInstance().VERTICAL_CENTER_FORM, 15, false, self.backgroundBasicColor, self.foregroundBasicColor)
java_overload(GameCommandCanvas, 'createForm', 0)
GameCommandCanvas.createRectangle = (size) =>
  height = size * self.fontHeight
  startY = (self.displayInfo\getLastHeight() * 2 / 3) - height
  pointFactory = PointFactory.getInstance()
  rectangle = Rectangle.new(pointFactory\createXY(30, startY), self.displayInfo\getLastWidth() - 30, startY)
  return rectangle
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GameCommandCanvas, 'createRectangle', 1, jm_fn_10)
GameCommandCanvas.open = =>
  self.logUtil\putF(self.commonStrings.START, self, 'open')
  BasicMotionGesturesHandler.getInstance()\addListenerInterface(self\getMenuInputProcessor())
  GameKeyEventHandler.getInstance()\addListener(self\getMenuInputProcessor())
  DisplayChangeEventHandler.getInstance()\addListenerInterface(self)
  return
java_overload(GameCommandCanvas, 'open', 0)
GameCommandCanvas.close = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CLOSE)
  BasicMotionGesturesHandler.getInstance()\removeListener(self\getMenuInputProcessor())
  GameKeyEventHandler.getInstance()\removeListener(self\getMenuInputProcessor())
  DisplayChangeEventHandler.getInstance()\removeListener(self)
  return
java_overload(GameCommandCanvas, 'close', 0)
GameCommandCanvas.update = =>
  self.repaintProcessor\process()
  return
java_overload(GameCommandCanvas, 'update', 0)
GameCommandCanvas.getSourceId = =>
  return GameCommandCanvas.id
java_overload(GameCommandCanvas, 'getSourceId', 0)
GameCommandCanvas.keyPressed = (keyCode) =>
  self\keyPressedByDevice(keyCode, 0)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GameCommandCanvas, 'keyPressed', 1, jm_fn_11)
GameCommandCanvas.keyReleased = (keyCode) =>
  self\keyReleasedByDevice(keyCode, 0)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GameCommandCanvas, 'keyReleased', 1, jm_fn_12)
GameCommandCanvas.keyRepeated = (keyCode) =>
  self\keyRepeatedByDevice(keyCode, 0)
  return
do
  jm_fn_13 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GameCommandCanvas, 'keyRepeated', 1, jm_fn_13)
GameCommandCanvas.keyPressedByDevice = (keyCode, deviceId) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(CommonSeps.getInstance().SPACE)\appendint(keyCode)), self, self.gameInputStrings.KEY_PRESSED)
  self\addGameKeyEvent(keyCode, 0, false)
  return
do
  jm_fn_14 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(GameCommandCanvas, 'keyPressedByDevice', 2, jm_fn_14)
GameCommandCanvas.keyReleasedByDevice = (keyCode, deviceId) =>
  self\removeGameKeyEvent(keyCode, deviceId, false)
  return
do
  jm_fn_15 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(GameCommandCanvas, 'keyReleasedByDevice', 2, jm_fn_15)
GameCommandCanvas.keyRepeatedByDevice = (keyCode, deviceId) =>
  if self.isSingleKeyRepeatableProcessing
    self\addGameKeyEvent(keyCode, deviceId, true)
  return
do
  jm_fn_16 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(GameCommandCanvas, 'keyRepeatedByDevice', 2, jm_fn_16)
GameCommandCanvas.addGameKeyEvent = (keyCode, deviceId, repeated) =>
  jm_fn_17 = ->
    gameKey = self.inputToGameKeyMapping\getInstanceForCanvas(self, keyCode)
    if not rawequal(gameKey, self.gameKeyFactory.NONE)
      gameKeyEvent = self.gameKeyEventFactory\getInstanceForInput(self, gameKey)
      self.downGameKeyEventHandler\fireEvent(gameKeyEvent)
      self.downGameKeyEventHandler\getInstanceForDevice(deviceId)\fireEvent(gameKeyEvent)
    else
      self.logUtil\putF(tostring(StringMaker.new()\append(self.gameInputStrings.NO_KEY)\appendint(keyCode)), self, self.gameInputStrings.ADD_KEY_EVENT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_17)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Key Event Error', self, self.gameInputStrings.ADD_KEY_EVENT, e)
  return
do
  jm_fn_18 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'boolean'
  java_overload(GameCommandCanvas, 'addGameKeyEvent', 3, jm_fn_18)
GameCommandCanvas.removeGameKeyEvent = (keyCode, deviceId, repeated) =>
  jm_fn_19 = ->
    gameKey = self.inputToGameKeyMapping\getInstanceForCanvas(self, keyCode)
    if not rawequal(gameKey, self.gameKeyFactory.NONE)
      gameKeyEvent = self.gameKeyEventFactory\getInstanceForInput(self, gameKey)
      self.upGameKeyEventHandler\fireEvent(gameKeyEvent)
      self.upGameKeyEventHandler\getInstanceForDevice(deviceId)\fireEvent(gameKeyEvent)
    else
      self.logUtil\putF(tostring(StringMaker.new()\append(self.gameInputStrings.NO_KEY)\appendint(keyCode)), self, self.gameInputStrings.REMOVE_KEY_EVENT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_19)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Key Event Error', self, self.gameInputStrings.REMOVE_KEY_EVENT, e)
  return
do
  jm_fn_20 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'boolean'
  java_overload(GameCommandCanvas, 'removeGameKeyEvent', 3, jm_fn_20)
GameCommandCanvas.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  self.menuPaintable\paint(graphics)
  self.repaintBehavior\repaint(self)
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(GameCommandCanvas, 'paint', 1, jm_fn_21)
GameCommandCanvas.setMenuInputProcessor = (menuInputProcessor) =>
  self.menuInputProcessor = menuInputProcessor
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicMenuInputProcessor'))
  java_overload(GameCommandCanvas, 'setMenuInputProcessor', 1, jm_fn_22)
GameCommandCanvas.getMenuInputProcessor = =>
  return self.menuInputProcessor
java_overload(GameCommandCanvas, 'getMenuInputProcessor', 0)
GameCommandCanvas.id = 0
return GameCommandCanvas

