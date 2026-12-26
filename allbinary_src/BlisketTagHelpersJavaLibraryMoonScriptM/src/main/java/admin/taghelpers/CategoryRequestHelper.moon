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
-- package admin.taghelpers
CategoryRequestHelper = {}
package.loaded['admin.taghelpers.CategoryRequestHelper'] = CategoryRequestHelper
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
Map = java_lazy('java.util.Map')
Set = java_lazy('java.util.Set')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
CategoryComponent = java_lazy('org.allbinary.business.category.CategoryComponent')
CategoryData = java_lazy('org.allbinary.business.category.CategoryData')
CategoryInterface = java_lazy('org.allbinary.business.category.CategoryInterface')
StoreCategoryFactory = java_lazy('org.allbinary.business.category.store.StoreCategoryFactory')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
CategoryLoaderFactory = java_lazy('org.allbinary.data.tree.category.CategoryLoaderFactory')
CategoryLoaderInterface = java_lazy('org.allbinary.data.tree.category.CategoryLoaderInterface')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
TransformInfoBasic = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoBasic')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
ModifyTable = require('admin.taghelpers.ModifyTable')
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
CategoryRequestHelper.__index = CategoryRequestHelper
CategoryRequestHelper.className = 'CategoryRequestHelper'
CategoryRequestHelper.javaClassName = 'admin.taghelpers.CategoryRequestHelper'
setmetatable(CategoryRequestHelper, {__index: ModifyTable})
CategoryRequestHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.pageContext == nil
    self.pageContext = nil
  if self.hashMap == nil
    self.hashMap = nil
  if self.request == nil
    self.request = nil
  if self.categoryLoaderInterface == nil
    self.categoryLoaderInterface = nil
  if self.categoryInterface == nil
    self.categoryInterface = nil
  if self.childCategoryInterface == nil
    self.childCategoryInterface = nil
  if self.transformInfoInterface == nil
    self.transformInfoInterface = nil
  return
CategoryRequestHelper._jinit = (self, hashMap, pageContext) ->
  java_super_init(ModifyTable, self)
  CategoryRequestHelper._init_fields(self)
  jm_fn_4 = ->
    self.request = pageContext\getRequest()
    self.pageContext = pageContext
    self.hashMap = hashMap
    self\getXmlData()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'CategoryRequestHelper()', e)
  if not try_ok
    error(try_error, 0)
  return self
CategoryRequestHelper.new = (...) ->
  self = setmetatable({}, CategoryRequestHelper)
  CategoryRequestHelper._jinit(self, ...)
  return self
