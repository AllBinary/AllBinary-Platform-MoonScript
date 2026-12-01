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
SearchData = {}
package.loaded['org.allbinary.logic.control.search.SearchData'] = SearchData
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
SearchData.__index = SearchData
SearchData.className = 'SearchData'
SearchData.javaClassName = 'org.allbinary.logic.control.search.SearchData'
SearchData._jinit = (self) ->
  return self
SearchData.new = (...) ->
  self = setmetatable({}, SearchData)
  SearchData._jinit(self, ...)
  return self
SearchData.TOTAL_NUMBER_PAGES = 'SEARCHDATA_TOTALNUMBEROFPAGES'
SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE = 'SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE'
SearchData.TOTAL_NUMBER_ITEMS = 'SEARCHDATA_TOTALNUMBEROFITEMS'
SearchData.DEFAULT_PAGE_LENGTH = 10
SearchData.GENERATESTATICPAGES = 'Generate Static Pages'
SearchData.SEARCHBYSUMMARY = 'Search By Summary'
SearchData.SEARCHBYDESCRIPTION = 'Search By Description'
SearchData.SEARCHBYCATEGORY = 'Search By Category'
SearchData.SEARCHCATEGORIES = 'Search Categories'
SearchData.FILENAME = 'SEARCHDATA_BASEFILENAME'
SearchData.COLUMNNAME = 'COLUMN_NAME'
SearchData.COLUMNVALUE = 'COLUMN_VALUE'
SearchData.PARAMS = 'SEARCHDATA_PARAMS'
SearchData.LENGTH = 'SEARCHDATA_LENGTH'
SearchData.ORDER = 'SEARCHDATA_ORDER'
SearchData.PAGE = 'SEARCHDATA_PAGE'
SearchData.FIELDS = 'SEARCHDATA_FIELDS'
SearchData.FIELD = 'SEARCHDATA_FIELD'
SearchData.SORTBY = 'SEARCHDATA_SORTBY'
SearchData.TYPE = 'SEARCHDATA_TYPE'
SearchData.PAGE_INFO = 'pageInfo'
SearchData.SEARCH = 'search'
SearchData.MAKEPUBLIC = 'Make Public'
return SearchData

