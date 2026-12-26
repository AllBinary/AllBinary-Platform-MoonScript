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
TouchButtonLocationHelper = {}
package.loaded['org.allbinary.input.motion.button.TouchButtonLocationHelper'] = TouchButtonLocationHelper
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
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonButtons = java_lazy('org.allbinary.input.motion.button.CommonButtons')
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
local java_round_i
java_round_i = (value) ->
  value = value + 0.5
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  return (value // 1) | 0
local java_round_l
java_round_l = (value) ->
  value = value + 0.5
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  return (value // 1) | 0
TouchButtonLocationHelper.__index = TouchButtonLocationHelper
TouchButtonLocationHelper.className = 'TouchButtonLocationHelper'
TouchButtonLocationHelper.javaClassName = 'org.allbinary.input.motion.button.TouchButtonLocationHelper'
TouchButtonLocationHelper._init_fields = =>
  if self.totalColumns_pTouchButtonLocationHelper == nil
    self.totalColumns_pTouchButtonLocationHelper = 0
  if self.totalRows_pTouchButtonLocationHelper == nil
    self.totalRows_pTouchButtonLocationHelper = 0
  if self.columnsRemainder_pTouchButtonLocationHelper == nil
    self.columnsRemainder_pTouchButtonLocationHelper = 0
  if self.rowsRemainder_pTouchButtonLocationHelper == nil
    self.rowsRemainder_pTouchButtonLocationHelper = 0
  if self.columnsRemainderHalf_pTouchButtonLocationHelper == nil
    self.columnsRemainderHalf_pTouchButtonLocationHelper = 0
  if self.rowsRemainderHalf_pTouchButtonLocationHelper == nil
    self.rowsRemainderHalf_pTouchButtonLocationHelper = 0
  return
TouchButtonLocationHelper._jinit = (self) ->
  TouchButtonLocationHelper._init_fields(self)
  buttonSize = CommonButtons.getInstance().STANDARD_BUTTON_SIZE
  displayInfo = DisplayInfoSingleton.getInstance()
  self.totalColumns_pTouchButtonLocationHelper = java_round_i((displayInfo\getLastWidth() + 0.0) / (buttonSize + 0.0))
  self.totalRows_pTouchButtonLocationHelper = java_round_i((displayInfo\getLastHeight() + 0.0) / (buttonSize + 0.0))
  self.columnsRemainder_pTouchButtonLocationHelper = java_irem(displayInfo\getLastWidth(), buttonSize)
  self.columnsRemainderHalf_pTouchButtonLocationHelper = (((self.columnsRemainder_pTouchButtonLocationHelper) // (1 << ((1) & 31))))
  self.rowsRemainder_pTouchButtonLocationHelper = java_irem(displayInfo\getLastHeight(), buttonSize)
  self.rowsRemainderHalf_pTouchButtonLocationHelper = (((self.rowsRemainder_pTouchButtonLocationHelper) // (1 << ((1) & 31))))
  return self
TouchButtonLocationHelper.new = (...) ->
  self = setmetatable({}, TouchButtonLocationHelper)
  TouchButtonLocationHelper._jinit(self, ...)
  return self
TouchButtonLocationHelper.getTotalColumns = =>
  return self.totalColumns_pTouchButtonLocationHelper
TouchButtonLocationHelper.getTotalRows = =>
  return self.totalRows_pTouchButtonLocationHelper
TouchButtonLocationHelper.getColumnsRemainder = =>
  return self.columnsRemainder_pTouchButtonLocationHelper
TouchButtonLocationHelper.getRowsRemainder = =>
  return self.rowsRemainder_pTouchButtonLocationHelper
TouchButtonLocationHelper.getColumnsRemainderHalf = =>
  return self.columnsRemainderHalf_pTouchButtonLocationHelper
TouchButtonLocationHelper.getRowsRemainderHalf = =>
  return self.rowsRemainderHalf_pTouchButtonLocationHelper
TouchButtonLocationHelper.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('totalColumns: ')
  stringBuffer\appendint(self.totalColumns_pTouchButtonLocationHelper)
  stringBuffer\append(' totalRows: ')
  stringBuffer\appendint(self.totalRows_pTouchButtonLocationHelper)
  stringBuffer\append(' columnsRemainder: ')
  stringBuffer\appendint(self.columnsRemainder_pTouchButtonLocationHelper)
  stringBuffer\append(' rowsRemainder: ')
  stringBuffer\appendint(self.rowsRemainder_pTouchButtonLocationHelper)
  stringBuffer\append(' columnsRemainderHalf: ')
  stringBuffer\appendint(self.columnsRemainderHalf_pTouchButtonLocationHelper)
  stringBuffer\append(' rowsRemainderHalf: ')
  stringBuffer\appendint(self.rowsRemainderHalf_pTouchButtonLocationHelper)
  return require('allbinary_java').to_string(stringBuffer)
TouchButtonLocationHelper.__tostring = (self) ->
  return self\toString()
return TouchButtonLocationHelper

