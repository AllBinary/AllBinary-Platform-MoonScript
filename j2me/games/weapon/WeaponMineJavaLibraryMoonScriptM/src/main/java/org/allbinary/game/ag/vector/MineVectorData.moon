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
-- package org.allbinary.game.ag.vector
MineVectorData = {}
package.loaded['org.allbinary.game.ag.vector.MineVectorData'] = MineVectorData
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
MineVectorData.__index = MineVectorData
MineVectorData.className = 'MineVectorData'
MineVectorData.javaClassName = 'org.allbinary.game.ag.vector.MineVectorData'
MineVectorData._jinit = (self) ->
  return self
MineVectorData.new = (...) ->
  self = setmetatable({}, MineVectorData)
  MineVectorData._jinit(self, ...)
  return self
MineVectorData.points = {{{jt: 'I', 10, 5}, {jt: 'I', 2, 6}, {jt: 'I', 1000, 1000}, {jt: 'I', 2, 2}, {jt: 'I', 10, 9}, {jt: 'I', 1000, 1000}, {jt: 'I', 10, 2}, {jt: 'I', 2, 9}, {jt: 'I', 1000, 1000}, {jt: 'I', 2, 5}, {jt: 'I', 10, 6}, {jt: 'I', 1000, 1000}, {jt: 'I', 7, 9}, {jt: 'I', 5, 2}, {jt: 'I', 1000, 1000}, {jt: 'I', 7, 2}, {jt: 'I', 5, 9}, {jt: 'I', 1000, 1000}}}
return MineVectorData

