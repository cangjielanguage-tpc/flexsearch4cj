API 接口描述

```cangjie
public class Common<T> {

  public static func parse_option(value: ?T, default_value: T): T

  public static func create_object_array(count: Int64): Array<Object>

  public static func create_arrays(count: Int64): Array<Array<T>>

  public static func get_keys(_: T): Array<String>

  public static func create_object(): Object

  public static func concat(arrays: Array<Array<T>>): Array<T>

  public static func sort_by_length_down(a: Array<T>, b: Array<T>): Int64

  public static func is_array(val: T): Bool

  public static func is_string(val: T): Bool

  public static func is_object(val: T): Bool

  public static func is_function(val: T): Bool
}

public class Index<T> {

  public static func pipeline(str: String, normalize: ?T, split: ?T, c: Bool): Array<String>

  public static func normalize(s: String): String

  public static func init_filter(words: Array<String>): HashMap<String, String>

  public static func init_stemmer_or_matcher(obj: HashMap<String, String>, is_stemmer: Bool): Array<String>

  public static func replace(str: String, regexp: Array<T>): String

  public static func regex(str: String): Regex

  public static func collapse(str: String): String

  public static func filter(words: Array<String>, map: HashMap<String, String>): Array<String>
}

public class Default<T> {
  public func encode(str: String): String
}

public class CjkDefault<T> {
  public func encode(str: String): String
}

public class LangCyrillic<T> {
  public func encode(str: String): String
}

public class LangAdvanced {
  public fucn encode(str1: String, _skip_postprocessing: Bool): String
}

public class LangBalance {
  public fucn encode(str1: String): ArrayList<String>
}

public class LangDefailt {
  public func encode(str: String): Array<String>
}

public class LangExtra {
  public func encode(str1: String): String
}

public class LangSimple {
  public func encode(str: String): Array<String>
}

public interface IndexInterface<T> {

}

public interface DocumentInterface<T> {
  
}
