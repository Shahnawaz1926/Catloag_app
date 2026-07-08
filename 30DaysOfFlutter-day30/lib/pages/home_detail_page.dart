import 'package:flutter/material.dart';
import 'package:flutter_catalog/models/catalog.dart';
import 'package:flutter_catalog/widgets/home_widgets/add_to_cart.dart';
import 'package:velocity_x/velocity_x.dart';

class HomeDetailPage extends StatelessWidget {
  final Item catalog;

  const HomeDetailPage({
    super.key,
    required this.catalog,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      backgroundColor: context.canvasColor,

      bottomNavigationBar: Container(
        color: context.cardColor,
        padding: const EdgeInsets.all(32),
        child: OverflowBar(
          alignment: MainAxisAlignment.spaceBetween,
          children: [
            "\$${catalog.price}".text.bold.xl4.red800.make(),

            AddToCart(catalog: catalog).wh(120, 50),
          ],
        ),
      ),

      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Hero(
              tag: catalog.id.toString(),
              child: Image.network(
                catalog.image,
                fit: BoxFit.contain,
              ),
            ).h32(context),

            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: context.cardColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(35),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 30),

                      catalog.name.text
                          .xl4
                          .color(context.theme.colorScheme.primary)
                          .bold
                          .make(),

                      const SizedBox(height: 10),

                      catalog.desc.text
                          .textStyle(
                            context.textTheme.bodySmall ??
                                const TextStyle(),
                          )
                          .xl
                          .make(),

                      20.heightBox,

                      "Dolor sea takimata ipsum sea eirmod aliquyam est. Eos ipsum voluptua eirmod elitr, no dolor dolor amet eirmod dolor labore dolores magna. Amet vero vero vero kasd, dolore sea sed sit invidunt nonumy est sit clita. Diam aliquyam amet tempor diam no aliquyam invidunt. Elitr lorem eirmod dolore clita. Rebum."
                          .text
                          .textStyle(
                            context.textTheme.bodySmall ??
                                const TextStyle(),
                          )
                          .make()
                          .p16(),
                    ],
                  ).py32(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}