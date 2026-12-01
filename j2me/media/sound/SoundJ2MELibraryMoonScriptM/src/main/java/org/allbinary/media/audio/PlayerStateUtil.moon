-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
PlayerStateUtil = {}
package.loaded['org.allbinary.media.audio.PlayerStateUtil'] = PlayerStateUtil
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
Player = java_lazy('javax.microedition.media.Player')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
PlayerStateUtil.__index = PlayerStateUtil
PlayerStateUtil.className = 'PlayerStateUtil'
PlayerStateUtil.javaClassName = 'org.allbinary.media.audio.PlayerStateUtil'
PlayerStateUtil._init_fields = =>
  self.commonStrings = CommonStrings.getInstance()
  self.UNREALIZED = 'UNREALIZED'
  self.REALIZED = 'REALIZED'
  self.PREFETCHED = 'PREFETCHED'
  self.STARTED = 'STARTED'
  self.CLOSED = 'CLOSED'
  return
PlayerStateUtil._jinit = (self) ->
  PlayerStateUtil._init_fields(self)
  return self
PlayerStateUtil.new = ->
  return PlayerStateUtil._jinit(setmetatable({}, PlayerStateUtil))
PlayerStateUtil.getInstance = ->
  return PlayerStateUtil.instance_f
PlayerStateUtil.convert = (state) =>
  if rawequal(state, Player.UNREALIZED)
    return self.UNREALIZED
  elseif rawequal(state, Player.REALIZED)
    return self.REALIZED
  elseif rawequal(state, Player.PREFETCHED)
    return self.PREFETCHED
  elseif rawequal(state, Player.STARTED)
    return self.STARTED
  elseif rawequal(state, Player.CLOSED)
    return self.CLOSED
  return self.commonStrings.UNKNOWN
PlayerStateUtil.instance_f = PlayerStateUtil.new()
return PlayerStateUtil

