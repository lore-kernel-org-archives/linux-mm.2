Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 259D5606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 17:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmeTCtVq
Received: by kanga.kvack.org (Postfix)
	id 16FBD6B05B1; Tue, 22 Dec 2026 12:53:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1209C6B05B2; Tue, 22 Dec 2026 12:53:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00E566B05B3; Tue, 22 Dec 2026 12:53:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 813ED6B05B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 12:53:04 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DC4C5A983E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:53:03 +0000 (UTC)
X-FDA: 85572365046.19.3F0E319
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 4ADDA10000A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:53:02 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WmeTCtVq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797961982;
	b=nFxYt+x5QJHmyoz4H8YM3HSoZsxC2Q3ssTW4G0/jKiXVa+xj+2K+3VUGA2+Pbb8lw/wvwp
	22H0KVbaotvG+p+9Gc57CHuDo+Gh4UzwaDr57TgEhtl5YN3f6PkZWQBmSARv2qVkNXMIup
	rVheCqw7TO/CfPbwnj+8QyAG6IoCA/k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797961982;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zD3wIOV+/fmzC623HT56jMAtMsC5B5acIxx+8l7dwBQ=;
	b=Znn/vE0308C9gD58CtRSMSc2sYOqrtuZnbOo5pZnAsjB/8zE+muWyMNUXH9GPSBUotC867
	6PeU6Ur56cxNIDCjl+KzjjUkozt62qWJpo3/jqbIgV4wPmzsjsZbzezEKTOAw8zKUA12L8
	hN+wA+KwiE1wUo5+VY0d3hYHUZY4OlU=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WmeTCtVq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1453960E2C;
	Tue, 22 Dec 2026 17:53:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D34D1F000D9;
	Tue, 22 Dec 2026 17:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797961980;
	bh=zD3wIOV+/fmzC623HT56jMAtMsC5B5acIxx+8l7dwBQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WmeTCtVqUbwNyw0D54KyJcU/xt1U6sd3epL+QI81t9OfYjgar9784Au4jL8spHCFQ
	 VzS1Z6GWiv1ZKR1MYMH10EClUEXsyqng9+KbDUGBXJGdjHeAlGgsJ2fK1+IViXkJUP
	 N1/LMtnVTHHwimyehyE2HW+WMlyKFK1uEoO2wNODYo4dYQsQ3hzeoS9y/wO4jPCcAF
	 TWMKSryyRLV2cLCp/dP+s76yzoaz00F+1qsS2uCT/ocQf6QDQazo6O+c27Q3bX8iKo
	 0WLoBBCi8arx2bCap4IWlVXNo0yvjG22FlgMl5/vADLU0e9w6CMipQBgZEWmnxCpL9
	 Xb99EoWWkm95w==
Date: Tue, 22 Dec 2026 17:52:58 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with
 compression batching
