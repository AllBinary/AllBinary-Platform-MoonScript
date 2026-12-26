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
-- package views.admin.inventory.listings
ProductListing = {}
package.loaded['views.admin.inventory.listings.ProductListing'] = ProductListing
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
HashSet = java_lazy('java.util.HashSet')
Set = java_lazy('java.util.Set')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
StoreFrontsEntity = java_lazy('org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntity')
StaticPagesEntity = java_lazy('org.allbinary.data.tables.staticpages.StaticPagesEntity')
InventoryEntity = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SearchParams = java_lazy('org.allbinary.logic.control.search.SearchParams')
SearchRequest = java_lazy('org.allbinary.logic.control.search.SearchRequest')
AbDataOutputStream = java_lazy('org.allbinary.logic.io.AbDataOutputStream')
DataOutputStreamFactory = java_lazy('org.allbinary.logic.io.DataOutputStreamFactory')
InputOutputTypeData = java_lazy('org.allbinary.logic.io.InputOutputTypeData')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
Directory = java_lazy('org.allbinary.logic.io.file.directory.Directory')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
SpecialCharacterUtil = java_lazy('org.allbinary.logic.string.SpecialCharacterUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Replace = java_lazy('org.allbinary.logic.string.regex.replace.Replace')
UniqueTokens = java_lazy('org.allbinary.logic.string.tokens.UniqueTokens')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
ServiceClientInformationInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList_jm3 = java_lazy('org.allbinary.util.BasicArrayList')
InventoryColumnUtil = java_lazy('views.generic.inventory.InventoryColumnUtil')
InventorySearchUtil = java_lazy('views.generic.inventory.InventorySearchUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
ProductListingInterface = require('views.admin.inventory.listings.ProductListingInterface')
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
  jm_fn_4 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_4})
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
ProductListing.__index = ProductListing
ProductListing.className = 'ProductListing'
ProductListing.javaClassName = 'views.admin.inventory.listings.ProductListing'
ProductListing.java_implements = ' ProductListingInterface '
ProductListing.java_interfaces = ->
  return {ProductListingInterface}
ProductListing._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.directory = Directory.getInstance()
  self.basicItemData = BasicItemData.getInstance()
  if self.storeFronts == nil
    self.storeFronts = nil
  if self.staticPages == nil
    self.staticPages = nil
  if self.inventory == nil
    self.inventory = nil
  if self.searchRequest == nil
    self.searchRequest = nil
  self.INVENTORY = '.InventoryView'
  return
ProductListing._jinit = (self, searchRequest) ->
  ProductListing._init_fields(self)
  self.searchRequest = searchRequest
  self.storeFronts = StoreFrontsEntity.new()
  self.staticPages = StaticPagesEntity.new()
  self.inventory = InventoryEntity.new()
  return self
ProductListing.new = (...) ->
  self = setmetatable({}, ProductListing)
  ProductListing._jinit(self, ...)
  return self
ProductListing.getHashSet = (storeFront) =>
  inventoryColumnUtil = InventoryColumnUtil.getInstance()
  keywords = inventoryColumnUtil\getColumnWhereLike(self.inventory, storeFront\getCategoryPath(), self.basicItemData.KEYWORDS)
  subStoreVector = storeFront\getSubStores()
  size = subStoreVector\size()
  for index = 0, size - 1
    subStore = subStoreVector\get(index)
    substoreKeywords = inventoryColumnUtil\getColumnWhereLike(self.inventory, require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR) .. require('allbinary_java').to_string(subStore), self.basicItemData.CATEGORY)
    keywords\addAllList(substoreKeywords)
  uniqueTokens = UniqueTokens.new()
  keywordHashSet = uniqueTokens\getWhithoutDashesAndSkipNumberOnlyTokens(keywords)
  return keywordHashSet
ProductListing.savePage = (file, data) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().STATICPAGEGENERATIONLOGGING)
    self.logUtil\putF('Creating File: ' .. require('allbinary_java').to_string(file), self, 'generateAll()')
  newFile = AbFile.createAbFile(file)
  if newFile\exists()
    newFile\delete()
  newFile\createNewFile()
  if newFile\exists()
    idOutData = DataOutputStreamFactory.getInstance()\getInstanceForAbFile(newFile)
    idOutData\writeBytes(data)
    idOutData\flush()
    StreamUtil.getInstance()\close(idOutData)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().STATICPAGEGENERATIONLOGGING)
      self.logUtil\putF('Wrote Total Bytes: ' .. require('allbinary_java').to_string(newFile\length()), self, 'generateAll()')
  else
    error(require('java.lang.Exception').new('Could Not Create: ' .. require('allbinary_java').to_string(file)), 0)
  return
