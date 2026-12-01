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
-- package org.allbinary.business.category.properties.root
RootCategoryPropertiesAbstract = {}
package.loaded['org.allbinary.business.category.properties.root.RootCategoryPropertiesAbstract'] = RootCategoryPropertiesAbstract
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
CategoryData = java_lazy('org.allbinary.business.category.CategoryData')
CategoryHierarchyInterface = java_lazy('org.allbinary.business.category.hierarchy.CategoryHierarchyInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
RootCategoryPropertiesInterface = require('org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface')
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
RootCategoryPropertiesAbstract.__index = RootCategoryPropertiesAbstract
RootCategoryPropertiesAbstract.className = 'RootCategoryPropertiesAbstract'
RootCategoryPropertiesAbstract.javaClassName = 'org.allbinary.business.category.properties.root.RootCategoryPropertiesAbstract'
RootCategoryPropertiesAbstract.java_implements = ' RootCategoryPropertiesInterface '
RootCategoryPropertiesAbstract.java_interfaces = ->
  return {RootCategoryPropertiesInterface}
RootCategoryPropertiesAbstract._init_fields = =>
  self.category = CategoryData.getInstance().ROOTCATEGORY
  self.fileName = require('allbinary_java').to_string(require('allbinary_java').to_string(self.category) .. require('allbinary_java').to_string(AbPathData.getInstance().EXTENSION_SEP)) .. require('allbinary_java').to_string(CategoryData.getInstance().UNCRYPTED_EXTENSION)
  return
RootCategoryPropertiesAbstract._jinit = (self) ->
  RootCategoryPropertiesAbstract._init_fields(self)
  return self
RootCategoryPropertiesAbstract.new = (...) ->
  self = setmetatable({}, RootCategoryPropertiesAbstract)
  RootCategoryPropertiesAbstract._jinit(self, ...)
  return self
RootCategoryPropertiesAbstract.getKey = =>
  return self\getValue()
RootCategoryPropertiesAbstract.getValue = =>
  return self.category
RootCategoryPropertiesAbstract.setValue = (value) =>
  error(require('java.lang.Exception').new('No Value Allowed'), 0)
  return
RootCategoryPropertiesAbstract.setRootFilePath_j1_1 = (value) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
RootCategoryPropertiesAbstract.setRootFilePath_j1_2 = (value) =>
  error(require('java.lang.Exception').new('No Value Allowed'), 0)
  return
RootCategoryPropertiesAbstract.setRootFilePath = (...) =>
  count = select('#', ...)
  if count == 1
    return self\setRootFilePath_j1(...)
  error('No method setRootFilePath takes ' .. count .. ' arguments')
  return
RootCategoryPropertiesAbstract.setRootFilePath__jdispatcher = RootCategoryPropertiesAbstract.setRootFilePath
RootCategoryPropertiesAbstract.setRootFilePath_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'AbPath'))
    return RootCategoryPropertiesAbstract.setRootFilePath_j1_1(self, ...)
  return RootCategoryPropertiesAbstract.setRootFilePath_j1_2(self, ...)
RootCategoryPropertiesAbstract.getRootFilePath = =>
  error(require('java.lang.Exception').new('No Value Allowed'), 0)
  return
RootCategoryPropertiesAbstract.isRealRoot = =>
  error(require('java.lang.Exception').new('No A Real Root'), 0)
  return
RootCategoryPropertiesAbstract.isRoot = =>
  error(require('java.lang.Exception').new('Root but not implemented'), 0)
  return
RootCategoryPropertiesAbstract.getWebAppPath = (categoryHierarchyInterface) =>
  error(require('java.lang.Exception').new('Not Root'), 0)
  return
RootCategoryPropertiesAbstract.getPath = (categoryHierarchyInterface) =>
  return AbPath.createAbPath()
RootCategoryPropertiesAbstract.getFileName = =>
  return self.fileName
RootCategoryPropertiesAbstract.isValid = =>
  return true
RootCategoryPropertiesAbstract.toHashMap = =>
  categoryHashMap = StdUtil.getInstance()\createHashMap()
  categoryHashMap\put(CategoryData.getInstance().NAME, self.category)
  return categoryHashMap
RootCategoryPropertiesAbstract.toVector = =>
  categoryVector = BasicArrayListD.new()
  categoryVector\add(self.category)
  return categoryVector
RootCategoryPropertiesAbstract.toValidationInfoDoc = =>
  return nil
RootCategoryPropertiesAbstract.toValidationInfoNode = (document) =>
  return nil
RootCategoryPropertiesAbstract.validationInfo = =>
  return nil
return RootCategoryPropertiesAbstract

