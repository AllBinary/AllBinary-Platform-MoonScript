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
AnalogLocationInputFactory = java_lazy('org.allbinary.game.input.analog.AnalogLocationInputFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
LocalPlayerInputIdFactory.__index = LocalPlayerInputIdFactory
LocalPlayerInputIdFactory.className = 'LocalPlayerInputIdFactory'
LocalPlayerInputIdFactory.javaClassName = 'org.allbinary.game.input.LocalPlayerInputIdFactory'
LocalPlayerInputIdFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.MAX_NUMBER_OF_PLAYERS = 6
  self.MAX_FAST_DEVICEID_pLocalPlayerInputIdFactory = 65
  self.deviceIdToplayerId_pLocalPlayerInputIdFactory = java_typed_array('I', java_new_array(0, self.MAX_FAST_DEVICEID_pLocalPlayerInputIdFactory))
  self.playerIdToDeviceId_pLocalPlayerInputIdFactory = java_typed_array('I', java_new_array(0, self.MAX_NUMBER_OF_PLAYERS))
  self.playersInPlay_pLocalPlayerInputIdFactory = java_new_array(false, self.MAX_NUMBER_OF_PLAYERS)
  self.totalDevicesMapped_pLocalPlayerInputIdFactory = 0
  return
LocalPlayerInputIdFactory._jinit = (self) ->
  LocalPlayerInputIdFactory._init_fields(self)
  for index = (self.deviceIdToplayerId_pLocalPlayerInputIdFactory.n or (#self.deviceIdToplayerId_pLocalPlayerInputIdFactory)) - 1, 0, -1
    self.deviceIdToplayerId_pLocalPlayerInputIdFactory[index + 1] = -(1)
  return self
LocalPlayerInputIdFactory.new = (...) ->
  self = setmetatable({}, LocalPlayerInputIdFactory)
  LocalPlayerInputIdFactory._jinit(self, ...)
  return self
LocalPlayerInputIdFactory.getInstance = ->
  return LocalPlayerInputIdFactory.instance_f
LocalPlayerInputIdFactory.getDeviceId = (playerInputId) =>
  return self.playerIdToDeviceId_pLocalPlayerInputIdFactory[playerInputId + 1]
LocalPlayerInputIdFactory.getPlayerForDevice = (deviceId) =>
  index = 0
  if deviceId < self.MAX_FAST_DEVICEID_pLocalPlayerInputIdFactory
    playerInputId = self.deviceIdToplayerId_pLocalPlayerInputIdFactory[deviceId + 1]
    if not rawequal(playerInputId, -(1))
      return playerInputId
  else
    for index = (((self.totalDevicesMapped_pLocalPlayerInputIdFactory - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, -1
      if rawequal(self.playerIdToDeviceId_pLocalPlayerInputIdFactory[index + 1], deviceId)
        return index
  index = self.totalDevicesMapped_pLocalPlayerInputIdFactory
  if deviceId < self.MAX_FAST_DEVICEID_pLocalPlayerInputIdFactory
    self.deviceIdToplayerId_pLocalPlayerInputIdFactory[deviceId + 1] = index
  else
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Added DeviceId: ')\appendint(deviceId)\append(' beyond fast Id list')), self, 'getPlayerForDevice')
  self.playerIdToDeviceId_pLocalPlayerInputIdFactory[index + 1] = deviceId
  AnalogLocationInputFactory.getInstance()\addPlayer(self.totalDevicesMapped_pLocalPlayerInputIdFactory)
  self.totalDevicesMapped_pLocalPlayerInputIdFactory = (((self.totalDevicesMapped_pLocalPlayerInputIdFactory + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Added DeviceId: ')\appendint(deviceId)\append(' at: ')\appendint(index)\append(' Total: ')\appendint(self.totalDevicesMapped_pLocalPlayerInputIdFactory)), self, 'getPlayerForDevice')
  return index
LocalPlayerInputIdFactory.getTotalDevicesInPlay = =>
  total = 0
  for index = (((self.totalDevicesMapped_pLocalPlayerInputIdFactory - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, -1
    if rawequal(self.playersInPlay_pLocalPlayerInputIdFactory[index + 1], true)
      total = (((total + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return total
LocalPlayerInputIdFactory.isPlayerInPlay = (playerInputId) =>
  return self.playersInPlay_pLocalPlayerInputIdFactory[playerInputId + 1]
LocalPlayerInputIdFactory.setPlayerInPlay = (playerInputId) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Setting PlayerInPlay with playerInputId: ')\appendint(playerInputId)), self, 'setPlayerInPlay')
  self.playersInPlay_pLocalPlayerInputIdFactory[playerInputId + 1] = true
  return
LocalPlayerInputIdFactory.setPlayerOutOfPlay = (playerInputId) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Setting PlayerOutOfPlay with playerInputId: ')\appendint(playerInputId)), self, 'setPlayerOutOfPlay')
  self.playersInPlay_pLocalPlayerInputIdFactory[playerInputId + 1] = false
  return
LocalPlayerInputIdFactory.getPlayersInPlay = =>
  return self.playersInPlay_pLocalPlayerInputIdFactory
LocalPlayerInputIdFactory.instance_f = LocalPlayerInputIdFactory.new()
return LocalPlayerInputIdFactory

