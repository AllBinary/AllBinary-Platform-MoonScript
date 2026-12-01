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
-- package org.allbinary.graphics.form.item
CommandTextItemArrayFactory = {}
package.loaded['org.allbinary.graphics.form.item.CommandTextItemArrayFactory'] = CommandTextItemArrayFactory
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
ImageItem = java_lazy('javax.microedition.lcdui.ImageItem')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
ScreenInfo = java_lazy('org.allbinary.graphics.form.ScreenInfo')
VectorUtil = java_lazy('org.allbinary.logic.VectorUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Visitor = java_lazy('org.allbinary.logic.util.visitor.Visitor')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
CommandTextItem = java_lazy('org.allbinary.graphics.form.item.CommandTextItem')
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
CommandTextItemArrayFactory.__index = CommandTextItemArrayFactory
CommandTextItemArrayFactory.className = 'CommandTextItemArrayFactory'
CommandTextItemArrayFactory.javaClassName = 'org.allbinary.graphics.form.item.CommandTextItemArrayFactory'
CommandTextItemArrayFactory._init_fields = =>
  self.list = BasicArrayListD.new()
  if self.visitorInterface == nil
    self.visitorInterface = nil
  return
CommandTextItemArrayFactory._jinit = (self, visitorInterface) ->
  CommandTextItemArrayFactory._init_fields(self)
  self.visitorInterface = visitorInterface
  return self
CommandTextItemArrayFactory.new = (...) ->
  self = setmetatable({}, CommandTextItemArrayFactory)
  CommandTextItemArrayFactory._jinit(self, ...)
  return self
CommandTextItemArrayFactory.getInstance = (vector, backgroundBasicColor, foregroundBasicColor) =>
  vectorUtil = VectorUtil.getInstance()
  size = vectorUtil\getSize(vector)
  self.list\clear()
  textItem = nil
  priorityLimit = 7
  displayInfo = DisplayInfoSingleton.getInstance()
  isLargeEnoughDisplayForBigMenu = (displayInfo\isPortrait() and displayInfo\getLastHeight() >= ScreenInfo.getInstance().MEDIUM_WIDTH) or ((not (displayInfo\isPortrait())) and displayInfo\getLastWidth() >= ScreenInfo.getInstance().MEDIUM_WIDTH)
  if (not (isLargeEnoughDisplayForBigMenu)) and size > 3
    priorityLimit = 3
  command = nil
  for index = 0, size - 1
    command = vectorUtil\elementAt(vector, index)
    if command\getPriority() < priorityLimit
      aBoolean = self.visitorInterface\visit(command)
      if aBoolean
        textItem = CommandTextItem.new(command, ImageItem.LAYOUT_DEFAULT, StringUtil.getInstance().EMPTY_STRING, backgroundBasicColor, foregroundBasicColor)
        self.list\add(textItem)
  textItemArray = java_new_array(nil, self.list\size())
  size2 = (textItemArray.n or (#textItemArray))
  for index = 0, size2 - 1
    textItemArray[index + 1] = self.list.objectArray[index + 1]
  return textItemArray
return CommandTextItemArrayFactory

