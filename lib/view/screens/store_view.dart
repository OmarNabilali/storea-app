import 'package:flutter/material.dart';
import 'package:store_app/services/get_all_product_services.dart';
import 'package:store_app/view/widgets/custom_product.dart';

class StoreView extends StatelessWidget {
  const StoreView({super.key});
static const String storeRoute='store';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios)),
        title: Text(
          'Store View',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22,color: Colors.black54),
        ),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.shopping_cart_rounded,color: Colors.black,))
        ],
      ),

      body: FutureBuilder(future: GetAllProductServices().getAllProduct(), builder: (context, snapshot) {
        if(snapshot.connectionState==ConnectionState.waiting){
          return Center(child: CircularProgressIndicator(color: Colors.blue,));
        }else if(snapshot.hasData){
          return Padding(
            padding: const EdgeInsets.only(left: 10.0,right:10,top:  75,bottom: 10),
            child: GridView.builder(
              clipBehavior: Clip.none,
              itemCount: snapshot.data!.length,

              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: 13,
                  mainAxisSpacing: 70,
                  childAspectRatio: 1.2,
                  crossAxisCount: 2),

              itemBuilder: (context, index) {
                return CustomProduct(storeModel:snapshot.data![index] ,);
              },),
          );
        }else if(snapshot.hasError){
          return Text('Error ${snapshot.error}');
        }else{
          return Center(child:  Text('Error'),);

        }
      },)
    );
  }
}
