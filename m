Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EA79606A337
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G/kBfoem
Received: by kanga.kvack.org (Postfix)
	id 9179B6B05B0; Sun, 27 Dec 2026 06:22:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C9136B05C0; Sun, 27 Dec 2026 06:22:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B7096B05C1; Sun, 27 Dec 2026 06:22:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EC4136B05C0
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:22:41 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 653A01403F9
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:41 +0000 (UTC)
X-FDA: 85589525322.27.BDAA006
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	by imf15.hostedemail.com (Postfix) with ESMTP id 97966A000A
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:39 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="G/kBfoem";
	spf=pass (imf15.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798370559;
	b=uJaovxh4yMbL769eMbLsGGZHM4ef8rV700aQCbtXooke2muAAkCjTbKoLQuz5wuEELAcGm
	Z97tRGSuZQj5bLPq9Y+hWzYp1KLo7wdzI1f6sScsAvJLN0b4D8tQgZJQDdrkGdm+GSMbk+
	5Lqwc+N2JPNKbhTgZ9i2y/5IEAIn2uI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370559;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=k3s6pRQ4rQzkDpiOEz1aP4y/PKQ9GHGy7CmxMgyhf40=;
	b=x7XVL5nh7YwpBozJ2VSb7NGrhgJaUMd818uq5yBujqQqW9uaLmKdlYZT2BaaSjLgo9LjX2
	iwhqT2ZBc2AcytrPnhna8sephGLtaCPcJlUP79q3npobsZs+yrl54Q7Yi3jF3ptwi7axdr
	vDj9Ok6u1zVI3lpwePSPYoYBXfPbSUY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="G/kBfoem";
	spf=pass (imf15.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2761c69fbso8948232c88.0
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370558; x=1798975358; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k3s6pRQ4rQzkDpiOEz1aP4y/PKQ9GHGy7CmxMgyhf40=;
        b=G/kBfoeml/7GTXWPP1bpiBJ12GFWnfpYepdnLoal2YHqIn+ttVsm0tmFlG+CdoDAwQ
         psZkD6YpbmA3IdVA6813D16fgIUzwKkDKwrQKrxjuGei9ehq1kEvjjUcaP+tpVbHqiwp
         Eoj8oOXuSX6yfmyJ3dVQRRgp4Ls1XQgv94A/fauMB909FyVw/C6mLt2VDTreLCf/SmQY
         OThoajitSmS9TBnHrrwYyZIlTfr2zNWHXUKbXB1r7gk3czTKp3zchH/gsMujKPJVXprF
         JWgrw/dnwsrkNMCztNgplMToEASQk404eJL2Km7iJDjjgXr+qlEwjW0Iqfx32/HK0M8J
         JhKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370558; x=1798975358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k3s6pRQ4rQzkDpiOEz1aP4y/PKQ9GHGy7CmxMgyhf40=;
        b=iKc9jILos8qZ/SsJZ7MDKWTTS0Llwx+9ZplCFdIVXetGG3pKEZ5Y9JILQxGnxHiDNy
         uvnXFmmhREK0URf1emO32CgzdrFN78qNqiWi/EwR+eNfwMSXazarmyb0yc893LINFCn1
         LudBBfyJkgtbkxDprvVRY4ok5IE7v1WkKoE2xpcO0CBKhEFzLPYQZ9s46ppwJBH4lG4T
         wQrNzpgpOSu6UvH1zemTeRiaQhMhlrLMKFt/0d1LMZe04rh2NNwMm8KKQ2bFHTpujpUo
         sWYcCeDef6lVO6vm+GquN9NHi6IMEKma55ogq2c8qkrJQpBZsTSg0PQD2nbhPzkoewe2
         2zIw==
X-Forwarded-Encrypted: i=1; AL+hErEqmuP5eQh6dfl9CSjULy8wVZL7lWHizKy19Dpn77GlvvjGxIQVCvPuLGgSIoV8H9DmaoTT7XdVsQ==@kvack.org
X-Gm-Message-State: AB4q+uETCjt69pSfXicWYsupHgq6TvhOnzpbYlVtLFRuQsYnniksqztr
	hbfkljIqW1iEdgJ0auLDBclJMaLcaE6EdgTp1hEcgCw7c9T2b+M9xQpd
X-Gm-Gg: AZFdTZcJb8hMPgs/bf4HriPV8cMe3BOsGAdPMF2CNAh+v6WUk0O4vFb50xxU1aEO7zG
	c8JGiTfzYH4tTnHTWCEwlzwD9qkg5FbK+P0I/BvNauI7bP9ya5VawKuKSF+MO7bky+TOpWBkPKG
	85qYPbI+l9mWffwABpRJU3ncGa+TPXoLqrLyFTBmSeftEHdUqy9730lEILZGbv35b/9RFXItRsR
	1Nr8JFgp0mPqyOZBUQtWCzTWEeqhQLeaKD62AqVfLSVI7apdl+wcJxViWumJtkqS264lNtccdtb
	LN5Jl4lRpb2JgQ+BE/cUrVZU66+I4kl2CRAxVqPPdiISOo4MzzFFsN5Cjr/1YtQDdRfm9/9GTgP
	h2y9MLLivtAi56PEzinczAsp45DUqs/B8xESkna+ImOi5gF3oWe6RKxxDWgRJ3hGJqXf7+PUEMW
	fga2QnjIahuLRAklfdtWBO6eUTdpzh0aMY1d3rBjSdlbWNq6blUByD6OSLTNx2EjGLiHPio9t72
	iiEn+oh0/QYNe+Ww3+ebPw+rwaOvL7WfmL7qbwAtUDw041n+sHpJoe/iFZvstUDP+8L4AOyykNB
	9wQQSt95jH8aUs1AGo/YKjZtuuUCY7uGNwdX9FgzZqZouv+RAKOnF2wnZp0nD3I=
X-Received: by 2002:a05:7022:b185:10b0:1c4:52cd:f66e with SMTP id a92af1059eb24-1c9b669b75dmr16247220c88.10.1798370557843;
        Sun, 27 Dec 2026 03:22:37 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:37 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org,
	baohua@kernel.org
Subject: [PATCH v9 00/10] Batched zswap_store() framework with compression batching
Date: Sun, 27 Dec 2026 03:22:15 -0800
Message-Id: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 97966A000A
X-Rspam-User:
X-Stat-Signature: b31qa9514gf1ic3mrxx8dbzqa5j9fnhq
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798370559-99961
X-HE-Meta: U2FsdGVkX1+ovsZ/JuO3c7II0Cr6yC+epEY4MMDF8IyZlyt5PUDQyvybcJEn+WgD3s8EoHpMePVh16GIYFhZDCswRbbBPCQO5QeDzgMyWZ1NDGjMyUYzvfNTlrFgbKFJy/x+e7uJlrikb3pvyG93G0bfgpNwmlPpN73V7tNTOf7Rh/Mp5s2fXxGL3AFbKFZ6iTEPoat2bNQtu184UX3Nga3cMWr/MCLORaK6Walp/3cIb5ha74eDQnDH9xt5Df5+4ubIS0KwBGobNjJxx0Aop98JyZXt7XFmP+xqSgDMo9i6CuJaLAuabKQsx1hPROF4ez5fwSEJuvtS2eInU5zF76wuMx6koYXmfcTNl05/O+DAAEF4XbSukEIPgc44VRF5hMNoCwLfgOiCSolCnx9P2PgbF75/DAf3M0JUzcqrtmzVFV+SHFysHkMweH0iZbTqpQRf+ZJAPoEbcNII7tEkNDKyZvq1IWeVvqCphfiqORzGSby5wyh36qfZwfJYQpZ6N/MfuoLBQUrujzucv4HdnOLVqy8ztAPVLviJcBFv7sk027WYLVa4qFaEqGxuQgb5dx6KO7jVQAiqE0OhrItotggDH5K2RxOuJ5pZ0yM7PnxonzRR1hzJZl65vrwCiQrxy+WfpKtTVKKIrHMwmVOh1t0/qQDD36tV4SIDbrLjTFxk7hqtEV4kWZ555paSYB4bKdsVDGpVMMaPui/6igP7xIkw8j0u5nlFqyXNUQ5TbKjDADm0S/QMPuAD4Epetw/vPnoUEhDkmyc8bGnrPu1cl8vH9vl+8LPIV/ejEoIMoCsiUMd1kklRWV1YXG8W8a7hHN3fKFdZDTKH0yHarXdSvcmriYfXSnZ8EtBv/fcKKVKfC+KFdgi9mz+315Ajv8YsLlZCsBSsO2yloUzZLPqCpDjDIewL047hj89PO/txW3oFiiH5SvQRKARonXgKFeJoFiC8BzQDGL9cqfw/PXS
 M4XzFQao
 EmXQnXmJ8i6psqhypSEauqW3PxscKNlTFx+omkGJi5He2AgU8PVZp+UyjQTKKnbx7iFVLZGJs2GeOK57A5PFuf6BZghSUTR9/glHVyZA1O1K/RCkd+RMIkd3eX+mxJHt12NqbzUFjg2ZXNqY7AJAxtbQytec2jU7JNt03ldXKONEugYFwecg0Qt7uEc7ypQm6dB6FizQEnLhpOx70Rg03aK36/u73UNghoFfGjbvS/EuAK5z/Ool5VmkroIAathJqJ3w1CyG9WArbfs79Wikf2/412bCKCMEAuObsBzJO/z3gtDCML9YIaycDZY5RIBZJmlBQ1J74WOjVEKnd6vIyVHDUWwglCnJ9hRdmEwsyHskFKCs0QOPozuzeVx4QcDxCbP5kKN6ctztGha1Cd09vUQ3oiMgtDuZAkX0yCOYQpdBKIR5R0Gkh6TdX5LRvwaq2DyiwNauNSi28BraIC1VzHgy4ul+5ueBheyOmnr9vo5souWYDOAb4pP/UPQrXDp+QwDwMA77oLXymuVaaqVYPZw2DKUvqek17lB0xlluw0n0j1nN1gxgU0lDqhtsU9duRsMWqOQ9cngEA0ndFLl8RJfS6tkENwDeu6jU94eIeigGiSHqPerLeTTJ8Jfgk6BkVAhs+zhynQCZw6UNJnrNhkDc0Y6RdDeca7e+GKJomicnqWWuEZJICCoMXHy98MwyVDxVLDRten1zzPbZNpajD20arf1lFXNNlc08qY98QRflt8sdP/7w/82GT6lc0qUs2Pw4nd5pAn64kMs2nWM004c5ZMXcLHA8A8H+OqT0NDPf4HNP4bVfi0leObKEzP1KvO67hXtqa1PgBdPbw7MH8rB7H6PsVbGm+SZRe9VaF75Z8MJA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


v9: Batched zswap_store() framework with compression batching
=============================================================

This series is a spin-off of "v14: zswap compression batching with optimized
iaa_crypto driver" [1], and focuses on the generic crypto_acomp and zswap
compression batching enablers. Resuming work on this series following a gap
since v14 (January 2026). Please note that my email address and affiliation have
changed from kanchana.p.sridhar@intel.com to kanchanapsridhar2026@gmail.com. I
have retained the original Intel sign-offs on prior patches for historical
attribution while signing off v9 of this series with my current address.

Prior versions of this series unambiguously demonstrated the latency gains with
ZSTD and the new batched zswap_store(), that includes both, store batching and
compress batching, through accurate zswap_store() bpftrace measurements and
co-relating this with the higher usemem30 workload level metrics such as Sys
time and Throughput. The bpftrace data also established clearly that store
batching alone was not sufficient for the latency gains: compress batching
improves latency due to various optimizations such as reduced locking, static
setup of SG lists for crypto_acomp_compress() batching API outside of the hot
path, consolidated/localized error handling with minimal state unwinding,
caching of folio's writeback enabled status for reuse in subsequent batches of
the same folio.

The main focus of v9 was to address Sashiko's, Yosry's and Nhat's comments,
and validation with Kernel Build "allmodconfig" running at scale on 94 cores of
a 96 logical cores Sapphire Rapids server in a 7G cgroup memory.high
budget.

Based on v8 discussions with Yosry, I decided to make two significant changes in
v9's performance validation:

1) v9 data generated without fixing the core frequency.

2) LZ4 set as the zswap compressor since it is faster than ZSTD, and allows a
   better quantification of the zswap_store() with compress batching framework,
   without ZSTD's higher latency factoring out the framework level latency
   gains. LZ4 thus allows us to get a better understanding of how the batching
   cost amortization works.

