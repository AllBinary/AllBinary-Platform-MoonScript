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
-- package org.allbinary.business.category.store.theme
StoreThemeCategoryFactory = {}
package.loaded['org.allbinary.business.category.store.theme.StoreThemeCategoryFactory'] = StoreThemeCategoryFactory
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
CategoryFactoryInterface = java_lazy('org.allbinary.business.category.CategoryFactoryInterface')
CategoryInterface = java_lazy('org.allbinary.business.category.CategoryInterface')
CategoryUtil = java_lazy('org.allbinary.business.category.CategoryUtil')
CategoryPropertiesFactory = java_lazy('org.allbinary.business.category.properties.CategoryPropertiesFactory')
CategoryPropertiesFactoryInterface = java_lazy('org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface')
RootStoreThemeCategoryPropertiesFactory = java_lazy('org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
StoreThemeCategory = java_lazy('org.allbinary.business.category.store.theme.StoreThemeCategory')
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
StoreThemeCategoryFactory.__index = StoreThemeCategoryFactory
StoreThemeCategoryFactory.className = 'StoreThemeCategoryFactory'
StoreThemeCategoryFactory.javaClassName = 'org.allbinary.business.category.store.theme.StoreThemeCategoryFactory'
StoreThemeCategoryFactory.java_implements = ' CategoryFactoryInterface '
StoreThemeCategoryFactory.java_interfaces = ->
  return {CategoryFactoryInterface}
StoreThemeCategoryFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pStoreThemeCategoryFactory = CommonStrings.getInstance()
  if self.transformInfoInterface_pStoreThemeCategoryFactory == nil
    self.transformInfoInterface_pStoreThemeCategoryFactory = nil
  return
StoreThemeCategoryFactory._jinit = (self, transformInfoInterface) ->
  StoreThemeCategoryFactory._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    self.logUtil\putF(self.commonStrings_pStoreThemeCategoryFactory.START, self, 'StoreCategoryFactory(TransformInfoInterface transformInfoInterface)')
  self.transformInfoInterface_pStoreThemeCategoryFactory = transformInfoInterface
  return self
StoreThemeCategoryFactory.new = (...) ->
  self = setmetatable({}, StoreThemeCategoryFactory)
  StoreThemeCategoryFactory._jinit(self, ...)
  return self
StoreThemeCategoryFactory.getRootInstance_j0 = =>
  jm_fn_3 = ->
    categoryPropertiesFactoryInterface = RootStoreThemeCategoryPropertiesFactory.new(self.transformInfoInterface_pStoreThemeCategoryFactory)
    do
      return '__jreturn', StoreThemeCategory.new(self.transformInfoInterface_pStoreThemeCategoryFactory, categoryPropertiesFactoryInterface, 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)
        self.logUtil\put(self.commonStrings_pStoreThemeCategoryFactory.EXCEPTION, self, 'getRootInstance()', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreThemeCategoryFactory.getRootInstance_j1 = (categoryAbPath) =>
  jm_fn_4 = ->
    level = CategoryUtil.getPathLevel(categoryAbPath)
    categoryPropertiesFactoryInterface = RootStoreThemeCategoryPropertiesFactory.new(self.transformInfoInterface_pStoreThemeCategoryFactory, categoryAbPath)
    do
      return '__jreturn', StoreThemeCategory.new(self.transformInfoInterface_pStoreThemeCategoryFactory, categoryPropertiesFactoryInterface, level)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)
        self.logUtil\put(self.commonStrings_pStoreThemeCategoryFactory.EXCEPTION, self, 'getRootInstance(String)', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreThemeCategoryFactory.getRootInstance = (...) =>
  count = select('#', ...)
  if count == 0
    return self\getRootInstance_j0(...)
  if count == 1
    return self\getRootInstance_j1(...)
  error('No method getRootInstance takes ' .. count .. ' arguments')
  return
StoreThemeCategoryFactory.getRootInstance__jdispatcher = StoreThemeCategoryFactory.getRootInstance
StoreThemeCategoryFactory.getRootInstanceFromNode = (node) =>
  jm_fn_5 = ->
    categoryPropertiesFactoryInterface = RootStoreThemeCategoryPropertiesFactory.new(self.transformInfoInterface_pStoreThemeCategoryFactory, node)
    categoryPath = AbPath.new(CategoryUtil.getNameFromNode(node), StringUtil.getInstance().EMPTY_STRING)
    level = CategoryUtil.getPathLevel(categoryPath)
    do
      return '__jreturn', StoreThemeCategory.new(self.transformInfoInterface_pStoreThemeCategoryFactory, node, categoryPropertiesFactoryInterface, level)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)
        self.logUtil\put(self.commonStrings_pStoreThemeCategoryFactory.EXCEPTION, self, 'getRootInstance(node)', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreThemeCategoryFactory.getInstance_j2_1 = (categoryPath, level) =>
  jm_fn_6 = ->
    categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new(categoryPath)
    do
      return '__jreturn', StoreThemeCategory.new(self.transformInfoInterface_pStoreThemeCategoryFactory, categoryPropertiesFactoryInterface, level)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)
        self.logUtil\put(self.commonStrings_pStoreThemeCategoryFactory.EXCEPTION, self, 'getInstance(String, int)', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreThemeCategoryFactory.getInstance_j3_1 = (rootCategoryInterface, parentCategoryInterface, categoryPath) =>
  jm_fn_7 = ->
    categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new(categoryPath)
    do
      return '__jreturn', StoreThemeCategory.new(self.transformInfoInterface_pStoreThemeCategoryFactory, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)
        self.logUtil\put(self.commonStrings_pStoreThemeCategoryFactory.EXCEPTION, self, 'getInstance(CategoryInterface, CategoryInterface , String, int)', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreThemeCategoryFactory.getInstance_j2_2 = (node, level) =>
  jm_fn_8 = ->
    categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new(node)
    do
      return '__jreturn', StoreThemeCategory.new(self.transformInfoInterface_pStoreThemeCategoryFactory, categoryPropertiesFactoryInterface, level)
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)
        self.logUtil\put(self.commonStrings_pStoreThemeCategoryFactory.EXCEPTION, self, 'getInstance(Node, int)', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreThemeCategoryFactory.getInstance_j3_2 = (rootCategoryInterface, parentCategoryInterface, node) =>
  jm_fn_9 = ->
    categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new(node)
    do
      return '__jreturn', StoreThemeCategory.new(self.transformInfoInterface_pStoreThemeCategoryFactory, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)
        self.logUtil\put(self.commonStrings_pStoreThemeCategoryFactory.EXCEPTION, self, 'getInstance(CategoryInterface, CategoryInterface, Node, int)', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreThemeCategoryFactory.getInstance_j2_3 = (categoryPropertiesHashMap, level) =>
  jm_fn_10 = ->
    categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new(categoryPropertiesHashMap)
    do
      return '__jreturn', StoreThemeCategory.new(self.transformInfoInterface_pStoreThemeCategoryFactory, categoryPropertiesFactoryInterface, level)
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)
        self.logUtil\put(self.commonStrings_pStoreThemeCategoryFactory.EXCEPTION, self, 'getInstance(HashMap)', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreThemeCategoryFactory.getInstance_j3_3 = (rootCategoryInterface, parentCategoryInterface, categoryPropertiesHashMap) =>
  jm_fn_11 = ->
    categoryPropertiesFactoryInterface = CategoryPropertiesFactory.new(categoryPropertiesHashMap)
    do
      return '__jreturn', StoreThemeCategory.new(self.transformInfoInterface_pStoreThemeCategoryFactory, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)
        self.logUtil\put(self.commonStrings_pStoreThemeCategoryFactory.EXCEPTION, self, 'getInstance(CategoryInterface, CategoryInterface, HashMap)', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreThemeCategoryFactory.getInstance = (...) =>
  count = select('#', ...)
  if count == 2
    return self\getInstance_j2(...)
  if count == 3
    return self\getInstance_j3(...)
  error('No method getInstance takes ' .. count .. ' arguments')
  return
StoreThemeCategoryFactory.getInstance__jdispatcher = StoreThemeCategoryFactory.getInstance
StoreThemeCategoryFactory.getInstance_j2 = (...) =>
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string') and math.type(java_a2) == 'integer'
    return StoreThemeCategoryFactory.getInstance_j2_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'Node')) and math.type(java_a2) == 'integer'
    return StoreThemeCategoryFactory.getInstance_j2_2(self, ...)
  return StoreThemeCategoryFactory.getInstance_j2_3(self, ...)
StoreThemeCategoryFactory.getInstance_j3 = (...) =>
  java_a1, java_a2, java_a3 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'CategoryInterface')) and (java_a2 == nil or java_is(java_a2, 'CategoryInterface')) and (java_a3 == nil or type(java_a3) == 'string')
    return StoreThemeCategoryFactory.getInstance_j3_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'CategoryInterface')) and (java_a2 == nil or java_is(java_a2, 'CategoryInterface')) and (java_a3 == nil or java_is(java_a3, 'Node'))
    return StoreThemeCategoryFactory.getInstance_j3_2(self, ...)
  return StoreThemeCategoryFactory.getInstance_j3_3(self, ...)
return StoreThemeCategoryFactory

