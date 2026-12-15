Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87233606A322
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vy+W4jJu
Received: by kanga.kvack.org (Postfix)
	id F3DC96B05BE; Tue, 15 Dec 2026 03:42:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC8F86B05BF; Tue, 15 Dec 2026 03:42:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB7146B05C0; Tue, 15 Dec 2026 03:42:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B0EF96B05BE
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:42:40 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3BDEAA0E87
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:40 +0000 (UTC)
X-FDA: 85545576480.06.96BA8DC
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	by imf23.hostedemail.com (Postfix) with ESMTP id 526B514000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:38 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vy+W4jJu;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.50 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324158;
	b=guFHbLLILJzseQemQwl9lHopHkyVhtkVp3QHOvkcSr+BN4kyPGcUHVvDP3SuDlyNB8bu6c
	dXUps8lEeDTPCS466UUAIRQsdNHAaDMH5INO/2SEKkBUmQNvzu0L5hcxHo6eE4/YHIEBRv
	kD80pbSDoa2aAwGf6TX7avAnqkTjc/I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324158;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dZ7BwNGJgsUvKZdsDNd0RAiFabw7J8lrUXEmJz6CxLw=;
	b=I0WoTJwhDNiUn2BqxE8iPDooZGUMRYwfzz5byk9qK72hI7Ska8g2QMCablOv56l0XzrYVH
	ltzV89Xn3pzisvurg7nywQHBC9RcKaFY+g6GUtUgT9iqBEunYqEprZiliyECcImeTbu50S
	IwVMPicGmTSeFDtRQAxgKSeRfqwLWpo=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vy+W4jJu;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.50 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2af4c8d00so931323c88.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324157; x=1797928957; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dZ7BwNGJgsUvKZdsDNd0RAiFabw7J8lrUXEmJz6CxLw=;
        b=vy+W4jJuKxWtFk8g9QgI2HhobPhF954zDgt1CMYy5wd9qsqtxcEz9PojBiQe4c8zqe
         e4tlExJNoiazFd1CXkNzMQrEwfwxWBsuyvK8hoKreZdpffwzkuRWsnwSaDR0ujMV7MrU
         cmxUIhB2AQwxbwBeefXxGorb8jv+gNPfbe9fnBPZ58amU5ZooPKXNSsY1casHO6iMLj+
         OA8hM9Eg9PlF4WFmQEl6jioMqsjt9HGNgsBK1LgPZZqoZax8fh45+gvVjGoPJwzgcFV0
         z6z/6dM8xPqryDNHwK1aK4YEKeREac3XIMJUnNe7XpJ8wCTUHfEZh8hhgJGKqlj/GudQ
         sH7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324157; x=1797928957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dZ7BwNGJgsUvKZdsDNd0RAiFabw7J8lrUXEmJz6CxLw=;
        b=i4GgZC/icJv4lwvWi4C/Tq4MNZMDI2GdJLaf7uX2cD1SN/dxx5rmBn5bXY4z84wlk/
         pZWDpcO/XILF2us950jDEvIHkt8J7lzRgr9zk9eYuS/MxTAbvzGAbeIuCtsC3u6GoP2w
         hfjlQvDafYOAV1X/3e98U7DkPokU5j6955UdJQNkVrBFwWLp4kRTg597LjCjVOCGXyav
         7Am1RDTlZOQ6Tp4sc6kzXwLb1C8Lw2H72l3FE26brXEsv2QAVmmak9vVp5q/DMlV27AC
         +Ki9ngBpGiUhesucBsSSsJN9MEq02YF0jx7S/8T4lLHUtBgx+dWOl/KjHvshMsdB2AD4
         0seg==
X-Forwarded-Encrypted: i=1; AL+hErEDbpGRcjijhbEtPnEhSoW3UwMIyHfzxPQlrfswq3PicFgL8rmIcIeCRj91VkXtOaGIXQU2Puuu/w==@kvack.org
X-Gm-Message-State: APuU4Z9jY1fBJuKDE5BghImqJ0aPONMCCAZ75rR7qdYIVGlNFCQqgWcf
	dGXn7oqdUHjgnpvlc3/fzQ0+Ssa5lSeBSaXsFOow+ENDzfzKDuHLnrM0
X-Gm-Gg: AZFdTZeY3RaYZcCuyd4xxT0P5iJFhzBtFCqC3N0bF2mGBope0Pt1XmcEVuEklbk3Kfz
	RCaa7CbexroVDyJuo2LEgYFPdnIaCkgi75LwyWYVsJEzRq1RnU7e7IsCqwQ9eDfvbq1UwPyjs0F
	YUfxlT6LOZ96Lr+E3WPTR5QEARQmbF6msdfnvjmTlslA0uXtmrddNc2VLkkLHU4aoj8UnxxYoAD
	VzQMEtS9vIAFl2T1RQq2m/KzCaHlvp9g0XDEvjPRqh2J5PGrWhn/TeY7T396aLds4yq5MkE12Fz
	Uqa6ajT2p9woilu8LtsfnIOZeVaDeV0IArhA9FmUz9/gbvk0RVDEGL0CRGm1WP6M+goQk32uECW
	v0/6rZWt/waA5yKRvyLJl4iQy8ScUbQzVJM9EBMoYt3qJqdQT8omGHqysQaFCRSW4XYCGBiUCW1
	A9IyU6KmIByDXQscB9H1+xgwwEBLojXzH1cEhrkvhp8IMeapxmP3MsULy0R5KbWQC6+birqkiSF
	IiPqNo/oj0BGot8/YNmcFN8lUvm4ChN7bR6pQpwhZueBiIJKBZB0jZmT9qYyu7be+JNQVd7lz35
	6pZ8i/8beiZLRhDgU4uhmdONZFwrd2yEqlQH5OHfyA==
