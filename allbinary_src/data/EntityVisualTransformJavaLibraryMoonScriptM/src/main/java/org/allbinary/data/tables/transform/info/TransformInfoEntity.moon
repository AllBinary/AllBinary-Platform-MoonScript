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
-- package org.allbinary.data.tables.transform.info
TransformInfoEntity = {}
package.loaded['org.allbinary.data.tables.transform.info.TransformInfoEntity'] = TransformInfoEntity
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
UserDbInitInfo = java_lazy('org.allbinary.business.init.db.UserDbInitInfo')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
Encoder = java_lazy('org.allbinary.logic.control.crypt.Encoder')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
ServiceClientInformationInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
TransformInfoFactoryInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoFactoryInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TransformInfoObjectConfigAndManipulatorFactoryBase = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryBase')
TransformInfoObjectConfigGeneratorFactoryInterface = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactoryInterface')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformInfoEntityInterface = require('org.allbinary.data.tables.transform.info.TransformInfoEntityInterface')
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
TransformInfoEntity.__index = TransformInfoEntity
TransformInfoEntity.className = 'TransformInfoEntity'
TransformInfoEntity.javaClassName = 'org.allbinary.data.tables.transform.info.TransformInfoEntity'
setmetatable(TransformInfoEntity, {__index: AbSqlBean})
TransformInfoEntity.java_implements = ' TransformInfoEntityInterface '
TransformInfoEntity.java_interfaces = ->
  return {TransformInfoEntityInterface}
TransformInfoEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.tableName = 'transforminfo'
  self.abeClientInformation_pTransformInfoEntity = ServiceClientInformationInterfaceFactory.getInstance()
  if self.transformInfoFactoryInterface_pTransformInfoEntity == nil
    self.transformInfoFactoryInterface_pTransformInfoEntity = nil
  if self.transformInfoObjectConfigAndManipulatorFactoryInterface_pTransformInfoEntity == nil
    self.transformInfoObjectConfigAndManipulatorFactoryInterface_pTransformInfoEntity = nil
  if self.transformInfoObjectConfigGeneratorFactoryInterface_pTransformInfoEntity == nil
    self.transformInfoObjectConfigGeneratorFactoryInterface_pTransformInfoEntity = nil
  return
TransformInfoEntity._jinit = (self, transformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface, transformInfoFactoryInterface) ->
  java_super_init(AbSqlBean, self, UserDbInitInfo.new())
  TransformInfoEntity._init_fields(self)
  self\setTableName(self.tableName)
  self.transformInfoObjectConfigGeneratorFactoryInterface_pTransformInfoEntity = transformInfoObjectConfigGeneratorFactoryInterface
  self.transformInfoObjectConfigAndManipulatorFactoryInterface_pTransformInfoEntity = transformInfoObjectConfigAndManipulatorFactoryInterface
  self.transformInfoFactoryInterface_pTransformInfoEntity = transformInfoFactoryInterface
  return self
TransformInfoEntity.new = (...) ->
  self = setmetatable({}, TransformInfoEntity)
  TransformInfoEntity._jinit(self, ...)
  return self
TransformInfoEntity.insert = (values) =>
  jm_fn_3 = ->
    java_super(AbSqlBean, 'insert', 1)(self, values)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, self.INSERT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, self.INSERT, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(TransformInfoEntity, 'insert', 1, jm_fn_4, 'ClassOrInterfaceType:BasicArrayList')
TransformInfoEntity.delete = (value) =>
  jm_fn_5 = ->
    java_super(AbSqlBean, 'deleteWhere', 2)(self, TransformInfoData.getInstance().NAME, value)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, self.commonStrings.delete)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, self.commonStrings.delete, e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoEntity, 'delete', 1, jm_fn_6, 'ClassOrInterfaceType:String')
