/* checksum : 97b38509904fa57647fc14d77b3f1d62 */
namespace Individual.Customer;

@Capabilities.BatchSupported : false
@Capabilities.KeyAsSegmentSupported : true
@Core.Description : 'Individual Customer Service'
@Core.SchemaVersion : '1.0.0'
@Core.LongDescription : 'Individual customers represent people with whom business is done. Similar to account management capabilities for accounts, individual customer allows you to capture, monitor, store, and track all critical business information about customers and prospects. The individual customer thereby directly represents a person with who you do business, whereas an account is always an organization. Use this information to focus on your most profitable individual customers, maintain satisfaction and loyalty and consistent interaction across all channels.'
service Service {
  @Common.Label : 'Individual Customer'
  @Core.Description : 'Query individual customer records in the system.'
  @Core.LongDescription : 'Specify query parameters to return desired individual customer records from the system.'
  @openapi.path : '/sap/c4c/api/v1/individual-customer-service/individualCustomers'
  function sap_c4c_api_v1_individual_customer_service_individualCustomers(
    @description : 'Skip the first n individual customers.'
    @openapi.in : 'query'
    @openapi.name : '$skip'
    _skip : Integer,
    @description : 'Show only the first n individual customers.'
    @openapi.in : 'query'
    @openapi.name : '$top'
    _top : Integer,
    @description : 'Search for a string within individual customers.'
    @openapi.in : 'query'
    @openapi.name : '$search'
    _search : String,
    @description : 'Filter individual customers by attribute.'
    @openapi.in : 'query'
    @openapi.name : '$filter'
    _filter : String,
    @description : 'Order individual customers by attribute.'
    @openapi.in : 'query'
    @openapi.name : '$orderby'
    _orderby : String,
    @description : 'Select attributes to be returned.'
    @openapi.in : 'query'
    @openapi.name : '$select'
    _select : String,
    @description : 'Exclude attributes from response.'
    @openapi.in : 'query'
    @openapi.name : '$exclude'
    _exclude : String,
    @description : 'Indicates the count of individual customers to be returned.'
    @openapi.in : 'query'
    @openapi.name : '$count'
    _count : Boolean,
    @description : 'Run a specific query in the individual customer service.'
    @openapi.in : 'query'
    @openapi.name : '$query'
    _query : String
  ) returns Service_types.IndividualCustomerqueryresponse;

  @Common.Label : 'Individual Customer'
  @Core.Description : 'Create a new individual customer'
  @Core.LongDescription : 'Send individual customer information to the system to create a new individual customer.'
  @openapi.path : '/sap/c4c/api/v1/individual-customer-service/individualCustomers'
  action sap_c4c_api_v1_individual_customer_service_individualCustomers_post(
    @openapi.in : 'body'
    body : Service_types.IndividualCustomercreaterequest
  ) returns Service_types.IndividualCustomerfile;

  @Common.Label : 'Individual Customer'
  @Core.Description : 'Read individual customer information.'
  @Core.LongDescription : 'Read a specific individual customer using the individual customer ID.'
  @openapi.path : '/sap/c4c/api/v1/individual-customer-service/individualCustomers/{id}'
  function sap_c4c_api_v1_individual_customer_service_individualCustomers_(
    @description : 'Individual Customer ID'
    @openapi.in : 'path'
    id : UUID
  ) returns Service_types.IndividualCustomerfile;

  @Common.Label : 'Individual Customer'
  @Core.Description : 'Update an existing individual customer information '
  @Core.LongDescription : 'Update individual customer attributes in the system.'
  @openapi.method : 'PATCH'
  @openapi.path : '/sap/c4c/api/v1/individual-customer-service/individualCustomers/{id}'
  action sap_c4c_api_v1_individual_customer_service_individualCustomers__patch(
    @openapi.in : 'path'
    id : UUID,
    @openapi.contentType : 'application/merge-patch+json'
    @openapi.in : 'body'
    body : Service_types.IndividualCustomerpatchupdaterequest
  ) returns Service_types.IndividualCustomerfile;
};

type Service_types.error {
  error : {
    code : String;
    details : many {
      message : String;
      code : String;
      target : String;
    };
    message : String;
    target : String;
  };
};