Benchmarking was done with 32kB, 64kB, 128kB, 2048kB mTHP folios enabled to try
and maximize the mTHP proportion of zswpouts.

Performance Summary:
====================

================================================================================
          Kernel Build, allmodconfig, -j 94, LZ4 zswap compressor
                   mTHP enabled: 32k/64k/128k/2048k
                   
      Latency Improvement with zswap store batching vs. compress batching
================================================================================
               mm-unstable          p5/v9      Gain            p10/v9       Gain
                              zswap store     p5/v9    zswap compress     p10/v9
                                 batching                    batching  
================================================================================
real (s)          1,013.80         989.23    -2.42%            942.64     -7.02%
sys  (s)         51,722.24      49,508.66    -4.28%         45,360.85    -12.30%
user (s)         35,555.92      35,467.50    -0.25%         35,310.49     -0.69%
zswpout        910,144,700    893,035,806    -1.88%       863,475,741     -5.13%
zswpin         577,815,406    562,451,978    -2.66%       537,116,041     -7.04%
pgmajfault     575,080,511    559,643,849    -2.68%       534,381,414     -7.08%
zswpwb                   0              0                           0           
high_events      6,277,957      6,089,240    -3.01%         5,806,235     -7.51%
mTHP_zswpout:                                                                   
  32k            1,295,329      1,316,773    +1.66%         1,268,196     -2.09%
  64k            1,001,303      1,016,701    +1.54%           976,914     -2.44%
  128k           1,007,093      1,026,630    +1.94%           983,088     -2.38%
  2048k            438,279        439,133    +0.19%           448,476     +2.33%
