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
-- package org.allbinary.business.user.commerce.inventory.item.option
BasicOptionItemData = {}
package.loaded['org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData'] = BasicOptionItemData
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
BasicOptionItemData.__index = BasicOptionItemData
BasicOptionItemData.className = 'BasicOptionItemData'
BasicOptionItemData.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData'
BasicOptionItemData._jinit = (self) ->
  return self
BasicOptionItemData.new = ->
  return BasicOptionItemData._jinit(setmetatable({}, BasicOptionItemData))
BasicOptionItemData.OPTION_ONE_TITLE = 'BASICOPTIONITEM_OPTION_ONE_TITLE'
BasicOptionItemData.DEFAULT_OPTION_ITEM = 'BASICOPTIONITEM_DEFAULT_OPTION_ITEM'
BasicOptionItemData.DEFAULT_OPTION_VALUE = 'BASICOPTIONITEM_DEFAULT_OPTION_VALUE'
BasicOptionItemData.OPTION_ONE_ONE_ITEM = 'BASICOPTIONITEM_OPTION_ONE_ONE_ITEM'
BasicOptionItemData.OPTION_ONE_ONE_VALUE = 'BASICOPTIONITEM_OPTION_ONE_ONE_VALUE'
BasicOptionItemData.OPTION_ONE_TWO_ITEM = 'BASICOPTIONITEM_OPTION_ONE_TWO_ITEM'
BasicOptionItemData.OPTION_ONE_TWO_VALUE = 'BASICOPTIONITEM_OPTION_ONE_TWO_VALUE'
BasicOptionItemData.OPTION_ONE_THREE_ITEM = 'BASICOPTIONITEM_OPTION_ONE_THREE_ITEM'
BasicOptionItemData.OPTION_ONE_THREE_VALUE = 'BASICOPTIONITEM_OPTION_ONE_THREE_VALUE'
BasicOptionItemData.OPTION_ONE_FOUR_ITEM = 'BASICOPTIONITEM_OPTION_ONE_FOUR_ITEM'
BasicOptionItemData.OPTION_ONE_FOUR_VALUE = 'BASICOPTIONITEM_OPTION_ONE_FOUR_VALUE'
BasicOptionItemData.OPTION_ONE_FIVE_ITEM = 'BASICOPTIONITEM_OPTION_ONE_FIVE_ITEM'
BasicOptionItemData.OPTION_ONE_FIVE_VALUE = 'BASICOPTIONITEM_OPTION_ONE_FIVE_VALUE'
BasicOptionItemData.OPTION_ONE_SIX_ITEM = 'BASICOPTIONITEM_OPTION_ONE_SIX_ITEM'
BasicOptionItemData.OPTION_ONE_SIX_VALUE = 'BASICOPTIONITEM_OPTION_ONE_SIX_VALUE'
BasicOptionItemData.OPTION_ONE_SEVEN_ITEM = 'BASICOPTIONITEM_OPTION_ONE_SEVEN_ITEM'
BasicOptionItemData.OPTION_ONE_SEVEN_VALUE = 'BASICOPTIONITEM_OPTION_ONE_SEVEN_VALUE'
BasicOptionItemData.OPTION_ONE_EIGHT_ITEM = 'BASICOPTIONITEM_OPTION_ONE_EIGHT_ITEM'
BasicOptionItemData.OPTION_ONE_EIGHT_VALUE = 'BASICOPTIONITEM_OPTION_ONE_EIGHT_VALUE'
BasicOptionItemData.OPTION_ONE_NINE_ITEM = 'BASICOPTIONITEM_OPTION_ONE_NINE_ITEM'
BasicOptionItemData.OPTION_ONE_NINE_VALUE = 'BASICOPTIONITEM_OPTION_ONE_NINE_VALUE'
return BasicOptionItemData

