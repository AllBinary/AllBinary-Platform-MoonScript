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
-- package org.allbinary.graphics.j2me.workarea.tools
MouseStrings = {}
package.loaded['org.allbinary.graphics.j2me.workarea.tools.MouseStrings'] = MouseStrings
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
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
MouseStrings.__index = MouseStrings
MouseStrings.className = 'MouseStrings'
MouseStrings.javaClassName = 'org.allbinary.graphics.j2me.workarea.tools.MouseStrings'
MouseStrings._init_fields = =>
  self.MOUSE_PRESSED = 'mousePressed'
  self.MOUSE_RELEASED = 'mouseReleased'
  self.MOUSE_CLICKED = 'mouseClicked'
  self.MOUSE_DRAGGED = 'mouseDragged'
  self.MOUSE_MOVED = 'mouseMoved'
  self.MOUSE_PRESSED_LABEL = require('allbinary_java').to_string('MousePressed') .. require('allbinary_java').to_string(CommonSeps.getInstance().COLON_SEP)
  self.MOUSE_RELEASED_LABEL = require('allbinary_java').to_string('MouseReleased') .. require('allbinary_java').to_string(CommonSeps.getInstance().COLON_SEP)
  self.MOUSE_CLICKED_LABEL = require('allbinary_java').to_string('MouseClicked') .. require('allbinary_java').to_string(CommonSeps.getInstance().COLON_SEP)
  self.MOUSE_DRAGGED_LABEL = require('allbinary_java').to_string('MouseDragged') .. require('allbinary_java').to_string(CommonSeps.getInstance().COLON_SEP)
  self.MOUSE_MOVED_LABEL = require('allbinary_java').to_string('MouseMoved') .. require('allbinary_java').to_string(CommonSeps.getInstance().COLON_SEP)
  return
MouseStrings._jinit = (self) ->
  MouseStrings._init_fields(self)
  return self
MouseStrings.new = ->
  return MouseStrings._jinit(setmetatable({}, MouseStrings))
MouseStrings.getInstance = ->
  return MouseStrings.instance_f
MouseStrings.instance_f = MouseStrings.new()
return MouseStrings

