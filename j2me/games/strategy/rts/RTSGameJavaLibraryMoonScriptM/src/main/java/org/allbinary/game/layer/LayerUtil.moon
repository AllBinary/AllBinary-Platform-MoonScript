-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2003 AllBinary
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
-- package org.allbinary.game.layer
LayerUtil = {}
package.loaded['org.allbinary.game.layer.LayerUtil'] = LayerUtil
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
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
PositionStrings = java_lazy('org.allbinary.math.PositionStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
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
LayerUtil.__index = LayerUtil
LayerUtil.className = 'LayerUtil'
LayerUtil.javaClassName = 'org.allbinary.game.layer.LayerUtil'
LayerUtil._jinit = (self) ->
  return self
LayerUtil.new = ->
  return LayerUtil._jinit(setmetatable({}, LayerUtil))
LayerUtil.toString = (hashtable, x, y, z) ->
  commonSeps = CommonSeps.getInstance()
  positionStrings = PositionStrings.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(LayerUtil.HASHTABLE)
  stringBuffer\append(StringUtil.getInstance()\toString(hashtable))
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(positionStrings.X_LABEL)
  stringBuffer\appendint(x)
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(positionStrings.Y_LABEL)
  stringBuffer\appendint(y)
  stringBuffer\append(commonSeps.SPACE)
  stringBuffer\append(positionStrings.Z_LABEL)
  stringBuffer\appendint(z)
  return tostring(stringBuffer)
LayerUtil.HASHTABLE = 'Hashtable: '
return LayerUtil

