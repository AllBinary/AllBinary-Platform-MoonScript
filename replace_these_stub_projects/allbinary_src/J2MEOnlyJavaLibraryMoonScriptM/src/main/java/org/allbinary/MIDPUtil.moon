-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2026 AllBinary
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
-- package org.allbinary
MIDPUtil = {}
package.loaded['org.allbinary.MIDPUtil'] = MIDPUtil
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
IOException = java_lazy('java.io.IOException')
InputStream = java_lazy('java.io.InputStream')
Form = java_lazy('javax.microedition.lcdui.Form')
Image = java_lazy('javax.microedition.lcdui.Image')
Item = java_lazy('javax.microedition.lcdui.Item')
Manager = java_lazy('javax.microedition.media.Manager')
MediaException = java_lazy('javax.microedition.media.MediaException')
Player = java_lazy('javax.microedition.media.Player')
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
MIDPUtil.__index = MIDPUtil
MIDPUtil.className = 'MIDPUtil'
MIDPUtil.javaClassName = 'org.allbinary.MIDPUtil'
MIDPUtil._jinit = (self) ->
  return self
MIDPUtil.new = ->
  return MIDPUtil._jinit(setmetatable({}, MIDPUtil))
MIDPUtil.getInstance = ->
  return MIDPUtil.instance_f
MIDPUtil.createImageWH = (width, height) =>
  return Image.createImage(width, height)
MIDPUtil.createImageFromByteArray = (imageData, imageOffset, imageLength) =>
  return Image.createImage(imageData, imageOffset, imageLength)
MIDPUtil.createImageFromInputStream = (inputStream) =>
  return Image.createImage(inputStream)
MIDPUtil.createPlayerFromInputStream = (inputStream, type) =>
  return Manager.createPlayer(inputStream, type)
MIDPUtil.appendItem = (form, item) =>
  return form\append(item)
MIDPUtil.instance_f = MIDPUtil.new()
return MIDPUtil