2048kB-fb*         138,506        132,809    -4.11%           115,713    -16.46%
mTHP-zswpout-%      31.09%         31.86%    +2.48%            33.22%     +6.85%
================================================================================

 * vmstat 2048kB-swpout-fallback. All other mTHP-swpout-fallback are 0.

 LZ4 gives a much clearer picture of the latency improvements with store
 batching vs. compress batching. Compress batching gives > 2X the latency
 improvements than store batching alone.

 v9 results in the following Kernel Build metrics and vmstat improvements at
 scale, indicative of significantly better system health with compress batching:

   7% better workload performance
   
   12.3% reduction in Sys time
   
   5.13% fewer zswpouts
   
   7% fewer zswpin, 7% fewer swap page-faults
   
   7.5% fewer cgroup memory.high breaches
   
   2.4% reduction in smaller mTHP sizes zswpouts
   
   2.3% higher PMD THP zswpouts: PMD THPs stay cold longer, warm/working set
     memory is not swapped out and immediately being swapped in, less
     fragmentation of swap space.
     
   16.5% reduction in 2048kB-swpout-fallback: less fragmentation of swap space.
   
   6.85% increase in mTHP proportion of zswpouts.

To summarize the main contribution of this patch series: Batching is introduced
in zswap_store() of large folios: we carve out a large folio into batches of
ZSWAP_MAX_BATCH_SIZE (4 pages) for software compressors, and store each
batch. Moving the fundamental operations that need to be happen to store a page
to now work at the granularity of a batch offers opportunities to optimize them
from these perspectives:

