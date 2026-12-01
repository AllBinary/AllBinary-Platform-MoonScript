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
CategoryPrivateTree = {}
package.loaded['org.allbinary.data.tree.category.CategoryPrivateTree'] = CategoryPrivateTree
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
CategoryComponent = java_lazy('org.allbinary.business.category.CategoryComponent')
CategoryData = java_lazy('org.allbinary.business.category.CategoryData')
CategoryFactoryInterface = java_lazy('org.allbinary.business.category.CategoryFactoryInterface')
CategoryInterface = java_lazy('org.allbinary.business.category.CategoryInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CryptFileWriter = java_lazy('org.allbinary.logic.control.crypt.file.CryptFileWriter')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
CategoryPrivateTree.__index = CategoryPrivateTree
CategoryPrivateTree.className = 'CategoryPrivateTree'
CategoryPrivateTree.javaClassName = 'org.allbinary.data.tree.category.CategoryPrivateTree'
CategoryPrivateTree._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.categoryFactoryInterface == nil
    self.categoryFactoryInterface = nil
  return
CategoryPrivateTree._jinit = (self, categoryFactoryInterface) ->
  CategoryPrivateTree._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().CATEGORY)
    commonStrings = CommonStrings.getInstance()
    self.logUtil\putF(commonStrings.START, self, 'CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)')
  self.categoryFactoryInterface = categoryFactoryInterface
  return self
CategoryPrivateTree.new = (...) ->
  self = setmetatable({}, CategoryPrivateTree)
  CategoryPrivateTree._jinit(self, ...)
  return self
CategoryPrivateTree.save = (categoryInterface) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
    self.logUtil\putF(require('allbinary_java').to_string('Saving Category File: ') .. require('allbinary_java').to_string(categoryInterface\getFilePath()), self, 'save()')
  document = CategoryComponent.new(categoryInterface)\toXmlDoc()
  cryptFileWriter = CryptFileWriter.new(CategoryData.getInstance().UNCRYPTED_EXTENSION, CategoryData.getInstance().ENCRYPTED_EXTENSION)
  cryptFileWriter\write(categoryInterface\getFilePath(), document)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
    self.logUtil\putF('end', self, 'save()')
  return
CategoryPrivateTree.delete = (categoryInterface) =>
  if categoryInterface\isLeaf()
    categoryFile = AbFile.createAbFileFromAbPath(categoryInterface\getFilePath())
    if categoryFile\delete()
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\putF(require('allbinary_java').to_string('Removed: ') .. require('allbinary_java').to_string(categoryInterface\getFilePath()), self, 'delete(CategoryInterface)')
  else
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF('Not a leaf unable to remove', self, 'delete(CategoryInterface)')
  return
return CategoryPrivateTree

