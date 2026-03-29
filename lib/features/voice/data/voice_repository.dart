import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:permission_handler/permission_handler.dart';

/// WebRTC chosen over Agora for MVP due to cost/control and easier consent enforcement.
class VoiceRepository {
  VoiceRepository(this._firestore);

  final FirebaseFirestore _firestore;
  RTCPeerConnection? _peer;
  MediaStream? _local;

  Future<void> requestMicrophonePermission() async {
    final status = await Permission.microphone.request();
    if (!status.isGranted) {
      throw Exception('Microphone permission denied');
    }
  }

  Future<void> createPing({required String fromUid, required String toUid}) {
    return _firestore.collection('pings').add({
      'from': fromUid,
      'to': toUid,
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> respondPing({required String pingId, required bool accepted}) {
    return _firestore.collection('pings').doc(pingId).update({
      'status': accepted ? 'accepted' : 'declined',
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<String> startHoldToTalk({required String fromUid, required String toUid}) async {
    await requestMicrophonePermission();
    _local = await navigator.mediaDevices.getUserMedia({'audio': true, 'video': false});
    _peer = await createPeerConnection({'sdpSemantics': 'unified-plan'});
    for (final track in _local!.getAudioTracks()) {
      await _peer!.addTrack(track, _local!);
    }
    final offer = await _peer!.createOffer();
    await _peer!.setLocalDescription(offer);

    final doc = await _firestore.collection('voiceSessions').add({
      'from': fromUid,
      'to': toUid,
      'mode': 'hold_to_talk',
      'status': 'streaming',
      'offer': offer.toMap(),
      'createdAt': FieldValue.serverTimestamp(),
    });

    // Reconnect strategy for MVP: restart from caller side if ICE drops.
    _peer!.onIceConnectionState = (state) {
      if (state == RTCIceConnectionState.RTCIceConnectionStateDisconnected) {
        _firestore.collection('voiceSessions').doc(doc.id).update({'status': 'reconnecting'});
      }
    };
    return doc.id;
  }

  Future<void> stopHoldToTalk(String sessionId) async {
    await _firestore.collection('voiceSessions').doc(sessionId).set({'status': 'ended'}, SetOptions(merge: true));
    await _local?.dispose();
    await _peer?.close();
    _local = null;
    _peer = null;
  }
}