1) Allocate all zswap entries for a batch upfront; do objcg and pool reference
   count increments and objcg zswap charging in bulk, for a batch. Compress 4
   pages at a time, store 4 pages at a time in the compressed pool.

2) Hence, we keep the working set for each of these core store functionalities
   to be focused on a batch, thereby minimizing cache evictions and benefiting
   from cache locality.

3) Along the lines of (1), we obtain the comp_ctx mutex lock once per store
   batch, compress the batch, store all pages in that batch, and release the
   lock once.

4) Any zswap store functionality that works on a batch can be optimized via
   bulk-processing/parallelized as a next step, to further improve memory
   tiering performance at scale.

Performance validation methodology:
===================================
Validation was done with LZ4 as the zswap compressor, with mm-unstable as of
12-20-2026 (Baseline: commit 0e0e2f5d1232) and with incremental patches in v9.

GRUB settings to restrict CPU power-saving C-states:

     GRUB_CMDLINE_LINUX_DEFAULT="intel_idle.max_cstate=1 processor.max_cstate=1"

After booting into each kernel:

  1) Enable the "performance" frequency scaling governor.

  2) Enable 32kB, 64kB, 128kB and 2048kB mTHP sizes.

  3) Constrain the cgroup's memory.high, run Kernel Build with LZ4 and 94
     compiler threads.

 All experiments were run without the zswap shrinker enabled, and with default
 vm.swappiness of 60. An LLM was used to help generate the benchmarking and data
 processing scripts, as well as to review some of the code changes made for v9.

 Validation platform:
 --------------------
 Intel Xeon Sapphire Rapids bare-metal instance with:
 - 48 physical cores
 - 190G RAM
 - 200G SWAP disk partition

Performance validation Results with LZ4 on Intel Sapphire Rapids:
=================================================================

 Kernel build benchmark, LZ4, on 94 CPUs with cgroup memory.high= 7G, tmpfs:
 ============================================================================
 32kB, 64kB, 128kB, 2048kB mTHP sizes enabled:
 =============================================

================================================================================
          Kernel Build, allmodconfig, -j 94, LZ4 zswap compressor
                   mTHP enabled: 32k/64k/128k/2048k
                   
               Incremental Latency Improvement with v9 Patches
================================================================================
           mm-unstable      p2/v9      p3/v9       p4/v9       p5/v9      p10/v9
================================================================================       
real (s)       1013.80    1010.40    1035.82     1007.25      989.23      942.64
sys  (s)      51722.24   51518.24   53686.77    51035.26    49508.66    45360.85
user (s)      35555.92   35403.20   35630.33    35599.85    35467.50    35310.49
zswpout      910144700  906990011  925089094   906676795   893035806   863475741
zswpin       577815406  576299863  594526209   576897700   562451978   537116041
pgmajfault   575080511  573592856  591823594   574281084   559643849   534381414
zswpwb               0          0          0           0           0           0
high_evt+      6277957    6238493    6464675     6296797     6089240     5806235
mTHP_zswpout: 
  32k          1295329    1299684    1302661     1305489     1316773     1268196
  64k          1001303    1008865    1009753     1012318     1016701      976914
  128k         1007093    1015152    1019156     1022938     1026630      983088
  2048k         438279     450040     440404      434497      439133      448476
2048kB-fb*      138506     124260     134138      135710      132809      115713
mTHP-zswpout-%  31.09%     31.91%     30.77%      31.08%      31.86%      33.22%
================================================================================
                                                                      
  * vmstat 2048kB-swpout-fallback. All other mTHP-swpout-fallback are 0.
  + vmstat memory.high breach events.


Analysis of performance improvements with zswap store batching and zswap
compress batching:
========================================================================

As the v9 Kernel Build data demonstrates, the batching of zswap_store() phases
and compress batching optimizations benefit zswap_store() latency overall. The
cost amortization framework is introduced in patch 3, that stores a batch of
ZSWAP_MAX_BATCH_SIZE (4) pages. Using LZ4 as the zswap compressor gives a better
picture of how batching fundamentally shifts the zswap store framework latency
from then on. zswap_store_pages() alone slightly degrades performance. However,
as batching is introduced incrementally at various stages of
zswap_store_pages(), we begin to see a steady improvement in workload level
performance.

The cost amortization of batching is fully utilized in patch 10 to improve
zswap_compress() latency by giving it a batch of pages to be compressed.

Gains seen from store batching alone (patches 3-5) are due to:

1) Fewer function calls: zswap_store_pages() called once every 4 pages, rather
   than per-page.
2) Batch allocation of zswap entries,
3) Batch objcg charging/referencing, pool reference increments.

Compression batching added in patch 10 improves latency for these reasons:

a) Minimizes computes, especially conditionals. For e.g. zswap comp_ctx's array
   of SG lists "sgl[]" that are pre-configured with SG END markers and
   statically mapped to the array of dst "buffers[]". This eliminates per-page
   acomp_req setup computes per call to zswap_compress().

b) The working set is kept focused on batch-centric data pertaining to a handful
   of operations on the batch, to minimize cache evictions and benefit from
   cache locality.

