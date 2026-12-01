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
-- package views.generic.inventory
InventorySearchUtil = {}
package.loaded['views.generic.inventory.InventorySearchUtil'] = InventorySearchUtil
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
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
InventoryData = java_lazy('org.allbinary.business.user.commerce.inventory.InventoryData')
BasketData = java_lazy('org.allbinary.business.user.commerce.inventory.basket.BasketData')
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
BasicItemView = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemView')
ItemInterface = java_lazy('org.allbinary.business.user.commerce.inventory.item.ItemInterface')
InventoryEntity = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity')
InventoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SearchData = java_lazy('org.allbinary.logic.control.search.SearchData')
SearchParams = java_lazy('org.allbinary.logic.control.search.SearchParams')
SearchRequest = java_lazy('org.allbinary.logic.control.search.SearchRequest')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
Replace = java_lazy('org.allbinary.logic.string.regex.replace.Replace')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
StoreTransformer = java_lazy('org.allbinary.logic.visual.transform.StoreTransformer')
TransformDocumentInterface = java_lazy('org.allbinary.logic.visual.transform.data.TransformDocumentInterface')
TransformStoreDocumentFactory = java_lazy('org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory')
TransformInfoHttpSearch = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
InventoryColumnUtil = java_lazy('views.generic.inventory.InventoryColumnUtil')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
InventorySearchUtil.__index = InventorySearchUtil
InventorySearchUtil.className = 'InventorySearchUtil'
InventorySearchUtil.javaClassName = 'views.generic.inventory.InventorySearchUtil'
InventorySearchUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.commonPhoneStrings = CommonPhoneStrings.getInstance()
  self.basicItemData = BasicItemData.getInstance()
  return
InventorySearchUtil._jinit = (self) ->
  InventorySearchUtil._init_fields(self)
  return self
InventorySearchUtil.new = ->
  return InventorySearchUtil._jinit(setmetatable({}, InventorySearchUtil))
InventorySearchUtil.getInstance = ->
  return InventorySearchUtil.instance_f
InventorySearchUtil.getBasicItemIdColumn = (searchRequest) =>
  inventoryEntityInterface = InventoryEntityFactory.getInstance()\getInventoryEntityInstance()
  storeFrontInterface = searchRequest\getStoreFront()
  inventorySearchUtil = InventoryColumnUtil.getInstance()
  column = inventorySearchUtil\getColumnWhereLike(inventoryEntityInterface, storeFrontInterface\getCategoryPath(), self.basicItemData.ID)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING)
    self.logUtil\putF(require('allbinary_java').to_string('Number Of Items Found: ') .. require('allbinary_java').to_string(column\size()), self, 'search')
  subStoreVector = storeFrontInterface\getSubStores()
  size = subStoreVector\size()
  for index = 0, size - 1
    subStore = subStoreVector\get(index)
    substoreIdColumn = inventorySearchUtil\getColumnWhereLike(inventoryEntityInterface, subStore, self.basicItemData.ID)
    column\addAllList(substoreIdColumn)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING)
    self.logUtil\putF(require('allbinary_java').to_string('Number Of Items Found Including SubStores: ') .. require('allbinary_java').to_string(column\size()), self, 'search')
  return column
InventorySearchUtil.getNoResults = (viewDocumentInterface, inventoryNode) =>
  inventoryNode\appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface\getDoc(), SearchData.TOTAL_NUMBER_PAGES, self.commonPhoneStrings.ZERO))
  inventoryNode\appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface\getDoc(), SearchData.TOTAL_NUMBER_ITEMS, self.commonPhoneStrings.ZERO))
  success = XmlDocumentHelper.toString(viewDocumentInterface\getDoc())
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING)
    self.logUtil\putF(require('allbinary_java').to_string('No Results Xml: ') .. require('allbinary_java').to_string(success), self, 'search')
  return success
