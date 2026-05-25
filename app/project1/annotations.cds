using ProcurementService as service from '../../srv/procurement-service';
 
annotate service.PurchaseOrderAnalytics with @(
 
    UI.HeaderInfo: {
        TypeName: 'Purchase Order Analytics',
        TypeNamePlural: 'Purchase Order Analytics'
    },
 
    UI.DataPoint #SpendKPI: {
        $Type: 'UI.DataPointType',
        Title: 'Total Spend',
        Value: '@Analytics.AggregatedProperty#TotalSpend'
    },
 
    UI.Chart #VendorPerformance: {
        $Type: 'UI.ChartDefinitionType',
 
        ChartType: #Column,
 
        DynamicMeasures: [
            '@Analytics.AggregatedProperty#TotalSpend'
        ],
 
        Dimensions: [
            Vendor_ID
        ],
 
        MeasureAttributes: [
            {
                $Type: 'UI.ChartMeasureAttributeType',
                DynamicMeasure: '@Analytics.AggregatedProperty#TotalSpend',
                Role: #Axis1
            }
        ],
 
        DimensionAttributes: [
            {
                $Type: 'UI.ChartDimensionAttributeType',
                Dimension: Vendor_ID,
                Role: #Category
            }
        ]
    },
 
    UI.LineItem: [
        {
            $Type: 'UI.DataField',
            Value: Vendor_ID,
            Label: 'Vendor'
        },
        {
            $Type: 'UI.DataField',
            Value: Status,
            Label: 'Status'
        },
        {
            $Type: 'UI.DataField',
            Value: TotalValue,
            Label: 'Total Value'
        }
    ],
 
    UI.SelectionFields: [
        Vendor_ID,
        Status
    ],
 
    UI.PresentationVariant #Default: {
        Visualizations: [
            '@UI.Chart#VendorPerformance',
            '@UI.LineItem'
        ]
    },
 
    UI.SelectionPresentationVariant #Default: {
        PresentationVariant: '@UI.PresentationVariant#Default'
    }
);