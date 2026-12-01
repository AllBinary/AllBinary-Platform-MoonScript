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
-- package org.allbinary.business.category
CategoryUtil = {}
package.loaded['org.allbinary.business.category.CategoryUtil'] = CategoryUtil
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
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringUtils = java_lazy('org.apache.commons.lang3.StringUtils')
Attr = java_lazy('org.w3c.dom.Attr')
NamedNodeMap = java_lazy('org.w3c.dom.NamedNodeMap')
Node = java_lazy('org.w3c.dom.Node')
CategoryData = java_lazy('org.allbinary.business.category.CategoryData')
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
CategoryUtil.__index = CategoryUtil
CategoryUtil.className = 'CategoryUtil'
CategoryUtil.javaClassName = 'org.allbinary.business.category.CategoryUtil'
CategoryUtil._jinit = (self) ->
  return self
CategoryUtil.new = (...) ->
  self = setmetatable({}, CategoryUtil)
  CategoryUtil._jinit(self, ...)
  return self
CategoryUtil.getPathLevel = (categoryPath) ->
  count = StringUtils.countMatches(tostring(categoryPath), AbPathData.getInstance().SEPARATOR)
  return count
CategoryUtil.getNameFromNode = (node) ->
  attributes = node\getAttributes()
  attrNode = attributes\getNamedItem(CategoryData.getInstance().LABEL)
  if not rawequal(attrNode, nil)
    return attrNode\getValue()
  else
    labelNode = DomSearchHelper.getNodeNoThrow(CategoryData.getInstance().LABEL, node\getChildNodes())
    if not rawequal(labelNode, nil)
      return DomNodeHelper.getTextNodeValue(labelNode)
  return StringUtil.getInstance().EMPTY_STRING
return CategoryUtil