@title : 'IndividualCustomer query response'
type Service_types.IndividualCustomerqueryresponse {
  count : Integer;
  value : many {
    @title : 'Technical ID'
    id : UUID;
    @title : 'Customer ID'
    displayId : String(10);
    isProspect : Boolean;
    @title : 'Role'
    @mandatory : true
    customerRole : String(6);
    @title : 'Role'
    customerRoleDescription : String(255);
    @title : 'Name'
    formattedName : String(255);
    @title : 'ABC Classification Code'
    customerABCClassification : String(2);
    @title : 'ABC Classification'
    customerABCClassificationDescription : String(255);
    @title : 'Status Code'
    lifeCycleStatus : String(14);
    @title : 'Status'
    lifeCycleStatusDescription : String(255);
    @title : 'Title Code'
    formOfAddress : String(4);
    @title : 'Title'
    formOfAddressDescription : String(255);
    @title : 'Academic Title Code'
    academicTitle : String(4);
    @title : 'Academic Title'
    academicTitleDescription : String(255);
    @title : 'First Name'
    givenName : String(40);
    @title : 'Middle Name'
    middleName : String(40);
    @title : 'Name Prefix Code'
    namePrefix : String(4);
    @title : 'Name Prefix'
    namePrefixDescription : String(255);
    @title : 'Last Name'
    @mandatory : true
    familyName : String(40);
    @title : 'Additional Last Name'
    additionalFamilyName : String(40);
    @title : 'Initials'
    initialsName : String(10);
    @title : 'Nickname'
    nickName : String(40);
    @title : 'Gender Code'
    gender : String(1);
    @title : 'Gender'
    genderDescription : String(255);
    @title : 'Language Code'
    nonVerbalCommunicationLanguage : String(5);
    @title : 'Language'
    nonVerbalCommunicationLanguageDescription : String(255);
    birthDate : Date;
    @title : 'Nationality Code'
    nationalityCountry : String(3);
    @title : 'Nationality'
    nationalityCountryDescription : String(255);
    @title : 'Contact Permission Code'
    contactAllowed : String(1);
    @title : 'Contact Permission'
    contactAllowedDescription : String(255);
    @title : 'Owner Technical ID'
    ownerId : UUID;
    @title : 'Owner'
    ownerFormattedName : String(255);
    @title : 'Default External Business Partner ID'
    defaultExternalBusinessPartnerId : String(100);
    @title : 'Default External Business Partner ID Communication System'
    defaultExternalBusinessPartnerIdCommunicationSystemDisplayId : String;
    @title : 'Default External Customer ID'
    defaultExternalCustomerId : String(100);
    @title : 'Default External Customer ID Communication System'
    defaultExternalCustomerIdCommunicationSystemDisplayId : String;
    blockingReasons : {
      @title : 'Billing Block Code'
      invoicingBlockingReason : String(2);
      @title : 'Billing Block'
      invoicingBlockingReasonDescription : String(255);
      @title : 'Delivery Block Code'
      deliveryBlockingReason : String(2);
      @title : 'Delivery Block'
      deliveryBlockingReasonDescription : String(255);
      @title : 'Order Block Code'
      orderBlockingReason : String(2);
      @title : 'Order Block'
      orderBlockingReasonDescription : String(255);
      isSalesSupportBlocked : Boolean;
    };
    defaultAddress : {
      @title : 'Country/Region Code'
      country : String(3);
      @title : 'Country/Region'
      countryDescription : String(255);
      region : {
        @title : 'Country/Region Code'
        country : String(3);
        @title : 'State Code'
        region : String(6);
      };
      @title : 'State'
      regionDescription : String(255);
      @title : 'Postal Code'
      postalCode : String(10);
      @title : 'City'
      cityName : String(40);
      @title : 'Street'
      streetName : String(60);
      @title : 'House Number'
      houseId : String(10);
      @title : 'County'
      countyName : String(40);
      @title : 'District'
      districtName : String(40);
      @title : 'Address Line 1'
      streetPrefixName : String(40);
      @title : 'Address Line 2'
      additionalStreetPrefixName : String(40);
      @title : 'Address Line 4'
      streetSuffixName : String(40);
      @title : 'Address Line 5'
      additionalStreetSuffixName : String(40);
      @title : 'P.O. Box'
      postOfficeBoxId : String(10);
      isPostOfficeBoxAddress : Boolean;
      @title : 'P.O. Box Postal Code'
      postOfficePostalCode : String(10);
      @title : 'Company Postal Code'
      companyPostalCode : String(10);
      @title : 'P.O. Box City'
      postOfficeBoxDeviatingCityName : String(40);
      @title : 'Code for P.O. Box Country/Region'
      postOfficeBoxDeviatingCountry : String(3);
      @title : 'P.O. Box Country/Region'
      postOfficeBoxDeviatingCountryDescription : String(255);
      postOfficeBoxDeviatingRegion : {
        @title : 'Country/Region Code'
        country : String(3);
        @title : 'Code for P.O. Box State'
        region : String(6);
      };
      @title : 'P.O. Box State'
      postOfficeBoxDeviatingRegionDescription : String(255);
      latitudeMeasure : Decimal;
      longitudeMeasure : Decimal;
      @title : 'Code for Best Reached By'
      preferredCommunicationMediumType : String(3);
      @title : 'Best Reached By'
      preferredCommunicationMediumTypeDescription : String(255);
      @title : 'Address'
      formattedPostalAddressDescription : String(255);
      @title : 'Different City'
      additionalCityName : String(40);
      @title : 'Additional House Number'
      additionalHouseId : String(10);
      @title : 'C/O'
      careOfName : String(40);
      @title : 'Building'
      buildingId : String(10);
      @title : 'Floor'
      floorId : String(10);
      @title : 'Room'
      roomId : String(10);
    };
    defaultCommunication : {
      @title : 'Email'
      eMail : String(255);
      @title : 'Website'
      web : String(1280);
      @title : 'Fax'
      facsimileFormattedNumber : String(40);
      @title : 'Phone'
      phoneFormattedNumber : String(40);
      @title : 'Normalized Phone'
      phoneNormalisedNumber : String(40);
      @title : 'Mobile'
      mobileFormattedNumber : String(40);
      @title : 'Normalized Mobile'
      mobileNormalisedNumber : String(40);
    };
    isBusinessPurposeCompleted : Boolean;
    @title : 'Trusted Authorization Unit Technical ID'
    accessAuthorizingOrgUnitId : UUID;
    @title : 'Trusted Authorization Unit'
    accessAuthorizingOrgUnitName : String(40);
    adminData : {
      createdOn : Timestamp;
      @title : 'Created By (Technical ID)'
      createdBy : UUID;
      @title : 'Created By'
      createdByName : String;
      updatedOn : Timestamp;
      @title : 'Changed By (Technical ID)'
      updatedBy : UUID;
      @title : 'Changed By'
      updatedByName : String;
    };
    addresses : many {
      @title : 'Technical ID'
      id : UUID;
      @title : 'Parent Technical ID'
      parentId : UUID;
      @title : 'Address Technical ID'
      addressId : UUID;
      isDefaultAddress : Boolean;
      @title : 'Country/Region Code'
      country : String(3);
      @title : 'Country/Region'
      countryDescription : String(255);
      region : {
        @title : 'Country/Region Code'
        country : String(3);
        @title : 'State Code'
        region : String(6);
      };
      @title : 'State'
      regionDescription : String(255);
      @title : 'City'
      cityName : String(40);
      @title : 'Street'
      streetName : String(60);
      @title : 'House Number'
      houseId : String(10);
      @title : 'Postal Code'
      postalCode : String(10);
      @title : 'County'
      countyName : String(40);
      @title : 'District'
      districtName : String(40);
      @title : 'Address Line 1'
      streetPrefixName : String(40);
      @title : 'Address Line 2'
      additionalStreetPrefixName : String(40);
      @title : 'Address Line 4'
      streetSuffixName : String(40);
      @title : 'Address Line 5'
      additionalStreetSuffixName : String(40);
      @title : 'P.O. Box'
      postOfficeBoxId : String(10);
      isPostOfficeBoxAddress : Boolean;
      @title : 'P.O. Box Postal Code'
      postOfficePostalCode : String(10);
      @title : 'Company Postal Code'
      companyPostalCode : String(10);
      @title : 'P.O. Box City'
      postOfficeBoxDeviatingCityName : String(40);
      @title : 'Code for P.O. Box Country/Region'
      postOfficeBoxDeviatingCountry : String(3);
      @title : 'P.O. Box Country/Region'
      postOfficeBoxDeviatingCountryDescription : String(255);
      postOfficeBoxDeviatingRegion : {
        @title : 'Country/Region Code'
        country : String(3);
        @title : 'Code for P.O. Box State'
        region : String(6);
      };
      @title : 'P.O. Box State'
      postOfficeBoxDeviatingRegionDescription : String(255);
      @title : 'Address'
      formattedPostalAddressDescription : String(255);
      @title : 'Different City'
      additionalCityName : String(40);
      @title : 'Additional House Number'
      additionalHouseId : String(10);
      @title : 'C/O'
      careOfName : String(40);
      @title : 'Building'
      buildingId : String(10);
      @title : 'Floor'
      floorId : String(10);
      @title : 'Room'
      roomId : String(10);
      latitudeMeasure : Double;
      longitudeMeasure : Double;
      @title : 'Code for Best Reached By'
      preferredCommunicationMediumType : String(3);
      @title : 'Best Reached By'
      preferredCommunicationMediumTypeDescription : String(255);
      @title : 'Email'
      eMail : String(255);
      @title : 'Website'
      web : String(1280);
      @title : 'Fax'
      facsimileFormattedNumber : String(40);
      @title : 'Phone'
      phoneFormattedNumber : String(40);
      @title : 'Normalized Phone'
      phoneNormalisedNumber : String(40);
      phone : {
        @title : 'Phone Country/Region'
        country : String(3);
        @title : 'Phone Area ID'
        areaId : String(10);
        @title : 'Phone Subscriber ID'
        subscriberId : String(30);
        @title : 'Phone Extension ID'
        extensionId : String(10);
      };
      @title : 'Mobile'
      mobileFormattedNumber : String(40);
      @title : 'Normalized Mobile'
      mobileNormalisedNumber : String(40);
      mobile : {
        @title : 'Mobile Country/Region'
        country : String(3);
        @title : 'Mobile Area ID'
        areaId : String(10);
        @title : 'Mobile Subscriber ID'
        subscriberId : String(30);
        @title : 'Mobile Extension ID'
        extensionId : String(10);
      };
      @title : 'Ship-To Code'
      deliveryAddressRelevance : String(11);
      @title : 'Ship-To'
      deliveryAddressRelevanceDescription : String(255);
      @title : 'Bill-To Code'
      billToAddressRelevance : String(11);
      @title : 'Bill-To'
      billToAddressRelevanceDescription : String(255);
      extensions : { };
    };
    identifications : many {
      @title : 'Technical ID'
      id : UUID;
      @title : 'ID Type Code'
      @mandatory : true
      type : String(6);
      @title : 'ID Type'
      typeDescription : String(255);
      @title : 'ID Number'
      @mandatory : true
      identificationId : String(60);
      validFrom : Date;
      validTo : Date;
      @title : 'Institution Responsible'
      identifierIssuingAgencyName : String(40);
      entryDate : Date;
      @title : 'Country/Region Code'
      areaOfValidityCountry : String(3);
      @title : 'Country/Region'
      areaOfValidityCountryDescription : String(255);
      areaOfValidityRegion : {
        @title : 'Country/Region Code'
        country : String(3);
        @title : 'State Code'
        region : String(6);
      };
      @title : 'State'
      areaOfValidityRegionDescription : String(255);
    };
    salesArrangements : many {
      @title : 'Technical ID'
      id : UUID;
      @title : 'Sales Organization Technical ID'
      salesOrganizationId : UUID;
      @title : 'Sales Organization ID'
      salesOrganizationDisplayId : String(50);
      @title : 'Sales Organization Name'
      salesOrganizationName : String(40);
      @title : 'Distribution Channel Code'
      @mandatory : true
      distributionChannel : String(2);
      @title : 'Distribution Channel'
      distributionChannelDescription : String(255);
      @title : 'Division Code'
      @mandatory : true
      division : String(2);
      @title : 'Division'
      divisionDescription : String(255);
      isMarkedForDeletion : Boolean;
      @title : 'Sales Office Technical ID'
      salesOfficeId : UUID;
      @title : 'Sales Office ID'
      salesOfficeDisplayId : String(50);
      @title : 'Sales Office Name'
      salesOfficeName : String(40);
      @title : 'Sales Group Technical ID'
      salesGroupId : UUID;
      @title : 'Sales Group ID'
      salesGroupDisplayId : String(50);
      @title : 'Sales Group Name'
      salesGroupName : String(40);
      @title : 'Delivery Priority Code'
      deliveryPriority : String(2);
      @title : 'Delivery Priority'
      deliveryPriorityDescription : String(255);
      isCompleteDeliveryRequested : Boolean;
      @title : 'Currency Code'
      currency : String(3);
      @title : 'Currency'
      currencyDescription : String(50);
      @title : 'Customer Group Code'
      customerGroup : String(2);
      @title : 'Customer Group'
      customerGroupDescription : String(255);
      @title : 'Price List Code'
      customerPriceListType : String(2);
      @title : 'Price List'
      customerPriceListTypeDescription : String(255);
      @title : 'Price Group Code'
      priceSpecificationCustomerGroup : String(2);
      @title : 'Price Group'
      priceSpecificationCustomerGroupDescription : String(255);
      @title : 'Code for Cash Discount Terms'
      cashDiscountTerms : String(4);
      @title : 'Cash Discount Terms'
      cashDiscountTermsDescription : String(255);
      incoterms : {
        @title : 'Incoterms Code'
        classification : String(3);
        @title : 'Incoterms'
        classificationDescription : String(255);
        @title : 'Incoterms Location'
        transferLocationName : String(28);
      };
      blockingReasons : {
        @title : 'Billing Block Code'
        invoicingBlockingReason : String(2);
        @title : 'Billing Block'
        invoicingBlockingReasonDescription : String(255);
        @title : 'Delivery Block Code'
        deliveryBlockingReason : String(2);
        @title : 'Delivery Block'
        deliveryBlockingReasonDescription : String(255);
        @title : 'Order Block Code'
        orderBlockingReason : String(2);
        @title : 'Order Block'
        orderBlockingReasonDescription : String(255);
        isSalesSupportBlocked : Boolean;
      };
      extensions : { };
    };
    relationships : many {
      @title : 'Technical ID'
      id : UUID;
      @title : 'Business Partner Relationship Technical ID'
      relationshipId : UUID;
      @title : 'Code for Business Partner Relationship Role'
      @mandatory : true
      directedRelationshipRole : String(8);
      @title : 'Business Partner Relationship Role'
      directedRelationshipRoleDescription : String(255);
      @title : 'Business Partner Technical ID'
      businessPartnerId : UUID;
      @title : 'Business Partner ID'
      businessPartnerDisplayId : String(10);
      @title : 'Business Partner - Formatted Name'
      businessPartnerFormattedName : String(255);
      @title : 'Sales Organization Technical ID'
      salesOrganizationId : UUID;
      @title : 'Sales Organization ID'
      salesOrganizationDisplayId : String(50);
      @title : 'Sales Organization Name'
      salesOrganizationName : String(40);
      @title : 'Distribution Channel Code'
      distributionChannel : String(2);
      @title : 'Distribution Channel'
      distributionChannelDescription : String(255);
      @title : 'Division Code'
      division : String(2);
      @title : 'Division'
      divisionDescription : String(255);
      isDefault : Boolean;
      validFrom : Date;
      validTo : Date;
      adminData : {
        createdOn : Timestamp;
        @title : 'Created By (Technical ID)'
        createdBy : UUID;
        @title : 'Created By'
        createdByName : String;
        updatedOn : Timestamp;
        @title : 'Changed By (Technical ID)'
        updatedBy : UUID;
        @title : 'Changed By'
        updatedByName : String;
      };
      extensions : { };
    };
    accountTeamMembers : many {
      @title : 'Technical ID'
      id : UUID;
      @title : 'Employee Technical ID'
      employeeId : UUID;
      @title : 'Employee ID'
      employeeDisplayId : String(20);
      @title : 'Employee Name'
      employeeFormattedName : String(255);
      @title : 'Role'
      @mandatory : true
      role : String;
      @title : 'Role'
      roleDescription : String(255);
      @title : 'Sales Organization Technical ID'
      salesOrganizationId : UUID;
      @title : 'Sales Organization ID'
      salesOrganizationDisplayId : String(50);
      @title : 'Sales Organization Name'
      salesOrganizationName : String(40);
      @title : 'Distribution Channel Code'
      distributionChannel : String(2);
      @title : 'Distribution Channel'
      distributionChannelDescription : String(255);
      @title : 'Division Code'
      division : String(2);
      @title : 'Division'
      divisionDescription : String(255);
      isDefault : Boolean;
      validFrom : Date;
      validTo : Date;
      extensions : { };
    };
    attachments : many {
      @title : 'Technical ID'
      id : UUID;
      @title : 'Title'
      title : String;
      @title : 'Type'
      type : String;
      @title : 'Category'
      category : String;
      fileSize : Decimal;
      @title : 'File Name'
      fileName : String;
      @title : 'Content Type'
      contentType : String;
      @title : 'URL'
      url : String;
      adminData : {
        createdOn : Timestamp;
        @title : 'Created By (Technical ID)'
        createdBy : UUID;
        updatedOn : Timestamp;
        @title : 'Changed By (Technical ID)'
        updatedBy : UUID;
      };
    };
    externalIds : many {
      @title : 'Technical ID'
      id : UUID;
      @title : 'External ID'
      externalId : String(100);
      @title : 'Technical ID of Communication System'
      communicationSystemId : UUID;
      @title : 'Communication System ID'
      communicationSystemDisplayId : String;
      @title : 'ID Type'
      type : String(15);
      isDefault : Boolean;
    };
    extensions : { };
  };
};

