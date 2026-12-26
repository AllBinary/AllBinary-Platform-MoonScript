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
-- package org.allbinary.media.image
ImageCompleteUtil = {}
package.loaded['org.allbinary.media.image.ImageCompleteUtil'] = ImageCompleteUtil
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
Image = java_lazy('javax.microedition.lcdui.Image')
GameFeatureImageCacheFactory = java_lazy('org.allbinary.image.GameFeatureImageCacheFactory')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
HashtableUtil = java_lazy('org.allbinary.util.HashtableUtil')
PlaynImage = java_lazy('org.microemu.device.playn.PlaynImage')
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
ImageCompleteUtil.__index = ImageCompleteUtil
ImageCompleteUtil.className = 'ImageCompleteUtil'
ImageCompleteUtil.javaClassName = 'org.allbinary.media.image.ImageCompleteUtil'
ImageCompleteUtil._init_fields = =>
  self.timeDelayHelper_pImageCompleteUtil = TimeDelayHelper.new(18000)
  self.allTimeDelayHelper_pImageCompleteUtil = TimeDelayHelper.new(120000)
  return
ImageCompleteUtil._jinit = (self) ->
  ImageCompleteUtil._init_fields(self)
  return self
ImageCompleteUtil.new = ->
  return ImageCompleteUtil._jinit(setmetatable({}, ImageCompleteUtil))
ImageCompleteUtil.getInstance = ->
  return ImageCompleteUtil.instance_f
ImageCompleteUtil.waitForImage = (image, name) =>
  self.timeDelayHelper_pImageCompleteUtil\setStartTime()
  self\waitForATime(image, name, self.timeDelayHelper_pImageCompleteUtil)
  return
ImageCompleteUtil.isReady = (image, name, timeDelayHelper) =>
  playnImage = image
  if (not (playnImage\getImage()\isReady())) and rawequal(playnImage\getImage()\width() + playnImage\getImage()\height(), 0.0)
    if timeDelayHelper\isTime()
      error(require('java.lang.Exception').new('isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ' .. require('allbinary_java').to_string(name)), 0)
    return false
  return true
ImageCompleteUtil.waitForATime = (image, name, timeDelayHelper) =>
  playnImage = image
  while (not (playnImage\getImage()\isReady())) and rawequal(playnImage\getImage()\width() + playnImage\getImage()\height(), 0.0)
    if timeDelayHelper\isTime()
      error(require('java.lang.Exception').new('waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ' .. require('allbinary_java').to_string(name)), 0)
  return
ImageCompleteUtil.waitForAll = =>
  self.allTimeDelayHelper_pImageCompleteUtil\setStartTime()
  hashtable = GameFeatureImageCacheFactory.getInstance()\getHashtable()
  objectArray = HashtableUtil.getInstance()\getKeysAsArray(hashtable)
  size = (objectArray.n or (#objectArray))
  PreLogUtil.put('Total: ' .. require('allbinary_java').to_string(size), self, 'waitForAll')
  for index = 0, size - 1
    self\waitForATime(hashtable\get(objectArray[index + 1]), objectArray[index + 1], self.allTimeDelayHelper_pImageCompleteUtil)
  return
ImageCompleteUtil.instance_f = ImageCompleteUtil.new()
return ImageCompleteUtil

