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
-- package views.business.context.modules.storefront.customizer
CustomizerUtil = {}
package.loaded['views.business.context.modules.storefront.customizer.CustomizerUtil'] = CustomizerUtil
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
TransformInfoEntity = java_lazy('org.allbinary.data.tables.transform.info.TransformInfoEntity')
TransformInfoEntityBuilder = java_lazy('org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
TransformInfo = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfo')
TransformInfoHttpInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TransformInfoObjectConfigInterface = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface')
Document = java_lazy('org.w3c.dom.Document')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
CustomizerUtil.__index = CustomizerUtil
CustomizerUtil.className = 'CustomizerUtil'
CustomizerUtil.javaClassName = 'views.business.context.modules.storefront.customizer.CustomizerUtil'
CustomizerUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
CustomizerUtil.getInstance = ->
  return CustomizerUtil.instance_f
CustomizerUtil._jinit = (self) ->
  CustomizerUtil._init_fields(self)
  return self
CustomizerUtil.new = (...) ->
  self = setmetatable({}, CustomizerUtil)
  CustomizerUtil._jinit(self, ...)
  return self
CustomizerUtil.getTransformInfoInterfaceToCustomize = (customizerTransformInfoInterface, transformInfoInterface) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('View Name: ' .. require('allbinary_java').to_string(customizerTransformInfoInterface\getName()), self, 'getTransformInfoInterfaceToCustomize()')
  transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance()
  viewName = transformInfoInterface\getName()
  httpTransformInfoInterface = customizerTransformInfoInterface
  customizedTransformInfoInterface = transformInfoEntityInterface\get(viewName, httpTransformInfoInterface\getPropertiesHashMap(), httpTransformInfoInterface\getPageContext())
  return customizedTransformInfoInterface
CustomizerUtil.getTransformInfoObjectConfigComponentNodesToCustomize = (customizerTransformInfoInterface, transformInfoInterface) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('View Name: ' .. require('allbinary_java').to_string(customizerTransformInfoInterface\getName()), self, 'getTransformInfoObjectConfigComponentNodesToCustomize()')
  transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance()
  viewName = transformInfoInterface\getName()
  httpTransformInfoInterface = customizerTransformInfoInterface
  customizedTransformInfoInterface = transformInfoEntityInterface\get(viewName, httpTransformInfoInterface\getPropertiesHashMap(), httpTransformInfoInterface\getPageContext())
  return self\getTransformInfoObjectConfigComponentNodes(customizedTransformInfoInterface)
CustomizerUtil.getTransformInfoObjectConfigComponentNodes = (transformInfoInterface) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('View Name: ' .. require('allbinary_java').to_string(transformInfoInterface\getName()), self, 'getTransformInfoObjectConfigComponentNodes()')
  transformInfoObjectConfigInterface = transformInfoInterface\getObjectConfigInterface()
  return transformInfoObjectConfigInterface\getTransforms()
CustomizerUtil.getTransformInfoObjectConfigGroupComponentNodes = (transformInfoInterface) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('View Name: ' .. require('allbinary_java').to_string(transformInfoInterface\getName()), self, 'getTransformInfoObjectConfigComponentNodes()')
  transformInfoObjectConfigInterface = transformInfoInterface\getObjectConfigInterface()
  return transformInfoObjectConfigInterface\getGroupTransforms()
CustomizerUtil.insert = (transformInfoInterface, domNodeInterface) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('View Name: ' .. require('allbinary_java').to_string(transformInfoInterface\getName()), self, 'insert()')
  transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance()
  allViewsToBeModified = self\getTransformInfoObjectConfigGroupComponentNodes(transformInfoInterface)
  document = DomDocumentHelper.create()
  document\appendChild(domNodeInterface\toXmlNode(document))
  documentString = XmlDocumentHelper.toString(document)
  stringBuffer = StringMaker.new()
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    stringBuffer\append('Total Views For Modification: ')
    stringBuffer\appendint(allViewsToBeModified\size())
    stringBuffer\append(' New Xml/Data: ')
    stringBuffer\append(documentString)
    self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'insert()')
  transformInfoInterface\setData(documentString)
  size = allViewsToBeModified\size()
  for index = 0, size - 1
    transformInfo = allViewsToBeModified\get(index)
    viewNameOfViewToBeModified = transformInfo\getName()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(transformInfoInterface\getName())
      stringBuffer\append(' is modifying view: ')
      stringBuffer\append(viewNameOfViewToBeModified)
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'insert()')
    httpTransformInfoInterface = transformInfoInterface
    specifiedTransformInfoInterface = transformInfoEntityInterface\get(viewNameOfViewToBeModified, httpTransformInfoInterface\getPropertiesHashMap(), httpTransformInfoInterface\getPageContext())
    if rawequal(specifiedTransformInfoInterface, nil)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        stringBuffer\delete(0, stringBuffer\length())
        stringBuffer\append(transformInfoInterface\getName())
        stringBuffer\append(' is unable to add data to view: ')
        stringBuffer\append(viewNameOfViewToBeModified)
        stringBuffer\append(' since it does not exist')
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'insert()')
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\putF(require('allbinary_java').to_string(transformInfoInterface\getName()) .. ' is adding data to view: ' .. require('allbinary_java').to_string(viewNameOfViewToBeModified), self, 'insert()')
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        stringBuffer\delete(0, stringBuffer\length())
        stringBuffer\append(viewNameOfViewToBeModified)
        stringBuffer\append(' is changing data in ')
        stringBuffer\append(require('allbinary_java').to_string(specifiedTransformInfoInterface\getDataFilePath()))
        stringBuffer\append(' to the following data:\n')
        stringBuffer\append(documentString)
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'insert()')
      self\write(specifiedTransformInfoInterface, documentString)
  return
CustomizerUtil.write = (specifiedTransformInfoInterface, documentString) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('View Name: ' .. require('allbinary_java').to_string(specifiedTransformInfoInterface\getName()), self, 'write()')
  transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance()
  specifiedTransformInfoInterface\setData(documentString)
  transformInfoEntityInterface\update(specifiedTransformInfoInterface\toHashMap())
  return
CustomizerUtil.getViewDataForComponentsInObjectConfig = (transformInfoInterface) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('View Name: ' .. require('allbinary_java').to_string(transformInfoInterface\getName()), self, 'getViewDataForComponentsInObjectConfig()')
  transformInfoObjectConfigInterface = transformInfoInterface\getObjectConfigInterface()
  allViewsToBeModified = transformInfoObjectConfigInterface\getGroupTransforms()
  transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance()
  size = allViewsToBeModified\size()
  for index = 0, size - 1
    nextTransformInfoInterface = allViewsToBeModified\get(index)
    viewNameOfViewToBeModified = nextTransformInfoInterface\getName()
    httpTransformInfoInterface = transformInfoInterface
    specifiedTransformInfoInterface = transformInfoEntityInterface\get(viewNameOfViewToBeModified, httpTransformInfoInterface\getPropertiesHashMap(), httpTransformInfoInterface\getPageContext())
    return specifiedTransformInfoInterface\getDataDocument()
  error(require('java.lang.Exception').new('No Components Specified in ObjectConfig'), 0)
  return
CustomizerUtil.instance_f = CustomizerUtil.new()
return CustomizerUtil

