import 'package:facebook_ui_clone/core/network/api_config.dart';
import 'package:facebook_ui_clone/core/utils/my_colors.dart';
import 'package:facebook_ui_clone/core/utils/values_manager/strings_manager.dart';
import 'package:flutter/material.dart';

import 'core/di/di.dart';
import 'features/home/presentation/views/screens/facebook_home_page.dart';

void main() async{
  await ApiCallsHelper.init();
  await dependencyInit();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: StringsManager.title.toUpperCase(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: MyColors.white),
        useMaterial3: true,
      ),
      home: const FacebookHomePage(),
    );
  }
}
// List<Map<String,dynamic>> storiesListsData = [
//   {
//     'name':'Abdelrahman Ahmed',
//     'is_me':true,
//     'image':"",
//     'has_create_button':true
//   },
//   {
//     'name':'Abdelrahman Ahmed',
//     'is_me':true,
//     'image':"",
//     'has_create_button':false
//   },
//   {
//     'name':'Tomb Raider',
//     'is_me':false,
//     'image':"",
//     'has_create_button':false
//   },
//   {
//     'name':'Islam Adel Agha',
//     'is_me':false,
//     'image':"",
//     'has_create_button':false
//   },
//   {
//     'name':'Ramy Gamal',
//     'is_me':false,
//     'image':"",
//     'has_create_button':false
//   },
// ];
// List<Map<String,dynamic>> reelListsData = [
//   {
//     'name':'Abdelrahman Ahmed',
//     'image':"",
//   },
//   {
//     'name':'Abdelrahman Ahmed',
//     'image':"",
//   },
//   {
//     'name':'Tomb Raider',
//     'image':"",
//   },
//   {
//     'name':'Islam Adel Agha',
//     'image':"",
//   },
//   {
//     'name':'Ramy Gamal',
//     'image':"",
//   },
// ];
// List<Map<String,dynamic>> postListData = [
//   {
//     'name':'Abdelrahman Ahmed',
//     'is_me':true,
//     'has_image':true,
//     'post':"",
//     'date':"4d",
//     'image':"",
//     'like_count':0,
//     'comment_count':0,
//     'share_count':0,
//     'is_post':false,
//     'is_memories':true,
//     'memories_years':6,
//     'memories_date':'Jan 31,2020',
//     'then_now_memory':true
//   },
//   {
//     'name':'Abdelrahman Ahmed',
//     'is_me':true,
//     'has_image':true,
//     'post':"Lorem Ipsum is simply dummy text of the printing and typesetting industry. "
//         "Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, "
//         "when an unknown printer took a galley of type and scrambled "
//         "it to make a type specimen book. It has survived not only five centuries, "
//         "but also the leap into electronic typesetting, remaining essentially unchanged. "
//         "It was popularised in the 1960s with the release of Let sheets containing "
//         "Lorem Ipsum passages, and more recently with desktop publishing software "
//         "like Aldus PageMaker including versions of Lorem Ipsum",
//     'date':"Jan 31,2020",
//     'image':"",
//     'like_count':10,
//     'comment_count':5,
//     'share_count':2,
//     'is_post':true,
//     'is_memories':false,
//     'memories_years':6,
//     'memories_date':'Jan 31,2020',
//     'then_now_memory':false
//   },
//   {
//     'name':'Esraa Oraby',
//     'is_me':false,
//     'has_image':false,
//     'post':"Lorem Ipsum is simply dummy text of the printing and typesetting industry. "
//         "Lorem Ipsum has been the industry's standard dummy text ever since the 1500s",
//     'date':"Feb 12,2020",
//     'image':"",
//     'like_count':3,
//     'comment_count':2,
//     'share_count':1,
//     'is_post':true,
//     'is_memories':true,
//     'memories_years':5,
//     'memories_date':'',
//     'then_now_memory':false
//   },
// ];
// reelsList(List<ReelEntity> reelListsData) {
//   return SliverToBoxAdapter(
//     child: SizedBox(
//       height: 350,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         itemCount: reelListsData.length,
//         itemBuilder: (_, index) =>
//             InkWell(
//               onTap: (){},
//               child: Padding(
//                 padding: const EdgeInsets.all(5),
//                 child: Container(
//                   width: 200,
//                   decoration: BoxDecoration(
//                       color: MyColors.greyLight,
//                       borderRadius: BorderRadius.all(Radius.circular(10)),
//                       boxShadow: [
//                         BoxShadow(color: MyColors.grey,offset: Offset(0.0, 0.5), blurRadius: 2)
//                       ]
//                   ),
//                   child: Stack(
//                     children: [
//                       Container(
//                         decoration: BoxDecoration(
//                             color: MyColors.grey,
//                             borderRadius: BorderRadius.all(Radius.circular(10))
//                         ),
//                       ),
//                       PositionedDirectional(
//                         end: 10,
//                         top: 10,
//                         child: Icon(FontAwesomeIcons.ellipsis,color: MyColors.white,),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//       ),
//     ),
//   );
// }
// postList(List<PostEntity> postListData) {
//   return SliverList(delegate: SliverChildBuilderDelegate((context, index) {
//     return
//     Padding(
//       padding: const EdgeInsets.all(10.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           if(postListData[index].isMemory&&!postListData[index].thenNowMemory)
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(StringsManager.onThisDay),
//                     Text("${postListData[index].memoriesYears} ${StringsManager.yearsAgo}",style: TextStyle(
//                         color: MyColors.black,
//                         fontSize: FontSizeManager.s25,
//                         fontWeight: FontWeight.bold
//                     ),),
//                     SizedBox(height: 10,),
//                   ],
//                 ),
//                 Icon(FontAwesomeIcons.xmark,size: 30,color: MyColors.grey,)
//               ],
//             ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               postListData[index].thenNowMemory?
//               CircleAvatar(
//                 backgroundColor: MyColors.transparent,
//                 child: Icon(FontAwesomeIcons.facebook,size: 30,color: MyColors.facebookBlue,),
//               ):
//               Row(
//                 children: [
//                   CircleAvatar(
//                     backgroundColor: MyColors.grey,
//                     child: Container(height: 40,width: 40,
//                       decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
//                     ),
//                   ),
//                   SizedBox(width: 10,),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(postListData[index].name,style: TextStyle(
//                           color: MyColors.black,
//                           fontWeight: FontWeight.bold,
//                           fontSize: FontSizeManager.s18
//                       ),),
//                       Row(children: [
//                         Text(postListData[index].date,style: TextStyle(
//                             color: MyColors.grey
//                         ),),
//                         SizedBox(width: 5,),
//                         Text(StringsManager.dot,style: TextStyle(
//                             color: MyColors.grey
//                         ),),
//                         SizedBox(width: 5,),
//                         Icon(FontAwesomeIcons.earthAmericas,size: 15,color: MyColors.grey,),
//                       ],)
//                     ],
//                   )
//                 ],
//               ),
//               if(postListData[index].isMemory&&!postListData[index].thenNowMemory)
//                     Icon(FontAwesomeIcons.ellipsis,size: 30,color: MyColors.grey,),
//               if(postListData[index].isMemory&&postListData[index].thenNowMemory)
//               Row(
//                 children: [
//                   Icon(FontAwesomeIcons.ellipsis,size: 30,color: MyColors.grey,),
//                   SizedBox(width: 20,),
//                   Icon(FontAwesomeIcons.xmark,size: 30,color: MyColors.grey,),
//                 ],
//               ),
//               if(!postListData[index].isMemory)
//               Row(
//                 children: [
//                   Icon(FontAwesomeIcons.ellipsis,size: 30,color: MyColors.grey,),
//                   SizedBox(width: 20,),
//                   Icon(FontAwesomeIcons.xmark,size: 30,color: MyColors.grey,),
//                 ],
//               ),
//             ],
//           ),
//           SizedBox(height: 10,),
//           if(postListData[index].thenNowMemory)
//             Text("${postListData[index].memoriesYears} ${StringsManager.yearsAgo}",
//               style: TextStyle(
//                 color: postListData[index].thenNowMemory?MyColors.grey:MyColors.black,
//                 fontSize: postListData[index].thenNowMemory?FontSizeManager.s16:FontSizeManager.s25,
//               fontWeight: postListData[index].thenNowMemory?FontWeight.normal:FontWeight.bold
//             ),),
//           if(postListData[index].isMemory&&postListData[index].thenNowMemory)
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(StringsManager.thenNow,style: TextStyle(
//                     color: MyColors.black,
//                     fontSize: FontSizeManager.s25,
//                     fontWeight: FontWeight.bold
//                 ),),
//                 Text(StringsManager.combineMemory,style: TextStyle(
//                   color: MyColors.black,
//                   fontSize: FontSizeManager.s18,
//                 ),),
//                 SizedBox(height: 10,),
//                 if(postListData[index].hasImage&&!postListData[index].isPost)
//                   SizedBox(
//                     height: 300,
//                     child: Row(
//                       children: [
//                         Expanded(child:
//                         Container(
//                           height: 300,
//                           color: MyColors.grey,
//                           child: Stack(
//                             children: [
//                               PositionedDirectional(
//                                 start: 10,
//                                 top: 10,
//                                 child:
//                                 Container(
//                                   decoration: BoxDecoration(
//                                     color: MyColors.greyTransparent,
//                                     borderRadius: BorderRadius.all(Radius.circular(10)),
//                                   ),
//                                   child: Padding(
//                                     padding: const EdgeInsets.all(8.0),
//                                     child: Text("${StringsManager.then} ${postListData[index].memoriesDate}",
//                                       style: TextStyle(
//                                         color: MyColors.white
//                                     ),),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         )),
//                         SizedBox(width: 5,),
//                         Expanded(
//                             child:
//                             Container(
//                               color: MyColors.darkBlue,
//                               child: Center(
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   crossAxisAlignment: CrossAxisAlignment.center,
//                                   children: [
//                                     Image.asset(AssetsManager.addPhoto,width: 70,height: 70,),
//                                     Text(AssetsManager.addPhoto,
//                                       style: TextStyle(
//                                           color: MyColors.white,
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: FontSizeManager.s15
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             )),
//                       ],
//                     ),
//                   ),
//               ],
//             ),
//           if(!postListData[index].thenNowMemory)
//             Column(
//               children: [
//                 Padding(
//                 padding: const EdgeInsets.all(10.0),
//                 child: Column(
//                   children: [
//                     SeeMoreText(text: postListData[index].post,
//                       maxLines: 3,
//                     ),
//                     if(postListData[index].hasImage)
//                       Container(
//                         constraints: BoxConstraints(maxHeight: 250),
//                         color: MyColors.grey,
//                       ),
//                     if(!postListData[index].isMemory)
//                     Padding(
//                       padding: const EdgeInsets.all(10.0),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//                             children: [
//                               Image.asset(AssetsManager.likeBlack,height: 25,width: 25,color: MyColors.grey,),
//                               if(postListData[index].likeCount!=0)
//                                 Text(postListData[index].likeCount.toString()),
//                               SizedBox(width: 10),
//                               Image.asset(AssetsManager.comment,height: 25,width: 25,color: MyColors.grey,),
//                               if(postListData[index].commentCount!=0)
//                                 Text(postListData[index].commentCount.toString()),
//                               SizedBox(width: 10),
//                               if(postListData[index].shareCount!=0)
//                                 Image.asset(AssetsManager.share,height: 25,width: 25,color: MyColors.grey,),
//                               Text(postListData[index].shareCount.toString()),
//                               SizedBox(width: 10),
//                             ],
//                           ),
//                           Row(
//                             children: [
//                               Image.asset(AssetsManager.heart,height: 20,width: 20,),
//                               Image.asset(AssetsManager.sad,height: 20,width: 20,),
//                               Image.asset(AssetsManager.smile,height: 20,width: 20,),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 ),
//               ],
//             ),
//         ],
//       ),
//     );
//   }, childCount: postListData.length,));
// }
// storiesList(List<StoryEntity> storiesListsData) {
//   return SliverToBoxAdapter(
//     child:
//     SizedBox(
//       height: 235,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         itemCount: storiesListsData.length,
//         itemBuilder: (_, index) =>
//             InkWell(
//               onTap: (){},
//               child: Padding(
//                 padding: const EdgeInsetsDirectional.only(bottom: 10,top: 20,start: 5,end: 5),
//                 child: Container(
//                   height: 205,
//                   width: 110,
//                   decoration: BoxDecoration(
//                       color: MyColors.greyLight,
//                       borderRadius: BorderRadius.all(Radius.circular(10)),
//                       boxShadow: [
//                         BoxShadow(color: MyColors.grey,offset: Offset(0.0, 0.5), blurRadius: 2)
//                       ]
//                   ),
//                   child: Stack(
//                     children: [
//                       if(!storiesListsData[index].hasCreateButton)
//                         PositionedDirectional(
//                             top: 10,
//                             start: 10,
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 color: MyColors.transparent,
//                                 border: Border.all(color: MyColors.facebookBlue),
//                                 borderRadius: BorderRadius.all(Radius.circular(25)),
//                               ),
//                               child: Padding(
//                                 padding: EdgeInsets.all(2),
//                                 child: CircleAvatar(
//                                   backgroundColor: MyColors.grey,
//                                   radius: 15,
//                                 ),
//                               ),
//                             )
//                         ),
//                       if(!storiesListsData[index].hasCreateButton)
//                         PositionedDirectional(
//                             start: 10,
//                             bottom: 20,
//                             child:
//                             SizedBox(
//                               width: 100,
//                               child: Text(
//                                 storiesListsData[index].isMe?
//                                 'Your story': storiesListsData[index].name,
//                                 style: TextStyle(
//                                   fontSize: FontSizeManager.s20,
//                                   fontWeight: FontWeight.bold,
//                                   foreground: Paint()
//                                     ..style = PaintingStyle.stroke
//                                     ..strokeWidth = 0.5
//                                     ..color = MyColors.black,
//                                 ),
//                                 maxLines: 2,
//                               ),
//                             )
//                         ),
//                       if(storiesListsData[index].hasCreateButton)
//                         Container(
//                           height: 125,
//                           decoration: BoxDecoration(
//                               color: MyColors.grey,
//                               borderRadius: BorderRadiusDirectional.only(
//                                 topStart: Radius.circular(10),
//                                 topEnd: Radius.circular(10),
//                               )
//                           ),
//                         ),
//                       if(storiesListsData[index].hasCreateButton)
//                         PositionedDirectional(
//                             start: 5,
//                             bottom: 20,
//                             child:
//                             SizedBox(
//                               width: 100,
//                               child: Text(
//                                 'Create story',
//                                 style: TextStyle(
//                                   fontSize: FontSizeManager.s18,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             )
//                         ),
//                       if(storiesListsData[index].hasCreateButton)
//                         PositionedDirectional(
//                             top: 100,
//                             start: 30,
//                             child:
//                             Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.all(Radius.circular(35)),
//                                 border: Border.all(color: MyColors.white,width: 2),
//                               ),
//                               child: CircleAvatar(
//                                 backgroundColor: MyColors.facebookBlue,
//                                 child: Icon(FontAwesomeIcons.plus,color: MyColors.white,
//                                 ),
//                               ),
//                             )
//                         ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//       ),
//     ),
//   );
// }

