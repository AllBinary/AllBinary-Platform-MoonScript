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
-- package org.allbinary.logic.visual.transform.info.objectConfig.generator
StoreFileGenerator = {}
package.loaded['org.allbinary.logic.visual.transform.info.objectConfig.generator.StoreFileGenerator'] = StoreFileGenerator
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
HashMap = java_lazy('java.util.HashMap')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
WeblisketSession = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSession')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
InputOutputTypeData = java_lazy('org.allbinary.logic.io.InputOutputTypeData')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FileUtil = java_lazy('org.allbinary.logic.io.file.FileUtil')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
Replace = java_lazy('org.allbinary.logic.string.regex.replace.Replace')
TransformInfoHttpInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface')
TransformInfoHttpStoreInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TransformInfosData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfosData')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformInfoObjectConfigGenerator = require('org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGenerator')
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
StoreFileGenerator.__index = StoreFileGenerator
StoreFileGenerator.className = 'StoreFileGenerator'
StoreFileGenerator.javaClassName = 'org.allbinary.logic.visual.transform.info.objectConfig.generator.StoreFileGenerator'
setmetatable(StoreFileGenerator, {__index: TransformInfoObjectConfigGenerator})
StoreFileGenerator._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.output == nil
    self.output = nil
  if self.fileAbPath == nil
    self.fileAbPath = nil
  if self.file == nil
    self.file = nil
  return
StoreFileGenerator._jinit = (self, transformInfoInterface) ->
  java_super_init(TransformInfoObjectConfigGenerator, self)
  StoreFileGenerator._init_fields(self)
  httpTransformInfoInterface = transformInfoInterface
  weblisketSession = WeblisketSession.new(httpTransformInfoInterface\getPropertiesHashMap(), httpTransformInfoInterface\getPageContext())
  stringBuffer = StringMaker.new()
  stringBuffer\append(URLGLOBALS.getWebappPath())
  stringBuffer\append(weblisketSession\getStoreName())
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  abPath = AbPath.new(tostring(stringBuffer), StringUtil.getInstance().EMPTY_STRING)
  fileName = httpTransformInfoInterface\getPropertiesHashMap()\get(InputOutputTypeData.getInstance().FILE)
  stringValidationUtil = StringValidationUtil.getInstance()
  if stringValidationUtil\isEmpty(fileName)
    transformInfoHttpStoreInterface = transformInfoInterface
    fileName = transformInfoInterface\getName()\substring(transformInfoHttpStoreInterface\getStoreName()\length() + 1)
    outputMappingHashMap = StdUtil.getInstance()\createHashMap()
    outputMappingHashMap\put(TransformInfosData.getInstance().PREVIEW, 'Preview')
    outputMappingHashMap\put(TransformInfosData.getInstance().SMALL_PREVIEW, 'SmallPreview')
    outputMappingHashMap\put(CommonSeps.getInstance().SPACE, StringUtil.getInstance().EMPTY_STRING)
    replace = Replace.new(outputMappingHashMap)
    fileName = replace\all(fileName)
  if stringValidationUtil\isEmpty(fileName)
    error(require('java.lang.Exception').new('TransformInfoObjectConfigGenerator FileName Not Specified'), 0)
  tempOutput = httpTransformInfoInterface\getPropertiesHashMap()\get(InputOutputTypeData.getInstance().NAME)
  if stringValidationUtil\isEmpty(tempOutput)
    tempOutput = InputOutputTypeData.getInstance().DEFAULT
  self.output = tempOutput
  if stringValidationUtil\isEmpty(self.output)
    error(require('java.lang.Exception').new('TransformInfoObjectConfigGenerator Output=extension Not Specified'), 0)
  stringBuffer = StringMaker.new()
  stringBuffer\append(fileName)
  stringBuffer\append(AbPathData.getInstance().EXTENSION_SEP)
  stringBuffer\append(self.output)
  abPath = AbPath.new(tostring(abPath), tostring(stringBuffer))
  self.fileAbPath = abPath
  self.file = AbFile.createAbFileFromAbPath(self.fileAbPath)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('File: ') .. require('allbinary_java').to_string(tostring(self.fileAbPath)), self, self.commonStrings.CONSTRUCTOR)
  return self
StoreFileGenerator.new = (...) ->
  self = setmetatable({}, StoreFileGenerator)
  StoreFileGenerator._jinit(self, ...)
  return self
StoreFileGenerator.process = (input) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('Processing', self, self.commonStrings.PROCESS)
  if not (self.file\exists())
    self.file\createNewFile()
  if self.file\exists()
    inputStream = ByteArrayInputStream.new({string.byte(input, 1, -1)})
    FileUtil.getInstance()\write(inputStream, self.file)
  else
    error(require('java.lang.Exception').new(require('allbinary_java').to_string('Could Not Create: ') .. require('allbinary_java').to_string(tostring(self.fileAbPath))), 0)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('Processed', self, self.commonStrings.PROCESS)
  return StringUtil.getInstance().EMPTY_STRING
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(StoreFileGenerator, 'process', 1, jm_fn_4)
return StoreFileGenerator

