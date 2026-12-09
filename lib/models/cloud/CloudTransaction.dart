/*
* Copyright 2021 Amazon.com, Inc. or its affiliates. All Rights Reserved.
*
* Licensed under the Apache License, Version 2.0 (the "License").
* You may not use this file except in compliance with the License.
* A copy of the License is located at
*
*  http://aws.amazon.com/apache2.0
*
* or in the "license" file accompanying this file. This file is distributed
* on an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either
* express or implied. See the License for the specific language governing
* permissions and limitations under the License.
*/

// NOTE: This file is generated and may not follow lint rules defined in your app
// Generated files can be excluded from analysis in analysis_options.yaml
// For more info, see: https://dart.dev/guides/language/analysis-options#excluding-code-from-analysis
// ignore_for_file: prefer_initializing_formals
// ignore_for_file: public_member_api_docs, annotate_overrides, dead_code, dead_codepublic_member_api_docs, depend_on_referenced_packages, file_names, library_private_types_in_public_api, no_leading_underscores_for_library_prefixes, no_leading_underscores_for_local_identifiers, non_constant_identifier_names, null_check_on_nullable_type_parameter, override_on_non_overriding_member, prefer_adjacent_string_concatenation, prefer_const_constructors, prefer_if_null_operators, prefer_interpolation_to_compose_strings, slash_for_doc_comments, sort_child_properties_last, unnecessary_const, unnecessary_constructor_name, unnecessary_late, unnecessary_new, unnecessary_null_aware_assignments, unnecessary_nullable_for_final_variable_declarations, unnecessary_string_interpolations, use_build_context_synchronously

import 'ModelProvider.dart';
import 'package:amplify_core/amplify_core.dart' as amplify_core;

/** This is an auto generated class representing the CloudTransaction type in your schema. */
class CloudTransaction extends amplify_core.Model {
  static const classType = const _CloudTransactionModelType();
  final String? _syncId;
  final String? _type;
  final String? _amountInCents;
  final String? _description;
  final String? _category;
  final amplify_core.TemporalDateTime? _transactionDate;
  final amplify_core.TemporalDate? _transactionDateOnly;
  final String? _notes;
  final amplify_core.TemporalDateTime? _deletedAt;
  final amplify_core.TemporalDateTime? _createdAt;
  final amplify_core.TemporalDateTime? _updatedAt;

  @override
  getInstanceType() => classType;

  @Deprecated(
    '[getId] is being deprecated in favor of custom primary key feature. Use getter [modelIdentifier] to get model identifier.',
  )
  @override
  String getId() => modelIdentifier.serializeAsString();