c) Each block of compute in zswap_compress() is doing checks/state changes for a
   batch, which simplifies the architecture and allows us to build further
   optimizations.

d) zswap_update_entries() prefetches the entry into the cacheline for a write.

The mechanisms used by batch compression to improve latency, are:

1) Per-CPU array of ZSWAP_MAX_BATCH_SIZE scatterlists that are statically
   mapped to compression dst buffers for that CPU, thereby minimizing local SG
   lists initialization, and using compact new crypto_acomp API introduced in
   patches 6-9 that set up an acomp_req's dst SG lists for batching.

2) Patch 10 allocates ZSWAP_MAX_BATCH_SIZE destination buffers in the per-CPU
   acomp_ctx, for an added memory overhead of ~12 KB per-CPU. However, it allows
   us to not have to immediately call zs_store() with the compressed buffer, but
   instead continue to compress the next page. The hypothesis is that this
   minimizes cache evictions because we run a focused set of computes on a
   specific data set.

3) A one-shot zswap_update_entries() does all the zsmalloc handle allocation
   and copying for the batch. Here again, the working set is kept focused on
   batch-centric data.

4) Bulk accounting for the batch instead of per-page.

5) Single point error-handling in zswap_store_pages() to avoid conditionals, so
   as to not wash away batching gains.

6) By making zswap_compress() more efficient, we are able to lock the comp mutex
   per batch of ZSWAP_MAX_BATCH_SIZE (4) pages instead of per-page.

7) Optimize most-likely-to-succeed hot fast paths, move conditionals and error
   processing to less-likely cold code (which is also consolidated to a single
   error handling label).

8) The batching code doesn't proceed to the next stage of batch processing until
   this stage is successful for its specific functionality scope. This minimizes
   computes by failing a batch at the earliest error at functionality scope,
   rather than completing the full store loop per-page, only to re-wind in
   multiple abstractions (zs_pool, zswap xarray) upon an error in an
   intermediate page of a large folio.


Conclusions:
============
 v9's performance validation done with a faster zswap compressor, LZ4, more
 clearly elucidates the incremental store framework latency improvements that
 batching enables in each phase of zswap_store():

 - objcg zswap charging, objcg and pool reference counting, zswap atomic stats
   counter updates.
 - zswap entries allocation.
 - zswap entries initialization.
 - zswap tree (xarray) stores.
 - Compression batching.
 - Storing successful batches in zs_pool, with prefetchw caching optimization on
   the zswap entry, with latency hiding behind zs_store() until the entry's
   handle is written.

 Compress batching gives > 2X the latency improvements than store batching
 alone. As demonstrated by Kernel Build run at scale, v9 reduces Sys time by
 12.3%, the kernel build is 7.02% faster, there are 5.13% fewer zswpouts and 7%
 fewer zswpins/pgmajfaults, and 7.5% fewer memory.high breaches. All the metrics
 represent improved memory tiering efficiency.

 Further, there is a 6.85% increase in mTHP proportion of zswpouts, along with
 an impressive 16.5% reduction in PMD THP swpout fallbacks, which indicate a
 less fragmented swap space.

 Previous versions of this patch-series demonstrated these zswap_store() latency
 improvements under stringent memory over-commit at scale, using ZSTD as the
 zswap compressor:
 
 - With v8, usemem30, i.e., 30 concurrent usemem processes reading the
   Silesia [2] compression dataset, 100% over-commit: Sys time reduced by 2.51%,
   throughput improved by 1.35% wrt mm-unstable.

 - The v7 performance benchmarking data co-related the low-level zswap_store()
   bptrace latency savings to performance improvements at the system level and
   workload level.

 Although there is a slight impact on zswap_store() latency of order-0
 folios with batch compression, the overall zswap_store() latency for
 both, PMD and order-0 folios improves wrt mm-unstable, as shown in v7. The
 minor order-0 folio latency impact of zswap_compress() can be more than
 recovered when the batch compression infrastructure developed here, is reused
 for developing other optimizations such as reclaiming a batch of folios from
 shrink_folio_list(); expected to deliver double-digit latency
 improvements.
 
 The batching framework improves zswap_store() latency considerably, for
 mTHP/PMD folios and order-0 folios, under stringent memory over-commit at
 scale, as per the data posted in previous versions:
 
 Micro-level: Usemem30 with the Silesia compression dataset, and
 Macro-level: Kernel Build running on 94 logical cores on a 96 cores system,
              representative of real-world workloads.

 Besides workload level performance improvements, one of the immediate benefits
 of zswap compress batching is saving CPU compute cycles, that can imply lower
 power consumption and existing kernel optimizations with reduced CPU compute
 cycles spent in critical paths.

 As other kernel components related to mTHP become more efficient, the net
 realized performance benefit can only be better with this patch-series than
 without, given the significant Sys time reduction with zswap store and compress
 batching.

 The batching framework established in this series allows us to make locking and
 bulk-processing improvements in each stage of zswap_store().

 The speedup with zswap store batching of large folios has a propelling effect
 on other parts of mm, especially, by enabling large folios to be swapped out
 without splitting, as the higher-order folio vmstat data shows. This enables
 other mm components that are optimized for large folios, such as munmap(),
 folio refcounts/mapcounts updates, PTE invalidation upon freeing memory,
 zswap_invalidate(); which benefit from xarray offsets/range continuity. As a
 result, subsequent large folio swapouts are more likely to find contiguous swap
 slots, there are fewer large folio splits during reclaim (as the v4 data with
 1024kB mTHP demonstrates) and the cycle continues. This directly contributes to
 more memory over-commit opportunity.


