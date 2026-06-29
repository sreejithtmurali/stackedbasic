import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stackedbasic/models/RespProductsAll.dart';
import 'package:stackedbasic/ui/home/homeviewmodel.dart';

import '../tools/model_future_builder.dart';

class Homeview extends StatelessWidget {
  num id;
  Homeview({super.key,required this.id});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<Homeviewmodel>.reactive(
      onViewModelReady: (viewModel) => viewModel.init(),
      viewModelBuilder: () => Homeviewmodel(id),
      builder: (context, viewModel, child) {
        return Scaffold(
          appBar: AppBar(title: Text("Products ${viewModel.id}"),
          actions: [
            IconButton(onPressed: (){
              viewModel.logout();
            }, icon: Icon(Icons.settings_power))
          ]),
          body: ModelFutureBuilder<List<Products>>(
            busy: viewModel.isBusy,
            data: viewModel.plist,
            error: viewModel.modelError,
            onRefresh: viewModel.fetchproducts,
            builder:
                (BuildContext context, List<Products> products, Widget? child) {
                  return ModelFutureListBuilder<Products>(
                    busy: false, //alredy handled by model future widget,
                    data: products,
                    onRefresh: viewModel.fetchproducts,
                    emptyText: "No Products Available",
                    builder:
                        (
                          BuildContext context,
                          List<Products> value,
                          Widget? child,
                        ) {
                          return  GridView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: products.length,
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 4,
                              mainAxisSpacing: 8,
                              mainAxisExtent: 250,
                            ),
                            itemBuilder: (BuildContext context, int index) {
                              return Container(
                                padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.blue.shade50,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  crossAxisAlignment: .start,
                                  children: [
                                    Stack(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadiusGeometry.circular(10),
                                          child:products[index].imageUrl==null?Center(child: Icon(Icons.image,size: 100,)): Image.network(
                                            width: double.maxFinite,
                                            "${products[index].imageUrl}",

                                            height: 140,
                                            fit: .cover,
                                          ),
                                        ),
                                        Positioned(
                                          right: 8,
                                          top: 8,
                                          child: Icon(
                                            Icons.favorite,
                                            color: Colors.red

                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      "${products[index].name}",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      "${products[index].description}",
                                      maxLines: 1,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          "\$ ${products[index].price}",
                                          maxLines: 1,
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black
                                          ),
                                        ),

                                        Spacer(),
                                        IconButton(
                                          onPressed: () {},
                                          icon: Icon(
                                            Icons.shopping_cart_rounded,
                                            color: Colors.indigo,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                  );
                },
            onError: (context) => ModelErrorWidget(
              error: viewModel.modelError,
              isFullScreen: false,
              onRefresh: viewModel.fetchproducts,
            ),
          ),
        );
      },
    );
  }
}
