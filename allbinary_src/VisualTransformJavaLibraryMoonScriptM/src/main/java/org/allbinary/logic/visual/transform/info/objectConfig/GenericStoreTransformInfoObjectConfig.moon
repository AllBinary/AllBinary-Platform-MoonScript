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
-- package org.allbinary.logic.visual.transform.info.objectConfig
GenericStoreTransformInfoObjectConfig = {}
package.loaded['org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig'] = GenericStoreTransformInfoObjectConfig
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
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Replace = java_lazy('org.allbinary.logic.string.regex.replace.Replace')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
RootTransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.RootTransformInfoData')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
TransformInfoHttp = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttp')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TransformTemplateFactory = java_lazy('org.allbinary.logic.visual.transform.template.TransformTemplateFactory')
TransformTemplateInterface = java_lazy('org.allbinary.logic.visual.transform.template.TransformTemplateInterface')
TransformTemplateCustomizerUtil = java_lazy('org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
Document = java_lazy('org.w3c.dom.Document')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformInfoObjectConfig = require('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig')
TransformInfoObjectConfigData = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData')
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
GenericStoreTransformInfoObjectConfig.__index = GenericStoreTransformInfoObjectConfig
GenericStoreTransformInfoObjectConfig.className = 'GenericStoreTransformInfoObjectConfig'
GenericStoreTransformInfoObjectConfig.javaClassName = 'org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig'
setmetatable(GenericStoreTransformInfoObjectConfig, {__index: TransformInfoObjectConfig})
GenericStoreTransformInfoObjectConfig._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.abeClientInformation == nil
    self.abeClientInformation = nil
  return
GenericStoreTransformInfoObjectConfig._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return GenericStoreTransformInfoObjectConfig._new2(self, ...)
  elseif count == 3
    return GenericStoreTransformInfoObjectConfig._new3(self, ...)
  elseif count == 4
    return GenericStoreTransformInfoObjectConfig._new4(self, ...)
  error('No constructor of GenericStoreTransformInfoObjectConfig takes ' .. count .. ' arguments')
  return
GenericStoreTransformInfoObjectConfig.new = (...) ->
  self = setmetatable({}, GenericStoreTransformInfoObjectConfig)
  GenericStoreTransformInfoObjectConfig._jinit(self, ...)
  return self
GenericStoreTransformInfoObjectConfig._new2 = (self, abeClientInformation, transformInfoInterface) ->
  java_super_init(TransformInfoObjectConfig, self, transformInfoInterface)
  GenericStoreTransformInfoObjectConfig._init_fields(self)
  self.abeClientInformation = abeClientInformation
  return self
GenericStoreTransformInfoObjectConfig._new3 = (self, abeClientInformation, transformInfoInterface, document) ->
  java_super_init(TransformInfoObjectConfig, self, transformInfoInterface, document)
  GenericStoreTransformInfoObjectConfig._init_fields(self)
  self.abeClientInformation = abeClientInformation
  self\setDocument(self\generate(self\toXmlDoc()))
  return self
GenericStoreTransformInfoObjectConfig._new4 = (self, abeClientInformation, transformInfoInterface, name, type) ->
  java_super_init(TransformInfoObjectConfig, self, transformInfoInterface, name, type)
  GenericStoreTransformInfoObjectConfig._init_fields(self)
  self.abeClientInformation = abeClientInformation
  self\setDocument(self\generate(self\toXmlDoc()))
  return self
GenericStoreTransformInfoObjectConfig.generate_j1 = (objectConfigDocument) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer = StringMaker.new()
    stringBuffer\append('TransformInfo: ')
    if not rawequal(self\getTransformInfoInterface(), nil)
      stringBuffer\append(self\getTransformInfoInterface()\getName())
    else
      stringBuffer\append('No Owner!?#@')
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'generate()')
  transformInfoHttpStoreInterface = self\getTransformInfoInterface()
  objectConfigDocumentString = XmlDocumentHelper.toString(objectConfigDocument)
  replaceHashMap = self\createReplaceHashMap(transformInfoHttpStoreInterface, objectConfigDocumentString)
  return self\generate(objectConfigDocumentString, replaceHashMap)
