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
SearchParams = {}
package.loaded['org.allbinary.logic.control.search.SearchParams'] = SearchParams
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
ToDomHelper = java_lazy('org.allbinary.data.tree.dom.ToDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
SearchData = java_lazy('org.allbinary.logic.control.search.SearchData')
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
SearchParams.__index = SearchParams
SearchParams.className = 'SearchParams'
SearchParams.javaClassName = 'org.allbinary.logic.control.search.SearchParams'
SearchParams._init_fields = =>
  if self.columnsAndSearchValues == nil
    self.columnsAndSearchValues = nil
  if self.order == nil
    self.order = nil
  if self.sortBy == nil
    self.sortBy = nil
  if self.listLength == nil
    self.listLength = nil
  if self.startPage == nil
    self.startPage = nil
  if self.endPage == nil
    self.endPage = nil
  return
SearchParams._jinit = (self, request) ->
  SearchParams._init_fields(self)
  self.columnsAndSearchValues = StdUtil.getInstance()\createHashMap()
  self\setLength(request\getParameter(SearchData.LENGTH))
  self\setOrder(request\getParameter(SearchData.ORDER))
  page = request\getParameter(SearchData.PAGE)
  self\setStartPage(page)
  self\setEndPage(page)
  self\setSortBy(request\getParameter(SearchData.SORTBY))
  index = 0
  columnName = request\getParameter(require('allbinary_java').to_string(SearchData.COLUMNNAME) .. require('allbinary_java').to_string('[0]'))
  columnValue = request\getParameter(require('allbinary_java').to_string(SearchData.COLUMNVALUE) .. require('allbinary_java').to_string('[0]'))
  while not rawequal(columnName, nil)
    self\add(columnName, columnValue)
    index = index + 1
    columnName = request\getParameter(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(SearchData.COLUMNNAME) .. require('allbinary_java').to_string('[')) .. require('allbinary_java').to_string(index)) .. require('allbinary_java').to_string(']'))
    columnValue = request\getParameter(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(SearchData.COLUMNVALUE) .. require('allbinary_java').to_string('[')) .. require('allbinary_java').to_string(index)) .. require('allbinary_java').to_string(']'))
  return self
SearchParams.new = (...) ->
  self = setmetatable({}, SearchParams)
  SearchParams._jinit(self, ...)
  return self
SearchParams.add = (column, value) =>
  self.columnsAndSearchValues\put(column, value)
  return
SearchParams.setOrder = (value) =>
  self.order = value
  return
SearchParams.setSortBy = (value) =>
  self.sortBy = value
  return
SearchParams.setLength = (value) =>
  self.listLength = value
  return
SearchParams.setStartPage = (value) =>
  self.startPage = value
  return
SearchParams.setEndPage = (value) =>
  self.endPage = value
  return
SearchParams.get = =>
  return self.columnsAndSearchValues
SearchParams.getOrder = =>
  return self.order
SearchParams.getSortBy = =>
  return self.sortBy
SearchParams.getLength = =>
  return self.listLength
SearchParams.getLengthInt = =>
  if not rawequal(self.listLength, nil)
    return self.listLength
  else
    return 0
  return
SearchParams.getStartPage = =>
  return self.startPage
SearchParams.getEndPage = =>
  return self.endPage
SearchParams.getStartPageInt = =>
  if not rawequal(self.startPage, nil)
    return self.startPage
  else
    return 0
  return
SearchParams.getEndPageInt = =>
  if not rawequal(self.endPage, nil)
    return self.endPage
  else
    return 0
  return
SearchParams.getParamsNode = (document) =>
  paramsNode = ModDomHelper.createNameValueNodes(document, SearchData.PARAMS, SearchData.PARAMS)
  paramsNode\appendChild(self\getFieldsNode(document))
  paramsNode\appendChild(self\getOrderNode(document))
  paramsNode\appendChild(self\getSortByNode(document))
  paramsNode\appendChild(self\getLengthNode(document))
  return paramsNode
SearchParams.getFieldsNode = (document) =>
  fieldsNode = ModDomHelper.createNameValueNodes(document, SearchData.FIELDS, tostring(self.columnsAndSearchValues\size()))
  set = self.columnsAndSearchValues\keySet()
  searchValueArray = set\toArray()
  size = (searchValueArray.n or (#searchValueArray))
  for index = 0, size - 1
    key = searchValueArray[index + 1]
    searchValue = self.columnsAndSearchValues\get(key)
    fieldsNode\appendChild(ModDomHelper.createNameValueNodes(document, SearchData.FIELD, key, ToDomHelper.convertNull(searchValue)))
  return fieldsNode
SearchParams.getOrderNode = (document) =>
  return ModDomHelper.createNameValueNodes(document, SearchData.ORDER, ToDomHelper.convertNull(self\getOrder()))
SearchParams.getSortByNode = (document) =>
  return ModDomHelper.createNameValueNodes(document, SearchData.SORTBY, ToDomHelper.convertNull(self\getSortBy()))
SearchParams.getLengthNode = (document) =>
  return ModDomHelper.createNameValueNodes(document, SearchData.LENGTH, ToDomHelper.convertNull(self\getLength()))
return SearchParams

