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
Advertisements = {}
package.loaded['org.allbinary.business.advertisement.Advertisements'] = Advertisements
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
MyRandomFactory = java_lazy('org.allbinary.game.rand.MyRandomFactory')
LockedUtil = java_lazy('org.allbinary.logic.system.security.licensing.LockedUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
AdvertisementProcessorInterface = java_lazy('org.allbinary.business.advertisement.AdvertisementProcessorInterface')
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
Advertisements.__index = Advertisements
Advertisements.className = 'Advertisements'
Advertisements.javaClassName = 'org.allbinary.business.advertisement.Advertisements'
Advertisements._init_fields = =>
  self.bannerList = BasicArrayListD.new()
  self.pageList = BasicArrayListD.new()
  self.myRandomFactory = MyRandomFactory.getInstance()
  return
Advertisements._jinit = (self) ->
  Advertisements._init_fields(self)
  return self
Advertisements.new = ->
  return Advertisements._jinit(setmetatable({}, Advertisements))
Advertisements.addPage = (advertisementProcessorInterface) =>
  if not (self.pageList\contains(advertisementProcessorInterface))
    self.pageList\add(advertisementProcessorInterface)
  return
Advertisements.startRandomPage = =>
  size = self.pageList\size()
  if size > 0
    random = self.myRandomFactory\getAbsoluteNextInt(size)
    advertisementProcessorInterface = self.pageList.objectArray[random + 1]
    advertisementProcessorInterface\start()
  return
Advertisements.processRandomPage = =>
  if LockedUtil.getInstance()\isLocked()
    size = self.pageList\size()
    if size > 0
      random = self.myRandomFactory\getAbsoluteNextInt(size)
      advertisementProcessorInterface = self.pageList.objectArray[random + 1]
      advertisementProcessorInterface\process()
  return
Advertisements.stopAllPage = =>
  do
    index = self.pageList\size()
    jm_fn_3 = ->
      index = index - 1
      return index
    while (jm_fn_3)() >= 0
      advertisementProcessorInterface = self.pageList.objectArray[index + 1]
      advertisementProcessorInterface\stop()
  return
Advertisements.addBanner = (advertisementProcessorInterface) =>
  if not (self.bannerList\contains(advertisementProcessorInterface))
    self.bannerList\add(advertisementProcessorInterface)
  return
Advertisements.startAll = =>
  do
    index = self.bannerList\size()
    jm_fn_4 = ->
      index = index - 1
      return index
    while (jm_fn_4)() >= 0
      advertisementProcessorInterface = self.bannerList.objectArray[index + 1]
      advertisementProcessorInterface\start()
  return
Advertisements.stopAllBanner = =>
  do
    index = self.bannerList\size()
    jm_fn_5 = ->
      index = index - 1
      return index
    while (jm_fn_5)() >= 0
      advertisementProcessorInterface = self.bannerList.objectArray[index + 1]
      advertisementProcessorInterface\stop()
  return
Advertisements.getBanner = (index) =>
  advertisementProcessorInterface = self.bannerList.objectArray[index + 1]
  return advertisementProcessorInterface
Advertisements.stopAll = =>
  self\stopAllBanner()
  self\stopAllPage()
  return
return Advertisements

