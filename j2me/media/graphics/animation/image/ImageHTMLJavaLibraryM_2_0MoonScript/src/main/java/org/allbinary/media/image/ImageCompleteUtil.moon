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
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
PlaynImage = java_lazy('org.microemu.device.playn.PlaynImage')
CoreImage = java_lazy('playn.core.CoreImage')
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
  self.ISREADY = 'isReady'
  self.COMPLETE_pImageCompleteUtil = 'Image loading complete for: '
  return
ImageCompleteUtil._jinit = (self) ->
  ImageCompleteUtil._init_fields(self)
  return self
ImageCompleteUtil.new = ->
  return ImageCompleteUtil._jinit(setmetatable({}, ImageCompleteUtil))
ImageCompleteUtil.getInstance = ->
  return ImageCompleteUtil.instance_f
ImageCompleteUtil.waitForImage = (image, name) =>
  return
ImageCompleteUtil.isReady = (image, name, timeDelayHelper) =>
  playnImage = image
  playnCoreImage = playnImage\getImage()
  if (not (playnCoreImage\isReady())) or playnCoreImage\width() + playnCoreImage\height() <= 0.0
    self\handleTimeout(name)
    return false
  if not (image\isReady())
    image\init(image\getImage())
    if not (image\isReady())
      PreLogUtil.put('Waiting for Not Ready Image: ' .. require('allbinary_java').to_string(image\getName()), self, self.ISREADY)
  commonStrings = CommonStrings.getInstance()
  PreLogUtil.put(require('allbinary_java').to_string(self.COMPLETE_pImageCompleteUtil) .. require('allbinary_java').to_string(image\getName()), self, commonStrings.SUCCESS)
  return true
ImageCompleteUtil.handleTimeout = (name) =>
  return
ImageCompleteUtil.waitForAll = =>
  return
ImageCompleteUtil.instance_f = ImageCompleteUtil.new()
return ImageCompleteUtil

