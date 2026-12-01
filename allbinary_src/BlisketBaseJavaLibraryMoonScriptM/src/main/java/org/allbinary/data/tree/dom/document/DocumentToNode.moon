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
-- package org.allbinary.data.tree.dom.document
DocumentToNode = {}
package.loaded['org.allbinary.data.tree.dom.document.DocumentToNode'] = DocumentToNode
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Replace = java_lazy('org.allbinary.logic.string.regex.replace.Replace')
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
DocumentToNode.__index = DocumentToNode
DocumentToNode.className = 'DocumentToNode'
DocumentToNode.javaClassName = 'org.allbinary.data.tree.dom.document.DocumentToNode'
DocumentToNode._jinit = (self) ->
  return self
DocumentToNode.new = (...) ->
  self = setmetatable({}, DocumentToNode)
  DocumentToNode._jinit(self, ...)
  return self
DocumentToNode.convertDocumentToNodeString = (documentString) ->
  documentString = DocumentToNode.remove(documentString, DocumentToNode.XMLJSPROOTSTART, DocumentToNode.XMLEND)
  documentString = DocumentToNode.remove(documentString, DocumentToNode.XMLJSPROOTENDSTART, DocumentToNode.XMLEND)
  replaceXmlRoot = Replace.new(DocumentToNode.XMLROOT, StringUtil.getInstance().EMPTY_STRING)
  return replaceXmlRoot\all(documentString)
DocumentToNode.removeXmlDefinitionFromDocumentString = (documentString) ->
  return DocumentToNode.remove(documentString, DocumentToNode.XMLROOTSTART, DocumentToNode.XMLROOTEND)
DocumentToNode.remove = (documentString, start, end_) ->
  startIndex = 0
  jm_fn_3 = ->
    startIndex = ((string.find(documentString, start, 1, true) or 0) - 1)
    return startIndex
  while not rawequal(((jm_fn_3)()), -1)
    if startIndex >= 0
      endIndex = ((string.find(documentString, end_, (startIndex) + 1, true) or 0) - 1)
      if endIndex >= 0
        startString = string.sub(documentString, (0) + 1, startIndex)
        resultString = string.sub(documentString, (endIndex + 1) + 1)
        return require('allbinary_java').to_string(startString) .. require('allbinary_java').to_string(resultString)
  return documentString
DocumentToNode.XMLROOT = '<?xml version=\"1.0\" encoding=\"UTF-8\"?>'
DocumentToNode.XMLROOTSTART = '<?xml'
DocumentToNode.XMLROOTEND = '?>'
DocumentToNode.XMLJSPROOTSTART = '<jsp:root'
DocumentToNode.XMLEND = '>'
DocumentToNode.XMLJSPROOTENDSTART = '</jsp:root'
return DocumentToNode