Architectural considerations for the zswap batching framework:
==============================================================
The zswap batching framework is designed to be hardware-agnostic.
It can be leveraged by any hardware accelerator or software-based
compressor.


Potential future clients of the batching framework:
===================================================
This patch-series demonstrates the performance benefits of compression
batching when used in zswap_store() of large folios. Compression
batching can be used for other use cases such as batching compression in
zram, batch compression of different folios during reclaim, kcompressd,
file systems, etc. Decompression batching can be used to improve
efficiency of zswap writeback (Thanks Nhat for this idea), batching
decompressions in zram, etc.

[1]: https://patchwork.kernel.org/project/linux-mm/cover/20260125033537.334628-1-kanchana.p.sridhar@intel.com/
[2]: https://wanos.co/assets/silesia.tar


Changes since v8:
=================
1) Rebased to mm-unstable as of 12-27-2026 (commit dc513b992f7a). Validated with
   mm-unstable as of 12-20-2026 (commit 0e0e2f5d1232).
2) Addressed Sashiko's and Yosry's comments:

 - Patch 3:
   Dropped struct zswap_store_context().

 - Patch 4:
   Reverted back to the v7 implementation of obj_cgroup_charge_zswap_many() that
   directly calls obj_cgroup_charge() with the total compressed size for the
   batch. Addressed the 64KiB base page issue flagged by Sashiko in
   obj_cgroup_charge(), by adding a U16_MAX guard that prevents calling into
   consume_obj_stock() if the size being charged exceeds U16_MAX.

 - Patch 6:
   - Set the comp req's req->unit_size to PAGE_SIZE and the async decomp req's
     req->unit_size to 0 in zswap.

 - Patch 8:
   - Documented the req->unit_size contract for req->dst in
     include/crypto/acompress.h.

 - Patch 10:
   - Locally set the sg END marker for partial batches in zswap_compress(),
     restore to defaults before returning from zswap_compress().

3) Further optimizations to gain latency:
   - Moved the batch compress error accounting to a separate noinline procedure,
     to reduce the assembly code footprint of the hot common path.
   - Reduced branches in zswap_compress().

Changes since v7:
=================
Added Kernel Build benchmarking data, as per Nhat's suggestion.

Addressed Sashiko's v7 comments:

 Patch 3:
  - Charge whole pages via obj_cgroup_charge_pages() and pass only
    size & (PAGE_SIZE - 1) to obj_cgroup_charge() to preserve the obj_stock
    fast path across all page sizes.

  - Fixed this: Later commit "mm: zswap: Batched entry initialization and xarray
    stores" in this series unwinds those entries locally, but this commit breaks
    bisectability on its own.  Unwinding entries [0, store_fail_idx) in
    store_pages_failed or accounting for them before returning false would keep
    this patch self-contained.

 Patch 4:
  Fixed this: mm: zswap: undisclosed xa_store() error-unwinding change in commit
  message.

 Patch 6:
  - Copy over unit_size in acomp_fbreq_on_stack_init().
  
 Patch 8:
  - Moved the req->dst sg->length setup to be in crypto_acomp_compress().

 Patch 10:
  - Further gained zswap_compress() batching latency by pre-configuring SG_END
    markers based on the algorithm's compress batch size and restricting batch
    sizes to be powers of 2. Hence, this setup can be moved out of the
    zswap_compress() hot path and inside the CPU onlining. This results in
    better workload level metric improvements than v7.
  - Updated commit log to refer to latest code.

Changes since v6:
=================
1) Addressed Sashiko's comments/suggestions:
   Patch 2:
   - No bitfield packing on zswap_entry length & referenced fields. Use 16-bit
     integer type to store nid.
   - Changed shrink_memcg() iteration to be on all NUMA nodes
     "for_each_node(nid)". Added a separate patch for this before the struct
     zswap_entry changes, as per Yosry.

   Patch 3:
   - Keep the # of dst buffers in struct zswap_comp_ctx unchanged until we
     introduce compress batching.
   - kmem_cache_alloc_bulk() in zswap bypasses SLUB sheaves and spikes locks:
     this causes a regression, hence v7 uses kmem_cache_alloc().

   Patch 4:
   - Separate out the objcg charging/referencing and pool reference updates into
     its own patch.

  Patch 5:
   - Separate patch for batch entry initialization and for zswap tree stores,
     so we can quantify incremental latency gains with this.

  Patch 8:
   - Reject acomp_request_isvirt(req) if req->unit_size is set.

  Patch 10:
   - zswap_cpu_comp_prepare() "buffer" allocation failure jumps to "fail" label
     instead of "req_fail".
   - u8 **buffers changed to u8 *buffers[ZSWAP_MAX_BATCH_SIZE] in struct
     zswap_comp_ctx.
   - Define a "struct scatterlist sgl[ZSWAP_MAX_BATCH_SIZE]" in struct
     zswap_comp_ctx so the dst SG lists are on the same node as the buffers.
   - Include linux/prefetch.h for prefetchw() to build without failures on
     architectures that do not define prefetchw() in asm/processor.h, such as
     s390.