X-Received: by 2002:a05:701a:cc20:20b0:190:8f72:445e with SMTP id a92af1059eb24-1b6252eaae7mr7403993c88.11.1797324156853;
        Tue, 15 Dec 2026 00:42:36 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:36 -0800 (PST)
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
	senozhatsky@chromium.org
Subject: [PATCH v7 10/10] mm: zswap: Batched zswap_compress() for storing large folios in batches
Date: Tue, 15 Dec 2026 00:42:16 -0800
Message-Id: <20261215084216.426-11-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 526B514000B
X-Stat-Signature: 49beguaefux1ze6ujmmu54igjcwiem85
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797324158-714686
X-HE-Meta: U2FsdGVkX19KlIrAMB52Is/gOUw+PiDEmikbRsQhDAlLFC0hs0cWMckZMUzgj6bq1mlAzif8TdvSX0n3ae1t9apGMxklpo/3Jj9ooQ4TsOfhOvsNDqqO7OSI8Sm810bXhtg5Fi67AgodQ3QuImNNS7r3HaqVMsQCvovntWoUVd4zHXK9Oo7jSz14/I+/Yva0YRXwIlSpTBXnKEpukFm4d2liSMCQ0g9xo67swPKMk4mnMVztpy/Wm8qhe7hLENRoiEH6uZ6UAxCfr9BXdMhdC3bA2hkHKwIQvMHz2wpQ1e2s/VHTf4iWdk3ct2o4bOVm6mksbQFBAuef7P5EB1IMxkQ+jT2zzy+p9c/DC+yiBFr7pnO5FpdH1ZLakq7VAeQnZD7HX4TVFhnCOhpBImMxd3x2mhQG2BT4wgrN6zZ7mvGY8QbMGMjxygorXKViss9T75PczxscVE3sWMx/QlpLwZhbNvvkDleQLA43IC8DOtVjphzawSKFr7DPHgPWVt/CHGtVdq/vz5EQ5xSKAK5t3KDB6DCalzkUuxAG//wC5aQMr2ggeOE3r+Kvn5NuJlHy5qIK7Alv2YRRCQVHQP1PbMpng0Ypvc7b3KnRpSqjnRBg0WbbGVBICzuzl6ciGm3x4I2HSI87MmTxiD23dkO2JEhzZJM7OLpqWzWtCIFDzlO2ltkmtAzo8X9jeIngQe2nO+Tv2DY5Apmwn70whJbtlvMSxeaRg6OaeafC8q9iDH3oBQDzylUk8rclbTomA215a95cToubMcWHMxLRAG9mlU+WLio2Zyn5rppID8A7Xi4UZ6e3VldK5TLd/A7AN4S54TtOs5GuJqdzxbrtHklP0zlmpztzPuoGacp4LeI9vGQGTsq2+XRv1+aHStCu3YMsS5JBqMItVN1ayh5WRJtPzQk4orhFB6rslOGSR6bR1RdlGJ21ZbIYXNa85MSgvCpoiXSpWOEVMv5dK0x6XAm
 uvt9kpn5
 j/d6tzXEtrDBeQNJCGel+0/8JpO7VmKWp/9VDz8sEJN0cKdKHtbaDgXu68lc1PV5lHGBLbTIpg7hLJrt2uoIB6eBr7Id+oS47Y2fIeoSpiJsCOo2FYPxPtSXTptLoLJkSJ8RVe0QwpfuLcLndNW6v0ijpgS01AQU3C07eIQTD4BzAzC4eh+ePApXI8UAvZUypnBhYzaeWzip+Kj26DiZ7HE6GygOAUhYQwQtyL3gh+s7z8yxAQHtvmXNrEhWPRdXygHwM7Yaw9tOZS1QPrtP68T4e1cgqePgCticai2j+KgEONUPrOti8DOt9Gqi+Ob+4uVLqjRSDzqc1tGWBD13Qx1ytymzqJh9U1lXcIkTHcvCpEQdY+c6GpIm4y2j3zhzOM63Kt8Q5bS4yoNNubiahRS4n1mjCjSK+Rt1nhzDD8jWFhwlb5uHqQrbzl/+0JXEhnlEexPoTQupnp1hXmCiVWdlXB9NdhXSd1RBei3pKe/ItkBeCcAnmsgCRUwLA8YsPD3Tek5Ix2gZQIr3l6REth2aZV2GTwxTH7BuvOWIHGGDL/IMyvF4v76PkI5z4yH0Q+iTXj6OSSy0UKCTza58OcR2XxyNQBFfKjfoHfWaMbcb0i/63cisZ1dGMn7JcaZ5SRTPWKn6pCXjtrXJNdRcDcmCYcvyROIHH9hxMabRqWq2t8NN7dbuFtbCAy2oAaRu2mXJUIFXGjE7zrYxdJb8I+b8t5i+Cfxt8sfDgAjyoFnBY6tKLPOV7zG0FRRS8LM/TU6e5L0bW/CRdpzriDFHLbtNvNAivhSCV2ohZNZC1vcJQnygr1LTpeZdfKCFHSxTtsbQDxnSNDnP3pF65ch/fehAPIRukvIcTAfMOnMo2/I9JHZuqrpVZY/1uiffPHaZ39IzbChJHM3XbQYOlhqV/2NWWBM9ygtGOWxqWP3c2okLrbok=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A new batching implementation of zswap_compress() is provided for
