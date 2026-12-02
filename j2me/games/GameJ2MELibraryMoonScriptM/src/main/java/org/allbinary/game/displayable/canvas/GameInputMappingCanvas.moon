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
GameInputMappingCanvas = {}
package.loaded['org.allbinary.game.displayable.canvas.GameInputMappingCanvas'] = GameInputMappingCanvas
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
GameCommandsFactory = java_lazy('org.allbinary.game.commands.GameCommandsFactory')
GameKey = java_lazy('org.allbinary.game.input.GameKey')
GameKeyFactory = java_lazy('org.allbinary.game.input.GameKeyFactory')
Input = java_lazy('org.allbinary.game.input.Input')
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
PlatformInputMappingFactory = java_lazy('org.allbinary.game.input.PlatformInputMappingFactory')
InputMappingInterface = java_lazy('org.allbinary.game.input.mapping.InputMappingInterface')
PersistentInputMapping = java_lazy('org.allbinary.game.input.mapping.PersistentInputMapping')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
ColorFillBasePaintable = java_lazy('org.allbinary.game.paint.ColorFillBasePaintable')
ColorFillPaintableFactory = java_lazy('org.allbinary.game.paint.ColorFillPaintableFactory')
HelpPaintable = java_lazy('org.allbinary.game.paint.help.HelpPaintable')
InputMappingHelpPaintable = java_lazy('org.allbinary.game.paint.help.InputMappingHelpPaintable')
ProcessPaintable = java_lazy('org.allbinary.graphics.paint.ProcessPaintable')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
GameCommandCanvas = require('org.allbinary.game.displayable.canvas.GameCommandCanvas')
GameInputMappingInstructionsCanvas = java_lazy('org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas')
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
GameInputMappingCanvas.__index = GameInputMappingCanvas
GameInputMappingCanvas.className = 'GameInputMappingCanvas'
GameInputMappingCanvas.javaClassName = 'org.allbinary.game.displayable.canvas.GameInputMappingCanvas'
setmetatable(GameInputMappingCanvas, {__index: GameCommandCanvas})
GameInputMappingCanvas.java_implements = ' InputMappingInterface '
GameInputMappingCanvas.java_interfaces = ->
  return {InputMappingInterface}
GameInputMappingCanvas._init_fields = =>
  if self.paintable == nil
    self.paintable = nil
  if self.helpPaintable == nil
    self.helpPaintable = nil
  if self.colorFillPaintable == nil
    self.colorFillPaintable = nil
  if self.inputMapping == nil
    self.inputMapping = nil
  self.NONE = GameKeyFactory.getInstance().NONE
  if self.abeClientInformation == nil
    self.abeClientInformation = nil
  self.selectedGameKey = self.NONE
  self.selectedInput = self.NONE
  self.inputFactory = InputFactory.getInstance()
  return
GameInputMappingCanvas._jinit = (self, abeClientInformation, commandListener, allBinaryGameLayerManager, helpPaintable) ->
  java_super_init(GameCommandCanvas, self, commandListener, GameInputMappingCanvas.NAME, allBinaryGameLayerManager\getBackgroundBasicColor(), allBinaryGameLayerManager\getForegroundBasicColor())
  GameInputMappingCanvas._init_fields(self)
  self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  if rawequal(helpPaintable, nil)
    error(require('java.lang.Exception').new('Help Paintable Exception'), 0)
  self.abeClientInformation = abeClientInformation
  self.helpPaintable = helpPaintable
  self.inputMapping = PlatformInputMappingFactory.getInstance()\getPersistentInputMappingInstance()
  self.paintable = ProcessPaintable.new()
  self.colorFillPaintable = ColorFillPaintableFactory.getInstance()\getInstance(allBinaryGameLayerManager\getBackgroundBasicColor(), false)
  return self
GameInputMappingCanvas.new = (...) ->
  self = setmetatable({}, GameInputMappingCanvas)
  GameInputMappingCanvas._jinit(self, ...)
  return self
GameInputMappingCanvas.close = =>
  java_super(GameCommandCanvas, 'close', 0)(self)
  self.paintable\process()
  self.selectedGameKey = self.NONE
  self.selectedInput = self.NONE
  self\update()
  return
