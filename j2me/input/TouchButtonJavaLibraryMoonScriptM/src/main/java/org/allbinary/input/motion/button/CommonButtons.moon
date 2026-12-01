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
-- package org.allbinary.input.motion.button
CommonButtons = {}
package.loaded['org.allbinary.input.motion.button.CommonButtons'] = CommonButtons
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
PointFactory = java_lazy('org.allbinary.graphics.PointFactory')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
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
CommonButtons.__index = CommonButtons
CommonButtons.className = 'CommonButtons'
CommonButtons.javaClassName = 'org.allbinary.input.motion.button.CommonButtons'
CommonButtons._init_fields = =>
  if self.STANDARD_BUTTON_SIZE == nil
    self.STANDARD_BUTTON_SIZE = 0
  if self.NORMAL_BUTTON == nil
    self.NORMAL_BUTTON = nil
  if self.LARGE_BUTTON == nil
    self.LARGE_BUTTON = nil
  return
CommonButtons.getInstance = ->
  return CommonButtons.instance_f
CommonButtons._jinit = (self) ->
  CommonButtons._init_fields(self)
  displayInfo = DisplayInfoSingleton.getInstance()
  commonButtonSize = 128
  while commonButtonSize > 64
    totalColumns = displayInfo\getLastWidth() / commonButtonSize
    totalRows = displayInfo\getLastHeight() / commonButtonSize
    max = totalColumns
    if totalRows > max
      max = totalRows
    if max > 9
      break
    commonButtonSize = ((commonButtonSize) // (1 << (1)))
  self.STANDARD_BUTTON_SIZE = commonButtonSize
  self.NORMAL_BUTTON = Rectangle.new(PointFactory.getInstance().ZERO_ZERO, self.STANDARD_BUTTON_SIZE, self.STANDARD_BUTTON_SIZE)
  self.LARGE_BUTTON = Rectangle.new(PointFactory.getInstance().ZERO_ZERO, (((((self.STANDARD_BUTTON_SIZE) << ((1) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000), (((((self.STANDARD_BUTTON_SIZE) << ((1) & 31)) + 0x80000000) & 0xffffffff) - 0x80000000))
  return self
CommonButtons.new = (...) ->
  self = setmetatable({}, CommonButtons)
  CommonButtons._jinit(self, ...)
  return self
CommonButtons.instance_f = CommonButtons.new()
return CommonButtons

