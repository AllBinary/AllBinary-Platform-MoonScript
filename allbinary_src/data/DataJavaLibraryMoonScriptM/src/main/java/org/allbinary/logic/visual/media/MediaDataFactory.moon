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
-- package org.allbinary.logic.visual.media
MediaDataFactory = {}
package.loaded['org.allbinary.logic.visual.media.MediaDataFactory'] = MediaDataFactory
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
MediaData = java_lazy('org.allbinary.logic.visual.media.MediaData')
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
MediaDataFactory.__index = MediaDataFactory
MediaDataFactory.className = 'MediaDataFactory'
MediaDataFactory.javaClassName = 'org.allbinary.logic.visual.media.MediaDataFactory'
MediaDataFactory._init_fields = =>
  self.AVI = MediaData.new('avi')
  self.BMP = MediaData.new('bmp')
  self.CEL = MediaData.new('cel')
  self.FITS = MediaData.new('fits')
  self.FLI = MediaData.new('fli')
  self.GBR = MediaData.new('gbr')
  self.GIF = MediaData.new('gif')
  self.GIH = MediaData.new('gih')
  self.JPG = MediaData.new('jpg')
  self.PIX = MediaData.new('pix')
  self.PNG = MediaData.new('png')
  self.PNM = MediaData.new('pnm')
  self.PSD = MediaData.new('psd')
  self.PSP = MediaData.new('psp')
  self.PS = MediaData.new('ps')
  self.SGI = MediaData.new('SGI')
  self.SWF = MediaData.new('swf')
  self.TGA = MediaData.new('tga')
  self.TIFF = MediaData.new('tiff')
  self.WMF = MediaData.new('wmf')
  return
MediaDataFactory._jinit = (self) ->
  MediaDataFactory._init_fields(self)
  return self
MediaDataFactory.new = ->
  return MediaDataFactory._jinit(setmetatable({}, MediaDataFactory))
MediaDataFactory.getInstance = ->
  return MediaDataFactory.instance_f
MediaDataFactory.instance_f = MediaDataFactory.new()
return MediaDataFactory

