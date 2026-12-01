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
-- package org.allbinary.business.advertisement
AdConfiguration = {}
package.loaded['org.allbinary.business.advertisement.AdConfiguration'] = AdConfiguration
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
Direction = java_lazy('org.allbinary.direction.Direction')
GameState = java_lazy('org.allbinary.game.state.GameState')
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
AdConfiguration.__index = AdConfiguration
AdConfiguration.className = 'AdConfiguration'
AdConfiguration.javaClassName = 'org.allbinary.business.advertisement.AdConfiguration'
AdConfiguration._init_fields = =>
  if self.INNERACTIVE == nil
    self.INNERACTIVE = nil
  if self.LEADBOLT == nil
    self.LEADBOLT = nil
  if self.ADMOB == nil
    self.ADMOB = nil
  return
AdConfiguration._jinit = (self, advertIdArray) ->
  AdConfiguration._init_fields(self)
  self.INNERACTIVE = advertIdArray[1]
  self.ADMOB = advertIdArray[2]
  self.LEADBOLT = advertIdArray[3]
  return self
AdConfiguration.new = (...) ->
  self = setmetatable({}, AdConfiguration)
  AdConfiguration._jinit(self, ...)
  return self
AdConfiguration.getValidAdSpots = =>
  return java_new_array(nil, 0)
AdConfiguration.process = (gameState) =>
  return
AdConfiguration.processDemo = (state) =>
  return
AdConfiguration.setShowAds = =>
  return
AdConfiguration.setToggleAds = (showAds) =>
  return
AdConfiguration.isShowAds = =>
  return true
return AdConfiguration

