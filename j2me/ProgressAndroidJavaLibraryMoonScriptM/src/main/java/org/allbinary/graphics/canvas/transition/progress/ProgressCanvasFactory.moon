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
-- package org.allbinary.graphics.canvas.transition.progress
ProgressCanvasFactory = {}
package.loaded['org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory'] = ProgressCanvasFactory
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
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
NullPaintable = java_lazy('org.allbinary.graphics.paint.NullPaintable')
PaintableInterface = java_lazy('org.allbinary.graphics.paint.PaintableInterface')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AndroidBasicTitleProgressBar = java_lazy('org.allbinary.graphics.canvas.transition.progress.AndroidBasicTitleProgressBar')
ProgressCanvas = java_lazy('org.allbinary.graphics.canvas.transition.progress.ProgressCanvas')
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
ProgressCanvasFactory.__index = ProgressCanvasFactory
ProgressCanvasFactory.className = 'ProgressCanvasFactory'
ProgressCanvasFactory.javaClassName = 'org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory'
ProgressCanvasFactory._jinit = (self) ->
  return self
ProgressCanvasFactory.new = ->
  return ProgressCanvasFactory._jinit(setmetatable({}, ProgressCanvasFactory))
ProgressCanvasFactory.getInstance = ->
  if rawequal(ProgressCanvasFactory.PROGRESS_FORM_SCREEN, NullUtil.getInstance().NULL_OBJECT)
    ProgressCanvasFactory.PROGRESS_FORM_SCREEN = AndroidBasicTitleProgressBar.new(StringUtil.getInstance().EMPTY_STRING, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE)
  return ProgressCanvasFactory.PROGRESS_FORM_SCREEN
ProgressCanvasFactory.getLazyInstance = ->
  return NullPaintable.getInstance()
ProgressCanvasFactory.PROGRESS_FORM_SCREEN = NullUtil.getInstance().NULL_OBJECT
return ProgressCanvasFactory

