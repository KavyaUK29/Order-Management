using ProcurementService as service from '../../srv/procurement-service';

annotate service.PurchaseOrders with @(

    UI.HeaderInfo: {
        TypeName      : 'Purchase Order',
        TypeNamePlural: 'Purchase Orders',
        Title         : {
            $Type: 'UI.DataField',
            Value: ID
        },
        Description: {
            $Type: 'UI.DataField',
            Value: Status
        }
    },

    UI.LineItem: [
        {
            $Type: 'UI.DataField',
            Label: 'PO ID',
            Value: ID
        },
        {
            $Type: 'UI.DataField',
            Label: 'Vendor',
            Value: Vendor_ID        
        },
        {
            $Type: 'UI.DataField',
            Label: 'Vendor Name',
            Value: Vendor.Name      
        },
        {
            $Type: 'UI.DataField',
            Label: 'PR Reference',
            Value: PRReference_ID
        },
        {
            $Type: 'UI.DataField',
            Label: 'Total Value',
            Value: TotalValue
        },
        {
            $Type: 'UI.DataField',
            Label: 'Status',
            Value: Status
        },
        {
            $Type: 'UI.DataField',
            Label: 'Delivery Date',
            Value: DeliveryDate
        }
    ],

    
    UI.SelectionFields: [
        Status,
        Vendor_ID       
    ],

   
    UI.FieldGroup #General: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'Purchase Order ID',
                Value: ID
            },
            {
                $Type: 'UI.DataField',
                Label: 'Vendor',
                Value: Vendor_ID        
            },
            {
                $Type: 'UI.DataField',
                Label: 'PR Reference',
                Value: PRReference_ID
            },
            {
                $Type: 'UI.DataField',
                Label: 'Total Value',
                Value: TotalValue
            },
            {
                $Type: 'UI.DataField',
                Label: 'Status',
                Value: Status
            },
            {
                $Type: 'UI.DataField',
                Label: 'Approved By',
                Value: ApprovedBy
            },
            {
                $Type: 'UI.DataField',
                Label: 'Delivery Date',
                Value: DeliveryDate
            }
        ]
    },

    
    UI.FieldGroup #VendorInfo: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'Vendor Name',
                Value: Vendor.Name         
            },
            {
                $Type: 'UI.DataField',
                Label: 'Category',
                Value: Vendor.Category      
            },
            {
                $Type: 'UI.DataField',
                Label: 'Email',
                Value: Vendor.Email        
            },
            {
                $Type: 'UI.DataField',
                Label: 'Payment Terms',
                Value: Vendor.PaymentTerms  
            }
        ]
    },

    UI.Facets: [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'PO Details',
            Target: '@UI.FieldGroup#General'
        },
    //     {
    //         $Type : 'UI.ReferenceFacet',
    //         Label : 'Vendor Details',
    //         Target: '@UI.FieldGroup#VendorInfo'  
    //     },
    //     {
    //         $Type : 'UI.ReferenceFacet',
    //         Label : 'Line Items',
    //         Target: 'LineItems/@UI.LineItem'
    //     }
    ],


    UI.Identification: [
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'ProcurementService.approvePO',
            Label : 'Approve PO'
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'ProcurementService.rejectPO',
            Label : 'Reject PO'
        }
    ]
);

annotate service.PurchaseOrders with {

    Vendor_ID @(
        Common.Label: 'Vendor',
        Common.ValueList: {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'Vendors',
            Label         : 'Vendor',
            Parameters    : [
                {
                    $Type             : 'Common.ValueListParameterInOut',
                    LocalDataProperty : Vendor_ID,  
                    ValueListProperty : 'ID'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'Name'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'VendorCode'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'Category'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'Rating'
                }
            ]
        },
        Common.ValueListWithFixedValues: false
    );

    
    Vendor @UI.Hidden: true;   
};


annotate service.POLineItems with @(

    UI.LineItem: [
        {
            $Type: 'UI.DataField',
            Label: 'Description',
            Value: Description
        },
        {
            $Type: 'UI.DataField',
            Label: 'Quantity',
            Value: Quantity
        },
        {
            $Type: 'UI.DataField',
            Label: 'Unit Price',
            Value: UnitPrice
        },
        {
            $Type: 'UI.DataField',
            Label: 'Delivered Quantity',
            Value: DeliveryQty
        },
        {
            $Type: 'UI.DataField',
            Label: 'Line Total',
            Value: LineTotal
        }
    ]
);


annotate service.Vendors with {
    Name @(
        Common.Label                   : 'Vendor Name',
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'Vendors',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: Name,
                    ValueListProperty: 'Name'
                }
            ],
            Label         : 'Vendor'
        },
        Common.ValueListWithFixedValues: true
    )
};

annotate service.PurchaseOrders with {
    Status @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'PurchaseOrders',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : Status,
                    ValueListProperty : 'Status',
                },
            ],
            Label : 'Status',
        },
        Common.ValueListWithFixedValues : true,
)};

annotate service.PurchaseOrders with {
    Status @Common.FieldControl: #ReadOnly;
};

