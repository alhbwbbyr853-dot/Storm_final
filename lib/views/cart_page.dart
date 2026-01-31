import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '/controllers/cart_controller.dart';

class CartPage extends StatelessWidget {
  final CartController controller = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.black, // الثيم الداكن
      appBar: AppBar(
        title: Text("سلة المشتريات"),
        backgroundColor: Colors.red,
      ),
      body: Obx(() {
        if (controller.isLoading.value) return Center(child: CircularProgressIndicator());
        if (controller.cartItems.isEmpty) return Center(child: Text("السلة فارغة", style: TextStyle(color: Colors.white)));

        return Column(
          children: [
            Expanded(
              child:Obx(()=> ListView.builder(
                itemCount: controller.cartItems.length,
                itemBuilder: (context, index) {
                  final item = controller.cartItems[index];
                  return Card(
                    color: Colors.grey[900],
                    margin: EdgeInsets.all(8),
                    child: ListTile(
                      leading: Image.network(item.image, width: 50),
                      title: Text(item.titlAr, style: TextStyle(color: Colors.white)),
                      subtitle: Text("${item.price} \$", style: TextStyle(color: Colors.red)),
                      trailing: Padding(
                        padding: const EdgeInsets.only(right: 195,top: 20),
                        child: SingleChildScrollView(
                          child: Row(
                            children: [
                             IconButton(
                                icon: Icon(Icons.remove_circle, color: Colors.orange,size: 10,),
                                onPressed: () => controller.decreaseQuantity(item),
                              ),
                           Obx(()=>Text(" ${item.quantity} \$",
                                  style: TextStyle(color: Colors.white, fontSize: 2, fontWeight: FontWeight.bold)),),
                              IconButton(
                                icon: Icon(Icons.add_circle, color: Colors.orange,size: 10,),
                                onPressed: () => controller.increaseQuantity(item),
                              ),
                              IconButton(
                                icon: Icon(Icons.delete, color: Colors.red),
                                onPressed: () => controller.removeFromCart(item.id),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),),
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.grey[900], borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Obx(()=>Text("الإجمالي: ${controller.totalCartPrice} \$", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    onPressed: () => Get.snackbar("ستورم", "قريباً ستتوفر عملية الدفع"),
                    child: Text("إتمام الشراء"),
                  )
                ],
              ),
            )
          ],
        );
      }),
    );
  }
}