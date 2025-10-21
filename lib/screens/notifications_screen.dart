import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../constants.dart';
import '../core/states_manages/blocs/client_notifications_bloc.dart';
import '../core/states_manages/events/client_notifications_event.dart';
import '../core/states_manages/states/client_notifications_state.dart';
import '../models/clientNotification.dart';

class NotificationsScreen extends StatefulWidget { 
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState
    extends State<NotificationsScreen> {
  @override
  void initState() {
    fetchDatas();
    super.initState();
  }

  bool isLoading = false;
  // List <ClientNotifications> NotificationsData = [];
  ClientNotifications? NotificationsData;

  @override
  Widget build(BuildContext context) {
    return BlocListener<NotificationsBloc, NotificationsState>(
      listener: (context, state) {
        setState(() {
          isLoading = state is NotificationsLoading;
        });
        if (state is NotificationsLoaded) { 

          setState(() {
            NotificationsData = state.data;
          });
        }
        if (state is NotificationsError) {
          print(state.message);
        }
      },
      child: RefreshIndicator(
          onRefresh: () async {
            fetchDatas();
          },
          child: Scaffold(
              appBar: AppBar(
                title: const Text("Notifications"),
              ),
            body: Padding(
              padding: const EdgeInsets.all(defaultPadding),
              child: ListView(
                children: [
                   if (isLoading)
                  const LinearProgressIndicator(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                  Padding(
                    padding:  EdgeInsets.symmetric(vertical:20),
                    child: Column(
                      children:  List.generate(
                        1,
                         (index) {
                          return NotificationWidget(
                          isOpen: true,
                          title: 'Promotions et Offres Spéciales',
                          duration: 10,
                        );
                         }),
                    ),
                  ),
                ],
              ),
            ),
          )),
    );
  }

  void fetchDatas({String? q= ""}) {
    BlocProvider.of<NotificationsBloc>(context)
        .add(FetchClientNotificationEvent(filter: q));
  }

 
}



// ignore: must_be_immutable
class NotificationWidget extends StatelessWidget {
  NotificationWidget(
      {super.key,
      required this.isOpen,
      required this.title,
      required this.duration});

  String title;
  int duration;
  bool isOpen = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.black12))),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor:isOpen?Colors.grey.withOpacity(.8): primaryColor.withOpacity(.8),
            child: const Icon(
              Icons.notifications,
              color: Colors.white,
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
               isOpen? "${title}":"Nouveau Message",
                style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: isOpen?const Color(0xFF1D1E23): primaryColor),
              ),
              Text(
                "il y'a ${duration} minutes",
                style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    color: Colors.grey),
              ),
            ],
          ),
          const Spacer(),
           Icon(
            Icons.arrow_forward_ios_outlined,
            color: Colors.grey.withOpacity(.8),
          )
        ],
      ),
    );
  }
}


