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
-- package org.allbinary.media.audio
PlayerQueue = {}
package.loaded['org.allbinary.media.audio.PlayerQueue'] = PlayerQueue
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
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
NoSound = java_lazy('org.allbinary.media.audio.NoSound')
Sound = java_lazy('org.allbinary.media.audio.Sound')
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
PlayerQueue.__index = PlayerQueue
PlayerQueue.className = 'PlayerQueue'
PlayerQueue.javaClassName = 'org.allbinary.media.audio.PlayerQueue'
PlayerQueue._init_fields = =>
  self.commonStrings_pPlayerQueue = CommonStrings.getInstance()
  self.list_pPlayerQueue = BasicArrayListD.new()
  if self.max_pPlayerQueue == nil
    self.max_pPlayerQueue = 0
  return
PlayerQueue._jinit = (self, max) ->
  PlayerQueue._init_fields(self)
  self.max_pPlayerQueue = max
  return self
PlayerQueue.new = (...) ->
  self = setmetatable({}, PlayerQueue)
  PlayerQueue._jinit(self, ...)
  return self
PlayerQueue.add = (sound) =>
  jm_fn_3 = ->
    if not (self.list_pPlayerQueue\contains(sound))
      self.list_pPlayerQueue\add(sound)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.put(self.commonStrings_pPlayerQueue.EXCEPTION, self, self.commonStrings_pPlayerQueue.ADD)
  if not try_ok
    error(try_error, 0)
  return
PlayerQueue.process = =>
  sound = NoSound.getInstance()
  jm_fn_4 = ->
    played = false
    if self.list_pPlayerQueue\size() > 0
      sound = self.list_pPlayerQueue\removeAt(0)
      if not rawequal(sound, nil)
        sound\getPlayerP()\start()
      while self.list_pPlayerQueue\size() > self.max_pPlayerQueue
        self.list_pPlayerQueue\removeAt(0)
      played = true
    do
      return '__jreturn', played
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      resource = StringUtil.getInstance().EMPTY_STRING
      if not rawequal(sound, nil)
        resource = sound\getResource()
      PreLogUtil.put(require('allbinary_java').to_string(StringMaker.new()\append(self.commonStrings_pPlayerQueue.EXCEPTION_LABEL)\append(resource)), self, self.commonStrings_pPlayerQueue.PROCESS)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
PlayerQueue.clear = =>
  self.list_pPlayerQueue\clear()
  return
PlayerQueue.toString = =>
  return require('allbinary_java').to_string(StringMaker.new()\append(PlayerQueue.TOTAL)\appendint(self.list_pPlayerQueue\size()))
PlayerQueue.__tostring = (self) ->
  return self\toString()
PlayerQueue.TOTAL = 'Sounds In Queue: '
return PlayerQueue

