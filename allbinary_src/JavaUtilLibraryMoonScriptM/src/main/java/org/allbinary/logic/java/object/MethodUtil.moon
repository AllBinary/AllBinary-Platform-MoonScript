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
-- package org.allbinary.logic.java.anyType
MethodUtil = {}
package.loaded['org.allbinary.logic.java.anyType.MethodUtil'] = MethodUtil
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
Method = java_lazy('java.lang.reflect.Method')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
ParamsUtil = java_lazy('org.allbinary.logic.java.anyType.ParamsUtil')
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
MethodUtil.__index = MethodUtil
MethodUtil.className = 'MethodUtil'
MethodUtil.javaClassName = 'org.allbinary.logic.java.anyType.MethodUtil'
MethodUtil._jinit = (self) ->
  return self
MethodUtil.new = (...) ->
  self = setmetatable({}, MethodUtil)
  MethodUtil._jinit(self, ...)
  return self
MethodUtil.viewAll = (myClass, lineBreak) ->
  stringBuffer = StringMaker.new()
  method = myClass\getMethods()
  stringBuffer\append('Methods: ')
  stringBuffer\append(lineBreak)
  for index = 0, (method.n or (#method)) - 1
    stringBuffer\append(method[index + 1]\getReturnType()\getName())
    stringBuffer\append(' ')
    stringBuffer\append(method[index + 1]\getName())
    stringBuffer\append('(')
    ParamsUtil.viewParams(method[index + 1]\getParameterTypes())
    stringBuffer\append(')')
    stringBuffer\append(lineBreak)
  return tostring(stringBuffer)
return MethodUtil