  CloudTransactionModelIdentifier get modelIdentifier {
    try {
      return CloudTransactionModelIdentifier(syncId: _syncId!);
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
        amplify_core
            .AmplifyExceptionMessages
            .codeGenRequiredFieldForceCastExceptionMessage,
        recoverySuggestion: amplify_core
            .AmplifyExceptionMessages
            .codeGenRequiredFieldForceCastRecoverySuggestion,
        underlyingException: e.toString(),
      );
    }
  }

  String get syncId {
    try {
      return _syncId!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
        amplify_core
            .AmplifyExceptionMessages
            .codeGenRequiredFieldForceCastExceptionMessage,
        recoverySuggestion: amplify_core
            .AmplifyExceptionMessages
            .codeGenRequiredFieldForceCastRecoverySuggestion,
        underlyingException: e.toString(),
      );
    }
  }

  String get type {
    try {
      return _type!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
        amplify_core
            .AmplifyExceptionMessages
            .codeGenRequiredFieldForceCastExceptionMessage,
        recoverySuggestion: amplify_core
            .AmplifyExceptionMessages
            .codeGenRequiredFieldForceCastRecoverySuggestion,
        underlyingException: e.toString(),
      );
    }
  }

  String get amountInCents {
    try {
      return _amountInCents!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
        amplify_core
            .AmplifyExceptionMessages
            .codeGenRequiredFieldForceCastExceptionMessage,
        recoverySuggestion: amplify_core
            .AmplifyExceptionMessages
            .codeGenRequiredFieldForceCastRecoverySuggestion,
        underlyingException: e.toString(),
      );
    }
  }

  String get description {
    try {
      return _description!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
        amplify_core
            .AmplifyExceptionMessages
            .codeGenRequiredFieldForceCastExceptionMessage,
        recoverySuggestion: amplify_core
            .AmplifyExceptionMessages
            .codeGenRequiredFieldForceCastRecoverySuggestion,
        underlyingException: e.toString(),
      );
    }
  }

  String get category {
    try {
      return _category!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
        amplify_core
            .AmplifyExceptionMessages
            .codeGenRequiredFieldForceCastExceptionMessage,
        recoverySuggestion: amplify_core
            .AmplifyExceptionMessages
            .codeGenRequiredFieldForceCastRecoverySuggestion,
        underlyingException: e.toString(),
      );
    }
  }

  amplify_core.TemporalDateTime get transactionDate {
    try {
      return _transactionDate!;
    } catch (e) {
      throw amplify_core.AmplifyCodeGenModelException(
        amplify_core
            .AmplifyExceptionMessages
            .codeGenRequiredFieldForceCastExceptionMessage,
        recoverySuggestion: amplify_core
            .AmplifyExceptionMessages
            .codeGenRequiredFieldForceCastRecoverySuggestion,
        underlyingException: e.toString(),
      );
    }
  }

  amplify_core.TemporalDate? get transactionDateOnly {
    return _transactionDateOnly;
  }

  String? get notes {
    return _notes;
  }

  amplify_core.TemporalDateTime? get deletedAt {
    return _deletedAt;
  }

  amplify_core.TemporalDateTime? get createdAt {
    return _createdAt;
  }

  amplify_core.TemporalDateTime? get updatedAt {
    return _updatedAt;
  }

  const CloudTransaction._internal({
    required String syncId,
    required String type,
    required String amountInCents,
    required String description,
    required String category,
    required amplify_core.TemporalDateTime transactionDate,
    amplify_core.TemporalDate? transactionDateOnly,
    String? notes,
    amplify_core.TemporalDateTime? deletedAt,
    amplify_core.TemporalDateTime? createdAt,
    amplify_core.TemporalDateTime? updatedAt,
  }) : _syncId = syncId,
       _type = type,
       _amountInCents = amountInCents,
       _description = description,
       _category = category,
       _transactionDate = transactionDate,
       _transactionDateOnly = transactionDateOnly,
       _notes = notes,
       _deletedAt = deletedAt,
       _createdAt = createdAt,
       _updatedAt = updatedAt;

  factory CloudTransaction({
    required String syncId,
    required String type,
    required String amountInCents,
    required String description,
    required String category,
    required amplify_core.TemporalDateTime transactionDate,
    amplify_core.TemporalDate? transactionDateOnly,
    String? notes,
    amplify_core.TemporalDateTime? deletedAt,
  }) {
    return CloudTransaction._internal(
      syncId: syncId,
      type: type,
      amountInCents: amountInCents,
      description: description,
      category: category,
      transactionDate: transactionDate,
      transactionDateOnly: transactionDateOnly,
      notes: notes,
      deletedAt: deletedAt,
    );
  }

  bool equals(Object other) {
    return this == other;
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CloudTransaction &&
        _syncId == other._syncId &&
        _type == other._type &&
        _amountInCents == other._amountInCents &&
        _description == other._description &&
        _category == other._category &&
        _transactionDate == other._transactionDate &&
        _transactionDateOnly == other._transactionDateOnly &&
        _notes == other._notes &&
        _deletedAt == other._deletedAt;
  }

  @override
  int get hashCode => toString().hashCode;

  @override
  String toString() {
    var buffer = new StringBuffer();

    buffer.write("CloudTransaction {");
    buffer.write("syncId=" + "$_syncId" + ", ");
    buffer.write("type=" + "$_type" + ", ");
    buffer.write("amountInCents=" + "$_amountInCents" + ", ");
    buffer.write("description=" + "$_description" + ", ");
    buffer.write("category=" + "$_category" + ", ");
    buffer.write(
      "transactionDate=" +
          (_transactionDate != null ? _transactionDate.format() : "null") +
          ", ",
    );
    buffer.write(
      "transactionDateOnly=" +
          (_transactionDateOnly != null
              ? _transactionDateOnly.format()
              : "null") +
          ", ",
    );
    buffer.write("notes=" + "$_notes" + ", ");
    buffer.write(
      "deletedAt=" + (_deletedAt != null ? _deletedAt.format() : "null") + ", ",
    );
    buffer.write(
      "createdAt=" + (_createdAt != null ? _createdAt.format() : "null") + ", ",
    );
    buffer.write(
      "updatedAt=" + (_updatedAt != null ? _updatedAt.format() : "null"),
    );
    buffer.write("}");

    return buffer.toString();
  }

  CloudTransaction copyWith({
    String? type,
    String? amountInCents,
    String? description,
    String? category,
    amplify_core.TemporalDateTime? transactionDate,
    amplify_core.TemporalDate? transactionDateOnly,
    String? notes,
    amplify_core.TemporalDateTime? deletedAt,
  }) {
    return CloudTransaction._internal(
      syncId: syncId,
      type: type ?? this.type,
      amountInCents: amountInCents ?? this.amountInCents,
      description: description ?? this.description,
      category: category ?? this.category,
      transactionDate: transactionDate ?? this.transactionDate,
      transactionDateOnly: transactionDateOnly ?? this.transactionDateOnly,
      notes: notes ?? this.notes,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }

  CloudTransaction copyWithModelFieldValues({
    ModelFieldValue<String>? type,
    ModelFieldValue<String>? amountInCents,
    ModelFieldValue<String>? description,
    ModelFieldValue<String>? category,
    ModelFieldValue<amplify_core.TemporalDateTime>? transactionDate,
    ModelFieldValue<amplify_core.TemporalDate?>? transactionDateOnly,
    ModelFieldValue<String?>? notes,
    ModelFieldValue<amplify_core.TemporalDateTime?>? deletedAt,
  }) {
    return CloudTransaction._internal(
      syncId: syncId,
      type: type == null ? this.type : type.value,
      amountInCents: amountInCents == null
          ? this.amountInCents
          : amountInCents.value,
      description: description == null ? this.description : description.value,
      category: category == null ? this.category : category.value,
      transactionDate: transactionDate == null
          ? this.transactionDate
          : transactionDate.value,
      transactionDateOnly: transactionDateOnly == null
          ? this.transactionDateOnly
          : transactionDateOnly.value,
      notes: notes == null ? this.notes : notes.value,
      deletedAt: deletedAt == null ? this.deletedAt : deletedAt.value,
    );
  }

  CloudTransaction.fromJson(Map<String, dynamic> json)
    : _syncId = json['syncId'],
      _type = json['type'],
      _amountInCents = json['amountInCents'],
      _description = json['description'],
      _category = json['category'],
      _transactionDate = json['transactionDate'] != null
          ? amplify_core.TemporalDateTime.fromString(json['transactionDate'])
          : null,
      _transactionDateOnly = json['transactionDateOnly'] != null
          ? amplify_core.TemporalDate.fromString(json['transactionDateOnly'])
          : null,
      _notes = json['notes'],
      _deletedAt = json['deletedAt'] != null
          ? amplify_core.TemporalDateTime.fromString(json['deletedAt'])
          : null,
      _createdAt = json['createdAt'] != null
          ? amplify_core.TemporalDateTime.fromString(json['createdAt'])
          : null,
      _updatedAt = json['updatedAt'] != null
          ? amplify_core.TemporalDateTime.fromString(json['updatedAt'])
          : null;

  Map<String, dynamic> toJson() => {
    'syncId': _syncId,
    'type': _type,
    'amountInCents': _amountInCents,
    'description': _description,
    'category': _category,
    'transactionDate': _transactionDate?.format(),
    'transactionDateOnly': _transactionDateOnly?.format(),
    'notes': _notes,
    'deletedAt': _deletedAt?.format(),
    'createdAt': _createdAt?.format(),
    'updatedAt': _updatedAt?.format(),
  };

  Map<String, Object?> toMap() => {
    'syncId': _syncId,
    'type': _type,
    'amountInCents': _amountInCents,
    'description': _description,
    'category': _category,
    'transactionDate': _transactionDate,
    'transactionDateOnly': _transactionDateOnly,
    'notes': _notes,
    'deletedAt': _deletedAt,
    'createdAt': _createdAt,
    'updatedAt': _updatedAt,
  };

  static final amplify_core.QueryModelIdentifier<
    CloudTransactionModelIdentifier
  >
  MODEL_IDENTIFIER =
      amplify_core.QueryModelIdentifier<CloudTransactionModelIdentifier>();
  static final SYNCID = amplify_core.QueryField(fieldName: "syncId");
  static final TYPE = amplify_core.QueryField(fieldName: "type");
  static final AMOUNTINCENTS = amplify_core.QueryField(
    fieldName: "amountInCents",
  );
  static final DESCRIPTION = amplify_core.QueryField(fieldName: "description");
  static final CATEGORY = amplify_core.QueryField(fieldName: "category");
  static final TRANSACTIONDATE = amplify_core.QueryField(
    fieldName: "transactionDate",
  );
  static final TRANSACTIONDATEONLY = amplify_core.QueryField(
    fieldName: "transactionDateOnly",
  );
  static final NOTES = amplify_core.QueryField(fieldName: "notes");
  static final DELETEDAT = amplify_core.QueryField(fieldName: "deletedAt");
  static var schema = amplify_core.Model.defineSchema(
    define: (amplify_core.ModelSchemaDefinition modelSchemaDefinition) {
      modelSchemaDefinition.name = "CloudTransaction";
      modelSchemaDefinition.pluralName = "CloudTransactions";

      modelSchemaDefinition.authRules = [
        amplify_core.AuthRule(
          authStrategy: amplify_core.AuthStrategy.OWNER,
          ownerField: "owner",
          identityClaim: "cognito:username",
          provider: amplify_core.AuthRuleProvider.USERPOOLS,
          operations: const [
            amplify_core.ModelOperation.CREATE,
            amplify_core.ModelOperation.UPDATE,
            amplify_core.ModelOperation.DELETE,
            amplify_core.ModelOperation.READ,
          ],
        ),
      ];

      modelSchemaDefinition.indexes = [
        amplify_core.ModelIndex(fields: const ["syncId"], name: null),
      ];

      modelSchemaDefinition.addField(
        amplify_core.ModelFieldDefinition.field(
          key: CloudTransaction.SYNCID,
          isRequired: true,
          ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string,
          ),
        ),
      );

      modelSchemaDefinition.addField(
        amplify_core.ModelFieldDefinition.field(
          key: CloudTransaction.TYPE,
          isRequired: true,
          ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string,
          ),
        ),
      );

      modelSchemaDefinition.addField(
        amplify_core.ModelFieldDefinition.field(
          key: CloudTransaction.AMOUNTINCENTS,
          isRequired: true,
          ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string,
          ),
        ),
      );

      modelSchemaDefinition.addField(
        amplify_core.ModelFieldDefinition.field(
          key: CloudTransaction.DESCRIPTION,
          isRequired: true,
          ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string,
          ),
        ),
      );

      modelSchemaDefinition.addField(
        amplify_core.ModelFieldDefinition.field(
          key: CloudTransaction.CATEGORY,
          isRequired: true,
          ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string,
          ),
        ),
      );

      modelSchemaDefinition.addField(
        amplify_core.ModelFieldDefinition.field(
          key: CloudTransaction.TRANSACTIONDATE,
          isRequired: true,
          ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.dateTime,
          ),
        ),
      );

      modelSchemaDefinition.addField(
        amplify_core.ModelFieldDefinition.field(
          key: CloudTransaction.TRANSACTIONDATEONLY,
          isRequired: false,
          ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.date,
          ),
        ),
      );

      modelSchemaDefinition.addField(
        amplify_core.ModelFieldDefinition.field(
          key: CloudTransaction.NOTES,
          isRequired: false,
          ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.string,
          ),
        ),
      );

      modelSchemaDefinition.addField(
        amplify_core.ModelFieldDefinition.field(
          key: CloudTransaction.DELETEDAT,
          isRequired: false,
          ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.dateTime,
          ),
        ),
      );

      modelSchemaDefinition.addField(
        amplify_core.ModelFieldDefinition.nonQueryField(
          fieldName: 'createdAt',
          isRequired: false,
          isReadOnly: true,
          ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.dateTime,
          ),
        ),
      );

      modelSchemaDefinition.addField(
        amplify_core.ModelFieldDefinition.nonQueryField(
          fieldName: 'updatedAt',
          isRequired: false,
          isReadOnly: true,
          ofType: amplify_core.ModelFieldType(
            amplify_core.ModelFieldTypeEnum.dateTime,
          ),
        ),
      );
    },
  );
}

