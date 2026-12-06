import 'package:flutter_demo_app/core/constants.dart';
import 'package:flutter_demo_app/data/repositories/eastmoney_stock_repository.dart';
import 'package:flutter_demo_app/data/repositories/mock_stock_repository.dart';
import 'package:flutter_demo_app/data/repositories/stock_repository.dart';
import 'package:flutter_demo_app/data/repositories/stock_symbols.dart';
import 'package:flutter_demo_app/data/repositories/tencent_stock_repository.dart';
import 'package:flutter_demo_app/features/stock/application/watchlist_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('股票代码规范化', () {
    test('纯数字按代码段推断市场', () {
      expect(StockSymbols.normalize('000625'), 'sz000625');
      expect(StockSymbols.normalize('600519'), 'sh600519');
      expect(StockSymbols.normalize('300750'), 'sz300750');
    });
    test('带前缀与大小写', () {
      expect(StockSymbols.normalize('SH600519'), 'sh600519');
      expect(StockSymbols.normalize(' sz000625 '), 'sz000625');
    });
    test('东方财富 secid', () {
      expect(StockSymbols.eastmoneySecid('sz000625'), '0.000625');
      expect(StockSymbols.eastmoneySecid('sh600519'), '1.600519');
    });
  });

  group('腾讯行情解析', () {
    // 2026-12-04 实测返回的 v_sz000625 片段（截取前 46 字段）
    const payload = 'v_sz000625="51~长安汽车~000625~6.29~6.39~6.39~447739~167611~'
        '280128~6.29~1853~6.28~3973~6.27~6636~6.26~12578~6.25~10464~6.30~'
        '2062~6.31~1103~6.32~2888~6.33~3342~6.34~1599~~20261204161430~-0.10~'
        '-1.56~6.40~6.26~6.29/447739/282512101~447739~28251~0.54~57.77~~6.40~'
        '6.26~2.19~520.00~623.52~0.83~7.03~5.75~0.96~24510~6.31~788.93~15.30";';

    test('解析出正确的行情字段', () {
      final list = TencentStockRepository.parseQuotes(payload, ['sz000625']);
      expect(list, hasLength(1));
      final q = list.first;
      expect(q.name, '长安汽车');
      expect(q.code, '000625');
      expect(q.price, 6.29);
      expect(q.previousClose, 6.39);
      expect(q.change, -0.10);
      expect(q.changePercent, -1.56);
      expect(q.high, 6.40);
      expect(q.low, 6.26);
      expect(q.volume, 447739);
      expect(q.turnoverRate, 0.54);
      expect(q.marketCap, 623.52);
      expect(q.quotedAt, DateTime(2026, 12, 4, 16, 14, 30));
    });

    test('缺失代码用占位', () {
      final list = TencentStockRepository.parseQuotes(payload, ['sh600519']);
      expect(list, hasLength(1));
      expect(list.first.name, '--');
      expect(list.first.price, isNull);
    });

    test('Mock 快照字段完整', () async {
      final repo = MockStockRepository();
      final list = await repo.fetchQuotes(['sz000625']);
      expect(list, hasLength(1));
      expect(list.first.name, '长安汽车');
      expect(list.first.price, 6.29);
      expect(list.first.changePercent, -1.56);
      expect(list.first.quotedAt, DateTime(2026, 12, 4, 16, 14, 30));
    });
  });

  group('自选列表控制器', () {
    test('默认包含长安汽车', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final list = container.read(watchlistProvider);
      expect(list, hasLength(1));
      expect(list.first.symbol, AppConstants.defaultStockSymbol);
    });
  });

  test('所有 Repository 实现统一接口', () {
    expect(TencentStockRepository(), isA<StockRepository>());
    expect(EastmoneyStockRepository(), isA<StockRepository>());
    expect(MockStockRepository(), isA<StockRepository>());
  });
}
