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
GameCommandCanvas.__index = GameCommandCanvas
GameCommandCanvas.className = 'GameCommandCanvas'
GameCommandCanvas.javaClassName = 'org.allbinary.game.displayable.canvas.GameCommandCanvas'
setmetatable(GameCommandCanvas, {__index: MyCanvas})
GameCommandCanvas.java_implements = ' MenuListener DisplayChangeEventListener UpdateMyFontInterface '
GameCommandCanvas.java_interfaces = ->
  return {MenuListener, DisplayChangeEventListener, UpdateMyFontInterface}
GameCommandCanvas._init_fields = =>
  self.repaintProcessor_pGameCommandCanvas = ScreenRepaintProcessorFactory.getInstance()\create(self)
  self.gameInputStrings = GameInputStrings.getInstance()
  if self.foregroundBasicColor == nil
    self.foregroundBasicColor = nil
  if self.backgroundBasicColor == nil
    self.backgroundBasicColor = nil
  self.inputToGameKeyMapping = PlatformInputMappingFactory.getInstance()\getPersistentInputMappingInstance()\getInputMapping()
  self.gameKeyFactory = GameKeyFactory.getInstance()
  self.gameKeyEventFactory_pGameCommandCanvas = GameKeyEventFactory.getInstance()
  self.downGameKeyEventHandler_pGameCommandCanvas = DownGameKeyEventHandler.getInstance()
  self.upGameKeyEventHandler_pGameCommandCanvas = UpGameKeyEventHandler.getInstance()
  if self.repaintBehavior == nil
    self.repaintBehavior = nil
  self.updateMyFontProcessor = UpdateMyFontProcessor.new(self)
  self.myFontProcessor = self.updateMyFontProcessor
  if self.foregroundColor == nil
    self.foregroundColor = 0
  if self.backgroundColor == nil
    self.backgroundColor = 0
  self.menuInputProcessor_pGameCommandCanvas = NoMenuInputProcessor.getInstance()
  self.menuPaintable_pGameCommandCanvas = NullPaintable.getInstance()
  self.menuForm_pGameCommandCanvas = PaintableForm.getNullPaintableForm()
  self.isSingleKeyRepeatableProcessing_pGameCommandCanvas = Features.getInstance()\isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS)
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
      self.repaintProcessor_pGameCommandCanvas\process()
      return
    try_ok, try_error, try_value = pcall(jm_fn_4)
    if not try_ok
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
        error(require('java.lang.RuntimeException').new(), 0)
    if not try_ok
      error(try_error, 0)
  return self
GameCommandCanvas.new = (...) ->
  self = setmetatable({}, GameCommandCanvas)
  GameCommandCanvas._jinit(self, ...)
  return self
GameCommandCanvas.updateMeasurement = (graphics) =>
  jm_fn_5 = ->
    font = graphics\getFont()
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings.START)\append(self.canvasStrings.FD_WIDTH)\appendint(MyFontProcessor.defaultCharWidth(font))\append(self.canvasStrings.FD_HEIGHT)\appendint(font\getHeight())), self, self.canvasStrings.UPDATE_MEASUREMENT)
    self.fontHeight = font\getHeight()
    rectangle = self\createRectangle(self.menuForm_pGameCommandCanvas\size())
    self.menuForm_pGameCommandCanvas\init(rectangle, FormTypeFactory.getInstance().VERTICAL_CENTER_FORM)
    self\update()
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
  self.myFontProcessor = MyFontProcessor.getInstance()
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(GameCommandCanvas, 'updateMeasurement', 1, jm_fn_6, 'ClassOrInterfaceType:Graphics')
GameCommandCanvas.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(GameCommandCanvas, 'onEvent', 1, jm_fn_7, 'ClassOrInterfaceType:AllBinaryEventObject')
GameCommandCanvas.onDisplayChangeEvent = (displayChangeEvent) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings.START)\append(require('allbinary_java').to_string(DisplayInfoSingleton.getInstance()))), self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
  self.myFontProcessor = self.updateMyFontProcessor
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DisplayChangeEvent'))
  java_overload(GameCommandCanvas, 'onDisplayChangeEvent', 1, jm_fn_8, 'ClassOrInterfaceType:DisplayChangeEvent')