class _CloudTransactionModelType
    extends amplify_core.ModelType<CloudTransaction> {
  const _CloudTransactionModelType();

  @override
  CloudTransaction fromJson(Map<String, dynamic> jsonData) {
    return CloudTransaction.fromJson(jsonData);
  }

  @override
  String modelName() {
    return 'CloudTransaction';
  }
}

/**
 * This is an auto generated class representing the model identifier
 * of [CloudTransaction] in your schema.
 */
class CloudTransactionModelIdentifier
    implements amplify_core.ModelIdentifier<CloudTransaction> {
  final String syncId;

  /** Create an instance of CloudTransactionModelIdentifier using [syncId] the primary key. */
  const CloudTransactionModelIdentifier({required this.syncId});

  @override
  Map<String, dynamic> serializeAsMap() =>
      (<String, dynamic>{'syncId': syncId});

  @override
  List<Map<String, dynamic>> serializeAsList() => serializeAsMap().entries
      .map((entry) => (<String, dynamic>{entry.key: entry.value}))
      .toList();

  @override
  String serializeAsString() => serializeAsMap().values.join('#');

  @override
  String toString() => 'CloudTransactionModelIdentifier(syncId: $syncId)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is CloudTransactionModelIdentifier && syncId == other.syncId;
  }

  @override
  int get hashCode => syncId.hashCode;
}
