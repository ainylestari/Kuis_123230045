import 'package:flutter/material.dart';

class Detail extends StatefulWidget {

  final String menu;
  final String image;
  final String desc;
  final int like;
  final String review;

  Detail({
    required this.menu,
    required this.image,
    required this.desc,
    required this.like,
    required this.review
  });

  @override
  _DetailPageState createState() => _DetailPageState();
}

class _DetailPageState extends State<Detail> {
  TextEditingController reviewController = TextEditingController();

  late String lastReview;
  late int likes;

  bool liked = false;

  @override
    void initState() {
      super.initState();
      lastReview = widget.review;
      likes = widget.like;
    }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Menu"),
      ),

      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Image.network(
              widget.image,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),

            SizedBox(height: 15),

            Text(
              widget.menu,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold
              ),
            ),

            SizedBox(height: 10),

            Text(widget.desc),

            SizedBox(height: 20),

            Row(
              children: [

                IconButton(
                  icon: Icon(
                    liked ? Icons.favorite : Icons.favorite_border,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    setState(() {
                      liked = !liked;

                      if (liked) {
                        likes++;
                      } else {
                        likes--;
                      }
                    });
                  },
                ),

                SizedBox(width: 5),

                Text("$likes Likes"),

              ],
            ),

            SizedBox(height: 20),

            Text(
              "Review Terakhir",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold
              ),
            ),

            SizedBox(height: 5),

            Text(
              lastReview,
              style: TextStyle(fontStyle: FontStyle.italic),
            ),

            SizedBox(height: 20),

            TextField(
              controller: reviewController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Tulis Review Baru",
              ),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                if (reviewController.text.isNotEmpty) {
                  setState(() {
                    lastReview = reviewController.text;
                    reviewController.clear();
                  });
                }
              },
              child: Text("Kirim Review"),
            ),

          ],
        ),
      ),
      )
    );
  }
}