compressors that do and do not support batching. This completes the
transformation of zswap_store_pages() to function at the level of a
batch of pages, rather than at the level of a single page in a large
folio.

The vectorized implementation of calling the earlier zswap_compress()
sequentially, one page at a time in zswap_store_pages(), is replaced
with this new version of zswap_compress() that accepts multiple pages to
compress as a batch.

When the crypto_acomp is used to set up the per-CPU acomp_ctx
during CPU onlining, the compressor's batch_size is obtained by calling:

  crypto_acomp_batch_size(acomp_ctx->acomp)

This is bounded by ZSWAP_MAX_BATCH_SIZE to limit the memory
overhead and to reflect the store batch constraint of max # of pages in
a batch. The clamped batch_size is stored in the per-CPU
acomp_ctx->comp.compr_batch_size.

As noted in previous commits in this series, ZSWAP_MAX_BATCH_SIZE
per-CPU compression buffers are available for sequential and batching
compression algorithms.

Regardless of compression batching, we always process large folios in
batches of ZSWAP_MAX_BATCH_SIZE.

If the compressor does not support batching, each page in the batch is
compressed sequentially. For batching compressors, up to
acomp_ctx->comp.compr_batch_size pages in the batch are compressed per
call to crypto_acomp_compress().

The batching implementation of zswap_compress() is broken into two
phases. The first phase calls crypto_acomp_compress() until all pages in
the batch have been compressed. If there is a compression error, the
folio's memcg's zswap writeback enabled status is queried and cached in
"struct zswap_store_context", which avoids costly memcg hierarchy
traversals in case of compression errors in subsequent batches, if the
folio is indeed writeback enabled. All existing error handling
functionality is preserved when processing a compress batch's errors.

When the first phase finishes, the compressed buffers and compressed
lengths for the batch are available in the acomp_ctx->comp.sg_table->sgl
scatterlists.

In the second phase of zswap_compress(), a new zswap_update_entries()
iterates through the (up to) ZSWAP_MAX_BATCH_SIZE SG lists in
acomp_ctx->comp.sg_table->sgl, allocates zsmalloc memory and copies all
compressed buffers to the compressed pool.

A significant zswap architectural change is that the batched
zswap_compress() incorporates Herbert's suggestion for SG lists to
represent the batch's inputs/outputs to interface with the crypto API
[1].

The introduction of zswap_update_entries() presents an opportunity to
optimize the task of storing a batch of compressed buffers. Subsequent
RFC patch series will be submitted to optimize this phase by replacing
zsmalloc with the SLUB allocator to improve zswap_store()/zswap_load()
latencies.

The batching framework introduced in this series improves zswap_store()
latency considerably, under stringent memory over-commit at scale, using
the real-world representative Silesia compression dataset, as the
performance testing data below demonstrates.

Performance validation methodology:
===================================
Validation was done with ZSTD as the zswap compressor, with mm-unstable
as of 12-12-2026 (Baseline: commit 596355856fa1) and with this patch
series.

These settings were used to minimize variation:

 - All cores were fixed to run at 2.4GHz with "performance" scaling
   governor.
 - Turbo boost was disabled.
 - CPU power-saving C-states restricted with:

     GRUB_CMDLINE_LINUX_DEFAULT="intel_idle.max_cstate=1 processor.max_cstate=1"

 After booting into each kernel:

  1) Enable PMD mTHP (only).

  2) Constrain the cgroup's memory.high.

  3) Run 2 warm-up iterations of usemem30 with Silesia. Don't use this
     data for benchmarking since sys time typically skews higher for
     initial runs.

  4) Next, run 10 benchmarking iterations of usemem30 with Silesia:
     - Log these high-level metrics: Sys time and individual usemem
       throughput.

  5) Benchmark summary data includes Sys time and Throughput components
     from the 10 iterations of usemem30:

     - Total Samples
     - Mean Value
     - Std Deviation
     - CoV (Variance): Coefficient of variation (relative standard
       deviation) measures spread relative to the mean rather than
       statistical variance.

 All experiments were run without the zswap shrinker enabled, and with
 default vm.swappiness of 60. An LLM was used to help generate the
 benchmarking and data processing scripts.

 Validation platform:
 --------------------
 Intel Xeon Sapphire Rapids bare-metal instance with:
 - 48 physical cores
 - 190G RAM
 - 200G SWAP disk partition