java_overload(GameInputMappingCanvas, 'close', 0)
GameInputMappingCanvas.initCommands = (cmdListener) =>
  self\removeAllCommands()
  self\addCommand(GameCommandsFactory.getInstance().CLOSE_AND_SHOW_GAME_CANVAS)
  self\addCommand(GameInputMappingCanvas.DEFAULT)
  self\addCommand(GameInputMappingInstructionsCanvas.DISPLAY)
  self\setCommandListener(cmdListener)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CommandListener'))
  java_overload(GameInputMappingCanvas, 'initCommands', 1, jm_fn_4)
GameInputMappingCanvas.keyPressed = (keyCode) =>
  self\keyPressedByDevice(keyCode, 0)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GameInputMappingCanvas, 'keyPressed', 1, jm_fn_5)
GameInputMappingCanvas.keyReleased = (keyCode) =>
  self\keyReleasedByDevice(keyCode, 0)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GameInputMappingCanvas, 'keyReleased', 1, jm_fn_6)
GameInputMappingCanvas.keyRepeated = (keyCode) =>
  self\keyRepeatedByDevice(keyCode, 0)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GameInputMappingCanvas, 'keyRepeated', 1, jm_fn_7)
GameInputMappingCanvas.keyPressedByDevice = (keyCode, deviceId) =>
  self\addGameKey(keyCode, false)
  java_super(GameCommandCanvas, 'keyPressedByDevice', 2)(self, keyCode, 0)
  return
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(GameInputMappingCanvas, 'keyPressedByDevice', 2, jm_fn_8)
GameInputMappingCanvas.addGameKey = (keyCode, repeated) =>
  jm_fn_9 = ->
    self.logUtil\putF(tostring(StringMaker.new()\append('Raw Device Key Code: ')\append(string.format('%x', keyCode))), self, self.gameInputStrings.ADD_KEY_EVENT)
    gameKey = self.inputToGameKeyMapping\getInstanceForCanvas(self, keyCode)
    input = self.inputFactory\getInstanceById(keyCode)
    self\processInputMapping(gameKey, input)
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Key Event Error', self, self.gameInputStrings.ADD_KEY_EVENT, e)
  return
do
  jm_fn_10 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'boolean'
  java_overload(GameInputMappingCanvas, 'addGameKey', 2, jm_fn_10)
GameInputMappingCanvas.processInputMapping = (gameKey, input) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Start Passed GameKey: ')
  stringBuffer\append(self.stringUtil\toString(gameKey))
  stringBuffer\append(' Input: ')
  stringBuffer\append(self.stringUtil\toString(input))
  self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.PROCESS)
  if not rawequal(self.selectedGameKey, self.NONE)
    self\gameActionCrud(gameKey, input)
  else
    self\setSelectedAction(gameKey)
  return
do
  jm_fn_11 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameKey')) and (java_a2 == nil or java_is(java_a2, 'Input'))
  java_overload(GameInputMappingCanvas, 'processInputMapping', 2, jm_fn_11)
GameInputMappingCanvas.setSelectedAction = (gameKey) =>
  self.logUtil\putF(tostring(StringMaker.new()\append('Selected GameKey: ')\append(self.stringUtil\toString(gameKey))), self, 'setSelectedAction')
  self.selectedGameKey = gameKey
  self.selectedInput = self.NONE
  self.helpPaintable\update(self.selectedGameKey, self.selectedInput)
  self.repaintBehavior\onChangeRepaint(self)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameKey'))
  java_overload(GameInputMappingCanvas, 'setSelectedAction', 1, jm_fn_12)
GameInputMappingCanvas.gameActionCrud = (gameKey, input) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('Start GameKey: ')
  stringBuffer\append(self.stringUtil\toString(self.selectedGameKey))
  stringBuffer\append(' Input: ')
  stringBuffer\append(self.stringUtil\toString(self.selectedInput))
  self.logUtil\putF(tostring(stringBuffer), self, 'gameActionCrud')
  if rawequal(self.selectedInput, self.NONE)
    list = self.inputMapping\getInputMapping()\getMappedInput(self.selectedGameKey)
    isInputAlreadyMappedToSelectedAction = list\contains(input)
    if isInputAlreadyMappedToSelectedAction
      self.logUtil\putF(tostring(StringMaker.new()\append('Already Mapped Input: ')\append(self.stringUtil\toString(input))), self, 'gameActionCrud')
      self.selectedInput = input
      self.helpPaintable\update(self.selectedGameKey, self.selectedInput)
      self.repaintBehavior\onChangeRepaint(self)
    else
      self\addNewMapping(gameKey, input)
  elseif self.inputMapping\isDelete(input)
    self\deleteCurrentMapping()
  else
    self\setSelectedAction(gameKey)
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameKey')) and (java_a2 == nil or java_is(java_a2, 'Input'))
  java_overload(GameInputMappingCanvas, 'gameActionCrud', 2, jm_fn_13)
