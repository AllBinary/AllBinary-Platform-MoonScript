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
-- package views.admin.inventory.download
DownloadableInventoryItemView = {}
package.loaded['views.admin.inventory.download.DownloadableInventoryItemView'] = DownloadableInventoryItemView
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
ByteArrayInputStream = java_lazy('java.io.ByteArrayInputStream')
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
BasicItemView = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemView')
ItemInterface = java_lazy('org.allbinary.business.user.commerce.inventory.item.ItemInterface')
DownloadableItem = java_lazy('org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem')
DownloadableItemView = java_lazy('org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
MultipartRequestParams = java_lazy('org.allbinary.logic.communication.http.request.MultipartRequestParams')
RequestMapInterface = java_lazy('org.allbinary.logic.communication.http.request.RequestMapInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FilePathData = java_lazy('org.allbinary.logic.io.file.FilePathData')
FileUtil = java_lazy('org.allbinary.logic.io.file.FileUtil')
ZipFileUtil = java_lazy('org.allbinary.logic.io.file.zip.ZipFileUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
FileItem = java_lazy('org.apache.commons.fileupload.FileItem')
HttpStoreComponentView = require('views.business.context.modules.storefront.HttpStoreComponentView')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
DownloadableInventoryItemView.__index = DownloadableInventoryItemView
DownloadableInventoryItemView.className = 'DownloadableInventoryItemView'
DownloadableInventoryItemView.javaClassName = 'views.admin.inventory.download.DownloadableInventoryItemView'
setmetatable(DownloadableInventoryItemView, {__index: HttpStoreComponentView})
DownloadableInventoryItemView.java_implements = ' RequestMapInterface '
DownloadableInventoryItemView.java_interfaces = ->
  return {RequestMapInterface}
DownloadableInventoryItemView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicItemData = BasicItemData.getInstance()
  if self.request == nil
    self.request = nil
  if self.id == nil
    self.id = nil
  if self.itemInterface == nil
    self.itemInterface = nil
  if self.downloadableItem == nil
    self.downloadableItem = nil
  if self.requestHashMap == nil
    self.requestHashMap = nil
  return
DownloadableInventoryItemView._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return DownloadableInventoryItemView._new1(self, ...)
  elseif count == 2
    return DownloadableInventoryItemView._new2(self, ...)
  error('No constructor of DownloadableInventoryItemView takes ' .. count .. ' arguments')
  return
DownloadableInventoryItemView.new = (...) ->
  self = setmetatable({}, DownloadableInventoryItemView)
  DownloadableInventoryItemView._jinit(self, ...)
  return self
DownloadableInventoryItemView._new1 = (self, transformInfoInterface) ->
  java_super_init(HttpStoreComponentView, self, transformInfoInterface)
  DownloadableInventoryItemView._init_fields(self)
  self.request = self\getPageContext()\getRequest()
  self\getFormData()
  return self
DownloadableInventoryItemView._new2 = (self, transformInfoInterface, empty) ->
  java_super_init(HttpStoreComponentView, self, transformInfoInterface)
  DownloadableInventoryItemView._init_fields(self)
  self.request = self\getPageContext()\getRequest()
  return self
DownloadableInventoryItemView.getTypeId = =>
  return DownloadableInventoryItemView.TYPE_ID
java_overload(DownloadableInventoryItemView, 'getTypeId', 0, nil, '')
DownloadableInventoryItemView.getFormData = =>
  self\setRequestHashMap(MultipartRequestParams.new(self.request)\toHashMap())
  self.id = self\getRequestHashMap()\get(self.basicItemData.ID)
  return
java_overload(DownloadableInventoryItemView, 'getFormData', 0, nil, '')
DownloadableInventoryItemView.addDomNodeInterfaces = =>
  vector = BasicArrayListD.new()
  if not rawequal(self.downloadableItem, nil)
    vector\add(DownloadableItemView.new(self.downloadableItem))
  self\addDomNodeInterface(BasicItemView.new(self.itemInterface, vector))
  return
java_overload(DownloadableInventoryItemView, 'addDomNodeInterfaces', 0, nil, '')
DownloadableInventoryItemView.view = =>
  jm_fn_3 = ->
    self\addDomNodeInterfaces()
    do
      return '__jreturn', java_super(HttpStoreComponentView, 'view', 0)(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'view()', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(DownloadableInventoryItemView, 'view', 0, nil, '')
DownloadableInventoryItemView.processFile = (fileItem) =>
  fileName = fileItem\getName()
  fullPath = self\getItemFilePath()
  itemResourceFile = AbFile.createAbFile(fullPath)
  itemResourceFile\mkdir()
  stringBuffer = StringMaker.new()
  stringBuffer\append(fullPath)
  stringBuffer\append(fileName)
  self.logUtil\putF('FileName: ' .. require('allbinary_java').to_string(fileName), self, 'processFile()')
  file = AbFile.createAbFile(require('allbinary_java').to_string(stringBuffer))
  self.logUtil\putF(file\getPath(), self, 'processFiles()')
  file\createNewFile()
  byteArray = fileItem\get()
  FileUtil.getInstance()\write(ByteArrayInputStream.new(byteArray), file)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'FileItem'))
  java_overload(DownloadableInventoryItemView, 'processFile', 1, jm_fn_4, 'ClassOrInterfaceType:FileItem')
DownloadableInventoryItemView.unzip = (fileItem) =>
  fileName = fileItem\getName()
  fullPath = self\getItemFilePath()
  stringBuffer = StringMaker.new()
  stringBuffer\append(fullPath)
  stringBuffer\append(fileName)
  self.logUtil\putF('FileName: ' .. require('allbinary_java').to_string(fileName), self, 'unzip()')
  file = AbFile.createAbFile(require('allbinary_java').to_string(stringBuffer))
  self.logUtil\putF(file\getPath(), self, 'unzip()')
  ZipFileUtil.getInstance()\unzip(fullPath, file, fileName)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'FileItem'))
  java_overload(DownloadableInventoryItemView, 'unzip', 1, jm_fn_5, 'ClassOrInterfaceType:FileItem')
