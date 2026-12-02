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
UpdateFileValidationView = {}
package.loaded['views.admin.inventory.UpdateFileValidationView'] = UpdateFileValidationView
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
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
BasicItemValidation = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemValidation')
MoneyException = java_lazy('org.allbinary.business.user.commerce.money.MoneyException')
InventoryEntity = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity')
InventoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
HttpFileUploadUtil = java_lazy('org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ValidationComponentInterface = java_lazy('org.allbinary.logic.control.validate.ValidationComponentInterface')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FileData = java_lazy('org.allbinary.logic.io.file.FileData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
FileItem = java_lazy('org.apache.commons.fileupload.FileItem')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
InventoryItemView = require('views.admin.inventory.InventoryItemView')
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
UpdateFileValidationView.__index = UpdateFileValidationView
UpdateFileValidationView.className = 'UpdateFileValidationView'
UpdateFileValidationView.javaClassName = 'views.admin.inventory.UpdateFileValidationView'
setmetatable(UpdateFileValidationView, {__index: InventoryItemView})
UpdateFileValidationView.java_implements = ' ValidationComponentInterface '
UpdateFileValidationView.java_interfaces = ->
  return {ValidationComponentInterface}
UpdateFileValidationView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
UpdateFileValidationView._jinit = (self, transformInfoInterface) ->
  java_super_init(InventoryItemView, self, transformInfoInterface)
  UpdateFileValidationView._init_fields(self)
  return self
UpdateFileValidationView.new = (...) ->
  self = setmetatable({}, UpdateFileValidationView)
  UpdateFileValidationView._jinit(self, ...)
  return self
UpdateFileValidationView.isValid_j0 = =>
  jm_fn_3 = ->
    command = self\getRequestHashMap()\get(GLOBALS2.ADMINCOMMAND)
    if rawequal(command, nil) or (not rawequal(((command < UpdateFileValidationView.UPDATEPRODUCT and (-1)) or (command > UpdateFileValidationView.UPDATEPRODUCT and 1) or 0), 0))
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\putF(require('allbinary_java').to_string('Invalid AdminCommand=') .. require('allbinary_java').to_string(command), self, self.commonStrings.IS_VALID)
      do
        return '__jreturn', false
    if rawequal(BasicItemValidation.new(self.itemInterface)\isValid(), false)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\putF('BasicItem is not valid', self, self.commonStrings.IS_VALID)
      do
        return '__jreturn', false
    storeFrontInterface = StoreFrontFactory.getInstance(self\getWeblisketSession()\getStoreName())
    stringBuffer = StringMaker.new()
    stringBuffer\append(URLGLOBALS.getWebappPath())
    stringBuffer\append(storeFrontInterface\getCurrentHostNamePath())
    stringBuffer\append(self.itemInterface\getCategory())
    fullCategory = tostring(stringBuffer)
    categoryFile = AbFile.createAbFile(fullCategory)
    if not (categoryFile\isDirectory())
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\putF(require('allbinary_java').to_string('Category Does Not Exist: ') .. require('allbinary_java').to_string(fullCategory), self, self.commonStrings.IS_VALID)
      do
        return '__jreturn', false
    inventoryEntity = InventoryEntityFactory.getInstance()\getInventoryEntityInstance()
    if rawequal(inventoryEntity\getItem(self.itemInterface\getId()), nil)
      do
        return '__jreturn', false
    anyType = self\getRequestHashMap()\get(self.basicItemData.IMAGE)
    if HttpFileUploadUtil.getInstance()\isValid(anyType)
      fileItem = anyType
      size = fileItem\getSize()
      fileName = fileItem\getName()
      HttpFileUploadUtil.log(fileItem)
      if rawequal(self\isValid(fileName, size), false)
        do
          return '__jreturn', false
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\put('Exception in validation', self, self.commonStrings.IS_VALID, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
UpdateFileValidationView.toValidationInfoDoc = =>
  return nil
java_overload(UpdateFileValidationView, 'toValidationInfoDoc', 0)
UpdateFileValidationView.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(UpdateFileValidationView, 'toValidationInfoNode', 1, jm_fn_4)
UpdateFileValidationView.validationInfo_j0 = =>
  stringBuffer = StringMaker.new()
  command = self\getRequestHashMap()\get(GLOBALS2.ADMINCOMMAND)
  if rawequal(command, nil) or (not rawequal(((command < UpdateFileValidationView.UPDATEPRODUCT and (-1)) or (command > UpdateFileValidationView.UPDATEPRODUCT and 1) or 0), 0))
    return CommonSeps.getInstance().SPACE
  stringBuffer\append(BasicItemValidation.new(self.itemInterface)\validationInfo())
  storeFrontInterface = StoreFrontFactory.getInstance(self\getWeblisketSession()\getStoreName())
  fullCategory = URLGLOBALS.getWebappPath() + storeFrontInterface\getCurrentHostNamePath() + self.itemInterface\getCategory()
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('Category: ') .. require('allbinary_java').to_string(fullCategory), self, 'validationInfo()')
  jm_fn_5 = ->
    if rawequal(InventoryEntityFactory.getInstance()\getInventoryEntityInstance()\getItem(self.itemInterface\getId()), nil)
      stringBuffer\append('Item does not exist.<br>')
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('Existing Item With MoneyException', self, 'validationInfo()')
  anyType = self\getRequestHashMap()\get(self.basicItemData.IMAGE)
  if HttpFileUploadUtil.getInstance()\isValid(anyType)
    fileItem = anyType
    size = fileItem\getSize()
    fileName = fileItem\getName()
    fileItemFieldName = fileItem\getFieldName()
    self\validationInfo(stringBuffer, fileName, fileItemFieldName, size)
  return tostring(stringBuffer)
UpdateFileValidationView.isValid_j2 = (fileName, size) =>
  fileData = FileData.getInstance()
  if size > fileData.MINIMAGEFILESIZE
    if size < fileData.MAXIMAGEFILESIZE
      if not (StringValidationUtil.getInstance()\isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN))
        return false
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        stringBuffer = StringMaker.new()
        stringBuffer\append('File Size To Large: ')
        stringBuffer\appendlong(size)
        stringBuffer\append('>')
        stringBuffer\appendint(java_int(fileData.MAXIMAGEFILESIZE))
        self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.IS_VALID)
      return false
    self\processImageFiles()
  return true
