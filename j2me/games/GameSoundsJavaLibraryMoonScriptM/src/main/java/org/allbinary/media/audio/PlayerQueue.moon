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
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
NoSound = java_lazy('org.allbinary.media.audio.NoSound')
Sound = java_lazy('org.allbinary.media.audio.Sound')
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
PlayerQueue.__index = PlayerQueue
PlayerQueue.className = 'PlayerQueue'
PlayerQueue.javaClassName = 'org.allbinary.media.audio.PlayerQueue'
PlayerQueue._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  self.list = BasicArrayListD.new()
  if self.max == nil
    self.max = 0
  return
PlayerQueue._jinit = (self, max) ->
  PlayerQueue._init_fields(self)
  self.max = max
  return self
PlayerQueue.new = (...) ->
  self = setmetatable({}, PlayerQueue)
  PlayerQueue._jinit(self, ...)
  return self
PlayerQueue.add = (sound) =>
  jm_fn_3 = ->
    if not (self.list\contains(sound))
      self.list\add(sound)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.put(self.commonStrings.EXCEPTION, self, self.commonStrings.ADD)
  return
PlayerQueue.process = =>
  sound = NoSound.getInstance()
  jm_fn_4 = ->
    played = false
    if self.list\size() > 0
      sound = self.list\removeAt(0)
      if not rawequal(sound, nil)
        sound\getPlayerP()\start()
      while self.list\size() > self.max
        self.list\removeAt(0)
      played = true
    do
      return '__jreturn', played
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    resource = StringUtil.getInstance().EMPTY_STRING
    if not rawequal(sound, nil)
      resource = sound\getResource()
    PreLogUtil.put(tostring(StringMaker.new()\append(self.commonStrings.EXCEPTION_LABEL)\append(resource)), self, self.commonStrings.PROCESS)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
PlayerQueue.clear = =>
  self.list\clear()
  return
PlayerQueue.toString = =>
  return tostring(StringMaker.new()\append(PlayerQueue.TOTAL)\appendint(self.list\size()))
PlayerQueue.__tostring = (self) ->
  return self\toString()
PlayerQueue.TOTAL = 'Sounds In Queue: '
return PlayerQueue

