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
-- package views.business.context.modules.storefront.customizer.generic.page
PageValidationView = {}
package.loaded['views.business.context.modules.storefront.customizer.generic.page.PageValidationView'] = PageValidationView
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
TransformInfoEntity = java_lazy('org.allbinary.data.tables.transform.info.TransformInfoEntity')
TransformInfoEntityBuilder = java_lazy('org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ValidationComponentInterface = java_lazy('org.allbinary.logic.control.validate.ValidationComponentInterface')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
TransformInfo = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfo')
TransformInfoHttpInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TransformInfoObjectConfigInterface = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface')
PageValidation = java_lazy('org.allbinary.logic.visual.transform.template.customizer.page.PageValidation')
TitleData = java_lazy('org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
CustomizerUtil = java_lazy('views.business.context.modules.storefront.customizer.CustomizerUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
PageView = require('views.business.context.modules.storefront.customizer.generic.page.PageView')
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
PageValidationView.__index = PageValidationView
PageValidationView.className = 'PageValidationView'
PageValidationView.javaClassName = 'views.business.context.modules.storefront.customizer.generic.page.PageValidationView'
setmetatable(PageValidationView, {__index: PageView})
PageValidationView.java_implements = ' ValidationComponentInterface '
PageValidationView.java_interfaces = ->
  return {ValidationComponentInterface}
PageValidationView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
PageValidationView._jinit = (self, transformInfoInterface) ->
  java_super_init(PageView, self, transformInfoInterface)
  PageValidationView._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('View Name: ' .. require('allbinary_java').to_string(transformInfoInterface\getName()), self, 'PageViewValidation()')
  return self
PageValidationView.new = (...) ->
  self = setmetatable({}, PageValidationView)
  PageValidationView._jinit(self, ...)
  return self
PageValidationView.isValid = =>
  jm_fn_3 = ->
    isValid = true
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.IS_VALID)
    transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance()
    pageObjectConfigInterface = self\getTransformInfoInterface()\getObjectConfigInterface()
    allViewsToBeModifiedVector = pageObjectConfigInterface\getGroupTransforms()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('Views To Be Modified: ' .. require('allbinary_java').to_string(allViewsToBeModifiedVector\size()), self, 'get(transformInfoInterface)')
    size = allViewsToBeModifiedVector\size()
    for index = 0, size - 1
      transformInfoInterface = allViewsToBeModifiedVector\get(index)
      viewNameOfViewToBeModified = transformInfoInterface\getName()
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        stringBuffer = StringMaker.new()
        stringBuffer\append(self\getTransformInfoInterface()\getName())
        stringBuffer\append(' is modifying view: ')
        stringBuffer\append(viewNameOfViewToBeModified)
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'insert()')
      httpTransformInfoInterface = self\getTransformInfoInterface()
      specifiedTransformInfoInterface = transformInfoEntityInterface\get(viewNameOfViewToBeModified, httpTransformInfoInterface\getPropertiesHashMap(), httpTransformInfoInterface\getPageContext())
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        stringBuffer = StringMaker.new()
        stringBuffer\append(self\getTransformInfoInterface()\getName())
        stringBuffer\append(' is adding data to view: ')
        stringBuffer\append(viewNameOfViewToBeModified)
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'insert()')
      hashMap = StdUtil.getInstance()\createHashMap()
      title = string.sub(specifiedTransformInfoInterface\getName(), (#self\getTransformInfoInterface()\getStoreName()) + 1)
      if rawequal(((title < 'index' and (-1)) or (title > 'index' and 1) or 0), 0)
        hashMap\put(TitleData.getInstance().TEXT, require('allbinary_java').to_string(self\getTransformInfoInterface()\getStoreName()) .. ' - Home Page')
      else
        hashMap\put(TitleData.getInstance().TEXT, require('allbinary_java').to_string(self\getTransformInfoInterface()\getStoreName()) .. ' -' .. require('allbinary_java').to_string(title))
      pageValidation = PageValidation.new(hashMap)
      if rawequal(pageValidation\isValid(), false)
        isValid = false
      if rawequal(isValid, true)
        document = DomDocumentHelper.create()
        document\appendChild(pageValidation\toXmlNode(document))
        documentString = XmlDocumentHelper.toString(document)
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
          stringBuffer = StringMaker.new()
          stringBuffer\append(viewNameOfViewToBeModified)
          stringBuffer\append(' is changing data in ')
          stringBuffer\append(require('allbinary_java').to_string(specifiedTransformInfoInterface\getDataFilePath()))
          stringBuffer\append(' to the following data:\n')
          stringBuffer\append(documentString)
          self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.commonStrings.IS_VALID)
        CustomizerUtil.getInstance()\write(specifiedTransformInfoInterface, documentString)
    do
      return '__jreturn', isValid
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        self.logUtil\put('Failed to validate', self, self.commonStrings.IS_VALID, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(PageValidationView, 'isValid', 0, nil, '')
PageValidationView.validationInfo = =>
  jm_fn_4 = ->
    stringBuffer = StringMaker.new()
    transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance()
    objectConfig = self\getTransformInfoInterface()\getObjectConfigInterface()
    httpTransformInfoInterface = self\getTransformInfoInterface()
    allViewsToBeModifiedVector = objectConfig\getGroupTransforms()
    size = allViewsToBeModifiedVector\size()
    for index = 0, size - 1
      transformInfoInterface = allViewsToBeModifiedVector\get(index)
      viewNameOfViewToBeModified = transformInfoInterface\getName()
      specifiedTransformInfoInterface = transformInfoEntityInterface\get(viewNameOfViewToBeModified, httpTransformInfoInterface\getPropertiesHashMap(), httpTransformInfoInterface\getPageContext())
      hashMap = StdUtil.getInstance()\createHashMap()
      title = string.sub(specifiedTransformInfoInterface\getName(), (#self\getTransformInfoInterface()\getStoreName()) + 1)
      if rawequal(((title < 'index' and (-1)) or (title > 'index' and 1) or 0), 0)
        hashMap\put(TitleData.getInstance().TEXT, require('allbinary_java').to_string(self\getTransformInfoInterface()\getStoreName()) .. ' - Home Page')
      else
        hashMap\put(TitleData.getInstance().TEXT, require('allbinary_java').to_string(self\getTransformInfoInterface()\getStoreName()) .. ' -' .. require('allbinary_java').to_string(title))
      pageValidation = PageValidation.new(hashMap)
      if rawequal(pageValidation\isValid(), false)
        stringBuffer\append('TransformInfo Name for PageValidation:' .. require('allbinary_java').to_string(specifiedTransformInfoInterface\getName()))
        stringBuffer\append('PageValidation:' .. require('allbinary_java').to_string(hashMap))
        stringBuffer\append('PageValidation Info:' .. require('allbinary_java').to_string(pageValidation\validationInfo()))
    do
      return '__jreturn', require('allbinary_java').to_string(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        self.logUtil\put('Failed to generate validation error info', self, 'validationInfo()', e)
      return 'An auto generated page name was invalid.'
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(PageValidationView, 'validationInfo', 0, nil, '')
PageValidationView.toValidationInfoDoc = =>
  return nil
java_overload(PageValidationView, 'toValidationInfoDoc', 0, nil, '')
PageValidationView.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(PageValidationView, 'toValidationInfoNode', 1, jm_fn_5, 'ClassOrInterfaceType:Document')
PageValidationView.getTransformInfoInterface = =>
  return java_super(PageView, 'getTransformInfoInterface', 0)(self)
java_overload(PageValidationView, 'getTransformInfoInterface', 0, nil, '')
return PageValidationView