Message-ID: <ayq3lrKLGJKSF6eq@google.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 49tzaaox3c8gdt6kycx9ns7sszckgtzz
X-Rspamd-Queue-Id: 4ADDA10000A
X-HE-Tag: 1797961982-611836
X-HE-Meta: U2FsdGVkX19ReMmTNECHtVpP3A1oQq6Rf5J3NurK33j7bD9HVj+XxMyHRu30RnJF/dabOuhYApB/iesek8iaHIUhiIvzpJstkJsWMyOYNXxUwDWkDUobiMN4hmy5MLsPrWIEICqtWsRtKukYKPiSX2YqjK5ztNyzWKKuwY+44mlolciFAR9TQC2u59OxHBdsmi50i4nvs5CaKzzpyENt7MzU8GLI/z5ZmYb27ViZp7lT4meKBsMaRZ8EXM6uaSJPuqUNOT425+Qspvftrau9KRRlv0acktsmIWId/IQ7ZJCAD0GY9/nYrVsh3PifQhXEdX7eBqEGJjPpn69vZfKBj7OYlIldDn5mCNes1WPhkIX4V58OVQviD13NbKW+G/knQknj4AWTTFVhK0ZxS2qlpOceplKGzIjB6sX89KG0yRyQGk4PxrIAWK3l/GZT6IQtLXbGafkj/M8Y7WekCwHfYqR+KmMN1cQSeHyAiE9svn7c9IjVRSOQ3BrRU6RkCm+mjqcPyaaYAxtKDDMPN8mjrDFuEaZ1V31p9ufUO69PgblMWkJU1YNxyw5pW+Dnl3ubye8VJUg7cmwak8Dv0bke4/7ZOWcAwyDmHpHzUoa0FA8Ikuv4TT5pl7CFr7jXPs3HOIKljkrQGqjDlsrYj2OugTyvDq1Ib3xwe8u6hWu3cvw9WL7DJrP+uo/rUH3J211WJTjv37XQZBb/8MKH4wy21ZyQmfcosuZBr2GhwjwrsqGFf1N8ouyCd87w0ZIAwL0CiEgOYGMgkxTXEB4lUVc+PL9PeBl5BUm8f2KneKvW8elsDW2OoOBKznLvvV3qLi0BD9gTaM2ZUC/gDW7GMLcGk2710aFtDQhykB0bp+RAjwEtnpdCWwX8D4KIyIelWKPOZ301oyUWFjcSfZfYxQqNzXSngIXsaCsHG8eTFi/GyIOSnmJH5TJrpYF5Awhe03ZmyyrvJ5JxnfjoF8kKPR0
 /pPL28N5
 puPu8GqOzyczLOu3bpqlHjXI7YHCm/cmhAprqRuKjFeNUcTZus3jBhVpLW0yt3mvqx7NqAwt5nMBpcilDmwGU6CWB2kJiuXs6mJgQ22qVlYQyMVifdivsZ2L7VvO4b/pz2W37pu1Gc2c9mqfsQKtCN3C7pbKZca3+g1GxcrleNV8gMnTwwM0JzgtnyWui52bhF9CU4SKjicfwUwofEtvtRmFMz5pwMW1lkQ+lkHVXK8kxiBXHHcu60lMYhkpn/Y7hmyopCv1MX6QC3GxRFzp2hPSFWHUd0IYY+8t0ADDG/WdauQmLkMo0Vy8gwmGn/mE3489v6zk9kyZzWEOhLwSRuYql7VN5SY7bpI8he5Y393Ykj3Gtj5ZLVB0QGiaS7cTM7PlsgB82PepWFuWXQDaLmq0U3MWWmQx+hLQaC/Avamcvcd5UnthfSf6erjOjyEvGYRq10kr00hn6oCu9hc5CviYfOu2M38dPURLqNxgYCWTyq9QB970tBkzOGyTpdjiXJyzOoTv62ZzJ/eFIrDj2VKdeXT7wHYPltQ+9fAeGBAbJ97dS2Ybb1aM0fA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 10:42:28PM -0800, Kanchana P. Sridhar wrote:
> 
> v8: Batched zswap_store() framework with compression batching
> =============================================================

[..]
 
> (B) Kernel build benchmark, ZSTD, on 94 CPUs with cgroup memory.high= 7G, tmpfs:
>     ============================================================================
>     32kB, 64kB, 128kB, 2048kB mTHP sizes enabled:
>     =============================================
> 
>  ======================================================================
>  Kernel build            mm-unstable    v8 zswap compress        Gain
>  allmodconfig, -j 94      12-17-2026         batching             v8
>  ======================================================================
>  real_s                       792.40             786.93         -0.69%  
>  user_s                    45,218.93          45,223.00         +0.01%
>  sys_s                     19,609.18          19,056.00         -2.82%
>  zswpout                 308,609,490        302,862,583         -1.86%
>  zswpin                  149,674,096        146,199,176         -2.32%
>  pgmajfault              147,704,752        144,205,190         -2.37%
>  zswpwb                            0                  0               
>  m32_zswpout                 770,122            779,214         +1.18%
>  m64_zswpout                 527,230            532,531         +1.01%
>  m128_zswpout                567,832            577,849         +1.76%
>  m2048_zswpout               238,916            233,277         -2.36%
>  mthp_swpout_fb                    0                  0               
>  mthp_zswp_pct                50.26%             50.41%               
>  high_events               1,509,536          1,476,912         -2.16%
>  ======================================================================
> 
>  ===========================================================================
>  Kernel build, 94 processes: vmstats & zswap stats:
>  
>                                mm-unstable      v8 zswap compress
>                                 12-17-2026               batching          
>  ===========================================================================
>  pswpin                                  0                      0
>  pswpout                                 0                      0
>  zswpin                        149,674,096            146,199,176
>  zswpout                       308,609,490            302,862,583
>  zswpwb                                  0                      0
>  pgmajfault                    147,836,759            144,337,101
>  32kB-alloc                      3,132,638              3,131,813
>  32kB-zswpout                      770,122                779,214
>  32kB-swpout                             0                      0
>  32kB-swpout-fallback                    0                      0
>  64kB-alloc                      2,908,235              2,909,640
>  64kB-zswpout                      527,230                532,531
>  64kB-swpout                             0                      0
>  64kB-swpout-fallback                    0                      0
>  128kB-alloc                     2,581,200              2,581,140
>  128kB-zswpout                     567,832                577,849
>  128kB-swpout                            0                      0
>  128kB-swpout-fallback                   0                      0
>  2048kB-alloc                    1,564,567              1,564,578
>  2048kB-zswpout                    238,916                233,277
>  2048kB-swpout                           0                      0
>  2048kB-swpout-fallback                  0                      0
>  zswap_pool_total_size                   0                      0
>  zswap_pool_limit_hit                    0                      0
>  zswap_written_back_pages                0                      0
>  ===========================================================================

