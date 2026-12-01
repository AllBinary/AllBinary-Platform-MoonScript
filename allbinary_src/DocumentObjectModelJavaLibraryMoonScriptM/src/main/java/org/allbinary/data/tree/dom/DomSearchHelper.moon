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
-- package org.allbinary.data.tree.dom
DomSearchHelper = {}
package.loaded['org.allbinary.data.tree.dom.DomSearchHelper'] = DomSearchHelper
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
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
DomSearchHelper.__index = DomSearchHelper
DomSearchHelper.className = 'DomSearchHelper'
DomSearchHelper.javaClassName = 'org.allbinary.data.tree.dom.DomSearchHelper'
DomSearchHelper._jinit = (self) ->
  return self
DomSearchHelper.new = (...) ->
  self = setmetatable({}, DomSearchHelper)
  DomSearchHelper._jinit(self, ...)
  return self
DomSearchHelper.getNodeNoThrow = (nodeName, nodeList) ->
  numberOfNodes = nodeList\getLength()
  for index = 0, numberOfNodes - 1
    node = nodeList\item(index)
    if rawequal(node\getNodeName()\compareTo(nodeName), 0)
      return node
  return nil
DomSearchHelper.getNode = (nodeName, nodeList) ->
  node = DomSearchHelper.getNodeNoThrow(nodeName, nodeList)
  if not rawequal(node, nil)
    return node
  else
    error(require('java.lang.Exception').new(require('allbinary_java').to_string(nodeName) .. require('allbinary_java').to_string(' Node Not Found in search')), 0)
  return
DomSearchHelper.getChildNodeList = (nodeName, nodeList) ->
  node = DomSearchHelper.getNode(nodeName, nodeList)
  return node\getChildNodes()
DomSearchHelper.getAllNodes = (nodeName, nodeList) ->
  vector = DomSearchHelper.getAllNodesNoThrow(nodeName, nodeList)
  if rawequal(vector, nil)
    error(require('java.lang.Exception').new(require('allbinary_java').to_string(nodeName) .. require('allbinary_java').to_string(' Node Not Found in search')), 0)
  else
    return vector
  return
DomSearchHelper.getAllNodesNoThrow = (nodeName, nodeList) ->
  nodeVector = BasicArrayListD.new()
  numberOfNodes = nodeList\getLength()
  for index = 0, numberOfNodes - 1
    node = nodeList\item(index)
    if rawequal(node\getNodeName()\compareTo(nodeName), 0)
      nodeVector\add(node)
  return nodeVector
return DomSearchHelper