@title : 'IndividualCustomer file'
type Service_types.IndividualCustomerfile {
  value : {
    @title : 'Technical ID'
    id : UUID;
    @title : 'Customer ID'
    displayId : String(10);
    isProspect : Boolean;
    @title : 'Role'
    @mandatory : true
    customerRole : String(6);
    @title : 'Role'
    customerRoleDescription : String(255);
    @title : 'Name'
    formattedName : String(255);
    @title : 'ABC Classification Code'
    customerABCClassification : String(2);
    @title : 'ABC Classification'
    customerABCClassificationDescription : String(255);
    @title : 'Status Code'
    lifeCycleStatus : String(14);
    @title : 'Status'
    lifeCycleStatusDescription : String(255);
    @title : 'Title Code'
    formOfAddress : String(4);
    @title : 'Title'
    formOfAddressDescription : String(255);
    @title : 'Academic Title Code'
    academicTitle : String(4);
    @title : 'Academic Title'
    academicTitleDescription : String(255);
    @title : 'First Name'
    givenName : String(40);
    @title : 'Middle Name'
    middleName : String(40);
    @title : 'Name Prefix Code'
    namePrefix : String(4);
    @title : 'Name Prefix'
    namePrefixDescription : String(255);
    @title : 'Last Name'
    @mandatory : true
    familyName : String(40);
    @title : 'Additional Last Name'
    additionalFamilyName : String(40);
    @title : 'Initials'
    initialsName : String(10);
    @title : 'Nickname'
    nickName : String(40);
    @title : 'Gender Code'
    gender : String(1);
    @title : 'Gender'
    genderDescription : String(255);
    @title : 'Language Code'
    nonVerbalCommunicationLanguage : String(5);
    @title : 'Language'
    nonVerbalCommunicationLanguageDescription : String(255);
    birthDate : Date;
    @title : 'Nationality Code'
    nationalityCountry : String(3);
    @title : 'Nationality'
    nationalityCountryDescription : String(255);
    @title : 'Contact Permission Code'
    contactAllowed : String(1);
    @title : 'Contact Permission'
    contactAllowedDescription : String(255);
    @title : 'Owner Technical ID'
    ownerId : UUID;
    @title : 'Owner'
    ownerFormattedName : String(255);
    @title : 'Default External Business Partner ID'
    defaultExternalBusinessPartnerId : String(100);
    @title : 'Default External Business Partner ID Communication System'
    defaultExternalBusinessPartnerIdCommunicationSystemDisplayId : String;
    @title : 'Default External Customer ID'
    defaultExternalCustomerId : String(100);
    @title : 'Default External Customer ID Communication System'
    defaultExternalCustomerIdCommunicationSystemDisplayId : String;
    blockingReasons : {
      @title : 'Billing Block Code'
      invoicingBlockingReason : String(2);
      @title : 'Billing Block'
      invoicingBlockingReasonDescription : String(255);
      @title : 'Delivery Block Code'
      deliveryBlockingReason : String(2);
      @title : 'Delivery Block'
      deliveryBlockingReasonDescription : String(255);
      @title : 'Order Block Code'
      orderBlockingReason : String(2);
      @title : 'Order Block'
      orderBlockingReasonDescription : String(255);
      isSalesSupportBlocked : Boolean;
    };
    defaultAddress : {
      @title : 'Country/Region Code'
      country : String(3);
      @title : 'Country/Region'
      countryDescription : String(255);
      region : {
        @title : 'Country/Region Code'
        country : String(3);
        @title : 'State Code'
        region : String(6);
      };
      @title : 'State'
      regionDescription : String(255);
      @title : 'Postal Code'
      postalCode : String(10);
      @title : 'City'
      cityName : String(40);
      @title : 'Street'
      streetName : String(60);
      @title : 'House Number'
      houseId : String(10);
      @title : 'County'
      countyName : String(40);
      @title : 'District'
      districtName : String(40);
      @title : 'Address Line 1'
      streetPrefixName : String(40);
      @title : 'Address Line 2'
      additionalStreetPrefixName : String(40);
      @title : 'Address Line 4'
      streetSuffixName : String(40);
      @title : 'Address Line 5'
      additionalStreetSuffixName : String(40);
      @title : 'P.O. Box'
      postOfficeBoxId : String(10);
      isPostOfficeBoxAddress : Boolean;
      @title : 'P.O. Box Postal Code'
      postOfficePostalCode : String(10);
      @title : 'Company Postal Code'
      companyPostalCode : String(10);
      @title : 'P.O. Box City'
      postOfficeBoxDeviatingCityName : String(40);
      @title : 'Code for P.O. Box Country/Region'
      postOfficeBoxDeviatingCountry : String(3);
      @title : 'P.O. Box Country/Region'
      postOfficeBoxDeviatingCountryDescription : String(255);
      postOfficeBoxDeviatingRegion : {
        @title : 'Country/Region Code'
        country : String(3);
        @title : 'Code for P.O. Box State'
        region : String(6);
      };
      @title : 'P.O. Box State'
      postOfficeBoxDeviatingRegionDescription : String(255);
      latitudeMeasure : Decimal;
      longitudeMeasure : Decimal;
      @title : 'Code for Best Reached By'
      preferredCommunicationMediumType : String(3);
      @title : 'Best Reached By'
      preferredCommunicationMediumTypeDescription : String(255);
      @title : 'Address'
      formattedPostalAddressDescription : String(255);
      @title : 'Different City'
      additionalCityName : String(40);
      @title : 'Additional House Number'
      additionalHouseId : String(10);
      @title : 'C/O'
      careOfName : String(40);
      @title : 'Building'
      buildingId : String(10);
      @title : 'Floor'
      floorId : String(10);
      @title : 'Room'
      roomId : String(10);
    };
    defaultCommunication : {
      @title : 'Email'
      eMail : String(255);
      @title : 'Website'
      web : String(1280);
      @title : 'Fax'
      facsimileFormattedNumber : String(40);
      @title : 'Phone'
      phoneFormattedNumber : String(40);
      @title : 'Normalized Phone'
      phoneNormalisedNumber : String(40);
      @title : 'Mobile'
      mobileFormattedNumber : String(40);
      @title : 'Normalized Mobile'
      mobileNormalisedNumber : String(40);
    };
    isBusinessPurposeCompleted : Boolean;
    @title : 'Trusted Authorization Unit Technical ID'
    accessAuthorizingOrgUnitId : UUID;
    @title : 'Trusted Authorization Unit'
    accessAuthorizingOrgUnitName : String(40);
    adminData : {
      createdOn : Timestamp;
      @title : 'Created By (Technical ID)'
      createdBy : UUID;
      @title : 'Created By'
      createdByName : String;
      updatedOn : Timestamp;
      @title : 'Changed By (Technical ID)'
      updatedBy : UUID;
      @title : 'Changed By'
      updatedByName : String;
    };
    addresses : many {
      @title : 'Technical ID'
      id : UUID;
      @title : 'Parent Technical ID'
      parentId : UUID;
      @title : 'Address Technical ID'
      addressId : UUID;
      isDefaultAddress : Boolean;
      @title : 'Country/Region Code'
      country : String(3);
      @title : 'Country/Region'
      countryDescription : String(255);
      region : {
        @title : 'Country/Region Code'
        country : String(3);
        @title : 'State Code'
        region : String(6);
      };
      @title : 'State'
      regionDescription : String(255);
      @title : 'City'
      cityName : String(40);
      @title : 'Street'
      streetName : String(60);
      @title : 'House Number'
      houseId : String(10);
      @title : 'Postal Code'
      postalCode : String(10);
      @title : 'County'
      countyName : String(40);
      @title : 'District'
      districtName : String(40);
      @title : 'Address Line 1'
      streetPrefixName : String(40);
      @title : 'Address Line 2'
      additionalStreetPrefixName : String(40);
      @title : 'Address Line 4'
      streetSuffixName : String(40);
      @title : 'Address Line 5'
      additionalStreetSuffixName : String(40);
      @title : 'P.O. Box'
      postOfficeBoxId : String(10);
      isPostOfficeBoxAddress : Boolean;
      @title : 'P.O. Box Postal Code'
      postOfficePostalCode : String(10);
      @title : 'Company Postal Code'
      companyPostalCode : String(10);
      @title : 'P.O. Box City'
      postOfficeBoxDeviatingCityName : String(40);
      @title : 'Code for P.O. Box Country/Region'
      postOfficeBoxDeviatingCountry : String(3);
      @title : 'P.O. Box Country/Region'
      postOfficeBoxDeviatingCountryDescription : String(255);
      postOfficeBoxDeviatingRegion : {
        @title : 'Country/Region Code'
        country : String(3);
        @title : 'Code for P.O. Box State'
        region : String(6);
      };
      @title : 'P.O. Box State'
      postOfficeBoxDeviatingRegionDescription : String(255);
      @title : 'Address'
      formattedPostalAddressDescription : String(255);
      @title : 'Different City'
      additionalCityName : String(40);
      @title : 'Additional House Number'
      additionalHouseId : String(10);
      @title : 'C/O'
      careOfName : String(40);
      @title : 'Building'
      buildingId : String(10);
      @title : 'Floor'
      floorId : String(10);
      @title : 'Room'
      roomId : String(10);
      latitudeMeasure : Double;
      longitudeMeasure : Double;
      @title : 'Code for Best Reached By'
      preferredCommunicationMediumType : String(3);
      @title : 'Best Reached By'
      preferredCommunicationMediumTypeDescription : String(255);
      @title : 'Email'
      eMail : String(255);
      @title : 'Website'
      web : String(1280);
      @title : 'Fax'
      facsimileFormattedNumber : String(40);
      @title : 'Phone'
      phoneFormattedNumber : String(40);
      @title : 'Normalized Phone'
      phoneNormalisedNumber : String(40);
      phone : {
        @title : 'Phone Country/Region'
        country : String(3);
        @title : 'Phone Area ID'
        areaId : String(10);
        @title : 'Phone Subscriber ID'
        subscriberId : String(30);
        @title : 'Phone Extension ID'
        extensionId : String(10);
      };
      @title : 'Mobile'
      mobileFormattedNumber : String(40);
      @title : 'Normalized Mobile'
      mobileNormalisedNumber : String(40);
      mobile : {
        @title : 'Mobile Country/Region'
        country : String(3);
        @title : 'Mobile Area ID'
        areaId : String(10);
        @title : 'Mobile Subscriber ID'
        subscriberId : String(30);
        @title : 'Mobile Extension ID'
        extensionId : String(10);
      };
      @title : 'Ship-To Code'
      deliveryAddressRelevance : String(11);
      @title : 'Ship-To'
      deliveryAddressRelevanceDescription : String(255);
      @title : 'Bill-To Code'
      billToAddressRelevance : String(11);
      @title : 'Bill-To'
      billToAddressRelevanceDescription : String(255);
      extensions : { };
    };
    identifications : many {
      @title : 'Technical ID'
      id : UUID;
      @title : 'ID Type Code'
      @mandatory : true
      type : String(6);
      @title : 'ID Type'
      typeDescription : String(255);
      @title : 'ID Number'
      @mandatory : true
      identificationId : String(60);
      validFrom : Date;
      validTo : Date;
      @title : 'Institution Responsible'
      identifierIssuingAgencyName : String(40);
      entryDate : Date;
      @title : 'Country/Region Code'
      areaOfValidityCountry : String(3);
      @title : 'Country/Region'
      areaOfValidityCountryDescription : String(255);
      areaOfValidityRegion : {
        @title : 'Country/Region Code'
        country : String(3);
        @title : 'State Code'
        region : String(6);
      };
      @title : 'State'
      areaOfValidityRegionDescription : String(255);
    };
    salesArrangements : many {
      @title : 'Technical ID'
      id : UUID;
      @title : 'Sales Organization Technical ID'
      salesOrganizationId : UUID;
      @title : 'Sales Organization ID'
      salesOrganizationDisplayId : String(50);
      @title : 'Sales Organization Name'
      salesOrganizationName : String(40);
      @title : 'Distribution Channel Code'
      @mandatory : true
      distributionChannel : String(2);
      @title : 'Distribution Channel'
      distributionChannelDescription : String(255);
      @title : 'Division Code'
      @mandatory : true
      division : String(2);
      @title : 'Division'
      divisionDescription : String(255);
      isMarkedForDeletion : Boolean;
      @title : 'Sales Office Technical ID'
      salesOfficeId : UUID;
      @title : 'Sales Office ID'
      salesOfficeDisplayId : String(50);
      @title : 'Sales Office Name'
      salesOfficeName : String(40);
      @title : 'Sales Group Technical ID'
      salesGroupId : UUID;
      @title : 'Sales Group ID'
      salesGroupDisplayId : String(50);
      @title : 'Sales Group Name'
      salesGroupName : String(40);
      @title : 'Delivery Priority Code'
      deliveryPriority : String(2);
      @title : 'Delivery Priority'
      deliveryPriorityDescription : String(255);
      isCompleteDeliveryRequested : Boolean;
      @title : 'Currency Code'
      currency : String(3);
      @title : 'Currency'
      currencyDescription : String(50);
      @title : 'Customer Group Code'
      customerGroup : String(2);
      @title : 'Customer Group'
      customerGroupDescription : String(255);
      @title : 'Price List Code'
      customerPriceListType : String(2);
      @title : 'Price List'
      customerPriceListTypeDescription : String(255);
      @title : 'Price Group Code'
      priceSpecificationCustomerGroup : String(2);
      @title : 'Price Group'
      priceSpecificationCustomerGroupDescription : String(255);
      @title : 'Code for Cash Discount Terms'
      cashDiscountTerms : String(4);
      @title : 'Cash Discount Terms'
      cashDiscountTermsDescription : String(255);
      incoterms : {
        @title : 'Incoterms Code'
        classification : String(3);
        @title : 'Incoterms'
        classificationDescription : String(255);
        @title : 'Incoterms Location'
        transferLocationName : String(28);
      };
      blockingReasons : {
        @title : 'Billing Block Code'
        invoicingBlockingReason : String(2);
        @title : 'Billing Block'
        invoicingBlockingReasonDescription : String(255);
        @title : 'Delivery Block Code'
        deliveryBlockingReason : String(2);
        @title : 'Delivery Block'
        deliveryBlockingReasonDescription : String(255);
        @title : 'Order Block Code'
        orderBlockingReason : String(2);
        @title : 'Order Block'
        orderBlockingReasonDescription : String(255);
        isSalesSupportBlocked : Boolean;
      };
      extensions : { };
    };
    relationships : many {
      @title : 'Technical ID'
      id : UUID;
      @title : 'Business Partner Relationship Technical ID'
      relationshipId : UUID;
      @title : 'Code for Business Partner Relationship Role'
      @mandatory : true
      directedRelationshipRole : String(8);
      @title : 'Business Partner Relationship Role'
      directedRelationshipRoleDescription : String(255);
      @title : 'Business Partner Technical ID'
      businessPartnerId : UUID;
      @title : 'Business Partner ID'
      businessPartnerDisplayId : String(10);
      @title : 'Business Partner - Formatted Name'
      businessPartnerFormattedName : String(255);
      @title : 'Sales Organization Technical ID'
      salesOrganizationId : UUID;
      @title : 'Sales Organization ID'
      salesOrganizationDisplayId : String(50);
      @title : 'Sales Organization Name'
      salesOrganizationName : String(40);
      @title : 'Distribution Channel Code'
      distributionChannel : String(2);
      @title : 'Distribution Channel'
      distributionChannelDescription : String(255);
      @title : 'Division Code'
      division : String(2);
      @title : 'Division'
      divisionDescription : String(255);
      isDefault : Boolean;
      validFrom : Date;
      validTo : Date;
      adminData : {
        createdOn : Timestamp;
        @title : 'Created By (Technical ID)'
        createdBy : UUID;
        @title : 'Created By'
        createdByName : String;
        updatedOn : Timestamp;
        @title : 'Changed By (Technical ID)'
        updatedBy : UUID;
        @title : 'Changed By'
        updatedByName : String;
      };
      extensions : { };
    };
    accountTeamMembers : many {
      @title : 'Technical ID'
      id : UUID;
      @title : 'Employee Technical ID'
      employeeId : UUID;
      @title : 'Employee ID'
      employeeDisplayId : String(20);
      @title : 'Employee Name'
      employeeFormattedName : String(255);
      @title : 'Role'
      @mandatory : true
      role : String;
      @title : 'Role'
      roleDescription : String(255);
      @title : 'Sales Organization Technical ID'
      salesOrganizationId : UUID;
      @title : 'Sales Organization ID'
      salesOrganizationDisplayId : String(50);
      @title : 'Sales Organization Name'
      salesOrganizationName : String(40);
      @title : 'Distribution Channel Code'
      distributionChannel : String(2);
      @title : 'Distribution Channel'
      distributionChannelDescription : String(255);
      @title : 'Division Code'
      division : String(2);
      @title : 'Division'
      divisionDescription : String(255);
      isDefault : Boolean;
      validFrom : Date;
      validTo : Date;
      extensions : { };
    };
    attachments : many {
      @title : 'Technical ID'
      id : UUID;
      @title : 'Title'
      title : String;
      @title : 'Type'
      type : String;
      @title : 'Category'
      category : String;
      fileSize : Decimal;
      @title : 'File Name'
      fileName : String;
      @title : 'Content Type'
      contentType : String;
      @title : 'URL'
      url : String;
      adminData : {
        createdOn : Timestamp;
        @title : 'Created By (Technical ID)'
        createdBy : UUID;
        updatedOn : Timestamp;
        @title : 'Changed By (Technical ID)'
        updatedBy : UUID;
      };
    };
    externalIds : many {
      @title : 'Technical ID'
      id : UUID;
      @title : 'External ID'
      externalId : String(100);
      @title : 'Technical ID of Communication System'
      communicationSystemId : UUID;
      @title : 'Communication System ID'
      communicationSystemDisplayId : String;
      @title : 'ID Type'
      type : String(15);
      isDefault : Boolean;
    };
    extensions : { };
  };
};