I had my LLM try to reproduce these results and do a deep dive on the
source of improvements, please see the report below, which makes sense
to me and is inline with what I have been saying.

TL;DR: Most kernel build improvement (which is minor, but still an
improvement) comes from patch 2, and there are minor improvements from
patch 4 that are observable via perf, but do not really move the needle
on kernel builds.

Please send patches 1-4 (and address prior feedback on them) and drop
the rest, otherwise my NAK stands. I don't plan to spend more time
discussing, reviewing or testing this series until that happens. I asked
for this too many times at this point.

LLM report:

I tried to reproduce the v8 kernel build results on Sapphire Rapids
(pinned to 96 CPUs on one NUMA node), matching the setup in the cover
letter (linux-7.4-rc6 allmodconfig, make -j 94 on tmpfs, memory.high=7G,
ZSTD, shrinker disabled, mTHP 32/64/128/2048kB).

1) Base vs full series (means across 8 runs each, with CoV%):

metric        base (CoV)        full (CoV)       delta
--------------------------------------------------------
real (s)      1372.3 (6.1%)     1390.8 (1.6%)    +1.35%
user (s)     51440.6 (0.1%)    51468.1 (0.1%)    +0.05%
sys (s)      29278.8 (2.0%)    29147.9 (2.3%)    -0.45%
zswpout       374.1M (1.9%)     377.1M (1.8%)    +0.80%
zswpin        172.9M (3.7%)     177.4M (3.9%)    +2.61%
pgmajfault    174.1M (3.9%)     178.8M (3.8%)    +2.71%
high events    2.00M (6.9%)      2.06M (2.4%)    +3.44%

I couldn't reproduce the wall-time, swap-volume, or page-fault
improvements from the cover letter, likely due to run-to-run
variance: even consecutive runs of the same baseline kernel varied
by up to 5% in zswpout, 10% in zswpin, and 12% in real time. Since
raw sys time tracks swap volume closely (~1,600s swing across runs),
a ~2% drop in swap/fault counters also accounts for most of the
cover letter's -2.82% raw sys time delta.

However, adjusting sys time for total zswap pages (zswpout + zswpin,
accounting for the fixed non-zswap sys time of the build) does show
a ~1.6% (~470s) sys time reduction on full vs base.

2) Patch-by-patch bisection:

Bisecting across the series shows that the entire ~1.6% reduction
already appears at patch 2 (storing nid in zswap_entry and switching
to node-agnostic kmem_cache_alloc()), with patches 3-10 adding no
further measurable improvement on ZSTD (all values are means):

kernel     n   real(s)   sys(s)   zswpout  zswpin  s/Mpg*  adj sys**
---------------------------------------------------------------------
base       8   1372.3   29278.8   374.1M   172.9M  53.54      --
patch 2    4   1409.6   29163.8   377.4M   177.7M  52.53    -1.65%
patch 3    4   1397.8   28517.5   368.4M   169.1M  53.06    -1.14%
patch 4    4   1426.6   28427.7   368.5M   169.9M  52.81    -1.58%
patch 5    4   1412.6   28935.9   374.7M   174.6M  52.68    -1.52%
full       8   1390.8   29147.9   377.1M   177.4M  52.57    -1.60%

*  sys seconds per million zswap pages (zswpout + zswpin).
** sys time delta vs base at equal (zswpout + zswpin) volume.

In particular, full vs patch 2 is +0.05% (+15s, well within noise).
So on ZSTD, the batching framework and compression batching patches
(patches 3-10) do not show a measurable kernel build win over
patch 2 alone.

Profiling zswap_store() with perf explains why: zstd_compress()
accounts for ~94% of zswap_store(), leaving only ~6% for everything
else. Patch 4 does cut list_lru_add() and zswap_stored_pages
overhead inside that remaining ~6% (shrinking total non-ZSTD work
in zswap_store() by ~20%), which could matter more with faster
compressors (e.g. LZ4 or hardware accelerators), but with ZSTD it
is too small to move end-to-end kernel build time.

