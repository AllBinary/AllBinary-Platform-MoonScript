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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
Life.__index = Life
Life.className = 'Life'
Life.javaClassName = 'org.allbinary.game.ag.life.Life'
Life.java_implements = ' LifeInterface '
Life.java_interfaces = ->
  return {LifeInterface}
Life._init_fields = =>
  if self.lives_pLife == nil
    self.lives_pLife = 0
  if self.startLives_pLife == nil
    self.startLives_pLife = 0
  if self.maxlives_pLife == nil
    self.maxlives_pLife = 0
  return
Life.createLife = ->
  jm_fn_4 = ->
    do
      return '__jreturn', Life.new((((0) + 0x8000 & 0xFFFF) - 0x8000), (((0) + 0x8000 & 0xFFFF) - 0x8000))
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error(require('java.lang.RuntimeException').new(), 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
Life._jinit = (self, lives, maxlives) ->
  Life._init_fields(self)
  self.maxlives_pLife = maxlives
  if lives > self.maxlives_pLife
    error(require('java.lang.Exception').new('To Many Lives'), 0)
  self.lives_pLife = lives
  self.startLives_pLife = lives
  return self
Life.new = (...) ->
  self = setmetatable({}, Life)
  Life._jinit(self, ...)
  return self
Life.get = =>
  return self.lives_pLife
Life.set = (lives) =>
  self.lives_pLife = lives
  return
Life.reset = =>
  self.lives_pLife = self.startLives_pLife
  return
Life.add = (lives) =>
  if not (self\reachedLimit())
    if self.lives_pLife + lives <= self\getMaxlives()
      self.lives_pLife = ((((self.lives_pLife + lives)) + 0x8000 & 0xFFFF) - 0x8000)
    else
      self.lives_pLife = self\getMaxlives()
  return
Life.isAlive = =>
  if self.lives_pLife <= 0
    return false
  else
    return true
  return
Life.getMaxlives = =>
  return self.maxlives_pLife
Life.reachedLimit = =>
  if self.lives_pLife > self.maxlives_pLife or self.lives_pLife < 0
    return true
  else
    return false
  return
Life.deaths = (lives) =>
  if not (self\reachedLimit())
    if self.lives_pLife - lives >= 0
      self.lives_pLife = ((((self.lives_pLife - lives)) + 0x8000 & 0xFFFF) - 0x8000)
    else
      self.lives_pLife = 0
  return
Life.getStartLives = =>
  return self.startLives_pLife
Life.setStartLives = (startLives) =>
  self.startLives_pLife = startLives
  return
Life.NO_LIFE = Life.createLife()
return Life

