import 'package:flutter_test/flutter_test.dart';
import 'package:cred_carousel/data/models/card_model.dart';

void main() {
  group('CardModel', () {
    test('should parse valid JSON correctly', () {
      final json = {
        'template_properties': {
          'body': {
            'title': 'Test Bank',
            'sub_title': 'XXXX 1234',
            'payment_amount': '₹1,000',
            'logo': {
              'url': 'https://example.com/logo.png',
            },
            'footer_text': 'DUE TODAY',
          },
        },
      };

      final model = CardModel.fromJson(json);

      expect(model.title, 'Test Bank');
      expect(model.subTitle, 'XXXX 1234');
      expect(model.paymentAmount, '₹1,000');
      expect(model.logoUrl, 'https://example.com/logo.png');
      expect(model.footerText, 'DUE TODAY');
      expect(model.flipperConfig, isNull);
    });

    test('should handle missing optional fields', () {
      final json = {
        'template_properties': {
          'body': {
            'title': 'Test',
            'sub_title': 'Sub',
            'payment_amount': '₹100',
            'logo': {
              'url': '',
            },
          },
        },
      };

      final model = CardModel.fromJson(json);

      expect(model.logoUrl, '');
      expect(model.footerText, isNull);
      expect(model.flipperConfig, isNull);
    });

    test('should parse flipper config when present', () {
      final json = {
        'template_properties': {
          'body': {
            'title': 'Test',
            'sub_title': 'Sub',
            'payment_amount': '₹100',
            'logo': {'url': 'test.png'},
            'flipper_config': {
              'items': [
                {'text': 'Text 1'},
                {'text': 'Text 2'},
              ],
              'flip_count': 2,
              'flip_delay': 3000,
            },
          },
        },
      };

      final model = CardModel.fromJson(json);

      expect(model.flipperConfig, isNotNull);
      expect(model.flipperConfig!.items.length, 2);
      expect(model.flipperConfig!.items[0], 'Text 1');
      expect(model.flipperConfig!.flipCount, 2);
      expect(model.flipperConfig!.flipDelay, 3000);
    });

    test('should convert to entity correctly', () {
      final model = const CardModel(
        title: 'Bank',
        subTitle: 'Card',
        paymentAmount: '₹500',
        logoUrl: 'logo.png',
        footerText: 'DUE',
      );

      final entity = model.toEntity();

      expect(entity.title, 'Bank');
      expect(entity.subTitle, 'Card');
      expect(entity.paymentAmount, '₹500');
      expect(entity.logoUrl, 'logo.png');
      expect(entity.footerText, 'DUE');
    });
  });
}
