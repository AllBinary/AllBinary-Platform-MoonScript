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
ModDomHelper = {}
package.loaded['org.allbinary.data.tree.dom.ModDomHelper'] = ModDomHelper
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
HashMap = java_lazy('java.util.HashMap')
Set = java_lazy('java.util.Set')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
ClassUtil = java_lazy('org.allbinary.logic.java.anyType.clazz.ClassUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
DomData = java_lazy('org.allbinary.data.tree.dom.DomData')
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
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    parent = getmetatable(metatable)
    metatable = parent and parent.__index
  return false
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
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
ModDomHelper.__index = ModDomHelper
ModDomHelper.className = 'ModDomHelper'
ModDomHelper.javaClassName = 'org.allbinary.data.tree.dom.ModDomHelper'
ModDomHelper._jinit = (self) ->
  return self
ModDomHelper.new = (...) ->
  self = setmetatable({}, ModDomHelper)
  ModDomHelper._jinit(self, ...)
  return self
ModDomHelper.createTextNode = (document, name, text) ->
  newValueNode = document\createElement(name)
  newValueTextNode = document\createTextNode(text)
  newValueNode\appendChild(newValueTextNode)
  return newValueNode
ModDomHelper.createValueNode = (document, text) ->
  return ModDomHelper.createTextNode(document, DomData.VALUE, text)
ModDomHelper.createNameNode = (document, text) ->
  return ModDomHelper.createTextNode(document, DomData.NAME, text)
ModDomHelper.createIndexNode = (document, index) ->
  return ModDomHelper.createTextNode(document, DomData.INDEX, tostring(index))
ModDomHelper.createNameValueNodes_j4_1 = (document, elementName, nameText, valueText) ->
  newNode = document\createElement(elementName)
  newNode\appendChild(ModDomHelper.createNameNode(document, nameText))
  newNode\appendChild(ModDomHelper.createValueNode(document, valueText))
  return newNode
ModDomHelper.createNameValueNodes_j3_1 = (document, elementNameAndNameText, valueText) ->
  newNode = ModDomHelper.createNameValueNodes(document, elementNameAndNameText, elementNameAndNameText, valueText)
  return newNode
ModDomHelper.createNameValueIndexNodes_j4_1 = (document, elementNameAndNameText, index, valueText) ->
  newNode = ModDomHelper.createNameValueNodes(document, elementNameAndNameText, valueText)
  newNode\appendChild(ModDomHelper.createIndexNode(document, index))
  return newNode
ModDomHelper.createNameValueNodes_j3_2 = (document, rootNode, hashMap) ->
  node = document\createElement(rootNode)
  return ModDomHelper.createNameValueNodes(document, node, hashMap)
ModDomHelper.createNameValueNodes_j3_3 = (document, node, hashMap) ->
  stringUtil = StringUtil.getInstance()
  keySet = hashMap\keySet()
  keyArray = keySet\toArray()
  size = (keyArray.n or (#keyArray))
  for i = 0, size - 1
    objectKey = keyArray[i + 1]
    name = objectKey
    anyType = hashMap\get(objectKey)
    if rawequal(anyType, nil)
      value = stringUtil.EMPTY_STRING
      node\appendChild(ModDomHelper.createNameValueNodes(document, name, value))
    elseif java_instanceof(anyType, String)
      value = stringUtil\getNonNull(anyType)
      node\appendChild(ModDomHelper.createNameValueNodes(document, name, value))
    elseif java_instanceof(anyType, HashMap)
      node\appendChild(ModDomHelper.createNameValueNodes(document, name, hashMap))
    else
      error(require('java.lang.Exception').new(require('allbinary_java').to_string('HashMap value is the wrong instance and is: ') .. require('allbinary_java').to_string(ClassUtil.viewAll(anyType, CommonSeps.getInstance().NEW_LINE))), 0)
  return node
ModDomHelper.createNameValueNodes_j4_2 = (document, rootNodeName, duplicateNodeName, valueVector) ->
  stringUtil = StringUtil.getInstance()
  node = document\createElement(rootNodeName)
  size = valueVector\size()
  for i = 0, size - 1
    value = stringUtil\getNonNull(valueVector\get(i))
    node\appendChild(ModDomHelper.createNameValueNodes(document, duplicateNodeName, value))
  return node
ModDomHelper.createNameValueNodes = (...) ->
  count = select('#', ...)
  if count == 4
    return ModDomHelper.createNameValueNodes_j4(...)
  if count == 3
    return ModDomHelper.createNameValueNodes_j3(...)
  error('No method createNameValueNodes takes ' .. count .. ' arguments')
  return
ModDomHelper.createNameValueNodes__jdispatcher = ModDomHelper.createNameValueNodes
ModDomHelper.createNameValueNodes_j4 = (...) ->
  java_a1, java_a2, java_a3, java_a4 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Document')) and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or type(java_a3) == 'string') and (java_a4 == nil or type(java_a4) == 'string')
    return ModDomHelper.createNameValueNodes_j4_1(...)
  return ModDomHelper.createNameValueNodes_j4_2(...)
ModDomHelper.createNameValueNodes_j3 = (...) ->
  java_a1, java_a2, java_a3 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Document')) and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or type(java_a3) == 'string')
    return ModDomHelper.createNameValueNodes_j3_1(...)
  if true and (java_a1 == nil or java_is(java_a1, 'Document')) and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or java_is(java_a3, 'HashMap'))
    return ModDomHelper.createNameValueNodes_j3_2(...)
  return ModDomHelper.createNameValueNodes_j3_3(...)
ModDomHelper.createNameValueIndexNodes_j4_2 = (document, rootNodeName, duplicateNodeName, valueVector) ->
  stringUtil = StringUtil.getInstance()
  node = document\createElement(rootNodeName)
  size = valueVector\size()
  for index = 0, size - 1
    value = stringUtil\getNonNull(valueVector\get(index))
    node\appendChild(ModDomHelper.createNameValueIndexNodes(document, duplicateNodeName, index, value))
  return node
ModDomHelper.createNameValueIndexNodes = (...) ->
  count = select('#', ...)
  if count == 4
    return ModDomHelper.createNameValueIndexNodes_j4(...)
  error('No method createNameValueIndexNodes takes ' .. count .. ' arguments')
  return
ModDomHelper.createNameValueIndexNodes__jdispatcher = ModDomHelper.createNameValueIndexNodes
ModDomHelper.createNameValueIndexNodes_j4 = (...) ->
  java_a1, java_a2, java_a3, java_a4 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Document')) and (java_a2 == nil or type(java_a2) == 'string') and math.type(java_a3) == 'integer' and (java_a4 == nil or type(java_a4) == 'string')
    return ModDomHelper.createNameValueIndexNodes_j4_1(...)
  return ModDomHelper.createNameValueIndexNodes_j4_2(...)
ModDomHelper.createNodeWithValueNodes_j3_1 = (document, rootNode, hashMap) ->
  node = document\createElement(rootNode)
  return ModDomHelper.createNodeWithValueNodes(document, node, hashMap)
ModDomHelper.createNodeWithValueNodes_j3_2 = (document, node, hashMap) ->
  stringUtil = StringUtil.getInstance()
  keySet = hashMap\keySet()
  keyArray = keySet\toArray()
  size = (keyArray.n or (#keyArray))
  for i = 0, size - 1
    name = keyArray[i + 1]
    anyType = hashMap\get(name)
    value = stringUtil\getNonNull(anyType)
    node\appendChild(ModDomHelper.createTextNode(document, name, value))
  return node
ModDomHelper.createNodeWithValueNodes = (...) ->
  count = select('#', ...)
  if count == 3
    return ModDomHelper.createNodeWithValueNodes_j3(...)
  error('No method createNodeWithValueNodes takes ' .. count .. ' arguments')
  return
ModDomHelper.createNodeWithValueNodes__jdispatcher = ModDomHelper.createNodeWithValueNodes
ModDomHelper.createNodeWithValueNodes_j3 = (...) ->
  java_a1, java_a2, java_a3 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Document')) and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or java_is(java_a3, 'HashMap'))
    return ModDomHelper.createNodeWithValueNodes_j3_1(...)
  return ModDomHelper.createNodeWithValueNodes_j3_2(...)
return ModDomHelper

