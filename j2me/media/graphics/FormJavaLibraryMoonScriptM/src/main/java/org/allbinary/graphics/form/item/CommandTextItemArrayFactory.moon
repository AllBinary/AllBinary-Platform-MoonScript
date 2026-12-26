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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
CommandTextItemArrayFactory.__index = CommandTextItemArrayFactory
CommandTextItemArrayFactory.className = 'CommandTextItemArrayFactory'
CommandTextItemArrayFactory.javaClassName = 'org.allbinary.graphics.form.item.CommandTextItemArrayFactory'
CommandTextItemArrayFactory._init_fields = =>
  self.list_pCommandTextItemArrayFactory = BasicArrayListD.new()
  if self.visitorInterface_pCommandTextItemArrayFactory == nil
    self.visitorInterface_pCommandTextItemArrayFactory = nil
  return
CommandTextItemArrayFactory._jinit = (self, visitorInterface) ->
  CommandTextItemArrayFactory._init_fields(self)
  self.visitorInterface_pCommandTextItemArrayFactory = visitorInterface
  return self
CommandTextItemArrayFactory.new = (...) ->
  self = setmetatable({}, CommandTextItemArrayFactory)
  CommandTextItemArrayFactory._jinit(self, ...)
  return self
CommandTextItemArrayFactory.getInstance = (vector, backgroundBasicColor, foregroundBasicColor) =>
  vectorUtil = VectorUtil.getInstance()
  size = vectorUtil\getSize(vector)
  self.list_pCommandTextItemArrayFactory\clear()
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
      aBoolean = self.visitorInterface_pCommandTextItemArrayFactory\visit(command)
      if aBoolean
        textItem = CommandTextItem.new(command, ImageItem.LAYOUT_DEFAULT, StringUtil.getInstance().EMPTY_STRING, backgroundBasicColor, foregroundBasicColor)
        self.list_pCommandTextItemArrayFactory\add(textItem)
  textItemArray = java_new_array(nil, self.list_pCommandTextItemArrayFactory\size())
  size2 = (textItemArray.n or (#textItemArray))
  for index = 0, size2 - 1
    textItemArray[index + 1] = self.list_pCommandTextItemArrayFactory.objectArray[index + 1]
  return textItemArray
return CommandTextItemArrayFactory

