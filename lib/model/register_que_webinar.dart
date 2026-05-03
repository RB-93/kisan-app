import 'package:kisan_lite/screens/webinar/questionnaire_widget.dart';

class QuestionnaireData {
  String? responseCode;
  String? message;
  String? success;
  List<QueResponse>? data;
  int? count;
  int? timeInMillis;

  QuestionnaireData({
    this.responseCode,
    this.message,
    this.success,
    this.data,
    this.count,
    this.timeInMillis,
  });

  QuestionnaireData.fromJson(Map<String, dynamic> json) {
    responseCode = json['response_code'];
    message = json['message'];
    success = json['success'];
    if (json['data'] != null) {
      data = <QueResponse>[];
      json['data'].forEach((v) {
        data!.add(QueResponse.fromJson(v));
      });
    }
    count = json['count'];
    timeInMillis = json['timeInMillis'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['response_code'] = responseCode;
    data['message'] = message;
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['count'] = count;
    data['timeInMillis'] = timeInMillis;
    return data;
  }
}

class QueResponse {
  int? id;
  String? dataFor;
  int? eventId;
  String? text;
  int? type;
  int? isRequired;
  List<Options>? options;
  Question toQuestion() {
    List<Option> viewModelOPtions = [];
    for (var o in options!) {
      viewModelOPtions.add(o.toViewModel());
    }
    return Question(
      questionId: id!,
      questionText: text!,
      answerType: type == 0 ? AnswerType.single : AnswerType.multiple,
      options: viewModelOPtions,
      isRequired: isRequired == 1 ? true : false,
    );
  }

  QueResponse({
    this.id,
    this.dataFor,
    this.eventId,
    this.text,
    this.type,
    this.isRequired,
    this.options,
  });

  QueResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    dataFor = json['for'];
    eventId = json['event_id'];
    text = json['text'];
    type = json['type'];
    isRequired = json['is_required'];
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(Options.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['for'] = dataFor;
    data['event_id'] = eventId;
    data['text'] = text;
    data['type'] = type;
    data['is_required'] = isRequired;
    if (options != null) {
      data['options'] = options!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Options {
  int? id;
  String? text;
  int? isCorrect;
  int? questionId;

  Options({this.id, this.text, this.isCorrect, this.questionId});

  Options.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    text = json['text'];
    isCorrect = json['is_correct'];
    questionId = json['question_id'];
  }

  Option toViewModel() {
    return Option(
      optionId: id!,
      optionText: text!,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['text'] = text;
    data['is_correct'] = isCorrect;
    data['question_id'] = questionId;
    return data;
  }
}
