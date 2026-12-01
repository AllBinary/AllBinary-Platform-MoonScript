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

