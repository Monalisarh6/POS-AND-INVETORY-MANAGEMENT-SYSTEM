namespace Practice_1
{
    public class CartItem
    {
        public int SaleID { get; set; }
        public int ProductID { get; set; }
        public int ItemQuantity { get; set; }
        public decimal TotalCost { get; set; }

        public CartItem(int saleID, int productID, int itemQuantity, decimal totalCost)
        {
            this.SaleID = saleID;
            this.ProductID = productID;
            this.ItemQuantity = itemQuantity;
            this.TotalCost = totalCost;
        }
    }
}
