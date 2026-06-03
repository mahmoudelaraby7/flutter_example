import 'package:flutter/material.dart';
import 'package:flutter_example/Flutter%20UI/Furniture%20App%20UI/models/furniture_model.dart';
import 'package:flutter_example/Flutter%20UI/Furniture%20App%20UI/utils/colors.dart';
import 'package:google_fonts/google_fonts.dart';

class ItemsDetailPage extends StatelessWidget {
  final CollectionDetailsModel collectionDetailsModel;

  const ItemsDetailPage({
    super.key,
    required this.collectionDetailsModel,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      // bottom bar ثابت بدون ما يضغط على المحتوى
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              MaterialButton(
                height: 60,
                minWidth: MediaQuery.of(context).size.width * 0.7,
                color: accentColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                onPressed: () {},
                child: const Text(
                  "BUY NOW",
                  style: TextStyle(
                    color: backgroundColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                height: 60,
                width: 55,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.bookmark_border_outlined,
                  color: Colors.black54,
                  size: 28,
                ),
              ),
            ],
          ),
        ),
      ),

      body: Stack(
        children: [
          // MAIN CONTENT (Scrollable)
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipPath(
                  clipper: CurvePath(),
                  child: Hero(
                    tag: collectionDetailsModel.imagePath,
                    child: Container(
                      height: 450,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage(collectionDetailsModel.imagePath),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // NAME
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            text:
                            "${collectionDetailsModel.name.split(" ").first.toUpperCase()}\n",
                            style: GoogleFonts.antonio(
                              height: 1,
                              color: textColor,
                              fontWeight: FontWeight.bold,
                              fontSize:
                              MediaQuery.of(context).size.width * 0.10,
                            ),
                            children: [
                              TextSpan(
                                text: collectionDetailsModel.name
                                    .split(" ")
                                    .last
                                    .toUpperCase(),
                                style: GoogleFonts.antonio(
                                  height: 1,
                                  color: accentColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 45,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      // PRICE + INDICATOR
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "\$${collectionDetailsModel.price}",
                            style: GoogleFonts.antonio(
                              letterSpacing: -2,
                              color: textColor,
                              fontSize: 40,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: List.generate(4, (index) {
                              return Container(
                                width: index == 3 ? 25 : 12,
                                height: 6,
                                margin:
                                const EdgeInsets.symmetric(horizontal: 2),
                                decoration: BoxDecoration(
                                  color: index == 3
                                      ? textColor
                                      : Colors.white24,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              );
                            }),
                          )
                        ],
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    collectionDetailsModel.description,
                    style: const TextStyle(
                      color: textColor,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                ),

                const SizedBox(height: 120), // مساحة لزر الشراء
              ],
            ),
          ),

          // BACK BUTTON فوق الصورة
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  height: 45,
                  width: 45,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: backgroundColor,
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// CURVE
class CurvePath extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    double h = size.height;
    double w = size.width;

    Path path = Path();
    path.lineTo(0, h * 0.85);
    path.quadraticBezierTo(
      w * 0.5,
      h,
      w,
      h * 0.85,
    );
    path.lineTo(w, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}