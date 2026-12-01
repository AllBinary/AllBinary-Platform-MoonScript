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
UpdateMyFontProperties = {}
package.loaded['org.allbinary.game.paint.help.UpdateMyFontProperties'] = UpdateMyFontProperties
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
UpdateMyFontProperties.__index = UpdateMyFontProperties
UpdateMyFontProperties.className = 'UpdateMyFontProperties'
UpdateMyFontProperties.javaClassName = 'org.allbinary.game.paint.help.UpdateMyFontProperties'
UpdateMyFontProperties._init_fields = =>
  self.actionStringArray = StringUtil.getInstance()\getArrayInstance()
  self.keymappingBeginWidthArray = NullUtil.getInstance().NULL_INT_ARRAY
  self.actionStringDeltaXArray = NullUtil.getInstance().NULL_INT_ARRAY
  self.inputDeltaXArray = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY
  self.sepArray = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY_OF_ARRAYS
  self.sepWidthArray = NullUtil.getInstance().NULL_INT_ARRAY_ARRAY
  if self.charHeight == nil
    self.charHeight = 0
  return
UpdateMyFontProperties._jinit = (self) ->
  UpdateMyFontProperties._init_fields(self)
  return self
UpdateMyFontProperties.new = ->
  return UpdateMyFontProperties._jinit(setmetatable({}, UpdateMyFontProperties))
return UpdateMyFontProperties