GenericStoreTransformInfoObjectConfig.createReplaceHashMap = (transformInfoHttpStoreInterface, objectConfigDocumentString) =>
  storeName = transformInfoHttpStoreInterface\getStoreName()
  hashMap = self\createHashMap(transformInfoHttpStoreInterface, objectConfigDocumentString)
  transformInfoObjectConfigData = TransformInfoObjectConfigData.getInstance()
  hashMap\put(transformInfoObjectConfigData.VARKEY + StoreFrontData.getInstance().NAME, storeName)
  pageName = TransformTemplateCustomizerUtil.getInstance()\getPageNameHack(self\getTransformInfoInterface()\getName(), storeName)
  hashMap\put(transformInfoObjectConfigData.VARKEY + TransformInfoData.getInstance().PARTIAL, pageName)
  return hashMap
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TransformInfoHttp')) and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(GenericStoreTransformInfoObjectConfig, 'createReplaceHashMap', 2, jm_fn_3, 'ClassOrInterfaceType:TransformInfoHttp,ClassOrInterfaceType:String')
GenericStoreTransformInfoObjectConfig.createHashMap = (transformInfoHttpStoreInterface, objectConfigDocumentString) =>
  hashMap = StdUtil.getInstance()\createHashMap()
  storeName = transformInfoHttpStoreInterface\getStoreName()
  propertiesHashMap = transformInfoHttpStoreInterface\getPropertiesHashMap()
  templateNameOverride = StringUtil.getInstance()\getNonNull(propertiesHashMap\get(TransformInfoData.getInstance().PARTIAL))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('TemplateNameOverride: ' .. require('allbinary_java').to_string(templateNameOverride), self, 'generate()')
  templateNameStringBuffer = StringMaker.new()
  templateNameStringBuffer\append(storeName)
  templateNameStringBuffer\append(templateNameOverride)
  templateNameStringBuffer\append(CommonSeps.getInstance().SPACE)
  templateNameStringBuffer\append(RootTransformInfoData.NAME)
  templateNameKey = TransformInfoObjectConfigData.getInstance().VARKEY + TransformInfoData.getInstance().OWNER
  if not rawequal(((string.find(objectConfigDocumentString, templateNameKey, 1, true) or 0) - 1), -(1))
    templateInterface = TransformTemplateFactory.getInstance()\getInstance(self.abeClientInformation, require('allbinary_java').to_string(templateNameStringBuffer), transformInfoHttpStoreInterface\getPropertiesHashMap(), transformInfoHttpStoreInterface\getPageContext())
    selectedTemplate = templateInterface\getName()
    hashMap\put(templateNameKey, selectedTemplate)
  return hashMap
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TransformInfoHttp')) and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(GenericStoreTransformInfoObjectConfig, 'createHashMap', 2, jm_fn_4, 'ClassOrInterfaceType:TransformInfoHttp,ClassOrInterfaceType:String')
GenericStoreTransformInfoObjectConfig.generate_j2 = (objectConfigDocumentString, hashMap) =>
  replace = Replace.new(hashMap)
  newObjectConfigDocument = DomDocumentHelper.create(replace\all(objectConfigDocumentString))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('Final ObjectConfig: ' .. require('allbinary_java').to_string(XmlDocumentHelper.toString(newObjectConfigDocument)), self, 'generate()')
  return newObjectConfigDocument
GenericStoreTransformInfoObjectConfig.generate = (...) =>
  count = select('#', ...)
  if count == 1
    return self\generate_j1(...)
  if count == 2
    return self\generate_j2(...)
  parent = getmetatable(GenericStoreTransformInfoObjectConfig).__index
  if parent.generate
    return parent.generate(self, ...)
  error('No method generate takes ' .. count .. ' arguments')
  return
GenericStoreTransformInfoObjectConfig.generate__jdispatcher = GenericStoreTransformInfoObjectConfig.generate
return GenericStoreTransformInfoObjectConfig

