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
WorkAreaDom = {}
package.loaded['org.allbinary.graphics.j2me.workarea.WorkAreaDom'] = WorkAreaDom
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
DomHelper = java_lazy('org.allbinary.dom.DomHelper')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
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
WorkAreaDom.__index = WorkAreaDom
WorkAreaDom.className = 'WorkAreaDom'
WorkAreaDom.javaClassName = 'org.allbinary.graphics.j2me.workarea.WorkAreaDom'
WorkAreaDom._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  if self.canvasNodeList == nil
    self.canvasNodeList = nil
  return
WorkAreaDom._jinit = (self, document) ->
  WorkAreaDom._init_fields(self)
  workAreaNodeList = document\getElementsByTagName(WorkAreaDom.WORKAREA)
  if not rawequal(workAreaNodeList, nil)
    numberOfworkAreas = workAreaNodeList\getLength()
    if rawequal(numberOfworkAreas, 1)
      numberOfNodes = workAreaNodeList\getLength()
      nameNode = DomHelper.getInstance()\searchNodeList(WorkAreaDom.NAME, workAreaNodeList\item(0)\getChildNodes())
      nameTextNode = nameNode\getFirstChild()
      self.name_f = nameTextNode\getNodeValue()
    else
      error(require('java.lang.Exception').new(require('allbinary_java').to_string('Wrong Number of WorkAreas: ') .. require('allbinary_java').to_string(numberOfworkAreas)), 0)
    self.canvasNodeList = DomHelper.getInstance()\getChildrenWithoutTextNodes(WorkAreaDom.FRAMES, workAreaNodeList\item(0)\getChildNodes())
  else
    error(require('java.lang.Exception').new('workArea Node Not Found'), 0)
  return self
WorkAreaDom.new = (...) ->
  self = setmetatable({}, WorkAreaDom)
  WorkAreaDom._jinit(self, ...)
  return self
WorkAreaDom.getName = =>
  return self.name_f
WorkAreaDom.getCanvasNodes = =>
  return self.canvasNodeList
WorkAreaDom.WORKAREA = 'workArea'
WorkAreaDom.NAME = 'name'
WorkAreaDom.FRAMES = 'frames'
return WorkAreaDom