Performance validation with ZSTD on Intel Sapphire Rapids:
==========================================================
 100% memory over-commit, 2048kB mTHP enabled.
 =============================================
 Workload: 30 concurrent usemem processes, each allocates 6G, and copies
 the Silesia dataset into the allocated memory.

 The original usemem creates synthetic data, which compresses to one
 size uniformly, which is not representative of real world workloads. To
 study how zswap compress batching works in realistic scenarios,
 benchmarking was done with a locally modified version of usemem that
 does the following if a --read-silesia option is set: it reads the
 combined Silesia compression dataset [2], which is ~202.12 MiB. After
 each of the 30 usemem processes allocates 6G, it fills the allocated
 bytes with copies of the Silesia dataset. Hence, we get realistic data
 being compressed/swapped out and swapped in. This helps to quantify the
 realistic performance benefit of zswap compress batching at scale.

usemem30 with Silesia dataset at 100% over-commit:
  usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g
  Cgroup memory.high: 90G
  zswap max_pool_percent: 50%
  zswap compressor: ZSTD
  mTHP enabled: 2048kB

                         before          after
 ----------------------------------------------
 Workload metrics (Average across 10 iterations):

 Sys time (sec)      3,710.4901     3,698.1512
 CoV Sys time             0.69%	         0.67%
 Throughput (KB/s)       63,705	        63,815
 CoV Throughput           0.86%	         0.80%
 zswap_store()       2,265.9400	    2,262.5814
   aggregate
   latency (sec)
 CoV zswap_store()        0.03%          0.03%
   latency

 zswap_store() latency distribution - PMD folios:
 Average (us)        15,850.314     15,772.051
 p50 (us)            16,713.317	    16,638.863
 p95 (us)            20,199.495	    20,106.987
 p99 (us)            20,543.885	    20,442.296
 Calls                  922,607	       922,600

 zswap_store() latency distribution - 4K folios:
 Average (us)            29.203         29.345
 p50 (us)                29.114	        29.283
 p95 (us)                31.709	        31.817
 p99 (us)                33.509	        33.642
 Calls              275,170,246	   275,162,578

 Note:
   zswap_store() bpftrace latency runs were done separately, so as to
   not allow bpftrace overhead to skew workload level metrics
   (Sys time/Throughput).

 CoV (Variance):
   Coefficient of variation (relative standard deviation) measures
   spread relative to the mean rather than statistical variance.

Conclusions:
============
 The v7 data demonstrates how the low-level zswap_store() bptrace
 latency savings posted in earlier versions translate to performance
 improvements at the system level and workload level. Performance
 validation is done at scale with 30 concurrent usemem processes, with
 Sys time and Throughput being the key high-level metrics.

 The immediate benefit of zswap compress batching is saving CPU compute
 cycles, that can imply lower power consumption and existing kernel
 optimizations with reduced CPU compute cycles spent in critical
 paths. This patch-series delivers modest throughput improvements.

 As other kernel components related to mTHP become more efficient, the
 net realized performance benefit can only be better with this
 patch-series than without, given the significant Sys time reduction
 with zswap store and compress batching, when compressing the Silesia
 compression data corpus that is representative of real-world
 workloads.

 The batching framework established in this series allows us to make
 locking and bulk-processing improvements in each stage of
 zswap_store(). One of the ideas that has shown very promising results
 is to replace zsmalloc with SLUB compressed caches and an RFC will be
 submitted separately for this idea, that directly optimizes
 zswap_update_entries(), where compressed buffers can be binned based on
 size and bulk allocated from SLUB.

 The speedup with zswap store batching of large folios has a propelling
 effect on other parts of mm, especially, by enabling large folios to be
 swapped out without splitting, as the higher-order folio vmstat data
 shows. This enables other mm components that are optimized for large
 folios, such as munmap(), folio refcounts/mapcounts updates, PTE
 invalidation upon freeing memory, zswap_invalidate(); which benefit
 from xarray offsets/range continuity. As a result, subsequent large
 folio swapouts are more likely to find contiguous swap slots, there are
 fewer large folio splits during reclaim (as the v4 data with 1024kB
 mTHP demonstrates) and the cycle continues. This directly contributes
 to more memory over-commit opportunity.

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

[1]: https://lore.kernel.org/all/aJ7Fk6RpNc815Ivd@gondor.apana.org.au/T/#m99aea2ce3d284e6c5a3253061d97b08c4752a798
[2]: https://wanos.co/assets/silesia.tar

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 367 +++++++++++++++++++++++++++++++++++++++++------------
 1 file changed, 283 insertions(+), 84 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 26f08f143b6a..ddbab2f1d5a8 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -38,6 +38,7 @@
 #include <linux/xarray.h>
 #include <linux/list_lru.h>
 #include <linux/zsmalloc.h>
