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
-- package org.allbinary.graphics.j2me.workarea
WorkAreaJPanelInterface = {}
package.loaded['org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface'] = WorkAreaJPanelInterface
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
Document = java_lazy('org.w3c.dom.Document')
KeyListener = java_lazy('java.awt.event.KeyListener')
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
WorkAreaJPanelInterface.__index = WorkAreaJPanelInterface
WorkAreaJPanelInterface.className = 'WorkAreaJPanelInterface'
WorkAreaJPanelInterface.javaClassName = 'org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface'
setmetatable(WorkAreaJPanelInterface, {__index: KeyListener})
WorkAreaJPanelInterface.java_interfaces = ->
  return {KeyListener}
WorkAreaJPanelInterface.getName = =>
  error('abstract method getName')
  return
WorkAreaJPanelInterface.deselect = =>
  error('abstract method deselect')
  return
WorkAreaJPanelInterface.select = =>
  error('abstract method select')
  return
WorkAreaJPanelInterface.changeZoom = (factor) =>
  error('abstract method changeZoom')
  return
WorkAreaJPanelInterface.explodeAll = =>
  error('abstract method explodeAll')
  return
WorkAreaJPanelInterface.autoRotate = (increments, totalAngle) =>
  error('abstract method autoRotate')
  return
WorkAreaJPanelInterface.autoExplode = (numberOfFrames, explodeType) =>
  error('abstract method autoExplode')
  return
WorkAreaJPanelInterface.autoMirror = =>
  error('abstract method autoMirror')
  return
WorkAreaJPanelInterface.play = =>
  error('abstract method play')
  return
WorkAreaJPanelInterface.stop = =>
  error('abstract method stop')
  return
WorkAreaJPanelInterface.isPlaying = =>
  error('abstract method isPlaying')
  return
WorkAreaJPanelInterface.toDocument = =>
  error('abstract method toDocument')
  return
return WorkAreaJPanelInterface

