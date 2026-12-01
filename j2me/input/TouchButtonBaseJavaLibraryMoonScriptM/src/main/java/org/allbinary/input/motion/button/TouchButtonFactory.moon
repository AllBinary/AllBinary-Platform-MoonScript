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
TouchButtonFactory = {}
package.loaded['org.allbinary.input.motion.button.TouchButtonFactory'] = TouchButtonFactory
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
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
TouchButtonFactory.__index = TouchButtonFactory
TouchButtonFactory.className = 'TouchButtonFactory'
TouchButtonFactory.javaClassName = 'org.allbinary.input.motion.button.TouchButtonFactory'
TouchButtonFactory._init_fields = =>
  self.LIST = BasicArrayListUtil.getInstance()\getImmutableInstance()
  self.list = self.LIST
  self.savedList = self.LIST
  self.saved = false
  return
TouchButtonFactory.getInstance = ->
  return TouchButtonFactory.SINGLETON
TouchButtonFactory._jinit = (self) ->
  TouchButtonFactory._init_fields(self)
  return self
TouchButtonFactory.new = (...) ->
  self = setmetatable({}, TouchButtonFactory)
  TouchButtonFactory._jinit(self, ...)
  return self
TouchButtonFactory.defaultList = =>
  self.list = self.LIST
  self\toggle(false, self.LIST)
  return
TouchButtonFactory.toggle = (save, list) =>
  if not rawequal(list, BasicArrayListUtil.getInstance()\getImmutableInstance())
    self.savedList = list
    if not (self.saved)
      self.list = self.savedList
  else
    if save
      if not (self.saved)
        self.saved = true
        self.savedList = self.list
        self.list = self.LIST
      else
        nil
    else
      self.list = self.savedList
      self.saved = false
  return
TouchButtonFactory.setList = (list) =>
  if rawequal(list, nil)
    error(require('java.lang.Exception').new('Null List'), 0)
  self.list = list
  return
TouchButtonFactory.getList = =>
  return self.list
TouchButtonFactory.SINGLETON = TouchButtonFactory.new()
return TouchButtonFactory

