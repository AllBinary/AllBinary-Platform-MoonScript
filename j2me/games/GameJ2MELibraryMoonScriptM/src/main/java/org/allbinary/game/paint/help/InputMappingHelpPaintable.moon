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
-- package org.allbinary.game.paint.help
InputMappingHelpPaintable = {}
package.loaded['org.allbinary.game.paint.help.InputMappingHelpPaintable'] = InputMappingHelpPaintable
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
Font = java_lazy('javax.microedition.lcdui.Font')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
GameKey = java_lazy('org.allbinary.game.input.GameKey')
GameKeyFactory = java_lazy('org.allbinary.game.input.GameKeyFactory')
Input = java_lazy('org.allbinary.game.input.Input')
PlatformInputMappingFactory = java_lazy('org.allbinary.game.input.PlatformInputMappingFactory')
GameInputMapping = java_lazy('org.allbinary.game.input.mapping.GameInputMapping')
PersistentInputMapping = java_lazy('org.allbinary.game.input.mapping.PersistentInputMapping')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
BasicColorUtil = java_lazy('org.allbinary.graphics.color.BasicColorUtil')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
HelpPaintable = require('org.allbinary.game.paint.help.HelpPaintable')
UpdateMyFontProperties = java_lazy('org.allbinary.game.paint.help.UpdateMyFontProperties')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
InputMappingHelpPaintable.__index = InputMappingHelpPaintable
InputMappingHelpPaintable.className = 'InputMappingHelpPaintable'
InputMappingHelpPaintable.javaClassName = 'org.allbinary.game.paint.help.InputMappingHelpPaintable'
setmetatable(InputMappingHelpPaintable, {__index: HelpPaintable})
InputMappingHelpPaintable._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.commonSeps = CommonSeps.getInstance()
  self.stringUtil = StringUtil.getInstance()
  self.basicColorFactory = BasicColorFactory.getInstance()
  self.NONE = GameKeyFactory.getInstance().NONE
  self.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  if self.gameInputMappingArray == nil
    self.gameInputMappingArray = nil
  self.keyMappingArray = java_new_array(nil, 0)
  self.actionBasicColor = BasicColorUtil.getInstance().ZERO_ARRAY
  self.inputBasicColorArray = java_new_array(nil, 0, 0)
  if self.selectedBasicColor == nil
    self.selectedBasicColor = nil
  self.updateMyFontProperties = UpdateMyFontProperties.new()
  return
InputMappingHelpPaintable._jinit = (self, gameInputMappingArray, backgroundBasicColor, basicColor) ->
  java_super_init(HelpPaintable, self, 'Input Mapping', backgroundBasicColor, basicColor)
  InputMappingHelpPaintable._init_fields(self)
  self.gameInputMappingArray = gameInputMappingArray
  self\update(self.NONE, self.NONE)
  if rawequal(backgroundBasicColor, self.basicColorFactory.WHITE) or rawequal(basicColor, self.basicColorFactory.WHITE)
    self.selectedBasicColor = self.basicColorFactory.RED
  else
    self.selectedBasicColor = self.basicColorFactory.WHITE
  return self
InputMappingHelpPaintable.new = (...) ->
  self = setmetatable({}, InputMappingHelpPaintable)
  InputMappingHelpPaintable._jinit(self, ...)
  return self
