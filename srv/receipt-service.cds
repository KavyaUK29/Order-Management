using vendorpo from '../db/schema';

@requires: 'authenticated-user'
service ReceiptService {

    @restrict: [
        {
            grant: ['READ', 'CREATE'],
            to: ['Requester', 'Administrator']
        },
        {
            grant: ['UPDATE', 'DELETE'],
            to: ['Administrator']
        }
    ]
    entity GoodsReceipts as projection on vendorpo.GoodsReceipts;


    

    @restrict: [
        {
            grant: ['READ', 'CREATE'],
            to: ['Requester', 'Administrator']
        },
        {
            grant: ['UPDATE', 'DELETE'],
            to: ['Administrator']
        }
    ]
    entity GoodsReceiptItems as projection on vendorpo.GoodsReceiptItems;


    

    @restrict: [
        {
            grant: 'EXECUTE',
            to: ['Requester', 'Administrator']
        }
    ]
    action confirmReceipt(
        poID         : UUID,
        receivedQtys : LargeString
    ) returns String;



    @restrict: [
        {
            grant: 'EXECUTE',
            to: ['Buyer', 'Approver', 'Administrator']
        }
    ]
    function getPendingDeliveries()
        returns array of {
            ID           : UUID;
            TotalValue   : Decimal(15,2);
            Status       : String;
            DeliveryDate : Date;
        };

}