InventorySearchUtil.search = (abeClientInformation, searchRequest, column) =>
  jm_fn_3 = ->
    inventoryEntityInterface = InventoryEntityFactory.getInstance()\getInventoryEntityInstance()
    searchParams = searchRequest\getParams()
    startPage = require('allbinary_java').number_value(searchParams\getStartPageInt(), 'intValue')
    endPage = require('allbinary_java').number_value(searchParams\getEndPageInt(), 'intValue')
    pageLength = require('allbinary_java').number_value(searchParams\getLengthInt(), 'intValue')
    savedPagesInRange = 0
    columnValueHashMap = searchParams\get()
    keyword = Replace.new('-', CommonSeps.getInstance().SPACE)\all(columnValueHashMap\get(self.basicItemData.KEYWORDS))
    if StringValidationUtil.getInstance()\isEmpty(keyword)
      do
        return '__jreturn', nil
    stringBuffer = StringMaker.new()
    if startPage >= 0
      if rawequal(pageLength, 0)
        pageLength = SearchData.DEFAULT_PAGE_LENGTH
      MAXPAGES = 100
      productListingPages = java_new_array(nil, MAXPAGES)
      documents = java_new_array(nil, MAXPAGES)
      inventoryNodes = java_new_array(nil, MAXPAGES)
      keyword = string.upper(keyword)
      lastPage = -1
      numberOfResultsOnCurrentPage = 0
      numberOfResults = 0
      viewDocumentInterface = TransformStoreDocumentFactory.getInstance(searchRequest)
      inventoryNode = viewDocumentInterface\getDoc()\createElement(InventoryData.INVENTORY)
      viewDocumentInterface\getBaseNode()\appendChild(inventoryNode)
      inventoryNode\appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface\getDoc(), SearchData.PAGE, tostring(startPage)))
      if not rawequal(searchRequest\getFileBaseName(), nil)
        inventoryNode\appendChild(searchRequest\getFileBaseNameNode(viewDocumentInterface\getDoc()))
      currentPage = -1
      size = column\size()
      for index = 0, size - 1
        product = tostring(column\get(index))
        itemInterface = inventoryEntityInterface\getItem(product)
        keywords = itemInterface\getKeywords()
        keywords = string.upper(keywords)
        if not rawequal(((string.find(keywords, keyword, 1, true) or 0) - 1), -1)
          if currentPage + 1 >= startPage and currentPage + 1 <= endPage
            itemNode = BasicItemView.new(itemInterface, BasicArrayListD.new())\toXmlNode(viewDocumentInterface\getDoc())
            itemNode\appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface\getDoc(), BasketData.ITEMTOTALINBASKET, self.commonPhoneStrings.ONE))
            inventoryNode\appendChild(itemNode\cloneNode(true))
          currentPage = (java_idiv((numberOfResults + 1), pageLength)) - 1
          numberOfResultsOnCurrentPage = numberOfResultsOnCurrentPage + 1
          if lastPage < currentPage
            if currentPage >= startPage and currentPage <= endPage
              inventoryNode\appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface\getDoc(), SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, tostring(numberOfResultsOnCurrentPage)))
              documents[currentPage + 1] = viewDocumentInterface\getDoc()
              inventoryNodes[currentPage + 1] = inventoryNode
              savedPagesInRange = savedPagesInRange + 1
              viewDocumentInterface = TransformStoreDocumentFactory.getInstance(searchRequest)
              inventoryNode = viewDocumentInterface\getDoc()\createElement(InventoryData.INVENTORY)
              viewDocumentInterface\getBaseNode()\appendChild(inventoryNode)
              inventoryNode\appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface\getDoc(), SearchData.PAGE, tostring(currentPage + 1)))
              if not rawequal(searchRequest\getFileBaseName(), nil)
                inventoryNode\appendChild(searchRequest\getFileBaseNameNode(viewDocumentInterface\getDoc()))
            lastPage = currentPage
            numberOfResultsOnCurrentPage = 0
          numberOfResults = numberOfResults + 1
          if lastPage >= MAXPAGES - 1
            break
      if numberOfResultsOnCurrentPage > 0 and (currentPage + 1 >= startPage and currentPage + 1 <= endPage)
        inventoryNode\appendChild(ModDomHelper.createNameValueNodes(viewDocumentInterface\getDoc(), SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, tostring(numberOfResultsOnCurrentPage - 1)))
        documents[lastPage + 1 + 1] = viewDocumentInterface\getDoc()
        inventoryNodes[lastPage + 1 + 1] = inventoryNode
        savedPagesInRange = savedPagesInRange + 1
      if numberOfResultsOnCurrentPage > 0
        lastPage = lastPage + 1
      if endPage > MAXPAGES - 1
        endPage = MAXPAGES - 1
      for index = startPage, endPage
        if index <= lastPage
          tempDocument = documents[index + 1]
          inventoryNodes[index + 1]\appendChild(ModDomHelper.createNameValueNodes(tempDocument, SearchData.TOTAL_NUMBER_PAGES, tostring(lastPage + 1)))
          inventoryNodes[index + 1]\appendChild(ModDomHelper.createNameValueNodes(tempDocument, SearchData.TOTAL_NUMBER_ITEMS, tostring(numberOfResults)))
          for pageIndex = 0, lastPage
            stringBuffer\delete(0, stringBuffer\length())
            stringBuffer\append(searchRequest\getFileBaseName())
            if stringBuffer\length() > 0
              if not rawequal(pageIndex, 0)
                stringBuffer\append(tostring(pageIndex))
              inventoryNodes[index + 1]\appendChild(ModDomHelper.createNameValueNodes(tempDocument, SearchData.PAGE_INFO, tostring(pageIndex), tostring(stringBuffer)))
            else
              inventoryNodes[index + 1]\appendChild(ModDomHelper.createNameValueNodes(tempDocument, SearchData.PAGE_INFO, tostring(pageIndex), SearchData.SEARCH))
          success = XmlDocumentHelper.toString(tempDocument)
          productListingPages[index + 1] = StoreTransformer.new(abeClientInformation, TransformInfoHttpSearch.new(searchRequest))\translate(success)
      if rawequal(savedPagesInRange, 0)
        result = self\getNoResults(viewDocumentInterface, inventoryNode)
        productListingPages[1] = StoreTransformer.new(abeClientInformation, TransformInfoHttpSearch.new(searchRequest))\translate(result)
      do
        return '__jreturn', productListingPages
    else
      do
        return '__jreturn', nil
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGINGERROR)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'search', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InventorySearchUtil.instance_f = InventorySearchUtil.new()
return InventorySearchUtil

