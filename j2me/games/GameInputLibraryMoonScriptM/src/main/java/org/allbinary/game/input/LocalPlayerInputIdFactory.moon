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
-- package org.allbinary.game.input
LocalPlayerInputIdFactory = {}
package.loaded['org.allbinary.game.input.LocalPlayerInputIdFactory'] = LocalPlayerInputIdFactory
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
AnalogLocationInputFactory = java_lazy('org.allbinary.game.input.analog.AnalogLocationInputFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
LocalPlayerInputIdFactory.__index = LocalPlayerInputIdFactory
LocalPlayerInputIdFactory.className = 'LocalPlayerInputIdFactory'
LocalPlayerInputIdFactory.javaClassName = 'org.allbinary.game.input.LocalPlayerInputIdFactory'
LocalPlayerInputIdFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.MAX_NUMBER_OF_PLAYERS = 6
  self.MAX_FAST_DEVICEID = 65
  self.deviceIdToplayerId = java_typed_array('I', java_new_array(0, self.MAX_FAST_DEVICEID))
  self.playerIdToDeviceId = java_typed_array('I', java_new_array(0, self.MAX_NUMBER_OF_PLAYERS))
  self.playersInPlay = java_new_array(false, self.MAX_NUMBER_OF_PLAYERS)
  self.totalDevicesMapped = 0
  return
LocalPlayerInputIdFactory._jinit = (self) ->
  LocalPlayerInputIdFactory._init_fields(self)
  for index = (self.deviceIdToplayerId.n or (#self.deviceIdToplayerId)) - 1, 0, -1
    self.deviceIdToplayerId[index + 1] = -1
  return self
LocalPlayerInputIdFactory.new = (...) ->
  self = setmetatable({}, LocalPlayerInputIdFactory)
  LocalPlayerInputIdFactory._jinit(self, ...)
  return self
LocalPlayerInputIdFactory.getInstance = ->
  return LocalPlayerInputIdFactory.instance_f
LocalPlayerInputIdFactory.getDeviceId = (playerInputId) =>
  return self.playerIdToDeviceId[playerInputId + 1]
LocalPlayerInputIdFactory.getPlayerForDevice = (deviceId) =>
  index = 0
  if deviceId < self.MAX_FAST_DEVICEID
    playerInputId = self.deviceIdToplayerId[deviceId + 1]
    if not rawequal(playerInputId, -1)
      return playerInputId
  else
    for index = self.totalDevicesMapped - 1, 0, -1
      if rawequal(self.playerIdToDeviceId[index + 1], deviceId)
        return index
  index = self.totalDevicesMapped
  if deviceId < self.MAX_FAST_DEVICEID
    self.deviceIdToplayerId[deviceId + 1] = index
  else
    self.logUtil\putF(tostring(StringMaker.new()\append('Added DeviceId: ')\appendint(deviceId)\append(' beyond fast Id list')), self, 'getPlayerForDevice')
  self.playerIdToDeviceId[index + 1] = deviceId
  AnalogLocationInputFactory.getInstance()\addPlayer(self.totalDevicesMapped)
  self.totalDevicesMapped = self.totalDevicesMapped + 1
  self.logUtil\putF(tostring(StringMaker.new()\append('Added DeviceId: ')\appendint(deviceId)\append(' at: ')\appendint(index)\append(' Total: ')\appendint(self.totalDevicesMapped)), self, 'getPlayerForDevice')
  return index
LocalPlayerInputIdFactory.getTotalDevicesInPlay = =>
  total = 0
  for index = self.totalDevicesMapped - 1, 0, -1
    if rawequal(self.playersInPlay[index + 1], true)
      total = total + 1
  return total
LocalPlayerInputIdFactory.isPlayerInPlay = (playerInputId) =>
  return self.playersInPlay[playerInputId + 1]
LocalPlayerInputIdFactory.setPlayerInPlay = (playerInputId) =>
  self.logUtil\putF(tostring(StringMaker.new()\append('Setting PlayerInPlay with playerInputId: ')\appendint(playerInputId)), self, 'setPlayerInPlay')
  self.playersInPlay[playerInputId + 1] = true
  return
LocalPlayerInputIdFactory.setPlayerOutOfPlay = (playerInputId) =>
  self.logUtil\putF(tostring(StringMaker.new()\append('Setting PlayerOutOfPlay with playerInputId: ')\appendint(playerInputId)), self, 'setPlayerOutOfPlay')
  self.playersInPlay[playerInputId + 1] = false
  return
LocalPlayerInputIdFactory.getPlayersInPlay = =>
  return self.playersInPlay
LocalPlayerInputIdFactory.instance_f = LocalPlayerInputIdFactory.new()
return LocalPlayerInputIdFactory