Changes since v5:
=================
1) Rebased to mm-unstable as of 12-7-2026, commit f1248b784d33.

2) Carried forward Nhat's Acked-by in v4 for patch 5.

3) Addressed Sashiko's code review comments:
   - crypto_acomp_batch_size() checks for crypto_acomp_req_seg(tfm) instead of
     crypto_acomp_async(tfm). This more closely aligns with the vision for
     batching.
   - Only check for folio's zswap writeback enabled status in case of
     compression error, so as to not add computes that walk an entire memcg
     hierarchy, to the hot reclaim path. As a result, dropped v5's patch 6, and
     instead incorporated this in v6's patch 6 along with an additional
     optimization that caches the writeback enabled status in
     "struct zswap_store_context" so that the memcg hierarchy walk to the root
     memcg is avoided if there are multiple compression errors in different
     batches of a large folio store.
   - Fixed the 32-bit build issue with mixed signed min(start +
     ZSWAP_MAX_BATCH_SIZE, nr_pages) by using unsigned types for start, end,
     nr_pages in zswap_store().
   - dlen comparisons with (int)PAGE_SIZE to avoid negative error codes being
     promoted to unsigned int and flagging spurious WARN_ON_ONCE() and
     over-writing sg->length with -EINVAL.
   - Made the zswap_compress() error handling more resilient to cover different
     end-cases, with full backward compatibility with mainline: Thanks Sashiko
     for the amazing analysis here!
     - Early crypto_acomp_compress() error returns without updating sg->length.
     - What happens when crypto_acomp_compress() returns a request-level error
       without writing negative error codes into dst_sg[i].length.
     - Error accounting with batching meets/exceeds the existing code's
       accounting accuracy.
   - More resilient code in zswap_compress() so as to work with current hardware
     drivers: set dst sg->length to PAGE_SIZE, mark SG end to terminate the
     dst_sg.

5) Addressed Yosry's comments:
   - Changed ZSWAP_MAX_COMPR_LENGTH_SHIFT to
     ZSWAP_COMPRESSED_LENGTH_BITS. Dropped the BUILD_BUG_ON() associated with
     this.
   - Dropped the anonymous struct in struct zswap_entry.
   - Function definition stays on one line as long as we stay below 100:
     zswap_entries_cache_free_batch(struct zswap_entry **entries, u8 nr_entries)
   - Drop reference to "batching and non-batching compressors" in zswap_store()
     comment.


Changes since v4:
=================
1) Validated zswap_store() bpftrace latency gains, co-related to high level
   Sys time metrics without/with zswap shrinker, for unmodified usemem30 and for
   usemem30 reading the Silesia dataset. All experiments were done under 100%
   over-commit, except usemem30 Silesia with shrinker=Y, which was run at 50%
   over-commit.
2) Rebased to mm-unstable as of 11-30-2026, commit cee8d70a6bb5.
3) Addressed Nhat's code review comments:
   - Fixed "nid" description in struct zswap_entry comment header.
   - Separate patch to obtain folio's zswap writeback enabled status once, and
     pass it to zswap_store_page()/zswap_compress() to minimize compute overhead
     for large folios.
   - Drop "gfp" parameter to zswap_entries_cache_alloc_batch(), use GFP_KERNEL
     directly when calling kmem_cache_alloc_bulk().
   - Delete obj_cgroup_charge_zswap().
   - Added comment in zswap_tree_stores() error handling path, explaining local
     cleanup vs. batch-level cleanup happening in zswap_store().
4) Addressed Sashiko's comment on batch compression checks needing fix to cast
   sg->length to int before checking (int)sg->length >= PAGE_SIZE, to
   disambiguate between an error code and a real case of an invalid compress
   length in error stats.
5) Incorporated Herbert's suggestion to add the high-level API guards inside the
   crypto compression/decompression routines.


Changes since v3:
=================
1) Rebased to latest mm-unstable as of 11-17-2026, commit 866f761fd414.

2) Sashiko's v3 code review comments addressed in v4:

   - Patch 7:
     - Modified obj_cgroup_charge_zswap() to call obj_cgroup_charge_zswap_many()
       to avoid the charging code duplication.
     - memcontrol.c: Added a stub for obj_cgroup_get_many() in the #else section
       of the #ifdef CONFIG_MEMCG block.
     - We skip the incompressible page updates in zswap_tree_stores() and
       obj_cgroup_charge_zswap_many() if the nr_incomp_pages is 0.

  - Patch 8:
    - Clamp nr_batch_pages to zc->nr_pages - batch_start on each
      iteration over zc->nr_pages in zswap_compress(). Calculate slen
      accordingly, before proceeding to use slen for the subsequent crypto()
      API calls.
    - In the post-crypto_acomp_compress() !wb_enabled block that checks for
      negative errors codes in sg->length, cast sg->length to (int) before
      checking for sg->length <= 0.

3) Gathered high-level metrics (Sys time, throughput) as suggested by Yosry.


Changes since v2:
=================

Resolved v2 code review issues highlighted by Sashiko. Baseline mm-unstable as
of 10-25-2026, commit a2abad0d7f45.

