import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:gumnamse/coral/coralmsg.dart';

class GatewayClient {
  static const GATEWAY_URL = "ws://192.168.43.220:4001/";
  WebSocket _webSocket;
  String sessionId;
  WebSocket webSocket;
  bool isConnected;
  bool inSession = false;
  String authToken;
  Future<WebSocket> future;
  GatewayClient._privateConstructor();

  static final GatewayClient _instance = GatewayClient._privateConstructor();

  static GatewayClient getInstance() {
    return _instance;
  }

  void connect() {
    this.isConnected = false;
    print("Connecting a new connection: ");

    WebSocket.connect(GATEWAY_URL).then((WebSocket value) {
      print("::::Socket connected::::" + value.toString());
      this.isConnected = true;
      this.inSession = true;
      this._webSocket = value;
      this.webSocket = value;
      this._webSocket.listen((dynamic data) {
        print("Data: " + data.toString());
        var serverMsg = (data);
        this.isConnected = (serverMsg != null);
        print("Session ID: " + serverMsg);
        this.sessionId = "1234";
      }, onDone: () {
        this.isConnected = false;
        print("Socket connection discontinued");
      }, onError: (dynamic _) {
        this.isConnected = false;
        print("Something bad happened with socket connectivity");
      });
    });
  }

  String getSessionId() {
    return this.sessionId;
  }

  void sendMessage(dynamic data) {
    connect();
    if (this.isConnected != null || this.isConnected != false) {
      print("Sending data: " + data.toString());
      _webSocket.add(data);
    } else {
      print("Socket is not connected!");
    }
  }
}
