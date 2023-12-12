/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights reserved.
 */

package flexSearch4cj

from std import collection.*

public abstract class IndexInterface {
    //public var cache: ?CacheClass = None
    public static var matcher: ?ArrayList<Regex> = None
    public static var stemmer: ?ArrayList<Regex> = None
    public static var filter: ?HashMap<String, String> = None
}
