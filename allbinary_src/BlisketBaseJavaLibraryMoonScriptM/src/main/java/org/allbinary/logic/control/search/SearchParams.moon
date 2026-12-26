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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
SearchParams.__index = SearchParams
SearchParams.className = 'SearchParams'
SearchParams.javaClassName = 'org.allbinary.logic.control.search.SearchParams'
SearchParams._init_fields = =>
  if self.columnsAndSearchValues_pSearchParams == nil
    self.columnsAndSearchValues_pSearchParams = nil
  if self.order_pSearchParams == nil
    self.order_pSearchParams = nil
  if self.sortBy_pSearchParams == nil
    self.sortBy_pSearchParams = nil
  if self.listLength_pSearchParams == nil
    self.listLength_pSearchParams = nil
  if self.startPage_pSearchParams == nil
    self.startPage_pSearchParams = nil
  if self.endPage_pSearchParams == nil
    self.endPage_pSearchParams = nil
  return
SearchParams._jinit = (self, request) ->
  SearchParams._init_fields(self)
  self.columnsAndSearchValues_pSearchParams = StdUtil.getInstance()\createHashMap()
  self\setLength(request\getParameter(SearchData.LENGTH))
  self\setOrder(request\getParameter(SearchData.ORDER))
  page = request\getParameter(SearchData.PAGE)
  self\setStartPage(page)
  self\setEndPage(page)
  self\setSortBy(request\getParameter(SearchData.SORTBY))
  index = 0
  columnName = request\getParameter(require('allbinary_java').to_string(SearchData.COLUMNNAME) .. '[0]')
  columnValue = request\getParameter(require('allbinary_java').to_string(SearchData.COLUMNVALUE) .. '[0]')
  while not rawequal(columnName, nil)
    self\add(columnName, columnValue)
    index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    columnName = request\getParameter(require('allbinary_java').to_string(SearchData.COLUMNNAME) .. '[' .. require('allbinary_java').to_string(index) .. ']')
    columnValue = request\getParameter(require('allbinary_java').to_string(SearchData.COLUMNVALUE) .. '[' .. require('allbinary_java').to_string(index) .. ']')
  return self
SearchParams.new = (...) ->
  self = setmetatable({}, SearchParams)
  SearchParams._jinit(self, ...)
  return self
SearchParams.add = (column, value) =>
  self.columnsAndSearchValues_pSearchParams\put(column, value)
  return
SearchParams.setOrder = (value) =>
  self.order_pSearchParams = value
  return
SearchParams.setSortBy = (value) =>
  self.sortBy_pSearchParams = value
  return
SearchParams.setLength = (value) =>
  self.listLength_pSearchParams = value
  return
SearchParams.setStartPage = (value) =>
  self.startPage_pSearchParams = value
  return
SearchParams.setEndPage = (value) =>
  self.endPage_pSearchParams = value
  return
SearchParams.get = =>
  return self.columnsAndSearchValues_pSearchParams
SearchParams.getOrder = =>
  return self.order_pSearchParams
SearchParams.getSortBy = =>
  return self.sortBy_pSearchParams
SearchParams.getLength = =>
  return self.listLength_pSearchParams
SearchParams.getLengthInt = =>
  if not rawequal(self.listLength_pSearchParams, nil)
    return self.listLength_pSearchParams
  else
    return 0
  return
SearchParams.getStartPage = =>
  return self.startPage_pSearchParams
SearchParams.getEndPage = =>
  return self.endPage_pSearchParams
SearchParams.getStartPageInt = =>
  if not rawequal(self.startPage_pSearchParams, nil)
    return self.startPage_pSearchParams
  else
    return 0
  return
SearchParams.getEndPageInt = =>
  if not rawequal(self.endPage_pSearchParams, nil)
    return self.endPage_pSearchParams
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
  fieldsNode = ModDomHelper.createNameValueNodes(document, SearchData.FIELDS, require('allbinary_java').to_string(self.columnsAndSearchValues_pSearchParams\size()))
  set = self.columnsAndSearchValues_pSearchParams\keySet()
  searchValueArray = set\toArray()
  size = (searchValueArray.n or (#searchValueArray))
  for index = 0, size - 1
    key = searchValueArray[index + 1]
    searchValue = self.columnsAndSearchValues_pSearchParams\get(key)
    fieldsNode\appendChild(ModDomHelper.createNameValueNodes(document, SearchData.FIELD, key, ToDomHelper.convertNull(searchValue)))
  return fieldsNode
SearchParams.getOrderNode = (document) =>
  return ModDomHelper.createNameValueNodes(document, SearchData.ORDER, ToDomHelper.convertNull(self\getOrder()))
SearchParams.getSortByNode = (document) =>
  return ModDomHelper.createNameValueNodes(document, SearchData.SORTBY, ToDomHelper.convertNull(self\getSortBy()))
SearchParams.getLengthNode = (document) =>
  return ModDomHelper.createNameValueNodes(document, SearchData.LENGTH, ToDomHelper.convertNull(self\getLength()))
return SearchParams