GameCommandCanvas.initCommands = (cmdListener) =>
  self\removeAllCommands()
  self\addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS)
  self\setCommandListener(cmdListener)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(GameCommandCanvas, 'initCommands', 1, jm_fn_9, 'ClassOrInterfaceType:CommandListener')
GameCommandCanvas.initMenu = =>
  form = self\createForm()
  self.menuForm_pGameCommandCanvas = form
  if not rawequal(form, ScrollSelectionFormNoneFactory.getInstance())
    self\setMenuInputProcessor(ImmediateCommandFormInputProcessor.new(BasicArrayListD.new(), -(1), self, form))
    self.menuPaintable_pGameCommandCanvas = FormPaintable.new(form)
  self.repaintBehavior\onChangeRepaint(self)
  return
java_overload(GameCommandCanvas, 'initMenu', 0, nil, '')
GameCommandCanvas.createForm = =>
  items = CommandTextItemArrayFactory.new(AllCommandsVisitor.new())\getInstance(self\getCommandStack(), self.backgroundBasicColor, self.foregroundBasicColor)
  rectangle = self\createRectangle((items.n or (#items)))
  return CommandCurrentSelectionFormFactory.getInstance(StringUtil.getInstance().EMPTY_STRING, items, rectangle, FormTypeFactory.getInstance().VERTICAL_CENTER_FORM, 15, false, self.backgroundBasicColor, self.foregroundBasicColor)
java_overload(GameCommandCanvas, 'createForm', 0, nil, '')
GameCommandCanvas.createRectangle = (size) =>
  height = (((size * self.fontHeight) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  startY = ((((java_idiv((((self.displayInfo\getLastHeight() * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 3)) - height) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  pointFactory = PointFactory.getInstance()
  rectangle = Rectangle.new(pointFactory\createXY(30, startY), (((self.displayInfo\getLastWidth() - 30) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), startY)
  return rectangle
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GameCommandCanvas, 'createRectangle', 1, jm_fn_10, 'INT:')
GameCommandCanvas.open = =>
  self.logUtil\putF(self.commonStrings.START, self, 'open')
  BasicMotionGesturesHandler.getInstance()\addListenerInterface(self\getMenuInputProcessor())
  GameKeyEventHandler.getInstance()\addListener(self\getMenuInputProcessor())
  DisplayChangeEventHandler.getInstance()\addListenerInterface(self)
  return
java_overload(GameCommandCanvas, 'open', 0, nil, '')
GameCommandCanvas.close = =>
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CLOSE)
  BasicMotionGesturesHandler.getInstance()\removeListener(self\getMenuInputProcessor())
  GameKeyEventHandler.getInstance()\removeListener(self\getMenuInputProcessor())
  DisplayChangeEventHandler.getInstance()\removeListener(self)
  return
java_overload(GameCommandCanvas, 'close', 0, nil, '')
GameCommandCanvas.update = =>
  self.repaintProcessor_pGameCommandCanvas\process()
  return
java_overload(GameCommandCanvas, 'update', 0, nil, '')
GameCommandCanvas.getSourceId = =>
  return GameCommandCanvas.id
java_overload(GameCommandCanvas, 'getSourceId', 0, nil, '')
GameCommandCanvas.keyPressed = (keyCode) =>
  self\keyPressedByDevice(keyCode, 0)
  return
do
  jm_fn_11 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GameCommandCanvas, 'keyPressed', 1, jm_fn_11, 'INT:')
GameCommandCanvas.keyReleased = (keyCode) =>
  self\keyReleasedByDevice(keyCode, 0)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GameCommandCanvas, 'keyReleased', 1, jm_fn_12, 'INT:')
GameCommandCanvas.keyRepeated = (keyCode) =>
  self\keyRepeatedByDevice(keyCode, 0)
  return
do
  jm_fn_13 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GameCommandCanvas, 'keyRepeated', 1, jm_fn_13, 'INT:')
GameCommandCanvas.keyPressedByDevice = (keyCode, deviceId) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(CommonSeps.getInstance().SPACE)\appendint(keyCode)), self, self.gameInputStrings.KEY_PRESSED)
  self\addGameKeyEvent(keyCode, 0, false)
  return
do
  jm_fn_14 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(GameCommandCanvas, 'keyPressedByDevice', 2, jm_fn_14, 'INT:,INT:')
GameCommandCanvas.keyReleasedByDevice = (keyCode, deviceId) =>
  self\removeGameKeyEvent(keyCode, deviceId, false)
  return
do
  jm_fn_15 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(GameCommandCanvas, 'keyReleasedByDevice', 2, jm_fn_15, 'INT:,INT:')
GameCommandCanvas.keyRepeatedByDevice = (keyCode, deviceId) =>
  if self.isSingleKeyRepeatableProcessing_pGameCommandCanvas
    self\addGameKeyEvent(keyCode, deviceId, true)
  return
do
  jm_fn_16 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(GameCommandCanvas, 'keyRepeatedByDevice', 2, jm_fn_16, 'INT:,INT:')
GameCommandCanvas.addGameKeyEvent = (keyCode, deviceId, repeated) =>
  jm_fn_17 = ->
    gameKey = self.inputToGameKeyMapping\getInstanceForCanvas(self, keyCode)
    if not rawequal(gameKey, self.gameKeyFactory.NONE)
      gameKeyEvent = self.gameKeyEventFactory_pGameCommandCanvas\getInstanceForInput(self, gameKey)
      self.downGameKeyEventHandler_pGameCommandCanvas\fireEvent(gameKeyEvent)
      self.downGameKeyEventHandler_pGameCommandCanvas\getInstanceForDevice(deviceId)\fireEvent(gameKeyEvent)
    else
      self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.gameInputStrings.NO_KEY)\appendint(keyCode)), self, self.gameInputStrings.ADD_KEY_EVENT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_17)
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
  jm_fn_18 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'boolean'
  java_overload(GameCommandCanvas, 'addGameKeyEvent', 3, jm_fn_18, 'INT:,INT:,BOOLEAN:')
GameCommandCanvas.removeGameKeyEvent = (keyCode, deviceId, repeated) =>
  jm_fn_19 = ->
    gameKey = self.inputToGameKeyMapping\getInstanceForCanvas(self, keyCode)
    if not rawequal(gameKey, self.gameKeyFactory.NONE)
      gameKeyEvent = self.gameKeyEventFactory_pGameCommandCanvas\getInstanceForInput(self, gameKey)
      self.upGameKeyEventHandler_pGameCommandCanvas\fireEvent(gameKeyEvent)
      self.upGameKeyEventHandler_pGameCommandCanvas\getInstanceForDevice(deviceId)\fireEvent(gameKeyEvent)
    else
      self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append(self.gameInputStrings.NO_KEY)\appendint(keyCode)), self, self.gameInputStrings.REMOVE_KEY_EVENT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_19)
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
  jm_fn_20 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'boolean'
  java_overload(GameCommandCanvas, 'removeGameKeyEvent', 3, jm_fn_20, 'INT:,INT:,BOOLEAN:')
GameCommandCanvas.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  self.menuPaintable_pGameCommandCanvas\paint(graphics)
  self.repaintBehavior\repaint(self)
  return
do
  jm_fn_21 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(GameCommandCanvas, 'paint', 1, jm_fn_21, 'ClassOrInterfaceType:Graphics')
GameCommandCanvas.setMenuInputProcessor = (menuInputProcessor) =>
  self.menuInputProcessor_pGameCommandCanvas = menuInputProcessor
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicMenuInputProcessor'))
  java_overload(GameCommandCanvas, 'setMenuInputProcessor', 1, jm_fn_22, 'ClassOrInterfaceType:BasicMenuInputProcessor')
GameCommandCanvas.getMenuInputProcessor = =>
  return self.menuInputProcessor_pGameCommandCanvas
java_overload(GameCommandCanvas, 'getMenuInputProcessor', 0, nil, '')
GameCommandCanvas.id = 0
return GameCommandCanvas

