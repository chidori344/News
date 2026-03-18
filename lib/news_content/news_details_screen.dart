import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../model/news_response.dart';
import '../my_theme.dart';

class NewsDetailsScreen extends StatelessWidget {
  static const String routName = "news details";


  @override
  Widget build(BuildContext context) {
    var args= ModalRoute.of(context)?.settings.arguments as News;
    return Scaffold(
      appBar: AppBar(
        title: Text("News Details",style: Theme.of(context).textTheme.titleLarge,),
      ),
body:Container(padding:EdgeInsets.all(12),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height*0.4,
        child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.network(
              width: double.infinity,
              height: MediaQuery.of(context).size.height*0.4,
              fit: BoxFit.cover,
              args.urlToImage ?? "",
              errorBuilder: (context, error, stackTrace) {
                // This catches the "unimplemented/invalid data" error from your logs
                return Container(
                  color: Colors.grey[300],
                  child: Icon(Icons.broken_image, color: Colors.grey),

                );
              },
            )

        ),
      ),
      SizedBox(height: 10),
      Text(args.author??'',
        style: Theme.of(context).textTheme.titleSmall!.copyWith(
            fontSize: 14,
            color: MyTheme.greyColor
        ),
      ),
      SizedBox(height: 10),
      Text(args.title??'',
          style: Theme.of(context).textTheme.titleMedium
      ),
      SizedBox(height: 10),
      Text(args.publishedAt??'',textAlign: TextAlign.end,
          style: Theme.of(context).textTheme.titleSmall!.copyWith(
              fontSize: 14,
              color: MyTheme.greyColor)
      ),
    Text(args.description??'',
  ),
      Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton.icon(
              onPressed: (){
                openUrl(args.url);
              },
              icon: Icon(Icons.forward_outlined,color: MyTheme.greyColor,),
              label: Text("veiw all article",style: Theme.of(context).textTheme.titleSmall!.copyWith(
                color: MyTheme.greyColor
              ),)),
        ]
      ),
    ],
  ),
)
    );

  }

  void openUrl(String? url) async{
if (url == null){
  return;
}else{
  var uri = Uri.parse(url);
 if(await canLaunchUrl(uri)){
   await launchUrl(uri);
 }else{
   print("can't launch url");
 };
}
  }
}
