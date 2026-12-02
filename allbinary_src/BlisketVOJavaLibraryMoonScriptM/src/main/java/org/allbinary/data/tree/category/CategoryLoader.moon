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
-- package org.allbinary.data.tree.category
CategoryLoader = {}
package.loaded['org.allbinary.data.tree.category.CategoryLoader'] = CategoryLoader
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
CategoryData = java_lazy('org.allbinary.business.category.CategoryData')
CategoryFactoryInterface = java_lazy('org.allbinary.business.category.CategoryFactoryInterface')
CategoryInterface = java_lazy('org.allbinary.business.category.CategoryInterface')
CategoryProperties = java_lazy('org.allbinary.business.category.properties.CategoryProperties')
CategoryPropertiesInterface = java_lazy('org.allbinary.business.category.properties.CategoryPropertiesInterface')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CryptFileReader = java_lazy('org.allbinary.logic.control.crypt.file.CryptFileReader')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
CategoryModifierTree = require('org.allbinary.data.tree.category.CategoryModifierTree')
CategoryLoaderInterface = require('org.allbinary.data.tree.category.CategoryLoaderInterface')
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
CategoryLoader.__index = CategoryLoader
CategoryLoader.className = 'CategoryLoader'
CategoryLoader.javaClassName = 'org.allbinary.data.tree.category.CategoryLoader'
setmetatable(CategoryLoader, {__index: CategoryModifierTree})
CategoryLoader.java_implements = ' CategoryLoaderInterface '
CategoryLoader.java_interfaces = ->
  return {CategoryLoaderInterface}
CategoryLoader._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
CategoryLoader._jinit = (self, categoryFactoryInterface) ->
  java_super_init(CategoryModifierTree, self, categoryFactoryInterface)
  CategoryLoader._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    self.logUtil\putF(self.commonStrings.START, self, 'CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)')
  return self
CategoryLoader.new = (...) ->
  self = setmetatable({}, CategoryLoader)
  CategoryLoader._jinit(self, ...)
  return self
CategoryLoader.getDoc = (categoryInterface) =>
  jm_fn_4 = ->
    if not rawequal(categoryInterface\getProperties()\getPath(categoryInterface\getHierarchy()), nil)
      if rawequal(categoryInterface\getHierarchy()\getLevel(), 1)
        rootAbFile = AbFile.createAbFileFromAbPath(categoryInterface\getRootFilePath())
        if not (rootAbFile\isDirectory())
          rootAbFile\mkdirs()
          if not (rootAbFile\isDirectory())
            error(require('java.lang.Exception').new('Could Not Create Directory'), 0)
          self\save(categoryInterface)
      fileAbPath = categoryInterface\getFilePath()
      cryptFileReader = CryptFileReader.new(CategoryData.getInstance().UNCRYPTED_EXTENSION, CategoryData.getInstance().ENCRYPTED_EXTENSION)
      document = DomDocumentHelper.create(cryptFileReader\get(fileAbPath))
      do
        return '__jreturn', document
    else
      error(require('java.lang.Exception').new('Null Category'), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      jm_fn_5 = ->
        categoryInterface\log()
        return
      try_ok_jm6, try_error_jm7, try_value_jm8 = pcall(jm_fn_5)
      if not try_ok_jm6
        e2 = try_error_jm7
        if type(e2) != 'table'
          e2 = require('java.lang.RuntimeException').new(tostring(e2))
        self.logUtil\put('Could Not Log Category', self, 'getDoc', e)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'getDoc', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CategoryInterface'))
  java_overload(CategoryLoader, 'getDoc', 1, jm_fn_9)
CategoryLoader.get_j1_1 = (categoryInterface) =>
  jm_fn_10 = ->
    document = self\getDoc(categoryInterface)
    categoryNode = DomSearchHelper.getNode(CategoryData.getInstance().NAME, document\getChildNodes())
    do
      return '__jreturn', self\addProperties(categoryInterface, categoryNode\getChildNodes())
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
CategoryLoader.get_j1_2 = (document) =>
  jm_fn_11 = ->
    categoryNode = DomSearchHelper.getNode(CategoryData.getInstance().NAME, document\getChildNodes())
    loadedCategoryInterface = self.categoryFactoryInterface\getRootInstanceFromNode(categoryNode)
    do
      return '__jreturn', self\addProperties(loadedCategoryInterface, categoryNode\getChildNodes())
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
CategoryLoader.get = (...) =>
  count = select('#', ...)
  if count == 1
    return self\get_j1(...)
  parent = getmetatable(CategoryLoader).__index
  if parent.get
    return parent.get(self, ...)
  error('No method get takes ' .. count .. ' arguments')
  return
CategoryLoader.get__jdispatcher = CategoryLoader.get
CategoryLoader.get_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'CategoryInterface'))
    return CategoryLoader.get_j1_1(self, ...)
  return CategoryLoader.get_j1_2(self, ...)
