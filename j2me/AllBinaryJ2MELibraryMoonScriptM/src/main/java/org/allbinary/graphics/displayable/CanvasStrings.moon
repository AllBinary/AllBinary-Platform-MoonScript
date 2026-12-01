-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.graphics.displayable
CanvasStrings = {}
package.loaded['org.allbinary.graphics.displayable.CanvasStrings'] = CanvasStrings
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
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
CanvasStrings.__index = CanvasStrings
CanvasStrings.className = 'CanvasStrings'
CanvasStrings.javaClassName = 'org.allbinary.graphics.displayable.CanvasStrings'
CanvasStrings._init_fields = =>
  self.CONSTRUCTOR = 'MyCanvas::MyCanvas'
  self.PAUSE = 'MyCanvas::pause'
  self.UN_PAUSE = 'MyCanvas::unPause'
  self.SET_FULL_SCREEN_MODE = 'setFullScreenMode'
  self.SIZE_CHANGED = 'sizeChanged'
  self.SCALED_IMAGES = 'scaledImages'
  self.PAINT = 'paint'
  self.ON_DISPLAY_CHANGE_EVENT = 'onDisplayChangeEvent'
  self.UPDATE_MEASUREMENT = 'updateMeasurement'
  self.FD_WIDTH = ' font/display width: '
  self.FD_HEIGHT = ' font/display height: '
  self.EMPTY_CHILD_NAME_LIST = BasicArrayListUtil.getInstance()\getImmutableInstance()
  self.ABOUT = 'About'
  self.OPTIONS = 'Options'
  self.FONT_ATLAS = '/font.png'
  self.OBJ_MODEL = '_obj'
  self.MD2_MODEL = '_md2'
  self._PNG = '.png'
  return
CanvasStrings._jinit = (self) ->
  CanvasStrings._init_fields(self)
  return self
CanvasStrings.new = ->
  return CanvasStrings._jinit(setmetatable({}, CanvasStrings))
CanvasStrings.getInstance = ->
  return CanvasStrings.instance_f
CanvasStrings.instance_f = CanvasStrings.new()
return CanvasStrings

