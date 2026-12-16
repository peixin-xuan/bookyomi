import 'package:anx_reader/dao/book.dart';
import 'package:anx_reader/models/search_result_data.dart';

class SearchRepository {
  const SearchRepository();

  Future<SearchResultData> search(String keyword) async {
    final query = keyword.trim();
    if (query.isEmpty) {
      return SearchResultData.empty;
    }
    final books = await bookDao.searchBooks(query);
    return SearchResultData(books: books);
  }
}
