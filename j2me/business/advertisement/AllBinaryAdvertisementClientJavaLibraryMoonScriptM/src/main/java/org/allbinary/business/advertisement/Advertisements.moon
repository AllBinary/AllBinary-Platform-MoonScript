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
MyRandomFactory = java_lazy('org.allbinary.game.rand.MyRandomFactory')
LockedUtil = java_lazy('org.allbinary.logic.system.security.licensing.LockedUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
AdvertisementProcessorInterface = java_lazy('org.allbinary.business.advertisement.AdvertisementProcessorInterface')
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
Advertisements.__index = Advertisements
Advertisements.className = 'Advertisements'
Advertisements.javaClassName = 'org.allbinary.business.advertisement.Advertisements'
Advertisements._init_fields = =>
  self.bannerList_pAdvertisements = BasicArrayListD.new()
  self.pageList_pAdvertisements = BasicArrayListD.new()
  self.myRandomFactory_pAdvertisements = MyRandomFactory.getInstance()
  return
Advertisements._jinit = (self) ->
  Advertisements._init_fields(self)
  return self
Advertisements.new = ->
  return Advertisements._jinit(setmetatable({}, Advertisements))
Advertisements.addPage = (advertisementProcessorInterface) =>
  if not (self.pageList_pAdvertisements\contains(advertisementProcessorInterface))
    self.pageList_pAdvertisements\add(advertisementProcessorInterface)
  return
Advertisements.startRandomPage = =>
  size = self.pageList_pAdvertisements\size()
  if size > 0
    random = self.myRandomFactory_pAdvertisements\getAbsoluteNextInt(size)
    advertisementProcessorInterface = self.pageList_pAdvertisements.objectArray[random + 1]
    advertisementProcessorInterface\start()
  return
Advertisements.processRandomPage = =>
  if LockedUtil.getInstance()\isLocked()
    size = self.pageList_pAdvertisements\size()
    if size > 0
      random = self.myRandomFactory_pAdvertisements\getAbsoluteNextInt(size)
      advertisementProcessorInterface = self.pageList_pAdvertisements.objectArray[random + 1]
      advertisementProcessorInterface\process()
  return
Advertisements.stopAllPage = =>
  do
    index = self.pageList_pAdvertisements\size()
    jm_fn_3 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_3)() >= 0
      advertisementProcessorInterface = self.pageList_pAdvertisements.objectArray[index + 1]
      advertisementProcessorInterface\stop()
  return
Advertisements.addBanner = (advertisementProcessorInterface) =>
  if not (self.bannerList_pAdvertisements\contains(advertisementProcessorInterface))
    self.bannerList_pAdvertisements\add(advertisementProcessorInterface)
  return
Advertisements.startAll = =>
  do
    index = self.bannerList_pAdvertisements\size()
    jm_fn_4 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_4)() >= 0
      advertisementProcessorInterface = self.bannerList_pAdvertisements.objectArray[index + 1]
      advertisementProcessorInterface\start()
  return
Advertisements.stopAllBanner = =>
  do
    index = self.bannerList_pAdvertisements\size()
    jm_fn_5 = ->
      java_v = (((index - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = java_v
      return java_v
    while (jm_fn_5)() >= 0
      advertisementProcessorInterface = self.bannerList_pAdvertisements.objectArray[index + 1]
      advertisementProcessorInterface\stop()
  return
Advertisements.getBanner = (index) =>
  advertisementProcessorInterface = self.bannerList_pAdvertisements.objectArray[index + 1]
  return advertisementProcessorInterface
Advertisements.stopAll = =>
  self\stopAllBanner()
  self\stopAllPage()
  return
return Advertisements

