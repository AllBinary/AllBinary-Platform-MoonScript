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
-- package org.allbinary.game.ag.life
Life = {}
package.loaded['org.allbinary.game.ag.life.Life'] = Life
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
LifeInterface = require('org.allbinary.game.ag.life.LifeInterface')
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
Life.__index = Life
Life.className = 'Life'
Life.javaClassName = 'org.allbinary.game.ag.life.Life'
Life.java_implements = ' LifeInterface '
Life.java_interfaces = ->
  return {LifeInterface}
Life._init_fields = =>
  if self.lives == nil
    self.lives = 0
  if self.startLives == nil
    self.startLives = 0
  if self.maxlives == nil
    self.maxlives = 0
  return
Life.createLife = ->
  jm_fn_4 = ->
    do
      return '__jreturn', Life.new(0, 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(require('java.lang.RuntimeException').new(), 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
Life._jinit = (self, lives, maxlives) ->
  Life._init_fields(self)
  self.maxlives = maxlives
  if lives > self.maxlives
    error(require('java.lang.Exception').new('To Many Lives'), 0)
  self.lives = lives
  self.startLives = lives
  return self
Life.new = (...) ->
  self = setmetatable({}, Life)
  Life._jinit(self, ...)
  return self
Life.get = =>
  return self.lives
Life.set = (lives) =>
  self.lives = lives
  return
Life.reset = =>
  self.lives = self.startLives
  return
Life.add = (lives) =>
  if not (self\reachedLimit())
    if self.lives + lives <= self\getMaxlives()
      self.lives = (self.lives + lives)
    else
      self.lives = self\getMaxlives()
  return
Life.isAlive = =>
  if self.lives <= 0
    return false
  else
    return true
  return
Life.getMaxlives = =>
  return self.maxlives
Life.reachedLimit = =>
  if self.lives > self.maxlives or self.lives < 0
    return true
  else
    return false
  return
Life.deaths = (lives) =>
  if not (self\reachedLimit())
    if self.lives - lives >= 0
      self.lives = (self.lives - lives)
    else
      self.lives = 0
  return
Life.getStartLives = =>
  return self.startLives
Life.setStartLives = (startLives) =>
  self.startLives = startLives
  return
Life.NO_LIFE = Life.createLife()
return Life

