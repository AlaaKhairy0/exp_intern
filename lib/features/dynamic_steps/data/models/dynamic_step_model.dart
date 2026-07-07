class DynamicStepModel {
  final String? stepId;
  final String? stepHeaderId;
  final int? stepOrder;
  final String? name;
  final String? controller;
  final String? action;
  final String? httpMethod;
  final String? previousStepAction;
  final String? nextStepAction;
  final int? stepType;
  final bool? isVisible;
  final bool? isAvailable;
  final bool? isAuthorized;

  DynamicStepModel({
    this.stepId,
    this.stepHeaderId,
    this.stepOrder,
    this.name,
    this.controller,
    this.action,
    this.httpMethod,
    this.previousStepAction,
    this.nextStepAction,
    this.stepType,
    this.isVisible,
    this.isAvailable,
    this.isAuthorized,
  });

  factory DynamicStepModel.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('stepDetailsVm') && json['stepDetailsVm'] != null) {
      final vm = json['stepDetailsVm'] as Map<String, dynamic>;

      return DynamicStepModel(
        stepId: json['stepId'] ?? vm['stepId'],
        stepHeaderId: vm['stepHeaderId'],
        stepOrder: vm['stepOrder'],
        name: vm['name'],
        controller: vm['controller'],
        action: vm['action'],
        httpMethod: vm['httpMethod'] ?? 'Get',
        previousStepAction: vm['previousStepAction'],
        nextStepAction: vm['nextStepAction'],
        stepType: vm['stepType'],
        isVisible: vm['isVisible'],
        isAvailable: vm['isAvailable'],
        isAuthorized: vm['isAuthorized'],
      );
    }

    return DynamicStepModel(
      stepId: json['stepId'],
      stepHeaderId: json['stepHeaderId'],
      stepOrder: json['stepOrder'],
      name: json['name'],
      controller: json['controller'],
      action: json['action'],
      httpMethod: json['httpMethod'] ?? 'Post',
      previousStepAction: json['previousStepAction'],
      nextStepAction: json['nextStepAction'],
      stepType: json['stepType'],
      isVisible: json['isVisible'],
      isAvailable: json['isAvailable'],
      isAuthorized: json['isAuthorized'],
    );
  }
}