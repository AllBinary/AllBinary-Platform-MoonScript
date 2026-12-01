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
ToolFactory = {}
package.loaded['org.allbinary.graphics.j2me.workarea.tools.ToolFactory'] = ToolFactory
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
StatusFactory = java_lazy('org.allbinary.graphics.j2me.StatusFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
GraphicItemFactory = java_lazy('org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory')
GraphicsItemInterfaceFactoryInterface = java_lazy('org.allbinary.graphics.j2me.workarea.tools.GraphicsItemInterfaceFactoryInterface')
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
ToolFactory.__index = ToolFactory
ToolFactory.className = 'ToolFactory'
ToolFactory.javaClassName = 'org.allbinary.graphics.j2me.workarea.tools.ToolFactory'
ToolFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.selectedTool = nil
  self.tool = nil
  self.SELECTED_LABEL = 'Selected: '
  return
ToolFactory._jinit = (self) ->
  ToolFactory._init_fields(self)
  return self
ToolFactory.new = ->
  return ToolFactory._jinit(setmetatable({}, ToolFactory))
ToolFactory.getInstance = ->
  return ToolFactory.instance_f
ToolFactory.setSelectedTool = (tool) =>
  jm_fn_3 = ->
    StatusFactory.getInstance()\setStatus(require('allbinary_java').to_string(self.SELECTED_LABEL) .. require('allbinary_java').to_string(tool))
    self.tool = tool
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'setSelectionTool', e)
  return
ToolFactory.getSelectedToolFactory = =>
  StatusFactory.getInstance()\setStatus(require('allbinary_java').to_string('Tool In Use: ') .. require('allbinary_java').to_string(self.tool))
  if not rawequal(self.tool, nil)
    self.selectedTool = GraphicItemFactory.getInstance()\getInstance(self.tool)
    self.logUtil\putF(require('allbinary_java').to_string('New Tool: ') .. require('allbinary_java').to_string(self.selectedTool), self, 'getSelectedToolFactory')
    return self.selectedTool
  else
    return nil
  return
ToolFactory.instance_f = ToolFactory.new()
return ToolFactory

