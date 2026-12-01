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
-- package org.allbinary.logic.control.search
TableSearchRequest = {}
package.loaded['org.allbinary.logic.control.search.TableSearchRequest'] = TableSearchRequest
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
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
FREEBLISKET_PATH_GLOBALS = java_lazy('org.allbinary.globals.FREEBLISKET_PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
SearchData = java_lazy('org.allbinary.logic.control.search.SearchData')
SearchParams = java_lazy('org.allbinary.logic.control.search.SearchParams')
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
TableSearchRequest.__index = TableSearchRequest
TableSearchRequest.className = 'TableSearchRequest'
TableSearchRequest.javaClassName = 'org.allbinary.logic.control.search.TableSearchRequest'
TableSearchRequest._init_fields = =>
  if self.xslFile == nil
    self.xslFile = nil
  if self.pageName == nil
    self.pageName = nil
  if self.contentType == nil
    self.contentType = nil
  if self.keywords == nil
    self.keywords = nil
  if self.searchParams == nil
    self.searchParams = nil
  return
TableSearchRequest._jinit = (self, keywords, searchParams, xslFile, contentType) ->
  TableSearchRequest._init_fields(self)
  self.keywords = keywords
  self.searchParams = searchParams
  self.xslFile = xslFile
  self.pageName = self.pageName
  self.contentType = contentType
  return self
TableSearchRequest.new = (...) ->
  self = setmetatable({}, TableSearchRequest)
  TableSearchRequest._jinit(self, ...)
  return self
TableSearchRequest.setKeywords = (value) =>
  self.keywords = value
  return
TableSearchRequest.setParams = (searchParams) =>
  self.searchParams = searchParams
  return
TableSearchRequest.setXslFile = (value) =>
  self.xslFile = value
  return
TableSearchRequest.setFileBaseName = (value) =>
  self.pageName = value
  return
TableSearchRequest.setContentType = (value) =>
  self.contentType = value
  return
TableSearchRequest.getKeywords = =>
  return self.keywords
TableSearchRequest.getParams = =>
  return self.searchParams
TableSearchRequest.getXslFile = =>
  path = require('allbinary_java').to_string(URLGLOBALS.getMainPath() + FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH) .. require('allbinary_java').to_string(self.xslFile)
  return path
TableSearchRequest.getFileBaseName = =>
  return self.pageName
TableSearchRequest.getContentType = =>
  return self.contentType
TableSearchRequest.getFileBaseNameNode = (document) =>
  return ModDomHelper.createNameValueNodes(document, SearchData.FILENAME, self\getFileBaseName())
return TableSearchRequest

