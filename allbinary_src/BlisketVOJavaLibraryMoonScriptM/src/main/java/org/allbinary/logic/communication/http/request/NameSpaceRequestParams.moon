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
-- package org.allbinary.logic.communication.http.request
NameSpaceRequestParams = {}
package.loaded['org.allbinary.logic.communication.http.request.NameSpaceRequestParams'] = NameSpaceRequestParams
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
Set = java_lazy('java.util.Set')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
DomData = java_lazy('org.allbinary.data.tree.dom.DomData')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
RequestParams = require('org.allbinary.logic.communication.http.request.RequestParams')
NameSpaceRequestParam = java_lazy('org.allbinary.logic.communication.http.request.NameSpaceRequestParam')
NameSpaceRequestParamData = java_lazy('org.allbinary.logic.communication.http.request.NameSpaceRequestParamData')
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
local java_instanceof_interface
java_instanceof_interface = (interface, wanted, depth) ->
  interface = java_real(interface)
  if interface == wanted
    return true
  if type(interface) != 'table' or depth > 32
    return false
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_instanceof_interface(each, wanted, depth + 1)
        return true
  return false
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    interfaces = rawget(metatable, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_instanceof_interface(each, class_jm, 0)
          return true
    parent = getmetatable(metatable)
    metatable = parent and java_real(parent.__index)
  return false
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
NameSpaceRequestParams.__index = NameSpaceRequestParams
NameSpaceRequestParams.className = 'NameSpaceRequestParams'
NameSpaceRequestParams.javaClassName = 'org.allbinary.logic.communication.http.request.NameSpaceRequestParams'
setmetatable(NameSpaceRequestParams, {__index: RequestParams})
NameSpaceRequestParams._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
NameSpaceRequestParams._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return NameSpaceRequestParams._new0(self, ...)
  elseif count == 1
    return NameSpaceRequestParams._new1(self, ...)
  error('No constructor of NameSpaceRequestParams takes ' .. count .. ' arguments')
  return
NameSpaceRequestParams.new = (...) ->
  self = setmetatable({}, NameSpaceRequestParams)
  NameSpaceRequestParams._jinit(self, ...)
  return self
NameSpaceRequestParams._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest'))
    return NameSpaceRequestParams._new1_1(self, ...)
  return NameSpaceRequestParams._new1_2(self, ...)
NameSpaceRequestParams._new0 = (self) ->
  java_super_init(RequestParams, self)
  NameSpaceRequestParams._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF('Constructing empty', self, self.commonStrings.CONSTRUCTOR)
  return self
NameSpaceRequestParams._new1_1 = (self, httpServletRequest) ->
  java_super_init(RequestParams, self, httpServletRequest)
  NameSpaceRequestParams._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF('Constructing from HttpServletRequest', self, self.commonStrings.CONSTRUCTOR)
  return self
NameSpaceRequestParams._new1_2 = (self, pageContext) ->
  java_super_init(RequestParams, self, pageContext)
  NameSpaceRequestParams._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF('Constructing from PageContext', self, self.commonStrings.CONSTRUCTOR)
  return self
NameSpaceRequestParams.createPackageNode = (document, packageName, packagePropertiesHashMap) =>
  node = document\createElement(packageName)
  propertyKeySet = packagePropertiesHashMap\keySet()
  propertyKeySetArray = propertyKeySet\toArray()
  size = (propertyKeySetArray.n or (#propertyKeySetArray))
  for index = 0, size - 1
    propertyName = propertyKeySetArray[index + 1]
    propertyValue = packagePropertiesHashMap\get(propertyName)
    propertyNode = ModDomHelper.createTextNode(document, propertyName, propertyValue)
    node\appendChild(propertyNode)
  return node
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document')) and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or java_is(java_a3, 'HashMap'))
  java_overload(NameSpaceRequestParams, 'createPackageNode', 3, jm_fn_4, 'ClassOrInterfaceType:Document,ClassOrInterfaceType:String,ClassOrInterfaceType:HashMap')
NameSpaceRequestParams.createPackageMultiNode = (document, nameSpaceRequestParam, packageName, packagePropertiesHashMap) =>
  beginIndex = ((string.find(packageName, '[', 1, true) or 0) - 1)
  indexValue = string.sub(packageName, ((((beginIndex + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, (#packageName) - 1)
  multiElementPackage = string.sub(packageName, (0) + 1, beginIndex)
  selectedValue = nameSpaceRequestParam\getValue()
  propertyValue = packagePropertiesHashMap\get(DomData.VALUE)
  if not rawequal(((propertyValue < NameSpaceRequestParamData.VALUE and (-1)) or (propertyValue > NameSpaceRequestParamData.VALUE and 1) or 0), 0)
    selectedValue = propertyValue
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF('\nAppending Multinode Element: ' .. require('allbinary_java').to_string(multiElementPackage) .. '[' .. require('allbinary_java').to_string(indexValue) .. '] ' .. require('allbinary_java').to_string(selectedValue), self, 'createPackageMultiNode')
  nextNode = ModDomHelper.createNameValueNodes(document, multiElementPackage, selectedValue)
  indexNode = ModDomHelper.createTextNode(document, DomData.INDEX, indexValue)
  nextNode\appendChild(indexNode)
  return nextNode
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document')) and (java_a2 == nil or java_is(java_a2, 'NameSpaceRequestParam')) and (java_a3 == nil or type(java_a3) == 'string') and (java_a4 == nil or java_is(java_a4, 'HashMap'))
  java_overload(NameSpaceRequestParams, 'createPackageMultiNode', 4, jm_fn_5, 'ClassOrInterfaceType:Document,ClassOrInterfaceType:NameSpaceRequestParam,ClassOrInterfaceType:String,ClassOrInterfaceType:HashMap')
NameSpaceRequestParams.getRootNode = (rootElementPackage, packagePropertiesHashMap, document) =>
  rootNode = DomSearchHelper.getNodeNoThrow(rootElementPackage, document\getChildNodes())
  if rawequal(rootNode, nil)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
      self.logUtil\putF('\nAppending Document Root: ' .. '\nElementName: ' .. require('allbinary_java').to_string(rootElementPackage) .. '\nProperties: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(packagePropertiesHashMap)), self, 'getRootNode')
    node = self\createPackageNode(document, rootElementPackage, packagePropertiesHashMap)
    document\appendChild(node)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
      self.logUtil\putF('\nAppended Document Created: ' .. require('allbinary_java').to_string(XmlDocumentHelper.toString(document)), self, 'getRootNode')
    return node
  else
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
      self.logUtil\putF('\nUsing Existing Root Node', self, 'getRootNode')
    return rootNode
  return
do
  jm_fn_6 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'HashMap')) and (java_a3 == nil or java_is(java_a3, 'Document'))
  java_overload(NameSpaceRequestParams, 'getRootNode', 3, jm_fn_6, 'ClassOrInterfaceType:String,ClassOrInterfaceType:HashMap,ClassOrInterfaceType:Document')
NameSpaceRequestParams.addNewProperties = (document, node, nextPackagePropertiesHashMap) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('\nAdding Any New Properties: ')\append(require('allbinary_java').to_string(nextPackagePropertiesHashMap))\append('\nto node: ')\append(node\getNodeName())), self, 'addNewProperties')
  propertyNameSet = nextPackagePropertiesHashMap\keySet()
  propertyNameSetArray = propertyNameSet\toArray()
  size = (propertyNameSetArray.n or (#propertyNameSetArray))
  for index = 0, size - 1
    nextPropertyName = propertyNameSetArray[index + 1]
    propertyValue = StringUtil.getInstance()\getNonNull(nextPackagePropertiesHashMap\get(nextPropertyName))
    valueNode = DomSearchHelper.getNodeNoThrow(nextPropertyName, node\getChildNodes())
    if not rawequal(valueNode, nil)
      existingElementNodeTextNodeValue = DomNodeHelper.getTextNodeValue(valueNode)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
        self.logUtil\putF('\nIf property: \"' .. require('allbinary_java').to_string(nextPropertyName) .. ' is the same as:\n' .. 'Node: ' .. require('allbinary_java').to_string(node\getNodeName()) .. ' then: ' .. require('allbinary_java').to_string(propertyValue) .. '==' .. require('allbinary_java').to_string(existingElementNodeTextNodeValue), self, 'addNewProperties')
      if not rawequal(((propertyValue < existingElementNodeTextNodeValue and (-1)) or (propertyValue > existingElementNodeTextNodeValue and 1) or 0), 0)
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
          self.logUtil\putF('At least one Property from NameSpaceRequest Package was different from Node', self, 'addNewProperties')
        error(require('java.lang.Exception').new('Property Modifications Should Not Occur'), 0)
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
        self.logUtil\putF('Adding a new Property: ' .. require('allbinary_java').to_string(nextPropertyName) .. '=' .. require('allbinary_java').to_string(propertyValue), self, 'addNewProperties')
      newPropertyNode = ModDomHelper.createTextNode(document, nextPropertyName, propertyValue)
      node\appendChild(newPropertyNode)
  return node
do
  jm_fn_7 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document')) and (java_a2 == nil or java_is(java_a2, 'Node')) and (java_a3 == nil or java_is(java_a3, 'HashMap'))
  java_overload(NameSpaceRequestParams, 'addNewProperties', 3, jm_fn_7, 'ClassOrInterfaceType:Document,ClassOrInterfaceType:Node,ClassOrInterfaceType:HashMap')
NameSpaceRequestParams.isElementValueTextNodeEqual = (nextPackagePropertiesHashMap, node) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF('\nComparing the value property in: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(nextPackagePropertiesHashMap)) .. '\nto node child leaves of node: ' .. require('allbinary_java').to_string(node\getNodeName()), self, 'isElementValueTextNodeEqual')
  propertyValue = nextPackagePropertiesHashMap\get(DomData.VALUE)
  valueNode = DomSearchHelper.getNodeNoThrow(DomData.VALUE, node\getChildNodes())
  if not rawequal(valueNode, nil)
    existingElementNodeTextNodeValue = DomNodeHelper.getTextNodeValue(valueNode)
    if rawequal(((propertyValue < existingElementNodeTextNodeValue and (-1)) or (propertyValue > existingElementNodeTextNodeValue and 1) or 0), 0)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
        self.logUtil\putF('Value Node is the same', self, 'isElementValueTextNodeEqual')
      return true
  else
    return true
  return false
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap')) and (java_a2 == nil or java_is(java_a2, 'Node'))
  java_overload(NameSpaceRequestParams, 'isElementValueTextNodeEqual', 2, jm_fn_8, 'ClassOrInterfaceType:HashMap,ClassOrInterfaceType:Node')
NameSpaceRequestParams.isElementValueTextNodeUnique = (nextPackagePropertiesHashMap, elementNodeVector) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF('\nComparing Properties of: ' .. require('allbinary_java').to_string(elementNodeVector\size()) .. ' Nodes', self, 'isElementValueTextNodeUnique')
  size = elementNodeVector\size()
  for index = 0, size - 1
    existingElementNode = elementNodeVector\get(index)
    if self\isElementValueTextNodeEqual(nextPackagePropertiesHashMap, existingElementNode)
      return index
  return -(1)
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap')) and (java_a2 == nil or java_is(java_a2, 'BasicArrayList'))
  java_overload(NameSpaceRequestParams, 'isElementValueTextNodeUnique', 2, jm_fn_9, 'ClassOrInterfaceType:HashMap,ClassOrInterfaceType:BasicArrayList')
NameSpaceRequestParams.addChildren = (document, rootNode, nameSpaceRequestParam) =>
  node = rootNode
  packageVector = nameSpaceRequestParam\getPackages()
  size = packageVector\size()
  for index = 1, size - 1
    nextPackageName = packageVector\get(index)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
      self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('\nTrying to Add Child to Node: ')\append(node\getNodeName())\append('\nwith new PackageName: ')\append(nextPackageName)), self, 'addChildren')
    nextPackagePropertiesHashMap = nameSpaceRequestParam\getPackageProperties(index)
    elementNodeVector = DomSearchHelper.getAllNodesNoThrow(nextPackageName, node\getChildNodes())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
      self.logUtil\putF('\nDocument Contains ' .. require('allbinary_java').to_string(elementNodeVector\size()) .. ' Node(s) With Same Name', self, 'addChildren')
    isElementValueTextNodeUniqueIndex = self\isElementValueTextNodeUnique(nextPackagePropertiesHashMap, elementNodeVector)
    if (rawequal(elementNodeVector\size(), 0) or rawequal(isElementValueTextNodeUniqueIndex, -(1))) and (not ((CommonSeps.getInstance().BRACKET_CLOSE == '' or string.sub(nextPackageName, -#CommonSeps.getInstance().BRACKET_CLOSE) == CommonSeps.getInstance().BRACKET_CLOSE)))
      nextNode = self\createPackageNode(document, nextPackageName, nextPackagePropertiesHashMap)
      node\appendChild(nextNode)
      node = nextNode
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
        self.logUtil\putF('\nAppended Package: ' .. require('allbinary_java').to_string(node\getNodeName()), self, 'addChildren')
        self.logUtil\putF('\nAppended Document Created: ' .. require('allbinary_java').to_string(XmlDocumentHelper.toString(document)), self, 'addChildren')
    elseif (CommonSeps.getInstance().BRACKET_CLOSE == '' or string.sub(nextPackageName, -#CommonSeps.getInstance().BRACKET_CLOSE) == CommonSeps.getInstance().BRACKET_CLOSE)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
        self.logUtil\putF('Package is MultiNode: just append', self, 'addChildren')
      nextNode = self\createPackageMultiNode(document, nameSpaceRequestParam, nextPackageName, nextPackagePropertiesHashMap)
      node\appendChild(nextNode)
      node = nextNode
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
        self.logUtil\putF('\nAppended Multinode Element: ' .. require('allbinary_java').to_string(XmlDocumentHelper.toString(document)), self, 'addChildren')
    else
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
        self.logUtil\putF('Value Node already exists: Now compare (properties to leaf nodes)', self, 'addChildren')
      nodeNameDuplicateNode = elementNodeVector\get(isElementValueTextNodeUniqueIndex)
      node = self\addNewProperties(document, nodeNameDuplicateNode, nextPackagePropertiesHashMap)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
        self.logUtil\putF('\nDuplicate Node Found: Moving to next child ^', self, 'addChildre')
  return document
do
  jm_fn_10 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document')) and (java_a2 == nil or java_is(java_a2, 'Node')) and (java_a3 == nil or java_is(java_a3, 'NameSpaceRequestParam'))
  java_overload(NameSpaceRequestParams, 'addChildren', 3, jm_fn_10, 'ClassOrInterfaceType:Document,ClassOrInterfaceType:Node,ClassOrInterfaceType:NameSpaceRequestParam')
NameSpaceRequestParams.addNameSpace = (key, value, document) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('NameSpace key: ')\append(key)\append(' Value: ')\append(value)), self, 'addNameSpace')
  nameSpaceRequestParam = NameSpaceRequestParam.new(key, value)
  packageVector = nameSpaceRequestParam\getPackages()
  size = packageVector\size()
  for index = 0, size - 1
    packageName = packageVector\get(index)
    packagePropertiesHashMap = nameSpaceRequestParam\getPackageProperties(packageVector\indexOf(packageName))
    rootNode = self\getRootNode(packageName, packagePropertiesHashMap, document)
    if index < size - 1
      return self\addChildren(document, rootNode, nameSpaceRequestParam)
  return document
do
  jm_fn_11 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or java_is(java_a3, 'Document'))
  java_overload(NameSpaceRequestParams, 'addNameSpace', 3, jm_fn_11, 'ClassOrInterfaceType:String,ClassOrInterfaceType:String,ClassOrInterfaceType:Document')
NameSpaceRequestParams.toHashMap = =>
  document = DomDocumentHelper.create()
  hashMap = StdUtil.getInstance()\createHashMap()
  keys = self\getMap()\keySet()
  keyArray = keys\toArray()
  keySize = (keyArray.n or (#keyArray))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF('NameSpace Request Size: ' .. require('allbinary_java').to_string(keys\size()), self, 'toHashMap')
  for i = 0, keySize - 1
    key = keyArray[i + 1]
    anyType = self\getMap()\get(key)
    className = (require('allbinary_java').get_class(anyType).javaClassName or require('allbinary_java').get_class(anyType).className)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
      self.logUtil\putF('Request Param Class: ' .. require('allbinary_java').to_string(className), self, 'toHashMap')
    if (type(self\getMap()\get(key)) == 'string')
      value = self\getMap()\get(key)
      if ((string.find(key, NameSpaceRequestParamData.NAME, 1, true) or 0) - 1) < 0
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
          self.logUtil\putF('Not NameSpace key: ' .. require('allbinary_java').to_string(key) .. ' Value: ' .. require('allbinary_java').to_string(value), self, 'toHashMap()')
        hashMap\put(tostring(key), tostring(value))
      else
        document = self\addNameSpace(tostring(key), tostring(value), document)
    elseif java_instanceof(self\getMap()\get(key), table)
      values = self\getMap()\get(key)
      if ((string.find(key, NameSpaceRequestParamData.NAME, 1, true) or 0) - 1) < 0
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
          self.logUtil\putF('Not NameSpace key: ' .. require('allbinary_java').to_string(key) .. ' Value: ' .. require('allbinary_java').to_string(values[1]), self, 'toHashMap()')
        hashMap\put(tostring(key), tostring(values[1]))
      else
        document = self\addNameSpace(tostring(key), tostring(values[1]), document)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    self.logUtil\putF('NameSpaceRequestParams: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(self\getMap())) .. '\ntoHashMap(): ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(hashMap)) .. '\nDocument Created: ' .. require('allbinary_java').to_string(XmlDocumentHelper.toString(document)), self, 'toHashMap()')
  hashMap\put(NameSpaceRequestParamData.DOCUMENT, document)
  return hashMap
java_overload(NameSpaceRequestParams, 'toHashMap', 0, nil, '')
return NameSpaceRequestParams

