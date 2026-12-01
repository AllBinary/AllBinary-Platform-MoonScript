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
ConstructorUtil = {}
package.loaded['org.allbinary.logic.java.anyType.ConstructorUtil'] = ConstructorUtil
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
Constructor = java_lazy('java.lang.reflect.Constructor')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
ConstructorUtil.__index = ConstructorUtil
ConstructorUtil.className = 'ConstructorUtil'
ConstructorUtil.javaClassName = 'org.allbinary.logic.java.anyType.ConstructorUtil'
ConstructorUtil._jinit = (self) ->
  return self
ConstructorUtil.new = (...) ->
  self = setmetatable({}, ConstructorUtil)
  ConstructorUtil._jinit(self, ...)
  return self
ConstructorUtil.viewAll = (myClass, lineBreak) ->
  stringBuffer = StringMaker.new()
  constructor = myClass\getConstructors()
  stringBuffer\append('Constructors: ')
  stringBuffer\append(lineBreak)
  for index = 0, (constructor.n or (#constructor)) - 1
    stringBuffer\append(ConstructorUtil.view(constructor[index + 1], lineBreak))
  return tostring(stringBuffer)
ConstructorUtil.view = (constructor, lineBreak) ->
  if not rawequal(constructor, nil)
    commonSeps = CommonSeps.getInstance()
    stringBuffer = StringMaker.new()
    stringBuffer\append(constructor\getName())
    classes = constructor\getParameterTypes()
    for index = 0, (classes.n or (#classes)) - 1
      stringBuffer\append(commonSeps.SPACE)
      stringBuffer\append(classes[index + 1]\getName())
      stringBuffer\append(commonSeps.COLON)
      stringBuffer\appendint(index)
    stringBuffer\append(lineBreak)
    return tostring(stringBuffer)
  else
    return 'Constructor Null'
  return
return ConstructorUtil

