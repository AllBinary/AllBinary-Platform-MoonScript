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
CurrentlyPressedTouchButtonSingleton = {}
package.loaded['org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton'] = CurrentlyPressedTouchButtonSingleton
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
TouchButtonInput = java_lazy('org.allbinary.input.motion.button.TouchButtonInput')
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
CurrentlyPressedTouchButtonSingleton.__index = CurrentlyPressedTouchButtonSingleton
CurrentlyPressedTouchButtonSingleton.className = 'CurrentlyPressedTouchButtonSingleton'
CurrentlyPressedTouchButtonSingleton.javaClassName = 'org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton'
CurrentlyPressedTouchButtonSingleton._init_fields = =>
  self.list = BasicArrayListD.new()
  return
CurrentlyPressedTouchButtonSingleton.getInstance = ->
  return CurrentlyPressedTouchButtonSingleton.instance_f
CurrentlyPressedTouchButtonSingleton._jinit = (self) ->
  CurrentlyPressedTouchButtonSingleton._init_fields(self)
  return self
CurrentlyPressedTouchButtonSingleton.new = (...) ->
  self = setmetatable({}, CurrentlyPressedTouchButtonSingleton)
  CurrentlyPressedTouchButtonSingleton._jinit(self, ...)
  return self
CurrentlyPressedTouchButtonSingleton.size = =>
  return self.list\size()
CurrentlyPressedTouchButtonSingleton.removeAt = (index) =>
  return self.list\removeAt(index)
CurrentlyPressedTouchButtonSingleton.remove = (touchButtonInput) =>
  return self.list\remove(touchButtonInput)
CurrentlyPressedTouchButtonSingleton.get = (index) =>
  return self.list.objectArray[index + 1]
CurrentlyPressedTouchButtonSingleton.contains = (touchButtonInput) =>
  return self.list\contains(touchButtonInput)
CurrentlyPressedTouchButtonSingleton.add = (touchButtonInput) =>
  self.list\add(touchButtonInput)
  return
CurrentlyPressedTouchButtonSingleton.instance_f = CurrentlyPressedTouchButtonSingleton.new()
return CurrentlyPressedTouchButtonSingleton