+#include <linux/prefetch.h>
 
 #include "swap.h"
 #include "internal.h"
@@ -149,10 +150,22 @@ struct zswap_acomp_req {
 	struct mutex mutex;
 };
 
-/* The compression mutex also protects the output buffer. */
+/*
+ * The compression mutex also protects the output buffer(s).
+ *
+ * @compr_batch_size: The max batch size of the compression algorithm,
+ *                    bounded by ZSWAP_MAX_BATCH_SIZE.
+ *
+ * @sgl: Array of ZSWAP_MAX_BATCH_SIZE scatterlists for batch compression.
+ *       As part of the zswap_pool's per-CPU "struct crypto_acomp_ctx", each
+ *       scatterlist in @sgl is statically mapped to the dst @buffers at pool
+ *       creation time for fast per-CPU processing of batch compressed data.
+ */
 struct zswap_comp_ctx {
 	struct zswap_acomp_req areq;
-	u8 *buffer;
+	u8 compr_batch_size;
+	struct scatterlist sgl[ZSWAP_MAX_BATCH_SIZE];
+	u8 *buffers[ZSWAP_MAX_BATCH_SIZE];
 };
 
 /* Separate requests, so that decompression does not wait for compression. */
@@ -235,6 +248,9 @@ struct zswap_store_context {
 	unsigned long folio_start;
 	int nid;
 	u8 nr_pages;
+	bool wb_enabled;
+	struct zswap_comp_ctx *comp_ctx;
+	struct zs_pool *zs_pool;
 	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
 };
 
@@ -296,6 +312,8 @@ static void __zswap_pool_empty(struct percpu_ref *ref);
 
 static void acomp_ctx_free(struct crypto_acomp_ctx *acomp_ctx)
 {
+	u8 i;
+
 	if (!acomp_ctx)
 		return;
 
@@ -314,8 +332,12 @@ static void acomp_ctx_free(struct crypto_acomp_ctx *acomp_ctx)
 
 	acomp_ctx->acomp = NULL;
 
-	kfree(acomp_ctx->comp.buffer);
-	acomp_ctx->comp.buffer = NULL;
+	for (i = 0; i < ZSWAP_MAX_BATCH_SIZE; ++i) {
+		kfree(acomp_ctx->comp.buffers[i]);
+		acomp_ctx->comp.buffers[i] = NULL;
+	}
+
+	acomp_ctx->comp.compr_batch_size = 0;
 }
 
 static struct zswap_pool *zswap_pool_create(char *compressor)
@@ -871,7 +893,9 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 {
 	struct zswap_pool *pool = hlist_entry(node, struct zswap_pool, node);
 	struct crypto_acomp_ctx *acomp_ctx = per_cpu_ptr(pool->acomp_ctx, cpu);
+	int nid = cpu_to_node(cpu);
 	int ret = -ENOMEM;
+	u8 i;
 
 	/*
 	 * To handle cases where the CPU goes through online-offline-online
@@ -882,15 +906,11 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 		return 0;
 	}
 
-	acomp_ctx->comp.buffer = kmalloc_node(PAGE_SIZE, GFP_KERNEL, cpu_to_node(cpu));
-	if (!acomp_ctx->comp.buffer)
-		return ret;
-
 	/*
 	 * In case of an error, crypto_alloc_acomp_node() returns an
 	 * error pointer, never NULL.
 	 */
-	acomp_ctx->acomp = crypto_alloc_acomp_node(pool->tfm_name, 0, 0, cpu_to_node(cpu));
+	acomp_ctx->acomp = crypto_alloc_acomp_node(pool->tfm_name, 0, 0, nid);
 	if (IS_ERR(acomp_ctx->acomp)) {
 		pr_err("could not alloc crypto acomp %s : %pe\n",
 				pool->tfm_name, acomp_ctx->acomp);
@@ -898,10 +918,37 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 		goto fail;
 	}
 
+	/*
+	 * Constrain the crypto algorithm's batch size by ZSWAP_MAX_BATCH_SIZE,
+	 * store this in the per-CPU zswap_comp_ctx's @compr_batch_size.
+	 */
+	acomp_ctx->comp.compr_batch_size = min(ZSWAP_MAX_BATCH_SIZE,
+					       crypto_acomp_batch_size(acomp_ctx->acomp));
+
 	ret = zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->acomp);
 	if (ret)
 		goto req_fail;
 