CategoryLoader.getAll_j1_1 = (categoryInterface) =>
  jm_fn_12 = ->
    document = self\getDoc(categoryInterface)
    do
      return '__jreturn', self\getAll(document)
    return
  try_ok, try_error, try_value = pcall(jm_fn_12)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
CategoryLoader.getAll_j1_2 = (document) =>
  jm_fn_13 = ->
    categoryNode = DomSearchHelper.getNode(CategoryData.getInstance().NAME, document\getChildNodes())
    loadedCategoryInterface = self.categoryFactoryInterface\getRootInstanceFromNode(categoryNode)
    do
      return '__jreturn', self\addProperties(loadedCategoryInterface, categoryNode\getChildNodes())
    return
  try_ok, try_error, try_value = pcall(jm_fn_13)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
CategoryLoader.getAll_j2 = (parentCategoryInterface, categoryNodeList) =>
  jm_fn_14 = ->
    if not rawequal(categoryNodeList, nil)
      for index = 0, categoryNodeList\getLength() - 1
        categoryNode = categoryNodeList\item(index)
        if (not rawequal(categoryNode, nil)) and rawequal(categoryNode\getNodeName()\compareTo(CategoryData.getInstance().NAME), 0)
          categoryInterface = self.categoryFactoryInterface\getInstance(parentCategoryInterface\getHierarchy()\getRoot(), parentCategoryInterface, categoryNode)
          parentCategoryInterface\addChild(categoryInterface)
    do
      return '__jreturn', parentCategoryInterface
    return
  try_ok, try_error, try_value = pcall(jm_fn_14)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
CategoryLoader.getAll = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getAll_j1(...)
  if count == 2
    return self\getAll_j2(...)
  parent = getmetatable(CategoryLoader).__index
  if parent.getAll
    return parent.getAll(self, ...)
  error('No method getAll takes ' .. count .. ' arguments')
  return
CategoryLoader.getAll__jdispatcher = CategoryLoader.getAll
CategoryLoader.getAll_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'CategoryInterface'))
    return CategoryLoader.getAll_j1_1(self, ...)
  return CategoryLoader.getAll_j1_2(self, ...)
CategoryLoader.addProperties = (loadedCategoryInterface, categoryNodeList) =>
  jm_fn_15 = ->
    if not rawequal(categoryNodeList, nil)
      for index = 0, categoryNodeList\getLength() - 1
        categoryNode = categoryNodeList\item(index)
        if (not rawequal(categoryNode, nil)) and rawequal(categoryNode\getNodeName()\compareTo(CategoryData.getInstance().NAME), 0)
          categoryPropertiesInterface = CategoryProperties.new(categoryNode)
          loadedCategoryInterface\addChildProperty(categoryPropertiesInterface)
    do
      return '__jreturn', loadedCategoryInterface
    return
  try_ok, try_error, try_value = pcall(jm_fn_15)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.FAILURE, self, self.commonStrings.GET, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_16 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CategoryInterface')) and (java_a2 == nil or java_is(java_a2, 'NodeList'))
  java_overload(CategoryLoader, 'addProperties', 2, jm_fn_16)
return CategoryLoader

