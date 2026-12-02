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
DeleteFileValidationView = {}
package.loaded['views.admin.inventory.download.DeleteFileValidationView'] = DeleteFileValidationView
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
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
DownloadItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData')
InventoryEntity = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity')
InventoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory')
DownloadItemsEntity = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity')
DownloadItemsEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory')
RequestParams = java_lazy('org.allbinary.logic.communication.http.request.RequestParams')
ValidationComponentInterface = java_lazy('org.allbinary.logic.control.validate.ValidationComponentInterface')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
DownloadableInventoryItemView = require('views.admin.inventory.download.DownloadableInventoryItemView')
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
DeleteFileValidationView.__index = DeleteFileValidationView
DeleteFileValidationView.className = 'DeleteFileValidationView'
DeleteFileValidationView.javaClassName = 'views.admin.inventory.download.DeleteFileValidationView'
setmetatable(DeleteFileValidationView, {__index: DownloadableInventoryItemView})
DeleteFileValidationView.java_implements = ' ValidationComponentInterface '
DeleteFileValidationView.java_interfaces = ->
  return {ValidationComponentInterface}
DeleteFileValidationView._init_fields = =>
  if self.downloadItemId == nil
    self.downloadItemId = nil
  return
DeleteFileValidationView._jinit = (self, transformInfoInterface) ->
  java_super_init(DownloadableInventoryItemView, self, transformInfoInterface, StringUtil.getInstance().EMPTY_STRING)
  DeleteFileValidationView._init_fields(self)
  self\getFormData()
  return self
DeleteFileValidationView.new = (...) ->
  self = setmetatable({}, DeleteFileValidationView)
  DeleteFileValidationView._jinit(self, ...)
  return self
DeleteFileValidationView.getFormData = =>
  hashMap = RequestParams.new(self.request)\toHashMap()
  if rawequal(hashMap, nil)
    error(require('java.lang.Exception').new('No Request Params Found'), 0)
  self.id = hashMap\get(self.basicItemData.ID)
  self.downloadItemId = hashMap\get(DownloadItemData.ID)
  return
java_overload(DeleteFileValidationView, 'getFormData', 0)
DeleteFileValidationView.isValid = =>
  jm_fn_4 = ->
    if rawequal(self.id, nil) or (not (StringValidationUtil.getInstance()\isNumber(self.id)))
      do
        return '__jreturn', false
    inventoryEntity = InventoryEntityFactory.getInstance()\getInventoryEntityInstance()
    self.itemInterface = inventoryEntity\getItem(self.id)
    if rawequal(self.itemInterface, nil)
      do
        return '__jreturn', false
    downloadItemsEntity = DownloadItemsEntityFactory.getInstance()\getDownloadItemsEntityInstance()
    vector = downloadItemsEntity\getForItem(self.id, self.downloadItemId)
    if not rawequal(vector\size(), 1)
      do
        return '__jreturn', false
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(DeleteFileValidationView, 'isValid', 0)
DeleteFileValidationView.toValidationInfoDoc = =>
  return nil
java_overload(DeleteFileValidationView, 'toValidationInfoDoc', 0)
DeleteFileValidationView.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(DeleteFileValidationView, 'toValidationInfoNode', 1, jm_fn_5)
DeleteFileValidationView.validationInfo = =>
  jm_fn_6 = ->
    stringBuffer = StringMaker.new()
    if rawequal(self.id, nil) or (not (StringValidationUtil.getInstance()\isNumber(self.id)))
      stringBuffer\append('Id is not valid.<br />')
    if rawequal(InventoryEntityFactory.getInstance()\getInventoryEntityInstance()\getItem(self.id), nil)
      stringBuffer\append('Item does not exist.<br />')
    downloadItemsEntity = DownloadItemsEntityFactory.getInstance()\getDownloadItemsEntityInstance()
    vector = downloadItemsEntity\getForItem(self.id, self.downloadItemId)
    if rawequal(vector\size(), 0)
      stringBuffer\append('DownloadItem does not exist.<br />')
    if vector\size() > 1
      stringBuffer\append('To Many DownloadItems exist.<br />')
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return 'Unkown Validation Error.<br />'
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(DeleteFileValidationView, 'validationInfo', 0)
DeleteFileValidationView.getTransformInfoInterface = =>
  return java_super(DownloadableInventoryItemView, 'getTransformInfoInterface', 0)(self)
java_overload(DeleteFileValidationView, 'getTransformInfoInterface', 0)
return DeleteFileValidationView

