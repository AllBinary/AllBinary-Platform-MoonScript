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
SearchRequest = {}
package.loaded['org.allbinary.logic.control.search.SearchRequest'] = SearchRequest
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
PageContext = java_lazy('javax.servlet.jsp.PageContext')
AbContext = require('org.allbinary.business.context.AbContext')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
SearchData = java_lazy('org.allbinary.logic.control.search.SearchData')
SearchParams = java_lazy('org.allbinary.logic.control.search.SearchParams')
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
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
SearchRequest.__index = SearchRequest
SearchRequest.className = 'SearchRequest'
SearchRequest.javaClassName = 'org.allbinary.logic.control.search.SearchRequest'
setmetatable(SearchRequest, {__index: AbContext})
SearchRequest._init_fields = =>
  if self.xslFile == nil
    self.xslFile = nil
  if self.pageName == nil
    self.pageName = nil
  if self.contentType == nil
    self.contentType = nil
  if self.searchParams == nil
    self.searchParams = nil
  if self.storeFront == nil
    self.storeFront = nil
  return
SearchRequest._jinit = (self, storeFront, searchParams, xslFile, contentType, propertiesHashMap, pageContext) ->
  java_super_init(AbContext, self, propertiesHashMap, pageContext)
  SearchRequest._init_fields(self)
  self.storeFront = storeFront
  self.searchParams = searchParams
  self.xslFile = xslFile
  self.pageName = self.pageName
  self.contentType = contentType
  return self
SearchRequest.new = (...) ->
  self = setmetatable({}, SearchRequest)
  SearchRequest._jinit(self, ...)
  return self
SearchRequest.setStoreFront = (storeFront) =>
  self.storeFront = storeFront
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StoreFrontInterface'))
  java_overload(SearchRequest, 'setStoreFront', 1, jm_fn_3)
SearchRequest.setParams = (searchParams) =>
  self.searchParams = searchParams
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'SearchParams'))
  java_overload(SearchRequest, 'setParams', 1, jm_fn_4)
SearchRequest.setXslFile = (value) =>
  self.xslFile = value
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(SearchRequest, 'setXslFile', 1, jm_fn_5)
SearchRequest.setFileBaseName = (value) =>
  self.pageName = value
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(SearchRequest, 'setFileBaseName', 1, jm_fn_6)
SearchRequest.setContentType = (value) =>
  self.contentType = value
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(SearchRequest, 'setContentType', 1, jm_fn_7)
SearchRequest.getStoreFront = =>
  return self.storeFront
java_overload(SearchRequest, 'getStoreFront', 0)
SearchRequest.getParams = =>
  return self.searchParams
java_overload(SearchRequest, 'getParams', 0)
SearchRequest.getXslFile = =>
  return self.xslFile
java_overload(SearchRequest, 'getXslFile', 0)
SearchRequest.getFileBaseName = =>
  return self.pageName
java_overload(SearchRequest, 'getFileBaseName', 0)
SearchRequest.getContentType = =>
  return self.contentType
java_overload(SearchRequest, 'getContentType', 0)
SearchRequest.getFileBaseNameNode = (document) =>
  return ModDomHelper.createNameValueNodes(document, SearchData.FILENAME, self\getFileBaseName())
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(SearchRequest, 'getFileBaseNameNode', 1, jm_fn_8)
return SearchRequest