TransformInfoEntity.get = (name, propertiesHashMap, pageContext) =>
  transformInfoData = TransformInfoData.getInstance()
  keysAndValues = StdUtil.getInstance()\createHashMap()
  keysAndValues\put(transformInfoData.NAME, name)
  hashMap = java_super(AbSqlBean, 'getRow', 1)(self, keysAndValues)
  if not rawequal(hashMap, nil)
    anyType = hashMap\get(transformInfoData.OBJECTCONFIG)
    if not rawequal(anyType, nil)
      string_ = anyType
      hashMap\put(transformInfoData.OBJECTCONFIG, tostring(Encoder.decode(string_)))
    objectData = hashMap\get(transformInfoData.DATA)
    if not rawequal(objectData, nil)
      string_ = objectData
      hashMap\put(transformInfoData.DATA, tostring(Encoder.decode(string_)))
    return self.transformInfoFactoryInterface_pTransformInfoEntity\getInstance(hashMap, propertiesHashMap, pageContext)
  else
    return nil
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'HashMap')) and (java_a3 == nil or java_is(java_a3, 'PageContext'))
  java_overload(TransformInfoEntity, 'get', 3, jm_fn_7, 'ClassOrInterfaceType:String,ClassOrInterfaceType:HashMap,ClassOrInterfaceType:PageContext')
TransformInfoEntity.getObjectConfigs = (storeName) =>
  objectConfigVector = BasicArrayListD.new()
  objectConfigColumnVector = self\getColumnWhere(TransformInfoData.getInstance().OBJECTCONFIG, StoreFrontData.getInstance().NAME, storeName)
  size = objectConfigColumnVector\size()
  for i = 0, size - 1
    objectConfigString = objectConfigColumnVector\get(i)
    objectConfigString = tostring(Encoder.decode(objectConfigString))
    objectConfigVector\add(self.transformInfoObjectConfigAndManipulatorFactoryInterface_pTransformInfoEntity\getInstance(self.abeClientInformation_pTransformInfoEntity, self, DomDocumentHelper.create(objectConfigString)))
  return objectConfigVector
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoEntity, 'getObjectConfigs', 1, jm_fn_8, 'ClassOrInterfaceType:String')
TransformInfoEntity.getNames = (storeName) =>
  viewNameVector = BasicArrayListD.new()
  columnVector = self\getColumnWhere(TransformInfoData.getInstance().NAME, StoreFrontData.getInstance().NAME, storeName)
  size = columnVector\size()
  for i = 0, size - 1
    viewNameString = columnVector\get(i)
    viewNameVector\add(viewNameString)
  return viewNameVector
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(TransformInfoEntity, 'getNames', 1, jm_fn_9, 'ClassOrInterfaceType:String')
TransformInfoEntity.createTableStatement = =>
  transformInfoData = TransformInfoData.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append(self.sqlStrings.CREATE_TABLE)
  stringBuffer\append(self.tableName)
  stringBuffer\append(self.sqlStrings.START)
  stringBuffer\append(transformInfoData.NAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(StoreFrontData.getInstance().NAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(transformInfoData.OBJECTFILENAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(transformInfoData.OBJECT)
  stringBuffer\append(self.sqlTypeStrings.BLOB_NOT_NULL)
  stringBuffer\append(transformInfoData.OBJECTCONFIGFILENAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(transformInfoData.OBJECTCONFIG)
  stringBuffer\append(self.sqlTypeStrings.BLOB_NOT_NULL)
  stringBuffer\append(transformInfoData.TEMPLATEFILENAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(transformInfoData.TEMPLATE)
  stringBuffer\append(self.sqlTypeStrings.BLOB_NOT_NULL)
  stringBuffer\append(transformInfoData.DATAFILENAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(transformInfoData.DATA)
  stringBuffer\append(self.sqlTypeStrings.BLOB_NOT_NULL)
  stringBuffer\append(EntryData.getInstance().LASTMODIFIED)
  stringBuffer\append(EntryData.getInstance().TIMECREATED)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(self.sqlStrings.PRIMARY_KEY)
  stringBuffer\append(transformInfoData.NAME)
  stringBuffer\append(self.sqlStrings.END)
  return require('allbinary_java').to_string(stringBuffer)
java_overload(TransformInfoEntity, 'createTableStatement', 0, nil, '')
TransformInfoEntity.createTable = =>
  return java_super(AbSqlBean, 'createTable', 1)(self, self\createTableStatement())
java_overload(TransformInfoEntity, 'createTable', 0, nil, '')
TransformInfoEntity.update = (updatedValues) =>
  java_super(AbSqlBean, 'updateWhere', 3)(self, TransformInfoData.getInstance().NAME, updatedValues\get(TransformInfoData.getInstance().NAME), updatedValues)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(TransformInfoEntity, 'update', 1, jm_fn_10, 'ClassOrInterfaceType:HashMap')
TransformInfoEntity.dropTable = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(TransformInfoEntity, 'dropTable', 0, nil, '')
return TransformInfoEntity