1) Patch 3:
  - Re-wrote the fast path conditional to be !acomp_is_async(tfm) instead of
    !acomp_req_on_stack(req).
  - Moved the state-flag changes from acomp_save_req() back to
    acomp_virt_to_sg().

2) Patch 4:
  - Replaced the ambiguous use of "cra_flags & CRYPTO_ALG_TYPE_ACOMPRESS" with
    directly checkinf for "cra_type == &crypto_acomp_type" to detect an
    acomp_alg.

3) Patch 5:
  - Fixed the off-by-one bitfield width by modifying
    ZSWAP_MAX_COMPR_LENGTH_SHIFT to 19U and the build time assertion check for
    BUILD_BUG_ON(ZSWAP_MAX_COMPR_LENGTH_SHIFT <= PAGE_SHIFT)).

4) Patch 6:
  - Moved the "u8 compr_batch_size" to struct zswap_comp_ctx, which is
    per-CPU to address the "unsynchronized write to pool->compr_batch_size on
    CPU hotplug" issue Sashiko highlighted.

5) Patch 7:
  - The special casing for comp_ret=0 with dlen == PAGE_SIZE (among other
    end-cases) when writeback is disabled, is replicated in the batched
    version of zswap_compress() as well.

6) Patch 8:
  - Added obj_cgroup_charge_zswap_many() to correctly account for MEMCG_ZSWAP*
    counters with bulk-charging total compressed bytes to zswap.
  - Resolved zsmalloc() handles leak issue in case of compress batch failures
    in zswap_update_entries().
  - Deleted zswap_pool_get().


Changes since v1:
=================
1) Rebased to mm-unstable as of 10-25-2026, commit a2abad0d7f45.

2) Addressed Herbert's comments on checking for the req->unit_size being equal
   to the req->slen to identify singleton acomp_reqs and to quickly
   short-circuit with setting the dst SG list length instead of going through
   the request chaining flow. Further, the most common code path is the very
   first check, with the short-circuit, in crypto_acomp_compress().
   
3) Addressed Yosry's comments wrt:
   - struct zswap_entry "length" field build-time assertion to have sufficient
     bit-fields for the architecture's PAGE_SIZE.
   - Use kmem_cache_alloc() instead of kmem_cache_alloc_node() in
     zswap_entry_cache_alloc().

4) Established a reliable and accurate performance validation methodology, based
   on Yosry's comments.

5) Refactored the sub-components of zswap_store_pages() where each routine
   processes a batch. The new zswap_account_stores() gets refs, updates
   statistics and charges cgroup for the batch, rather than for a page at a
   time. zswap_store_pages() is more readable and maintainable. This batching
   framework can be immediately useful for implementing more ideas such as SLUB
   bulk allocation of compressed data, reclaiming a batch of folios from
   shrink_folio_list(), etc.


Changes since [1]:
==================
1) Better cacheline placement of struct zswap_pool and struct zswap_entry
   members for temporal memory access efficiency in zswap store/load hot paths,
   while minimizing holes.

2) Refactored the core compression batching functionality to a separate
   __zswap_compress() function, which is called by zswap_compress(), as per
   Nhat's and Yosry's comments. Hopefully this helps explain the outer "store
   batching" zswap_compress() vis-a-vis the inner "compress batching"
   __zswap_compress() distinction.

3) The acomp_ctx is locked once and is passed to the routine that compresses a
   batch, per the algorithm's batch-size. Similarly, the folio's node id and
   writeback_enabled status are computed once and passed to the routines that
   implement the different store functionalities, to save latency by avoid
   localized recomputes of information that doesn't change.

4) Moved the folio node id being stored in zswap_entry to a separate patch, per
   Yosry's comment.

5) Addressed the kunmap_local() issue flagged by Jixin He in the
   IS_ERR_VALUE(handle) error path
   (https://patchwork.kernel.org/comment/27095925) - thanks!

6) Moved comments inline, per Yosry's suggestions.


Thanks,
Kanchana



Kanchana P. Sridhar (10):
  mm: zswap: Iterate over all NUMA nodes in shrink_memcg()
  mm: zswap: Store the folio's node id in the zswap_entry
  mm: zswap: Store large folios in batches
  mm: zswap: Batched objcg charging/referencing and pool referencing
  mm: zswap: Batched entry initialization and xarray stores
  crypto: acomp - Define a unit_size in struct acomp_req to enable
    batching mm: zswap: Set the unit size for zswap's compression
    request to PAGE_SIZE
  crypto: acomp - Add bit to indicate segmentation support
  crypto: acomp - Add trivial segmentation wrapper
  crypto: acomp - Add API to get a compression algorithm's batch-size
  mm: zswap: Batched zswap_compress() for storing large folios in
    batches

 crypto/acompress.c                  |  81 ++-
 include/crypto/acompress.h          |  79 ++-
 include/crypto/algapi.h             |   5 +
 include/crypto/internal/acompress.h |  11 +-
 include/linux/crypto.h              |   5 +-
 include/linux/memcontrol.h          |  15 +-
 mm/memcontrol.c                     |  29 +-
 mm/zswap.c                          | 734 +++++++++++++++++++++-------
 8 files changed, 772 insertions(+), 187 deletions(-)

-- 
2.39.5


