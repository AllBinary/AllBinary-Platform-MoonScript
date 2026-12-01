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
-- package org.allbinary.logic.string
SpecialCharacterUtil = {}
package.loaded['org.allbinary.logic.string.SpecialCharacterUtil'] = SpecialCharacterUtil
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
HashMap = java_lazy('java.util.HashMap')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
MathData = java_lazy('org.allbinary.logic.math.MathData')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
SpecialCharacterUtil.__index = SpecialCharacterUtil
SpecialCharacterUtil.className = 'SpecialCharacterUtil'
SpecialCharacterUtil.javaClassName = 'org.allbinary.logic.string.SpecialCharacterUtil'
SpecialCharacterUtil._jinit = (self) ->
  return self
SpecialCharacterUtil.new = ->
  return SpecialCharacterUtil._jinit(setmetatable({}, SpecialCharacterUtil))
SpecialCharacterUtil.getHashMap = ->
  commonSeps = CommonSeps.getInstance()
  commonPhoneStrings = CommonPhoneStrings.getInstance()
  stringUtil = StringUtil.getInstance()
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put('!', stringUtil.EMPTY_STRING)
  hashMap\put('@', stringUtil.EMPTY_STRING)
  hashMap\put(commonPhoneStrings.POUND, stringUtil.EMPTY_STRING)
  hashMap\put('$', stringUtil.EMPTY_STRING)
  hashMap\put('%', stringUtil.EMPTY_STRING)
  hashMap\put('^', stringUtil.EMPTY_STRING)
  hashMap\put(commonSeps.AMPERSAND, stringUtil.EMPTY_STRING)
  hashMap\put(commonPhoneStrings.STAR, stringUtil.EMPTY_STRING)
  hashMap\put(commonSeps.PARENTHESIS_OPEN, stringUtil.EMPTY_STRING)
  hashMap\put(commonSeps.PARENTHESIS_CLOSE, stringUtil.EMPTY_STRING)
  hashMap\put(commonSeps.DASH, stringUtil.EMPTY_STRING)
  hashMap\put(commonSeps.UNDERSCORE, stringUtil.EMPTY_STRING)
  hashMap\put(MathData.getInstance().PLUS, stringUtil.EMPTY_STRING)
  hashMap\put(commonSeps.EQUALS, stringUtil.EMPTY_STRING)
  hashMap\put('\\', stringUtil.EMPTY_STRING)
  hashMap\put('|', stringUtil.EMPTY_STRING)
  hashMap\put(AbPathData.getInstance().EXTENSION_SEP, stringUtil.EMPTY_STRING)
  hashMap\put(',', stringUtil.EMPTY_STRING)
  hashMap\put('<', stringUtil.EMPTY_STRING)
  hashMap\put('>', stringUtil.EMPTY_STRING)
  hashMap\put('?', stringUtil.EMPTY_STRING)
  hashMap\put(AbPathData.getInstance().SEPARATOR, stringUtil.EMPTY_STRING)
  hashMap\put('~', stringUtil.EMPTY_STRING)
  hashMap\put('`', stringUtil.EMPTY_STRING)
  return hashMap
return SpecialCharacterUtil

