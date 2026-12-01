-- 
-- To change this license header, choose License Headers in Project Properties.
-- To change this template file, choose Tools | Templates
-- and open the template in the editor.
-- Generated Code Do Not Modify
-- package org.allbinary.game.multiplayer.layer
RemoteInfo = {}
package.loaded['org.allbinary.game.multiplayer.layer.RemoteInfo'] = RemoteInfo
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
RemoteInfo.__index = RemoteInfo
RemoteInfo.className = 'RemoteInfo'
RemoteInfo.javaClassName = 'org.allbinary.game.multiplayer.layer.RemoteInfo'
RemoteInfo._jinit = (self, username, actorSessionId, playerInputId, id) ->
  return self
RemoteInfo.new = (...) ->
  self = setmetatable({}, RemoteInfo)
  RemoteInfo._jinit(self, ...)
  return self
RemoteInfo.NEW_PLAYER_ID = 0
RemoteInfo.REMOTE_INFO = RemoteInfo.new(StringUtil.getInstance().EMPTY_STRING, -1, -1, RemoteInfo.NEW_PLAYER_ID)
return RemoteInfo

