@load base/frameworks/notice
@load base/frameworks/sumstats

module TPScan;

export {
    redef enum Notice::Type += { Port_Scan };
    const port_threshold = 15.0 &redef;
    const window = 1min &redef;
}

event new_connection(c: connection)
    {
    SumStats::observe("tpscan",
                      SumStats::Key($host=c$id$orig_h, $str=cat(c$id$resp_h)),
                      SumStats::Observation($str=cat(c$id$resp_p)));
    }

event zeek_init()
    {
    local r = SumStats::Reducer($stream="tpscan", $apply=set(SumStats::UNIQUE));
    SumStats::create([$name="tpscan-detect",
                      $epoch=window,
                      $reducers=set(r),
                      $threshold_val(key: SumStats::Key, result: SumStats::Result) =
                          {
                          return result["tpscan"]$unique + 0.0;
                          },
                      $threshold=port_threshold,
                      $threshold_crossed(key: SumStats::Key, result: SumStats::Result) =
                          {
                          NOTICE([$note=Port_Scan,
                                  $src=key$host,
                                  $msg=fmt("%s a contacte %d ports distincts de %s en %s", key$host, result["tpscan"]$unique, key$str, window),
                                  $identifier=cat(key$host, key$str)]);
                          }]);
    }
