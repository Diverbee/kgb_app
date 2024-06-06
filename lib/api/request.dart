// class BaseApi {
//   static Future<dynamic> getResponse({
//     operations,
//     token = '',
//   }) async {
//     dynamic result;

//     var request = http.MultipartRequest(
//       'POST',
//       Uri.parse(ConnectionConfig.api),
//     );
//     if (operations != null) {
//       request.fields['operations'] = json.encode(operations);
//     }

//     var headers = {'Authorization': 'JWT $token'};

//     request.headers.addAll(headers);

//     final http.StreamedResponse streamedResponse = await request.send();
//     final response = await http.Response.fromStream(streamedResponse);

//     if (response.statusCode == 200) {
//       var res = json.decode(response.body);
//       if (res["data"] != null) {
//         result = res["data"];
//       } else {
//         result = null;
//       }
//     } else {
//       Future.error('Error! Error code: ${response.statusCode}');
//     }
//     return result;
//   }
// }

// class SendRequests {
//   static Future<Map<String, dynamic>> queryME() async {
//     Map<String, dynamic> result = {};
//     final String token = getStringAsync('token');
//     await BaseApi.getResponse(
//       operations: {"query": AuthQL.me, "variables": {}},
//       token: token,
//     ).onError((error, stackTrace) => null).then((res) {
//       if (res["me"] != null) {
//         result = res["me"];
//       }
//     });
//     return result;
//   }

//   static Future<Map> fetchAllForums(int pageKey, int perPage) async {
//     Map result = {};
//     final String token = getStringAsync('token');
//     await BaseApi.getResponse(
//       operations: {
//         "query": ForumQL.allForums,
//         "variables": {
//           "perPage": perPage,
//           "page": pageKey,
//         },
//       },
//       token: token,
//     ).onError((error, stackTrace) => null).then((res) {
//       if (res["allConversations"] != null) {
//         result = res["allConversations"];
//       }
//     });
//     return result;
//   }

//   static Future<Map> deleteReply(String id) async {
//     Map result = {};
//     final String token = getStringAsync('token');
//     await BaseApi.getResponse(
//       operations: {
//         "query": ForumQL.deleteComment,
//         "variables": {
//           "id": id,
//         },
//       },
//       token: token,
//     ).onError((error, stackTrace) => null).then((res) {
//       if (res["deleteConversationReply"] != null) {
//         result = res["deleteConversationReply"];
//       }
//     });
//     return result;
//   }

//   static Future<Map> deleteForum(String id) async {
//     Map result = {};
//     final String token = getStringAsync('token');
//     await BaseApi.getResponse(
//       operations: {
//         "query": ForumQL.deleteForum,
//         "variables": {
//           "id": id,
//         },
//       },
//       token: token,
//     ).onError((error, stackTrace) => null).then((res) {
//       if (res["deleteConversation"] != null) {
//         result = res["deleteConversation"];
//       }
//     });
//     return result;
//   }

//   static Future<Map> payementCreate(int months) async {
//     Map result = {};
//     final String token = getStringAsync('token');
//     await BaseApi.getResponse(
//       operations: {
//         "query": PaymentGraphQL.createInvoice,
//         "variables": {
//           "months": months,
//         },
//       },
//       token: token,
//     ).onError((error, stackTrace) => null).then((res) {
//       if (res["createInvoice"] != null) {
//         result = res["createInvoice"];
//       }
//     });
//     return result;
//   }

//   static Future<bool> studentHandoverByDate(
//       String token, String userCode) async {
//     bool result = false;
//     await BaseApi.getResponse(
//       operations: {
//         "query": '''
//           mutation{
//             notifyToTeacher (code: "$userCode") {
//               handOver {
//                 isNotified
//               }
//             }
//           }
//         ''',
//         "variables": {}
//       },
//       token: token,
//     ).onError((error, stackTrace) => null).then((res) {
//       if (res['notifyToTeacher'] != null) {
//         if (res['notifyToTeacher']["handOver"] != null) {
//           result = res['notifyToTeacher']["handOver"]["isNotified"];
//         }
//       }
//     });
//     return result;
//   }

//   static Future<bool> setHandOverSuccessed(
//       String token, String userCode) async {
//     bool result = false;
//     await BaseApi.getResponse(
//       operations: {
//         "query": '''
//           mutation {
//             setHandOverSuccessed (code: "$userCode") {
//               handOver {
//                 isSuccessed
//               }
//             }
//           }
//         ''',
//         "variable": {}
//       },
//       token: token,
//     ).onError((error, stackTrace) => null).then((res) {
//       if (res['setHandOverSuccessed'] != null) {
//         if (res['setHandOverSuccessed']["handOver"] != null) {
//           result = res['setHandOverSuccessed']["handOver"]["isSuccessed"];
//         }
//       }
//     });
//     return result;
//   }
// }