DownloadableInventoryItemView.getItemFilePath = =>
  storeFrontInterface = StoreFrontFactory.getInstance(self\getWeblisketSession()\getStoreName())
  filePathData = FilePathData.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(URLGLOBALS.getWebappPath())
  stringBuffer\append(storeFrontInterface\getCurrentHostNamePath())
  stringBuffer\append(self.itemInterface\getCategory())
  stringBuffer\appendchar(filePathData.SEPARATORCHAR)
  stringBuffer\append(self.itemInterface\getId())
  stringBuffer\appendchar(filePathData.SEPARATORCHAR)
  stringBuffer\append(self.downloadableItem\getId())
  stringBuffer\appendchar(filePathData.SEPARATORCHAR)
  return require('allbinary_java').to_string(stringBuffer)
java_overload(DownloadableInventoryItemView, 'getItemFilePath', 0, nil, '')
DownloadableInventoryItemView.setRequestHashMap = (requestHashMap) =>
  self.requestHashMap = requestHashMap
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(DownloadableInventoryItemView, 'setRequestHashMap', 1, jm_fn_6, 'ClassOrInterfaceType:HashMap')
DownloadableInventoryItemView.getRequestHashMap = =>
  return self.requestHashMap
java_overload(DownloadableInventoryItemView, 'getRequestHashMap', 0, nil, '')
DownloadableInventoryItemView.getDownloadableItem = =>
  return self.downloadableItem
java_overload(DownloadableInventoryItemView, 'getDownloadableItem', 0, nil, '')
DownloadableInventoryItemView.TYPE_ID = 11
return DownloadableInventoryItemView