+	/*
+	 * Allocate ZSWAP_MAX_BATCH_SIZE dst buffers for all compressors.
+	 */
+	for (i = 0; i < ZSWAP_MAX_BATCH_SIZE; ++i) {
+		acomp_ctx->comp.buffers[i] = kmalloc_node(PAGE_SIZE, GFP_KERNEL, nid);
+		if (!acomp_ctx->comp.buffers[i]) {
+			ret = -ENOMEM;
+			goto fail;
+		}
+	}
+
+	sg_init_table(acomp_ctx->comp.sgl, ZSWAP_MAX_BATCH_SIZE);
+
+	/*
+	 * Statically map the per-CPU destination buffers to the per-CPU
+	 * SG lists; crucial for performance.
+	 */
+	for (i = 0; i < ZSWAP_MAX_BATCH_SIZE; ++i)
+		sg_set_buf(&acomp_ctx->comp.sgl[i], acomp_ctx->comp.buffers[i], PAGE_SIZE);
+
 	/* Skip the per-CPU request when decompression can use the stack. */
 	if (acomp_is_async(acomp_ctx->acomp)) {
 		ret = zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp);
@@ -918,88 +965,228 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 	return ret;
 }
 
-static bool zswap_compress(struct folio *folio, long index,
-			   struct zswap_entry *entry, struct zswap_pool *pool)
+/*
+ * zswap_update_entries() is called only when all pages in a store batch have
+ * been successfully compressed (subsumes the writeback_enabled fallback in case
+ * of compress errors). The only error that can occur in this phase is zs_malloc
+ * allocation failure, upon which an error status is returned to
+ * zswap_store_pages().
+ */
+static inline bool zswap_update_entries(struct zswap_store_context *zc)
 {
-	struct zswap_comp_ctx *comp_ctx;
-	struct scatterlist input, output;
-	int comp_ret = 0, alloc_ret = 0;
-	unsigned int dlen = PAGE_SIZE;
-	gfp_t gfp;
-	u8 *dst;
-	bool mapped = false;
+	gfp_t gfp = GFP_NOWAIT | __GFP_NORETRY | __GFP_HIGHMEM | __GFP_MOVABLE;
+	struct zswap_entry *entry;
+	struct scatterlist *sg;
+	unsigned int dlen;
+	u8 batch_iter;
+	u8 *buf;
+	int err;
+
+	/* Caller should ensure that each dst sg->length is > 0. */
+	for (batch_iter = 0; batch_iter < zc->nr_pages; ++batch_iter) {
+		sg = &zc->comp_ctx->sgl[batch_iter];
+		entry = zc->entries[batch_iter];
+		dlen = sg->length;
+
+		prefetchw(entry);
+
+		if (unlikely(dlen == PAGE_SIZE)) {
+			buf = kmap_local_folio(zc->folio,
+					(zc->folio_start + batch_iter) * PAGE_SIZE);
+			err = zs_store(zc->zs_pool, &entry->handle, buf, dlen, gfp, entry->nid);
+			kunmap_local(buf);
+		} else {
+			buf = zc->comp_ctx->buffers[batch_iter];
+			err = zs_store(zc->zs_pool, &entry->handle, buf, dlen, gfp, entry->nid);
+		}
 
-	comp_ctx = &raw_cpu_ptr(pool->acomp_ctx)->comp;
-	mutex_lock(&comp_ctx->areq.mutex);
+		if (unlikely(err)) {
+			if (err == -ENOSPC)
+				zswap_reject_compress_poor++;
+			else
+				zswap_reject_alloc_fail++;
 
-	dst = comp_ctx->buffer;
-	sg_init_table(&input, 1);
-	sg_set_folio(&input, folio, PAGE_SIZE, index * PAGE_SIZE);
+			return false;
+		}
 
-	sg_init_one(&output, dst, PAGE_SIZE);
-	acomp_request_set_params(comp_ctx->areq.req, &input, &output,
-				 PAGE_SIZE, dlen);
+		entry->length = dlen;
+	}
+
+	return true;
+}
+
+/*
+ * zswap_compress() batching implementation for sequential and batching
+ * compressors.
+ *
+ * Description:
+ * ============
+ * Compress multiple @zc->nr_pages in @zc->folio starting from the
+ * @zc->folio_start index in batches of @nr_batch_pages; the latter
+ * representing the lesser of the @zc->nr_pages to be batch compressed and the
+ * compressor's batch size.
+ *
+ * @zc->nr_pages can be in (1, ZSWAP_MAX_BATCH_SIZE] even if the compressor does
+ * not support batching.
+ *
+ * If @nr_batch_pages is 1, each page is compressed sequentially.
+ *
+ * If @nr_batch_pages is > 1, the compressor may use batching to optimize
+ * compression.
+ *
+ * In all cases, the store processing that needs to happen post-compression
+ * occurs in batches of @zc->nr_pages. Error handling is minimal, mostly to
+ * update zswap statistics, with catch-all cleanup for the batch occuring in the
+ * @store_pages_failed label in zswap_store_pages().
+ */
+static bool zswap_compress(struct zswap_store_context *zc)
+{
+	u8 nr_batch_pages, batch_start, comp_batch_iter;
+	struct scatterlist *sg, *dst_sg;
+	bool dlen_err, last_sg;
+	unsigned int slen;
+	int err, dlen;
 
 	/*
-	 * it maybe looks a little bit silly that we send an asynchronous request,
-	 * then wait for its completion synchronously. This makes the process look
-	 * synchronous in fact.
-	 * Theoretically, acomp supports users send multiple acomp requests in one
-	 * acomp instance, then get those requests done simultaneously. but in this
-	 * case, zswap actually does store and load page by page, there is no
-	 * existing method to send the second page before the first page is done
-	 * in one thread doing zswap.
-	 * but in different threads running on different cpu, we have different
-	 * acomp instance, and compression and decompression use separate
-	 * requests, so multiple threads can do (de)compression in parallel.
+	 * @nr_batch_pages is constrained by the per-CPU comp_ctx's compressor
+	 * batch size and the @zc->nr_pages in this store batch.
 	 */
-	comp_ret = crypto_wait_req(crypto_acomp_compress(comp_ctx->areq.req),
-				   &comp_ctx->areq.wait);
-	dlen = comp_ctx->areq.req->dlen;
-	if (!comp_ret) {
-		if (dlen == PAGE_SIZE)
-			comp_ret = -ENOSPC;
-		else if (WARN_ON_ONCE(!dlen || dlen > PAGE_SIZE))
-			comp_ret = -EINVAL;
-	}
+	nr_batch_pages = min(zc->comp_ctx->compr_batch_size, zc->nr_pages);
 
 	/*
-	 * If a page cannot be compressed into a size smaller than PAGE_SIZE,
-	 * save the content as is without a compression, to keep the LRU order
-	 * of writebacks.  If writeback is disabled, reject the page since it
-	 * only adds metadata overhead.  swap_writeout() will put the page back
-	 * to the active LRU list in the case.
+	 * Compress the @nr_pages in @folio starting at index @folio_start
+	 * in batches of @nr_batch_pages.
 	 */
-	if (comp_ret) {
-		if (!folio_memcg_zswap_writeback_enabled(folio))
-			goto unlock;
+	for (batch_start = 0; batch_start < zc->nr_pages;
+	     batch_start += nr_batch_pages) {
+		/*
+		 * Clamp the last iteration's batch size if the compressor's
+		 * batch_size does not evenly divide @zc->nr_pages.
+		 * @slen indicates the total source length bytes for
+		 * @nr_batch_pages.
+		 */
+		nr_batch_pages = min(nr_batch_pages, zc->nr_pages - batch_start);
+		slen = nr_batch_pages * PAGE_SIZE;
 
-		comp_ret = 0;
-		dlen = PAGE_SIZE;
-		dst = kmap_local_folio(folio, index * PAGE_SIZE);
-		mapped = true;
+		/*
+		 * Send @nr_batch_pages to crypto_acomp for compression:
+		 *
+		 * These pages are in @zc->folio's range of indices in the
+		 * interval:
+		 *     [@zc->folio_start + @batch_start,
+		 *      @zc->folio_start + @batch_start + @nr_batch_pages).
+		 *
+		 * The source folio pages in the batch are directly submitted to
+		 * crypto_acomp via acomp_request_set_src_folio().
+		 */
+		acomp_request_set_src_folio(zc->comp_ctx->areq.req, zc->folio,
+				(zc->folio_start + batch_start) * PAGE_SIZE,
+				slen);
+
+		dst_sg = &zc->comp_ctx->sgl[batch_start];
+		for (comp_batch_iter = 0; comp_batch_iter < nr_batch_pages; ++comp_batch_iter)
+			dst_sg[comp_batch_iter].length = PAGE_SIZE;
+
+		last_sg = (batch_start + nr_batch_pages == ZSWAP_MAX_BATCH_SIZE);
+		sg_mark_end(dst_sg + nr_batch_pages - 1);
+
+		/*
+		 * The per-CPU @zc->comp_ctx->sgl scatterlists are statically
+		 * mapped to the per-CPU dst @buffers at pool creation time.
+		 * There are ZSWAP_MAX_BATCH_SIZE per-CPU SG lists and dst
+		 * buffers allocated for all compressors.
+		 */
+		acomp_request_set_dst_sg(zc->comp_ctx->areq.req, dst_sg, slen);
+
+		err = crypto_wait_req(crypto_acomp_compress(zc->comp_ctx->areq.req),
+				      &zc->comp_ctx->areq.wait);
+
+		if (!last_sg)
+			sg_unmark_end(dst_sg + nr_batch_pages - 1);
+
+		dlen_err = false;
+		/*
+		 * For each output SG list in @zc->comp_ctx->sgl, the
+		 * @sg->length should be set to either the page's compressed
+		 * length (success), or its negative value compression error.
+		 */
+		for (comp_batch_iter = 0; comp_batch_iter < nr_batch_pages; ++comp_batch_iter) {
+			sg = &dst_sg[comp_batch_iter];
+			dlen = (int)sg->length;
+
+			if (likely(!err && dlen > 0 && dlen < (int)PAGE_SIZE))
+				continue;
+
+			if (dlen == (int)PAGE_SIZE)
+				dlen = -ENOSPC;
+			else if (WARN_ON_ONCE(!dlen || dlen > (int)PAGE_SIZE))
+				dlen = -EINVAL;
+
+			/*
+			 * If a page cannot be compressed into a size smaller
+			 * than PAGE_SIZE, save the content as is without a
+			 * compression, to keep the LRU order of writebacks.  If
+			 * writeback is disabled, reject the page since it only
+			 * adds metadata overhead. swap_writeout() will put the
+			 * page back to the active LRU list in the case.
+			 */
+			if (dlen < 0) {
+				if (!zc->wb_enabled) {
+					zc->wb_enabled = folio_memcg_zswap_writeback_enabled(zc->folio);
+					if (!zc->wb_enabled) {
+						if (!err)
+							sg->length = dlen;
+						goto compress_error;
+					}
+				}
+
+				dlen_err = true;
+				sg->length = PAGE_SIZE;
+			}
+		}
+
+		if (unlikely(err && !dlen_err))
+			goto compress_error;
 	}
 
-	gfp = GFP_NOWAIT | __GFP_NORETRY | __GFP_HIGHMEM | __GFP_MOVABLE;
-	alloc_ret = zs_store(pool->zs_pool, &entry->handle, dst, dlen, gfp,
-			     folio_nid(folio));
-	if (alloc_ret)
-		goto unlock;
+	return zswap_update_entries(zc);
 
-	entry->length = dlen;
+compress_error:
+	/*
+	 * When zswap writeback is not enabled for @zc->folio, we count only the
+	 * first occurrence of (!sg->length || sg->length > (int)PAGE_SIZE) in
+	 * the zswap rejection counters. All other cases of negative error codes
+	 * written by batching compressors into the sg->lengths for the batch
+	 * are counted in the rejection counters. This meets/exceeds the
+	 * existing accounting accuracy of compress errors for a folio before it
+	 * is rejected by zswap.
+	 */
+	dlen_err = false;
+	for (comp_batch_iter = 0; comp_batch_iter < nr_batch_pages; ++comp_batch_iter) {
+		sg = &dst_sg[comp_batch_iter];
+		dlen = (int)sg->length;
+
+		if (dlen < 0) {
+			dlen_err = true;
+			if (dlen == -ENOSPC)
+				zswap_reject_compress_poor++;
+			else
+				zswap_reject_compress_fail++;
+		}
+	}
 
-unlock:
-	if (mapped)
-		kunmap_local(dst);
-	if (comp_ret == -ENOSPC || alloc_ret == -ENOSPC)
-		zswap_reject_compress_poor++;
-	else if (comp_ret)
-		zswap_reject_compress_fail++;
-	else if (alloc_ret)
-		zswap_reject_alloc_fail++;
-
-	mutex_unlock(&comp_ctx->areq.mutex);
-	return comp_ret == 0 && alloc_ret == 0;
+	/*
+	 * For cases where crypto_acomp_compress() fails before setting
+	 * sg->lengths.
+	 */
+	if (!dlen_err) {
+		if (err == -ENOSPC)
+			zswap_reject_compress_poor++;
+		else
+			zswap_reject_compress_fail++;
+	}
+
+	return false;
 }
 
 static bool __zswap_decompress(struct zswap_entry *entry,
@@ -1717,11 +1904,19 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 
 	zswap_init_entries(zc, pool, objcg);
 
-	for (i = 0; i < zc->nr_pages; ++i) {
-		if (!zswap_compress(zc->folio, zc->folio_start + i,
-				    zc->entries[i], pool))
-			goto store_pages_failed;
-	}
+	/*
+	 * Locking the comp_ctx mutex once per store batch results in better
+	 * performance as compared to locking per compress batch.
+	 */
+	zc->comp_ctx = &raw_cpu_ptr(pool->acomp_ctx)->comp;
+	mutex_lock(&zc->comp_ctx->areq.mutex);
+
+	ret = zswap_compress(zc);
+
+	mutex_unlock(&zc->comp_ctx->areq.mutex);
+
+	if (unlikely(!ret))
+		goto store_pages_failed;
 
 	ret = zswap_tree_stores(zc, pool, objcg);
 
@@ -1787,10 +1982,14 @@ bool zswap_store(struct folio *folio)
 		mem_cgroup_put(memcg);
 	}
 
+	zc.zs_pool = pool->zs_pool;
+
 	/*
-	 * Store the folio in batches of ZSWAP_MAX_BATCH_SIZE. This gives better
-	 * performance than invoking zswap_store_pages() per-page, due to cache
-	 * locality of working set structures.
+	 * Store the folio in batches of ZSWAP_MAX_BATCH_SIZE, where the pages
+	 * in the batch are compressed in batches of the compressor's
+	 * batch_size. This gives better performance than invoking
+	 * zswap_store_pages() per-page, due to cache locality of working set
+	 * structures.
 	 */
 	for (start = 0; start < nr_pages; start += ZSWAP_MAX_BATCH_SIZE) {
 		end = min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages);
-- 
2.39.5