GameInputMappingCanvas.addNewMapping = (gameKey, input) =>
  METHOD_NAME = 'addNewMapping'
  self.logUtil\putF(self.commonStrings.START, self, METHOD_NAME)
  isInputAlreadyMapped = self.inputMapping\getInputMapping()\isMapped(input)
  if (not (isInputAlreadyMapped)) and (not (self.inputMapping\isSystemInput(input)))
    stringBuffer = StringMaker.new()
    stringBuffer\append('Add Key Mapping : GameKey: ')
    stringBuffer\append(self.stringUtil\toString(self.selectedGameKey))
    stringBuffer\append(' Input: ')
    stringBuffer\append(self.stringUtil\toString(self.selectedInput))
    self.logUtil\putF(tostring(stringBuffer), self, METHOD_NAME)
    self.inputMapping\getInputMapping()\add(self.selectedGameKey, input)
    self.selectedInput = input
    self\update()
  else
    self.logUtil\putF('Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to', self, METHOD_NAME)
    self\setSelectedAction(gameKey)
  return
do
  jm_fn_14 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameKey')) and (java_a2 == nil or java_is(java_a2, 'Input'))
  java_overload(GameInputMappingCanvas, 'addNewMapping', 2, jm_fn_14)
GameInputMappingCanvas.deleteCurrentMapping = =>
  METHOD_NAME = 'deleteCurrentMapping'
  list = self.inputMapping\getInputMapping()\getMappedInput(self.selectedGameKey)
  if list\size() > 1
    stringBuffer = StringMaker.new()
    stringBuffer\append('Start GameKey: ')
    stringBuffer\append('Remove Key Mapping: GameKey: ')
    stringBuffer\append(self.stringUtil\toString(self.selectedGameKey))
    stringBuffer\append(' Input: ')
    stringBuffer\append(self.stringUtil\toString(self.selectedInput))
    self.logUtil\putF(tostring(stringBuffer), self, METHOD_NAME)
    self.inputMapping\getInputMapping()\remove(self.selectedGameKey, self.selectedInput)
    self.selectedInput = self.NONE
    self\update()
  else
    self.logUtil\putF('Can\'t Remove Last Key Mapping', self, METHOD_NAME)
  return
java_overload(GameInputMappingCanvas, 'deleteCurrentMapping', 0)
GameInputMappingCanvas.setDefault = =>
  self.inputMapping\setDefault(self.abeClientInformation)
  self.helpPaintable\update(self.NONE, self.NONE)
  self.repaintBehavior\onChangeRepaint(self)
  return
java_overload(GameInputMappingCanvas, 'setDefault', 0)
GameInputMappingCanvas.update = =>
  self.inputMapping\update(self.abeClientInformation)
  self.helpPaintable\update(self.selectedGameKey, self.selectedInput)
  self.repaintBehavior\onChangeRepaint(self)
  return
java_overload(GameInputMappingCanvas, 'update', 0)
GameInputMappingCanvas.paint = (graphics) =>
  self.colorFillPaintable\paint(graphics)
  self.helpPaintable\paint(graphics)
  self.paintable\paint(graphics)
  java_super(GameCommandCanvas, 'paint', 1)(self, graphics)
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(GameInputMappingCanvas, 'paint', 1, jm_fn_15)
GameInputMappingCanvas.NAME = 'GameInputMappingCanvas'
GameInputMappingCanvas.DISPLAY = Command.new('Controls', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 2)
GameInputMappingCanvas.DEFAULT = Command.new('Default', StringUtil.getInstance().EMPTY_STRING, Command.SCREEN, 2)
return GameInputMappingCanvas