@title : 'IndividualCustomer create request'
type Service_types.IndividualCustomercreaterequest {
  @title : 'Customer ID'
  displayId : String(10);
  @title : 'Role'
  @mandatory : true
  customerRole : String(6);
  @title : 'ABC Classification Code'
  customerABCClassification : String(2);
  @title : 'Status Code'
  lifeCycleStatus : String(14);
  @title : 'Title Code'
  formOfAddress : String(4);
  @title : 'Academic Title Code'
  academicTitle : String(4);
  @title : 'First Name'
  givenName : String(40);
  @title : 'Middle Name'
  middleName : String(40);
  @title : 'Name Prefix Code'
  namePrefix : String(4);
  @title : 'Last Name'
  @mandatory : true
  familyName : String(40);
  @title : 'Additional Last Name'
  additionalFamilyName : String(40);
  @title : 'Initials'
  initialsName : String(10);
  @title : 'Nickname'
  nickName : String(40);
  @title : 'Gender Code'
  gender : String(1);
  @title : 'Language Code'
  nonVerbalCommunicationLanguage : String(5);
  birthDate : Date;
  @title : 'Nationality Code'
  nationalityCountry : String(3);
  @title : 'Contact Permission Code'
  contactAllowed : String(1);
  @title : 'Owner Technical ID'
  ownerId : UUID;
  blockingReasons : {
    @title : 'Billing Block Code'
    invoicingBlockingReason : String(2);
    @title : 'Delivery Block Code'
    deliveryBlockingReason : String(2);
    @title : 'Order Block Code'
    orderBlockingReason : String(2);
    isSalesSupportBlocked : Boolean;
  };
  defaultAddress : {
    @title : 'Country/Region Code'
    country : String(3);
    region : {
      @title : 'State Code'
      region : String(6);
    };
    @title : 'Postal Code'
    postalCode : String(10);
    @title : 'City'
    cityName : String(40);
    @title : 'Street'
    streetName : String(60);
    @title : 'House Number'
    houseId : String(10);
    @title : 'County'
    countyName : String(40);
    @title : 'District'
    districtName : String(40);
    @title : 'Address Line 1'
    streetPrefixName : String(40);
    @title : 'Address Line 2'
    additionalStreetPrefixName : String(40);
    @title : 'Address Line 4'
    streetSuffixName : String(40);
    @title : 'Address Line 5'
    additionalStreetSuffixName : String(40);
    @title : 'P.O. Box'
    postOfficeBoxId : String(10);
    isPostOfficeBoxAddress : Boolean;
    @title : 'P.O. Box Postal Code'
    postOfficePostalCode : String(10);
    @title : 'Company Postal Code'
    companyPostalCode : String(10);
    @title : 'P.O. Box City'
    postOfficeBoxDeviatingCityName : String(40);
    @title : 'Code for P.O. Box Country/Region'
    postOfficeBoxDeviatingCountry : String(3);
    postOfficeBoxDeviatingRegion : {
      @title : 'Code for P.O. Box State'
      region : String(6);
    };
    latitudeMeasure : Decimal;
    longitudeMeasure : Decimal;
    @title : 'Code for Best Reached By'
    preferredCommunicationMediumType : String(3);
    @title : 'Different City'
    additionalCityName : String(40);
    @title : 'Additional House Number'
    additionalHouseId : String(10);
    @title : 'C/O'
    careOfName : String(40);
    @title : 'Building'
    buildingId : String(10);
    @title : 'Floor'
    floorId : String(10);
    @title : 'Room'
    roomId : String(10);
  };
  defaultCommunication : {
    @title : 'Email'
    eMail : String(255);
    @title : 'Website'
    web : String(1280);
    @title : 'Fax'
    facsimileFormattedNumber : String(40);
    @title : 'Phone'
    phoneFormattedNumber : String(40);
    @title : 'Mobile'
    mobileFormattedNumber : String(40);
  };
  @title : 'Trusted Authorization Unit Technical ID'
  accessAuthorizingOrgUnitId : UUID;
  addresses : many {
    isDefaultAddress : Boolean;
    @title : 'Country/Region Code'
    country : String(3);
    region : {
      @title : 'State Code'
      region : String(6);
    };
    @title : 'City'
    cityName : String(40);
    @title : 'Street'
    streetName : String(60);
    @title : 'House Number'
    houseId : String(10);
    @title : 'Postal Code'
    postalCode : String(10);
    @title : 'County'
    countyName : String(40);
    @title : 'District'
    districtName : String(40);
    @title : 'Address Line 1'
    streetPrefixName : String(40);
    @title : 'Address Line 2'
    additionalStreetPrefixName : String(40);
    @title : 'Address Line 4'
    streetSuffixName : String(40);
    @title : 'Address Line 5'
    additionalStreetSuffixName : String(40);
    @title : 'P.O. Box'
    postOfficeBoxId : String(10);
    isPostOfficeBoxAddress : Boolean;
    @title : 'P.O. Box Postal Code'
    postOfficePostalCode : String(10);
    @title : 'Company Postal Code'
    companyPostalCode : String(10);
    @title : 'P.O. Box City'
    postOfficeBoxDeviatingCityName : String(40);
    @title : 'Code for P.O. Box Country/Region'
    postOfficeBoxDeviatingCountry : String(3);
    postOfficeBoxDeviatingRegion : {
      @title : 'Code for P.O. Box State'
      region : String(6);
    };
    @title : 'Different City'
    additionalCityName : String(40);
    @title : 'Additional House Number'
    additionalHouseId : String(10);
    @title : 'C/O'
    careOfName : String(40);
    @title : 'Building'
    buildingId : String(10);
    @title : 'Floor'
    floorId : String(10);
    @title : 'Room'
    roomId : String(10);
    latitudeMeasure : Double;
    longitudeMeasure : Double;
    @title : 'Code for Best Reached By'
    preferredCommunicationMediumType : String(3);
    @title : 'Email'
    eMail : String(255);
    @title : 'Website'
    web : String(1280);
    @title : 'Fax'
    facsimileFormattedNumber : String(40);
    @title : 'Phone'
    phoneFormattedNumber : String(40);
    phone : { };
    @title : 'Mobile'
    mobileFormattedNumber : String(40);
    mobile : { };
    @title : 'Ship-To Code'
    deliveryAddressRelevance : String(11);
    @title : 'Bill-To Code'
    billToAddressRelevance : String(11);
    extensions : { };
  };
  identifications : many {
    @title : 'ID Type Code'
    @mandatory : true
    type : String(6);
    @title : 'ID Number'
    @mandatory : true
    identificationId : String(60);
    validFrom : Date;
    validTo : Date;
    @title : 'Institution Responsible'
    identifierIssuingAgencyName : String(40);
    entryDate : Date;
    @title : 'Country/Region Code'
    areaOfValidityCountry : String(3);
    areaOfValidityRegion : {
      @title : 'State Code'
      region : String(6);
    };
  };
  salesArrangements : many {
    @title : 'Sales Organization Technical ID'
    salesOrganizationId : UUID;
    @title : 'Sales Organization ID'
    salesOrganizationDisplayId : String(50);
    @title : 'Distribution Channel Code'
    @mandatory : true
    distributionChannel : String(2);
    @title : 'Division Code'
    @mandatory : true
    division : String(2);
    isMarkedForDeletion : Boolean;
    @title : 'Sales Office Technical ID'
    salesOfficeId : UUID;
    @title : 'Sales Office ID'
    salesOfficeDisplayId : String(50);
    @title : 'Sales Group Technical ID'
    salesGroupId : UUID;
    @title : 'Sales Group ID'
    salesGroupDisplayId : String(50);
    @title : 'Delivery Priority Code'
    deliveryPriority : String(2);
    isCompleteDeliveryRequested : Boolean;
    @title : 'Currency Code'
    currency : String(3);
    @title : 'Customer Group Code'
    customerGroup : String(2);
    @title : 'Price List Code'
    customerPriceListType : String(2);
    @title : 'Price Group Code'
    priceSpecificationCustomerGroup : String(2);
    @title : 'Code for Cash Discount Terms'
    cashDiscountTerms : String(4);
    incoterms : {
      @title : 'Incoterms Code'
      classification : String(3);
      @title : 'Incoterms Location'
      transferLocationName : String(28);
    };
    blockingReasons : {
      @title : 'Billing Block Code'
      invoicingBlockingReason : String(2);
      @title : 'Delivery Block Code'
      deliveryBlockingReason : String(2);
      @title : 'Order Block Code'
      orderBlockingReason : String(2);
      isSalesSupportBlocked : Boolean;
    };
    extensions : { };
  };
  relationships : many {
    @title : 'Technical ID'
    id : UUID;
    @title : 'Code for Business Partner Relationship Role'
    @mandatory : true
    directedRelationshipRole : String(8);
    @title : 'Business Partner Technical ID'
    businessPartnerId : UUID;
    @title : 'Business Partner ID'
    businessPartnerDisplayId : String(10);
    @title : 'Sales Organization Technical ID'
    salesOrganizationId : UUID;
    @title : 'Sales Organization ID'
    salesOrganizationDisplayId : String(50);
    @title : 'Distribution Channel Code'
    distributionChannel : String(2);
    @title : 'Division Code'
    division : String(2);
    isDefault : Boolean;
    validFrom : Date;
    validTo : Date;
    adminData : { };
    extensions : { };
  };
  accountTeamMembers : many {
    @title : 'Employee Technical ID'
    employeeId : UUID;
    @title : 'Employee ID'
    employeeDisplayId : String(20);
    @title : 'Role'
    @mandatory : true
    role : String;
    @title : 'Sales Organization Technical ID'
    salesOrganizationId : UUID;
    @title : 'Sales Organization ID'
    salesOrganizationDisplayId : String(50);
    @title : 'Distribution Channel Code'
    distributionChannel : String(2);
    @title : 'Division Code'
    division : String(2);
    isDefault : Boolean;
    validFrom : Date;
    validTo : Date;
    extensions : { };
  };
  extensions : { };
};

