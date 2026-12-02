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
-- package views.compound.objectConfig
CompoundContextTransformInfoObjectConfig = {}
package.loaded['views.compound.objectConfig.CompoundContextTransformInfoObjectConfig'] = CompoundContextTransformInfoObjectConfig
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
ByteArrayInputStream = java_lazy('java.io.ByteArrayInputStream')
InputStream = java_lazy('java.io.InputStream')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DocumentToNode = java_lazy('org.allbinary.data.tree.dom.document.DocumentToNode')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Replace = java_lazy('org.allbinary.logic.string.regex.replace.Replace')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
TransformFactory = java_lazy('org.allbinary.logic.visual.transform.TransformFactory')
TransformInterface = java_lazy('org.allbinary.logic.visual.transform.TransformInterface')
RootTransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.RootTransformInfoData')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
TransformInfoDomNode = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoDomNode')
TransformInfoHttpInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
GenericStoreTransformInfoObjectConfig = require('org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
Document = java_lazy('org.w3c.dom.Document')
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
CompoundContextTransformInfoObjectConfig.__index = CompoundContextTransformInfoObjectConfig
CompoundContextTransformInfoObjectConfig.className = 'CompoundContextTransformInfoObjectConfig'
CompoundContextTransformInfoObjectConfig.javaClassName = 'views.compound.objectConfig.CompoundContextTransformInfoObjectConfig'
setmetatable(CompoundContextTransformInfoObjectConfig, {__index: GenericStoreTransformInfoObjectConfig})
CompoundContextTransformInfoObjectConfig._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
CompoundContextTransformInfoObjectConfig._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return CompoundContextTransformInfoObjectConfig._new2(self, ...)
  elseif count == 3
    return CompoundContextTransformInfoObjectConfig._new3(self, ...)
  elseif count == 4
    return CompoundContextTransformInfoObjectConfig._new4(self, ...)
  error('No constructor of CompoundContextTransformInfoObjectConfig takes ' .. count .. ' arguments')
  return
CompoundContextTransformInfoObjectConfig.new = (...) ->
  self = setmetatable({}, CompoundContextTransformInfoObjectConfig)
  CompoundContextTransformInfoObjectConfig._jinit(self, ...)
  return self
CompoundContextTransformInfoObjectConfig._new2 = (self, abeClientInformation, transformInfoInterface) ->
  java_super_init(GenericStoreTransformInfoObjectConfig, self, abeClientInformation, transformInfoInterface)
  CompoundContextTransformInfoObjectConfig._init_fields(self)
  return self
CompoundContextTransformInfoObjectConfig._new3 = (self, abeClientInformation, transformInfoInterface, document) ->
  java_super_init(GenericStoreTransformInfoObjectConfig, self, abeClientInformation, transformInfoInterface, document)
  CompoundContextTransformInfoObjectConfig._init_fields(self)
  self\setDocument(self\generate(self\toXmlDoc()))
  return self
CompoundContextTransformInfoObjectConfig._new4 = (self, abeClientInformation, transformInfoInterface, name, type) ->
  java_super_init(GenericStoreTransformInfoObjectConfig, self, abeClientInformation, transformInfoInterface, name, type)
  CompoundContextTransformInfoObjectConfig._init_fields(self)
  self\setDocument(self\generate(self\toXmlDoc()))
  return self
CompoundContextTransformInfoObjectConfig.get = =>
  storeName = self\getTransformInfoInterface()\getStoreName()
  httpTransformInfoInterface = self\getTransformInfoInterface()
  templateNameOverride = StringUtil.getInstance()\getNonNull(httpTransformInfoInterface\getPropertiesHashMap()\get(TransformInfoData.getInstance().PARTIAL))
  stringBuffer = StringMaker.new()
  stringBuffer\append(storeName)
  stringBuffer\append(templateNameOverride)
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(RootTransformInfoData.NAME)
  rootComponentInterface = TransformFactory.getInstance()\getInstance(self.abeClientInformation, tostring(stringBuffer), self\getTransformInfoInterface())
  viewVector = self\getTransformDomNodes()
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('Root View Called with: ') .. require('allbinary_java').to_string(viewVector\size()), self, 'get(transformInfoInterface)')
  rootView = rootComponentInterface\view()
  startXMLHeader = '<xsl:text disable-output-escaping=\"yes\" ><![CDATA['
  endXMLHeader = ']]></xsl:text>'
  size = viewVector\size()
  for index = 0, size - 1
    objectConfigTransformInfoDomNode = viewVector\get(index)
    templateKey = objectConfigTransformInfoDomNode\getReplaceKey()
    componentInterface = TransformFactory.getInstance()\getInstance(self.abeClientInformation, objectConfigTransformInfoDomNode\getTransformInfoInterface()\getName(), self\getTransformInfoInterface())
    replacementViewString = componentInterface\view()
    replacementViewString = DocumentToNode.convertDocumentToNodeString(replacementViewString)
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append(startXMLHeader)
    stringBuffer\append(replacementViewString)
    stringBuffer\append(endXMLHeader)
    templateValue = tostring(stringBuffer)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append('Replacing: ')
      stringBuffer\append(templateKey)
      stringBuffer\append(' with ')
      stringBuffer\append(templateValue)
      self.logUtil\putF(tostring(stringBuffer), self, 'get()')
    replace = Replace.new(templateKey, templateValue)
    rootView = replace\all(rootView)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('End: Result of a compound view: ') .. require('allbinary_java').to_string(rootView), self, 'get()')
  return rootView
java_overload(CompoundContextTransformInfoObjectConfig, 'get', 0)
CompoundContextTransformInfoObjectConfig.createInputStream = =>
  completeTemplateViewBytes = self\get()\getBytes()
  bais = ByteArrayInputStream.new(completeTemplateViewBytes)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    jm_fn_3 = (value) ->
      parts = {}
      for index = 1, value.n or (#value)
        parts[index] = string.char(value[index] & 0xFF)
      return table.concat(parts)
    self.logUtil\putF(require('allbinary_java').to_string('Template: ') .. require('allbinary_java').to_string(tostring((jm_fn_3)(completeTemplateViewBytes))), self, 'createInputStream()')
  return bais
java_overload(CompoundContextTransformInfoObjectConfig, 'createInputStream', 0)
return CompoundContextTransformInfoObjectConfig

