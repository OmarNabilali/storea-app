import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:store_app/model/store_model.dart';
import 'package:store_app/view/screens/update_product.dart';

class CustomProduct extends StatelessWidget {
  const CustomProduct({super.key, required this.storeModel});
final StoreModel storeModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom:25.0),
      child: GestureDetector(
        onTap: (){
          Navigator.pushNamed(context,UpdateProduct.updateRoute,arguments:storeModel  );
        },
        child: Stack(
          clipBehavior: Clip.none,
          children:[ Container(
            clipBehavior: Clip.none,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  spreadRadius: 0,
                  color: Colors.grey.withOpacity(.2),
                  offset: Offset(5, 5),

                ),

              ]
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 5,),
                    Align(
                        alignment: AlignmentDirectional.bottomCenter,
                        child: Text(storeModel.title,overflow: TextOverflow.ellipsis,)),
        SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('\$${storeModel.price}'),
                        Icon(Icons.favorite,color: Colors.red,)
                      ],
                    ),

                  ],
                ),
            ),
            ),


            Positioned(
                top:-70 ,
                child: Image.network(storeModel.image,height: 90,width: 80,)),
        ],
        ),
      ),
    );
  }
}