ProductListing.create = (keywordData, keywordFilenameHashMap, vector, staticPath) =>
  stringBuffer = StringMaker.new()
  hashMap = SpecialCharacterUtil.getHashMap()
  hashMap\put(CommonSeps.getInstance().SPACE, StringUtil.getInstance().EMPTY_STRING)
  pageName = Replace.new(hashMap)\all(keywordData)
  searchParams = self.searchRequest\getParams()
  searchParams\add(self.basicItemData.KEYWORDS, keywordData)
  searchParams\setStartPage(CommonPhoneStrings.getInstance().ZERO)
  self.searchRequest\setParams(searchParams)
  self.searchRequest\setFileBaseName(pageName)
  abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
  inventorySearchUtil = InventorySearchUtil.getInstance()
  productListingPages = inventorySearchUtil\search(abeClientInformation, self.searchRequest, vector)
  for index = 0, (productListingPages.n or (#productListingPages)) - 1
    if rawequal(productListingPages[index + 1], nil)
      break
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().STATICPAGEGENERATIONLOGGING)
      self.logUtil\putF('Saving Listing: ' .. require('allbinary_java').to_string(index), self, 'generateAll()')
    indexStr = StringUtil.getInstance().EMPTY_STRING
    if index > 0
      indexStr = require('allbinary_java').to_string(index)
    keywordFilenameHashMap\put(keywordData, require('allbinary_java').to_string(pageName) .. require('allbinary_java').to_string(indexStr))
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append(require('allbinary_java').to_string(staticPath))
    stringBuffer\append(pageName)
    stringBuffer\append(indexStr)
    stringBuffer\append(AbPathData.getInstance().EXTENSION_SEP)
    stringBuffer\append(InputOutputTypeData.getInstance().DEFAULT)
    file = require('allbinary_java').to_string(stringBuffer)
    if not (self.directory\create(staticPath))
      error(require('java.lang.Exception').new('Could Not Create Directory: ' .. require('allbinary_java').to_string(staticPath)), 0)
    self\savePage(file, productListingPages[index + 1])
  return
ProductListing.addStaticPageInfoToDatabase = (storeFront, keywordFilenameHashMap) =>
  keywordHashSet = keywordFilenameHashMap\keySet()
  keywordArray = keywordHashSet\toArray()
  size = (keywordArray.n or (#keywordArray))
  for index = 0, size - 1
    insertVector = BasicArrayListD.new()
    keywordData = keywordArray[index + 1]
    fileName = keywordFilenameHashMap\get(keywordData)
    insertVector\add(storeFront\getName())
    insertVector\add(keywordData)
    insertVector\add(fileName)
    self.staticPages\insert(insertVector)
  return
ProductListing.generateAll_j0 = =>
  jm_fn_5 = ->
    storeFront = self.searchRequest\getStoreFront()
    stringBuffer = StringMaker.new()
    stringBuffer\append(URLGLOBALS.getWebappPath())
    stringBuffer\append(storeFront\getName())
    stringBuffer\append(AbPathData.getInstance().SEPARATOR)
    stringBuffer\append(storeFront\getStaticPath())
    staticPath = AbPath.new(require('allbinary_java').to_string(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().STATICPAGEGENERATIONLOGGING)
      self.logUtil\putF('Store Static Pages Path: ' .. require('allbinary_java').to_string(staticPath), self, 'generateAll()')
    keywordHashSet = self\getHashSet(storeFront)
    keywordArray = keywordHashSet\toArray()
    size = (keywordArray.n or (#keywordArray))
    keywordFilenameHashMap = StdUtil.getInstance()\createHashMap()
    if rawequal(size, 0)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append('Products For ')
      stringBuffer\append(storeFront\getName())
      stringBuffer\append(' Store Not Found')
      do
        return '__jreturn', require('allbinary_java').to_string(stringBuffer)
    inventorySearchUtil = InventorySearchUtil.getInstance()
    vector = inventorySearchUtil\getBasicItemIdColumn(self.searchRequest)
    for index = 0, size - 1
      keywordData = keywordArray[index + 1]
      if (#keywordData) > 1
        self\create(keywordData, keywordFilenameHashMap, vector, staticPath)
    self\addStaticPageInfoToDatabase(storeFront, keywordFilenameHashMap)
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append('Static Files Generated Successfully For ')
    stringBuffer\append(storeFront\getName())
    stringBuffer\append(' it used packages ')
    stringBuffer\append(storeFront\getPackageLocation())
    stringBuffer\append(self.INVENTORY)
    do
      return '__jreturn', require('allbinary_java').to_string(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
ProductListing.generateAll_j1 = (storeName) =>
  jm_fn_6 = ->
    stringBuffer = StringMaker.new()
    if not rawequal(storeName, nil)
      if not rawequal(((storeName < GLOBALS2.GENERATEALLSTORES and (-1)) or (storeName > GLOBALS2.GENERATEALLSTORES and 1) or 0), 0)
        self.searchRequest\setStoreFront(self.storeFronts\getStoreFrontInterface(storeName))
        stringBuffer\append(self\generateAll())
        stringBuffer\append('<br />')
      else
        storeFrontVector = self.storeFronts\getStoreFrontNames()
        size = storeFrontVector\size()
        for index = 0, size - 1
          storeName = storeFrontVector\get(index)
          self.searchRequest\setStoreFront(self.storeFronts\getStoreFrontInterface(storeName))
          stringBuffer\append(self\generateAll())
          stringBuffer\append('<br />')
    else
      do
        return '__jreturn', 'Generation Failed No Store Specified<br/>'
    stringBuffer\append('All Static Pages Generated<br/>')
    do
      return '__jreturn', require('allbinary_java').to_string(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
ProductListing.generateAll = (...) =>
  count = select('#', ...)
  if count == 0
    return self\generateAll_j0(...)
  if count == 1
    return self\generateAll_j1(...)
  error('No method generateAll takes ' .. count .. ' arguments')
  return
ProductListing.generateAll__jdispatcher = ProductListing.generateAll
return ProductListing