InputMappingHelpPaintable.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  updateMyFontProperties = UpdateMyFontProperties.new()
  updateMyFontProperties.charHeight = font\getHeight()
  stringMaker = StringMaker.new()
  inputInfo = self.inputInfo
  size = (inputInfo.n or (#inputInfo))
  updateMyFontProperties.actionStringArray = java_new_array(nil, size)
  updateMyFontProperties.keymappingBeginWidthArray = java_typed_array('I', java_new_array(0, size))
  updateMyFontProperties.actionStringDeltaXArray = java_typed_array('I', java_new_array(0, size))
  updateMyFontProperties.inputDeltaXArray = java_new_array(0, size, 0)
  updateMyFontProperties.sepArray = java_new_array(nil, size, 0)
  updateMyFontProperties.sepWidthArray = java_new_array(0, size, 0)
  list = nil
  keyMappings = nil
  actionString = nil
  input = nil
  size2 = 0
  for index = 0, size - 1
    list = self.keyMappingArray[index + 1]
    keyMappings = self\get(list)
    stringMaker\delete(0, stringMaker\length())
    actionString = tostring(stringMaker\append(inputInfo[index + 1])\append(self.commonSeps.COLON)\append(self.commonSeps.SPACE)\append(self.commonSeps.SPACE))
    updateMyFontProperties.actionStringArray[index + 1] = actionString
    stringMaker\delete(0, stringMaker\length())
    updateMyFontProperties.keymappingBeginWidthArray[index + 1] = (((font\stringWidth(tostring(stringMaker\append(updateMyFontProperties.actionStringArray[index + 1])\append(keyMappings)))) // (1 << (1))))
    updateMyFontProperties.actionStringDeltaXArray[index + 1] = font\stringWidth(actionString)
    size2 = list\size()
    updateMyFontProperties.inputDeltaXArray[index + 1] = java_typed_array('I', java_new_array(0, size2))
    updateMyFontProperties.sepArray[index + 1] = java_new_array(nil, size2)
    updateMyFontProperties.sepWidthArray[index + 1] = java_typed_array('I', java_new_array(0, size2))
    for index2 = 0, size2 - 1
      input = list.objectArray[index2 + 1]
      updateMyFontProperties.inputDeltaXArray[index + 1][index2 + 1] = font\stringWidth(input\getName())
      updateMyFontProperties.sepArray[index + 1][index2 + 1] = self.EMPTY_STRING
      if index2 + 1 < list\size()
        if rawequal(list\size(), 2)
          updateMyFontProperties.sepArray[index + 1][index2 + 1] = InputMappingHelpPaintable.AND
        else
          if rawequal(index2 + 2, list\size())
            updateMyFontProperties.sepArray[index + 1][index2 + 1] = InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND
          else
            updateMyFontProperties.sepArray[index + 1][index2 + 1] = InputMappingHelpPaintable.SEP
      if not rawequal(updateMyFontProperties.sepArray[index + 1][index2 + 1], self.EMPTY_STRING)
        updateMyFontProperties.sepWidthArray[index + 1][index2 + 1] = font\stringWidth(updateMyFontProperties.sepArray[index + 1][index2 + 1])
  self.updateMyFontProperties = updateMyFontProperties
  java_super(HelpPaintable, 'updateMeasurement', 1)(self, graphics)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(InputMappingHelpPaintable, 'updateMeasurement', 1, jm_fn_3)
InputMappingHelpPaintable.update = (selectedGameKey, selectedInput) =>
  stringMaker = StringMaker.new()
  self.logUtil\putF(tostring(stringMaker\append(CommonLabels.getInstance().START_LABEL)\append('selected GameKey: ')\append(self.stringUtil\toString(selectedGameKey))\append(' Input: ')\append(self.stringUtil\toString(selectedInput))), self, self.commonStrings.UPDATE)
  gameKeyMapping = PlatformInputMappingFactory.getInstance()\getPersistentInputMappingInstance()
  size = (self.gameInputMappingArray.n or (#self.gameInputMappingArray))
  keyInfo = java_new_array(nil, size)
  keyMappingArray = java_new_array(nil, size)
  actionBasicColor = java_new_array(nil, size)
  inputBasicColorArray = java_new_array(nil, size)
  gameInputMapping = nil
  gameKey = nil
  list = nil
  for index = 0, size - 1
    gameInputMapping = self.gameInputMappingArray[index + 1]
    gameKey = gameInputMapping\getGameKey()
    list = gameKeyMapping\getInputMapping()\getMappedInput(gameKey)
    size2 = list\size()
    inputBasicColorArray[index + 1] = java_new_array(nil, size2)
    for index2 = 0, size2 - 1
      inputBasicColorArray[index + 1][index2 + 1] = self.basicColor
    if rawequal(gameKey, selectedGameKey)
      stringMaker\delete(0, stringMaker\length())
      self.logUtil\putF(tostring(stringMaker\append('Found: selected GameKey: ')\append(self.stringUtil\toString(selectedGameKey))), self, self.commonStrings.UPDATE)
      actionBasicColor[index + 1] = self.selectedBasicColor
      indexOfSelectedInput = list\indexOf(selectedInput)
      if indexOfSelectedInput >= 0
        stringMaker\delete(0, stringMaker\length())
        self.logUtil\putF(tostring(stringMaker\append('Found: selected Input: ')\append(self.stringUtil\toString(selectedInput))), self, self.commonStrings.UPDATE)
        inputBasicColorArray[index + 1][indexOfSelectedInput + 1] = self.selectedBasicColor
    else
      actionBasicColor[index + 1] = self.basicColor
    keyInfo[index + 1] = gameInputMapping\getName()
    keyMappingArray[index + 1] = list
  self.keyMappingArray = keyMappingArray
  self.actionBasicColor = actionBasicColor
  self.inputBasicColorArray = inputBasicColorArray
  java_super(HelpPaintable, 'setInputInfoP', 1)(self, keyInfo)
  self.myFontProcessor = self.updateMyFontProcessor
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameKey')) and (java_a2 == nil or java_is(java_a2, 'Input'))
  java_overload(InputMappingHelpPaintable, 'update', 2, jm_fn_4)
InputMappingHelpPaintable.get = (keyList) =>
  stringBuffer = StringMaker.new()
  key = nil
  size = keyList\size()
  for index = 0, size - 1
    key = keyList.objectArray[index + 1]
    stringBuffer\append(key\getName())
    if index + 1 < keyList\size()
      if rawequal(keyList\size(), 2)
        stringBuffer\append(InputMappingHelpPaintable.AND)
      else
        if rawequal(index + 2, keyList\size())
          stringBuffer\append(InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND)
        else
          stringBuffer\append(InputMappingHelpPaintable.SEP)
  return tostring(stringBuffer)
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(InputMappingHelpPaintable, 'get', 1, jm_fn_5)
InputMappingHelpPaintable.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  halfWidth = self.displayInfo\getLastHalfWidth()
  graphics\setColor(require('allbinary_java').number_value(self.basicColor, 'intValue'))
  graphics\drawString(self.title, halfWidth - self.titleBeginWidth, self.updateMyFontProperties.charHeight, self.anchor)
  inputInfo = self.inputInfo
  size = (inputInfo.n or (#inputInfo))
  y = 0
  deltaX = 0
  size2 = 0
  actionString = nil
  input = nil
  list = nil
  sep = nil
  beginWidth = 0
  for index = 0, size - 1
    y = (index + 3) * self.updateMyFontProperties.charHeight
    deltaX = 0
    list = self.keyMappingArray[index + 1]
    size2 = list\size()
    beginWidth = self.updateMyFontProperties.keymappingBeginWidthArray[index + 1]
    graphics\setColor(require('allbinary_java').number_value(self.actionBasicColor[index + 1], 'intValue'))
    actionString = self.updateMyFontProperties.actionStringArray[index + 1]
    graphics\drawString(actionString, halfWidth - beginWidth + deltaX, y, self.anchor)
    deltaX = deltaX + (self.updateMyFontProperties.actionStringDeltaXArray[index + 1])
    for index2 = 0, size2 - 1
      input = list.objectArray[index2 + 1]
      graphics\setColor(require('allbinary_java').number_value(self.inputBasicColorArray[index + 1][index2 + 1], 'intValue'))
      graphics\drawString(input\getName(), halfWidth - beginWidth + deltaX, y, self.anchor)
      deltaX = deltaX + (self.updateMyFontProperties.inputDeltaXArray[index + 1][index2 + 1])
      sep = self.updateMyFontProperties.sepArray[index + 1][index2 + 1]
      graphics\setColor(require('allbinary_java').number_value(self.basicColor, 'intValue'))
      graphics\drawString(sep, halfWidth - beginWidth + deltaX, y, self.anchor)
      deltaX = deltaX + (self.updateMyFontProperties.sepWidthArray[index + 1][index2 + 1])
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(InputMappingHelpPaintable, 'paint', 1, jm_fn_6)
InputMappingHelpPaintable.AND = ' and '
InputMappingHelpPaintable.SEP = ', '
InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND = ', and '
return InputMappingHelpPaintable

