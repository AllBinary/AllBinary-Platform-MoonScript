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
    self.logUtil\putF('Saving Category File: ' .. require('allbinary_java').to_string(categoryInterface\getFilePath()), self, 'save()')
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
        self.logUtil\putF('Removed: ' .. require('allbinary_java').to_string(categoryInterface\getFilePath()), self, 'delete(CategoryInterface)')
  else
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF('Not a leaf unable to remove', self, 'delete(CategoryInterface)')
  return
return CategoryPrivateTree

