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
-- package org.allbinary.logic.visual.transform.info
TransformInfoInterfaceView = {}
package.loaded['org.allbinary.logic.visual.transform.info.TransformInfoInterfaceView'] = TransformInfoInterfaceView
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
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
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
TransformInfoInterfaceView.__index = TransformInfoInterfaceView
TransformInfoInterfaceView.className = 'TransformInfoInterfaceView'
TransformInfoInterfaceView.javaClassName = 'org.allbinary.logic.visual.transform.info.TransformInfoInterfaceView'
TransformInfoInterfaceView.java_implements = ' DomNodeInterface '
TransformInfoInterfaceView.java_interfaces = ->
  return {DomNodeInterface}
TransformInfoInterfaceView._init_fields = =>
  if self.transformInfoInterface == nil
    self.transformInfoInterface = nil
  return
TransformInfoInterfaceView._jinit = (self, transformInfoInterface) ->
  TransformInfoInterfaceView._init_fields(self)
  self.transformInfoInterface = transformInfoInterface
  return self
TransformInfoInterfaceView.new = (...) ->
  self = setmetatable({}, TransformInfoInterfaceView)
  TransformInfoInterfaceView._jinit(self, ...)
  return self
TransformInfoInterfaceView.toXmlNode = (document) =>
  return ModDomHelper.createNameValueNodes(document, TransformInfoData.getInstance().NAME, self.transformInfoInterface\toHashMap())
return TransformInfoInterfaceView

