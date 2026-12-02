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
-- package views.admin.inventory
InventoryItemView = {}
package.loaded['views.admin.inventory.InventoryItemView'] = InventoryItemView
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
Set = java_lazy('java.util.Set')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
BasicItem = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItem')
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
BasicItemView = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemView')
ItemInterface = java_lazy('org.allbinary.business.user.commerce.inventory.item.ItemInterface')
DownloadableItem = java_lazy('org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem')
DownloadableItemView = java_lazy('org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
HttpFileUploadUtil = java_lazy('org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil')
HttpRequestUtil = java_lazy('org.allbinary.logic.communication.http.request.HttpRequestUtil')
MultipartRequestParams = java_lazy('org.allbinary.logic.communication.http.request.MultipartRequestParams')
RequestMapInterface = java_lazy('org.allbinary.logic.communication.http.request.RequestMapInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
PathUtil = java_lazy('org.allbinary.logic.io.path.PathUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
MediaData = java_lazy('org.allbinary.logic.visual.media.MediaData')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
FileItem = java_lazy('org.apache.commons.fileupload.FileItem')
HttpStoreComponentView = require('views.business.context.modules.storefront.HttpStoreComponentView')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
InventoryUploadMediaUtil = java_lazy('views.admin.inventory.InventoryUploadMediaUtil')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
InventoryItemView.__index = InventoryItemView
InventoryItemView.className = 'InventoryItemView'
InventoryItemView.javaClassName = 'views.admin.inventory.InventoryItemView'
setmetatable(InventoryItemView, {__index: HttpStoreComponentView})
InventoryItemView.java_implements = ' RequestMapInterface '
InventoryItemView.java_interfaces = ->
  return {RequestMapInterface}
InventoryItemView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicItemData = BasicItemData.getInstance()
  if self.request == nil
    self.request = nil
  if self.imageFileName == nil
    self.imageFileName = nil
  if self.mediaData == nil
    self.mediaData = nil
  if self.itemInterface == nil
    self.itemInterface = nil
  if self.downloadableItemVector == nil
    self.downloadableItemVector = nil
  if self.requestHashMap == nil
    self.requestHashMap = nil
  return
InventoryItemView._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return InventoryItemView._new1(self, ...)
  elseif count == 2
    return InventoryItemView._new2(self, ...)
  error('No constructor of InventoryItemView takes ' .. count .. ' arguments')
  return
InventoryItemView.new = (...) ->
  self = setmetatable({}, InventoryItemView)
  InventoryItemView._jinit(self, ...)
  return self
InventoryItemView._new1 = (self, transformInfoInterface) ->
  java_super_init(HttpStoreComponentView, self, transformInfoInterface)
  InventoryItemView._init_fields(self)
  self.request = self\getPageContext()\getRequest()
  self\getFormData()
  return self
InventoryItemView._new2 = (self, transformInfoInterface, empty) ->
  java_super_init(HttpStoreComponentView, self, transformInfoInterface)
  InventoryItemView._init_fields(self)
  self.request = self\getPageContext()\getRequest()
  return self
InventoryItemView.getTypeId = =>
  return InventoryItemView.TYPE_ID
java_overload(InventoryItemView, 'getTypeId', 0)
InventoryItemView.getFormData = =>
  self\setRequestHashMap(MultipartRequestParams.new(self.request)\toHashMap())
  imageFileItemObject = self\getRequestHashMap()\get(self.basicItemData.IMAGE)
  if HttpFileUploadUtil.getInstance()\isValid(imageFileItemObject)
    fileItem = imageFileItemObject
    if (not rawequal(fileItem, nil)) and fileItem\getSize() > 1
      self.imageFileName = HttpRequestUtil.getInstance()\generateFileName(fileItem\getName())
      pathData = AbPathData.getInstance()
      pathUtil = PathUtil.getInstance()
      self.mediaData = MediaData.get(pathData\getExtension(self.imageFileName))
      self.imageFileName = pathUtil\getWithoutExtension(self.imageFileName)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        stringBuffer = StringMaker.new()
        stringBuffer\append('Uploaded File Data: ')
        stringBuffer\append(self.imageFileName)
        stringBuffer\append(' Extension: ')
        stringBuffer\append(self.mediaData\getName())
        self.logUtil\putF(tostring(stringBuffer), self, 'getFormData()')
  self.itemInterface = BasicItem.new(self\getRequestHashMap())
  return
java_overload(InventoryItemView, 'getFormData', 0)
InventoryItemView.addDomNodeInterfaces = =>
  vector = BasicArrayListD.new()
  downloadableItem = nil
  size = self.downloadableItemVector\size()
  for index = 0, size - 1
    downloadableItem = self.downloadableItemVector\get(index)
    vector\add(DownloadableItemView.new(downloadableItem))
  self\addDomNodeInterface(BasicItemView.new(self.itemInterface, vector))
  return
java_overload(InventoryItemView, 'addDomNodeInterfaces', 0)
InventoryItemView.getItemInterface = =>
  return self.itemInterface
java_overload(InventoryItemView, 'getItemInterface', 0)
InventoryItemView.view = =>
  jm_fn_3 = ->
    self\addDomNodeInterfaces()
    do
      return '__jreturn', java_super(HttpStoreComponentView, 'view', 0)(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'view()', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(InventoryItemView, 'view', 0)
InventoryItemView.processImageFiles = =>
  set = self\getRequestHashMap()\keySet()
  fieldNameArray = set\toArray()
  size = (fieldNameArray.n or (#fieldNameArray))
  for index = 0, size - 1
    fieldName = fieldNameArray[index + 1]
    if rawequal(((fieldName < self.basicItemData.IMAGE and (-1)) or (fieldName > self.basicItemData.IMAGE and 1) or 0), 0)
      storeFrontInterface = StoreFrontFactory.getInstance(self\getWeblisketSession()\getStoreName())
      inventoryUploadMediaUtil = InventoryUploadMediaUtil.new(storeFrontInterface, self.itemInterface)
      fileItem = self\getRequestHashMap()\get(self.basicItemData.IMAGE)
      self.itemInterface = inventoryUploadMediaUtil\saveFiles(fileItem\get(), self.imageFileName, self.mediaData)
  return
java_overload(InventoryItemView, 'processImageFiles', 0)
InventoryItemView.setRequestHashMap = (requestHashMap) =>
  self.requestHashMap = requestHashMap
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(InventoryItemView, 'setRequestHashMap', 1, jm_fn_4)
InventoryItemView.getRequestHashMap = =>
  return self.requestHashMap
java_overload(InventoryItemView, 'getRequestHashMap', 0)
InventoryItemView.TYPE_ID = 10
return InventoryItemView