UpdateFileValidationView.isValid = (...) =>
  count = select('#', ...)
  if count == 0
    return self\isValid_j0(...)
  if count == 2
    return self\isValid_j2(...)
  parent = getmetatable(UpdateFileValidationView).__index
  if parent.isValid
    return parent.isValid(self, ...)
  error('No method isValid takes ' .. count .. ' arguments')
  return
UpdateFileValidationView.isValid__jdispatcher = UpdateFileValidationView.isValid
UpdateFileValidationView.validationInfo_j4 = (stringBuffer, fileName, fileItemFieldName, size) =>
  fileData = FileData.getInstance()
  if size > fileData.MINIMAGEFILESIZE
    if rawequal(((fileItemFieldName < self.basicItemData.IMAGE and (-1)) or (fileItemFieldName > self.basicItemData.IMAGE and 1) or 0), 0)
      if size < fileData.MAXIMAGEFILESIZE
        if not (StringValidationUtil.getInstance()\isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN))
          stringBuffer\append('FileName must be >')
          stringBuffer\appendint(java_int(fileData.MINLEN))
          stringBuffer\append('and <')
          stringBuffer\appendint(java_int(fileData.MAXLEN))
          stringBuffer\append('<br />')
      else
        stringBuffer\append('Image File Is Not The Right Size. ')
        stringBuffer\appendint(java_int(fileData.MINIMAGEFILESIZE))
        stringBuffer\append('< > ')
        stringBuffer\appendint(java_int(fileData.MAXIMAGEFILESIZE))
        stringBuffer\append('<br />')
  return
UpdateFileValidationView.validationInfo = (...) =>
  count = select('#', ...)
  if count == 0
    return self\validationInfo_j0(...)
  if count == 4
    return self\validationInfo_j4(...)
  parent = getmetatable(UpdateFileValidationView).__index
  if parent.validationInfo
    return parent.validationInfo(self, ...)
  error('No method validationInfo takes ' .. count .. ' arguments')
  return
UpdateFileValidationView.validationInfo__jdispatcher = UpdateFileValidationView.validationInfo
UpdateFileValidationView.getTransformInfoInterface = =>
  return java_super(InventoryItemView, 'getTransformInfoInterface', 0)(self)
java_overload(UpdateFileValidationView, 'getTransformInfoInterface', 0)
UpdateFileValidationView.UPDATEPRODUCT = CommonStrings.getInstance().UPDATE
return UpdateFileValidationView