CategoryRequestHelper.getXmlData = =>
  jm_fn_5 = ->
    map = self.request\getParameterMap()
    categoryData = CategoryData.getInstance()
    keys = map\keySet()
    keyArray = keys\toArray()
    size = (keyArray.n or (#keyArray))
    if size > 0
      xmlRequest = keyArray[1]
      index = 1
      while index < size and (not ((string.sub(xmlRequest, 1, #CategoryRequestHelper.categoryRequest) == CategoryRequestHelper.categoryRequest)))
        xmlRequest = keyArray[index + 1]
        if (string.sub(xmlRequest, 1, #CategoryRequestHelper.categoryRequest) == CategoryRequestHelper.categoryRequest)
          break
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
        self.logUtil\putF(xmlRequest, self, 'getXmlData()')
      document = DomDocumentHelper.create(xmlRequest)
      requestNode = DomSearchHelper.getNode(categoryData.REQUEST, document\getChildNodes())
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
        self.logUtil\putF(XmlDocumentHelper.toString(document), self, 'getXmlData()')
      self\setCategoryLoader(requestNode)
      parentCategoryNode = DomSearchHelper.getNode(categoryData.PARENT, requestNode\getChildNodes())
      categoryNode = DomSearchHelper.getNode(categoryData.NAME, parentCategoryNode\getChildNodes())
      self.categoryInterface = StoreCategoryFactory.new(self.transformInfoInterface)\getRootInstanceFromNode(categoryNode)
      self.categoryInterface = self.categoryLoaderInterface\get(self.categoryInterface)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
        self.categoryInterface\log()
        self.logUtil\putF('Loaded Parent Category', self, 'getXmlData()')
      childCategoryNode = DomSearchHelper.getNodeNoThrow(categoryData.NAME, requestNode\getChildNodes())
      if not rawequal(childCategoryNode, nil)
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
          self.logUtil\putF('Loading Child Category', self, 'getXmlData()')
        self.childCategoryInterface = StoreCategoryFactory.new(self.transformInfoInterface)\getInstance(childCategoryNode)
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPER)
          self.childCategoryInterface\log()
          self.logUtil\putF('Loaded Child Category', self, 'getXmlData()')
      else
        self.childCategoryInterface = self.categoryInterface
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'getXmlData()', e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(CategoryRequestHelper, 'getXmlData', 0, nil, '')
CategoryRequestHelper.setCategoryLoader = (requestNode) =>
  storeNameNode = DomSearchHelper.getNode(StoreFrontData.getInstance().NAME, requestNode\getChildNodes())
  if not rawequal(storeNameNode, nil)
    storeName = DomNodeHelper.getTextNodeValue(storeNameNode)
    if not rawequal(storeName, nil)
      storeFrontInterface = StoreFrontFactory.getInstance(storeName)
      self.transformInfoInterface = TransformInfoBasic.new(storeFrontInterface, self.hashMap, self.pageContext)
      if rawequal(self.transformInfoInterface, nil)
        error(require('java.lang.Exception').new('TransformInfo null'), 0)
      storeCategoryFactory = StoreCategoryFactory.new(self.transformInfoInterface)
      self.categoryLoaderInterface = CategoryLoaderFactory.getInstance(storeCategoryFactory)
    else
      error(require('java.lang.Exception').new('Store Name Error: ' .. require('allbinary_java').to_string(storeName)), 0)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Node'))
  java_overload(CategoryRequestHelper, 'setCategoryLoader', 1, jm_fn_6, 'ClassOrInterfaceType:Node')
CategoryRequestHelper.insert = =>
  jm_fn_7 = ->
    success = 'Successfully Added the following to the Category table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF('inserting', self, 'insert()')
    self.categoryLoaderInterface\insert(self.categoryInterface, self.childCategoryInterface)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'insert()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to add item to Category'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'insert()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(CategoryRequestHelper, 'insert', 0, nil, '')
CategoryRequestHelper.delete = =>
  jm_fn_8 = ->
    success = 'Successfully Removed ' .. require('allbinary_java').to_string(CategoryData.getInstance().NAME) .. '=' .. require('allbinary_java').to_string(self.childCategoryInterface\getPath())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF('Deleting', self, 'delete()')
    self.categoryLoaderInterface\delete(self.categoryInterface, self.childCategoryInterface)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'delete()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      jm_fn_9 = ->
        error = 'Failed to remove category: ' .. require('allbinary_java').to_string(self.childCategoryInterface\getPath())
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
          self.logUtil\put(self.commonStrings.EXCEPTION, self, 'delete()', e)
        do
          return '__jreturn', error
        return
      try_ok_jm10, try_error_jm11, try_value_jm12 = pcall(jm_fn_9)
      if not try_ok_jm10
        try_error_jm11 = require('allbinary_java').throwable(try_error_jm11)
        if require('allbinary_java').catches(try_error_jm11, 'Exception')
          try_ok_jm10 = true
          e2 = try_error_jm11
          error = 'Failed to remove category and show the path of the failed category'
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
            self.logUtil\put(self.commonStrings.EXCEPTION, self, 'delete()', e2)
          return error
      if not try_ok_jm10
        error(try_error_jm11, 0)
      if try_ok_jm10 and try_error_jm11 == '__jreturn'
        return try_value_jm12
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(CategoryRequestHelper, 'delete', 0, nil, '')
CategoryRequestHelper.viewCategory = =>
  jm_fn_13 = ->
    document = CategoryComponent.new(self.childCategoryInterface)\toXmlDoc()
    xmlString = XmlDocumentHelper.toString(document)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(xmlString, self, 'viewCategory()')
    do
      return '__jreturn', xmlString
    return
  try_ok, try_error, try_value = pcall(jm_fn_13)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to get Category'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'viewCategory()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(CategoryRequestHelper, 'viewCategory', 0, nil, '')
CategoryRequestHelper.viewCategories = =>
  jm_fn_14 = ->
    success = StringUtil.getInstance().EMPTY_STRING
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'viewCategories()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_14)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to view Categories table'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'viewCategories()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(CategoryRequestHelper, 'viewCategories', 0, nil, '')
CategoryRequestHelper.update = =>
  jm_fn_15 = ->
    success = 'New Item Successfully added'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'update()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_15)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to add Item'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'update()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(CategoryRequestHelper, 'update', 0, nil, '')
CategoryRequestHelper.categoryRequest = require('allbinary_java').to_string(StringMaker.new()\append('<')\append(CategoryData.getInstance().REQUEST)\append('>'))
return CategoryRequestHelper