@title : 'IndividualCustomer patchupdate request'
type Service_types.IndividualCustomerpatchupdaterequest {
  @title : 'Role'
  customerRole : String(6);
  @title : 'ABC Classification Code'
  customerABCClassification : String(2);
  @title : 'Status Code'
  lifeCycleStatus : String(14);
  @title : 'Title Code'
  formOfAddress : String(4);
  @title : 'Academic Title Code'
  academicTitle : String(4);
  @title : 'First Name'
  givenName : String(40);
  @title : 'Middle Name'
  middleName : String(40);
  @title : 'Name Prefix Code'
  namePrefix : String(4);
  @title : 'Last Name'
  familyName : String(40);
  @title : 'Additional Last Name'
  additionalFamilyName : String(40);
  @title : 'Initials'
  initialsName : String(10);
  @title : 'Nickname'
  nickName : String(40);
  @title : 'Gender Code'
  gender : String(1);
  @title : 'Language Code'
  nonVerbalCommunicationLanguage : String(5);
  birthDate : Date;
  @title : 'Nationality Code'
  nationalityCountry : String(3);
  @title : 'Contact Permission Code'
  contactAllowed : String(1);
  @title : 'Owner Technical ID'
  ownerId : UUID;
  blockingReasons : {
    @title : 'Billing Block Code'
    invoicingBlockingReason : String(2);
    @title : 'Delivery Block Code'
    deliveryBlockingReason : String(2);
    @title : 'Order Block Code'
    orderBlockingReason : String(2);
    isSalesSupportBlocked : Boolean;
  };
  defaultAddress : {
    @title : 'Country/Region Code'
    country : String(3);
    region : {
      @title : 'State Code'
      region : String(6);
    };
    @title : 'Postal Code'
    postalCode : String(10);
    @title : 'City'
    cityName : String(40);
    @title : 'Street'
    streetName : String(60);
    @title : 'House Number'
    houseId : String(10);
    @title : 'County'
    countyName : String(40);
    @title : 'District'
    districtName : String(40);
    @title : 'Address Line 1'
    streetPrefixName : String(40);
    @title : 'Address Line 2'
    additionalStreetPrefixName : String(40);
    @title : 'Address Line 4'
    streetSuffixName : String(40);
    @title : 'Address Line 5'
    additionalStreetSuffixName : String(40);
    @title : 'P.O. Box'
    postOfficeBoxId : String(10);
    isPostOfficeBoxAddress : Boolean;
    @title : 'P.O. Box Postal Code'
    postOfficePostalCode : String(10);
    @title : 'Company Postal Code'
    companyPostalCode : String(10);
    @title : 'P.O. Box City'
    postOfficeBoxDeviatingCityName : String(40);
    @title : 'Code for P.O. Box Country/Region'
    postOfficeBoxDeviatingCountry : String(3);
    postOfficeBoxDeviatingRegion : {
      @title : 'Code for P.O. Box State'
      region : String(6);
    };
    latitudeMeasure : Decimal;
    longitudeMeasure : Decimal;
    @title : 'Code for Best Reached By'
    preferredCommunicationMediumType : String(3);
    @title : 'Different City'
    additionalCityName : String(40);
    @title : 'Additional House Number'
    additionalHouseId : String(10);
    @title : 'C/O'
    careOfName : String(40);
    @title : 'Building'
    buildingId : String(10);
    @title : 'Floor'
    floorId : String(10);
    @title : 'Room'
    roomId : String(10);
  };
  defaultCommunication : {
    @title : 'Email'
    eMail : String(255);
    @title : 'Website'
    web : String(1280);
    @title : 'Fax'
    facsimileFormattedNumber : String(40);
    @title : 'Phone'
    phoneFormattedNumber : String(40);
    @title : 'Mobile'
    mobileFormattedNumber : String(40);
  };
  @title : 'Trusted Authorization Unit Technical ID'
  accessAuthorizingOrgUnitId : UUID;
  addresses : many {
    isDefaultAddress : Boolean;
    @title : 'Country/Region Code'
    country : String(3);
    region : {
      @title : 'State Code'
      region : String(6);
    };
    @title : 'City'
    cityName : String(40);
    @title : 'Street'
    streetName : String(60);
    @title : 'House Number'
    houseId : String(10);
    @title : 'Postal Code'
    postalCode : String(10);
    @title : 'County'
    countyName : String(40);
    @title : 'District'
    districtName : String(40);
    @title : 'Address Line 1'
    streetPrefixName : String(40);
    @title : 'Address Line 2'
    additionalStreetPrefixName : String(40);
    @title : 'Address Line 4'
    streetSuffixName : String(40);
    @title : 'Address Line 5'
    additionalStreetSuffixName : String(40);
    @title : 'P.O. Box'
    postOfficeBoxId : String(10);
    isPostOfficeBoxAddress : Boolean;
    @title : 'P.O. Box Postal Code'
    postOfficePostalCode : String(10);
    @title : 'Company Postal Code'
    companyPostalCode : String(10);
    @title : 'P.O. Box City'
    postOfficeBoxDeviatingCityName : String(40);
    @title : 'Code for P.O. Box Country/Region'
    postOfficeBoxDeviatingCountry : String(3);
    postOfficeBoxDeviatingRegion : {
      @title : 'Code for P.O. Box State'
      region : String(6);
    };
    @title : 'Different City'
    additionalCityName : String(40);
    @title : 'Additional House Number'
    additionalHouseId : String(10);
    @title : 'C/O'
    careOfName : String(40);
    @title : 'Building'
    buildingId : String(10);
    @title : 'Floor'
    floorId : String(10);
    @title : 'Room'
    roomId : String(10);
    latitudeMeasure : Double;
    longitudeMeasure : Double;
    @title : 'Code for Best Reached By'
    preferredCommunicationMediumType : String(3);
    @title : 'Email'
    eMail : String(255);
    @title : 'Website'
    web : String(1280);
    @title : 'Fax'
    facsimileFormattedNumber : String(40);
    @title : 'Phone'
    phoneFormattedNumber : String(40);
    phone : { };
    @title : 'Mobile'
    mobileFormattedNumber : String(40);
    mobile : { };
    @title : 'Ship-To Code'
    deliveryAddressRelevance : String(11);
    @title : 'Bill-To Code'
    billToAddressRelevance : String(11);
    extensions : { };
  };
  identifications : many {
    @title : 'ID Type Code'
    @mandatory : true
    type : String(6);
    @title : 'ID Number'
    @mandatory : true
    identificationId : String(60);
    validFrom : Date;
    validTo : Date;
    @title : 'Institution Responsible'
    identifierIssuingAgencyName : String(40);
    entryDate : Date;
    @title : 'Country/Region Code'
    areaOfValidityCountry : String(3);
    areaOfValidityRegion : {
      @title : 'State Code'
      region : String(6);
    };
  };
  salesArrangements : many {
    isMarkedForDeletion : Boolean;
    @title : 'Sales Office Technical ID'
    salesOfficeId : UUID;
    @title : 'Sales Group Technical ID'
    salesGroupId : UUID;
    @title : 'Delivery Priority Code'
    deliveryPriority : String(2);
    isCompleteDeliveryRequested : Boolean;
    @title : 'Currency Code'
    currency : String(3);
    @title : 'Customer Group Code'
    customerGroup : String(2);
    @title : 'Price List Code'
    customerPriceListType : String(2);
    @title : 'Price Group Code'
    priceSpecificationCustomerGroup : String(2);
    @title : 'Code for Cash Discount Terms'
    cashDiscountTerms : String(4);
    incoterms : {
      @title : 'Incoterms Code'
      classification : String(3);
      @title : 'Incoterms Location'
      transferLocationName : String(28);
    };
    blockingReasons : {
      @title : 'Billing Block Code'
      invoicingBlockingReason : String(2);
      @title : 'Delivery Block Code'
      deliveryBlockingReason : String(2);
      @title : 'Order Block Code'
      orderBlockingReason : String(2);
      isSalesSupportBlocked : Boolean;
    };
    extensions : { };
  };
  relationships : many {
    isDefault : Boolean;
    validFrom : Date;
    validTo : Date;
    adminData : { };
    extensions : { };
  };
  accountTeamMembers : many {
    isDefault : Boolean;
    validFrom : Date;
    validTo : Date;
    extensions : { };
  };
  attachments : many { };
  externalIds : many {
    @title : 'External ID'
    externalId : String(100);
    @title : 'Technical ID of Communication System'
    communicationSystemId : UUID;
    @title : 'Communication System ID'
    communicationSystemDisplayId : String;
    @title : 'ID Type'
    type : String(15);
    isDefault : Boolean;
  };
  extensions : { };
};

