Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24810606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOO+QRl4
Received: by kanga.kvack.org (Postfix)
	id 00A206B05C4; Tue,  8 Dec 2026 01:37:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F22FA6B05C5; Tue,  8 Dec 2026 01:37:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E121C6B05C6; Tue,  8 Dec 2026 01:37:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8C4776B05C4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:37:35 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6AF0B1A0ABB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:34 +0000 (UTC)
X-FDA: 85519859628.08.CD9A32A
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	by imf16.hostedemail.com (Postfix) with ESMTP id 8930F180010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:32 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XOO+QRl4;
	spf=pass (imf16.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796711852;
	b=eYMuSE8cfLBRH6jxmozRbG/u9OVBB1Lu7FE8+g/ji3z0paS0l85rqH0d3PvHOQNdQHlQ+M
	ouXWz8ur51+aXAPXERZvDHENO6LZCNOhRugFZ2FhirK9QWEyRhUZKv6g3SYHQvwVwF+2Sg
	nPMIuMO3yY6SMhBzGPXOyrl4uORKHYc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711852;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AjttMqmvO8XH+ZBBm0STgsPAx6gZ9Ofc2FMeRAOrUc8=;
	b=Ff6LMA0e26KxRlcE3LK3Mo5c8qWtTnk1hqI0xMkkkAjrQZW/ZMvqa5XL5dbotWK3mJNhlx
	HcIKEVYPFnns3FjW/+hQZ349ex1nCCfAtgOLsF34jhKWSx3AMP1L27FZzofBPAn7S/xTwD
	CAsfuyHY4Cdsix/6tNlzNCPaLPDOSo0=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XOO+QRl4;
	spf=pass (imf16.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385d8a00598so5827681eec.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711851; x=1797316651; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AjttMqmvO8XH+ZBBm0STgsPAx6gZ9Ofc2FMeRAOrUc8=;
        b=XOO+QRl4yrGn0MGX/43lMj10peeCV6NXwkPPmdvRGJynn+9xR/8ntwfnVzdKWHLLYo
         SKLJRQ2x1dwE0YVCqR9xykAPkMW4lQ4DBEshHJIkypLz0TSxWpFBlj9JWjnVdA2WrO60
         D1f1kyAnIvmPtpowAo8NQDW2UVfpj0tZD77K4MuZuEwEEWQDP8kWGHo85yfXWDzlo3/N
         +SX3tlNpcveTZFhyRA6crLdtEIiqRzedU8SUvM5F458IQWdGScjeI5/LkbBQQIPjgjyO
         TIDI1VQxk0VvJJHx0NoKD3U3YNlZDP/oOIo+T7ZwlUKXEUJHIowyqK19aRu6smaW7FLR
         Ce4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711851; x=1797316651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AjttMqmvO8XH+ZBBm0STgsPAx6gZ9Ofc2FMeRAOrUc8=;
        b=WSq26sFUnNfU7FPBVSlWsoM3o6kdYUXAEdl5iHDKx0gcas8MEhG6JDi49aUQIIu65j
         LynhWQLWtmLz6fWPVU8//8WN7zy9XJHPueLSHD4bgy//eQh0wlTQfIa5xTFhbWruJ0sD
         9tlSm1j55NaBiRRJjXpYcE+c7kBxdXqCrdqpHvGX6FnYFzywtXUugMnbntntWXUHgxLe
         G2zH1PmrnhUakurin86soB0FbCi8s7v0CjquPRxgEOEcaAHTI5i7D6sDCG+ZkhKEjXRi
         HTpPnzORX1k0h4GslU6Niorzj95xENi1xEkXYcSLwKjILGbbKCSl6zfkedVOXGhBkUS5
         h+hQ==
X-Forwarded-Encrypted: i=1; AL+hErH4zRRKDBW/vTEF0eA7r/ywbQzSNOJcabR+5OtfyW4xi9qM3Q6sr/NbWdQ7WyJDL/yucTFZsuwWow==@kvack.org
X-Gm-Message-State: AB4q+uGzdC1kDFdo36idKwi7ZDomvhb5jO7gYpmLEQeARXVKyY1OZ4iq
	XuUy/N8hU9qs+3gFeq9957RpDr0r2Zw3NI+LFQnbtnqu5ncmDbht5gxG
X-Gm-Gg: AZFdTZcB5TwaM2ba7afpMRrbzjh3AaRzNZxB6sJD03wDZWXkUM6TzRiV/TlT11Gq1t5
	xB4k+1DYZHNJ8ALxeQ3OGl8Uz9QUgYLJ0HvzIOuPN9YKhjyC/74zKO7avxQjbLl+P3/MHFDL+vh
	Az8PX4UaayjtzEDWC50+3YQKueJ5WFr8Cgi/o2tMFhFYyiHZAMcMeOe1qbFe6IZJu7/ywx3oWsI
	v2Xg5xZ3VJ96GQsV2pDxKqP1OjCFAI2MaukKbs1fEc2YvMlTzOR7OTGk8qU99EE2EEhVZgetvp4
	lGbhQGj74c2jxsxN1AIfP5hCboJh8pFSMlWcZ1r5ndG3DrudxK/VpnWXeN4VEi21ZqcfhvMeE0D
	YUFWMbzGzb+V+3s0V3rK9K4bZpsYuavW06AzpbemsUDKJ2dtu6LEbvEUeti9OCU4dX11iD5k+H6
	Rfsftq2abq1PV6/fonjC54XMvW6lz5mBrr0e1b2kQiBo/YzQqU1P2WQ7Okb0WQH9uyWLlZf8eGA
	BiR9Sc3T2UubtOSxZTMqT9Mn2XVcD7uZD6o3AfwqB6BBd/CDwhJ9A+bgmHjdyiygXf637vy+VBP
	fzWaWKqhta2tp8KsQvEV2Kckpu2r2KpLQ5Yt/LWwQg==
X-Received: by 2002:a05:693c:87d1:10b0:389:a992:beeb with SMTP id 5a478bee46e88-389a992c168mr2195378eec.14.1796711850939;
        Mon, 07 Dec 2026 22:37:30 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:30 -0800 (PST)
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
Subject: [PATCH v6 8/8] mm: zswap: Batched zswap_compress() for storing large folios in batches
Date: Mon,  7 Dec 2026 22:37:14 -0800
Message-Id: <20261208063714.20814-9-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: px9jzydtfobkgdgphxrxf3otsuonbkk6
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8930F180010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796711852-948434
X-HE-Meta: U2FsdGVkX18kssE51B7twHgrOBromI3YyJjSUAk5A88MR1yUfY5KLGVI36FHJw7F4I9U+DGc5Xc3RgIzaI/wDwEGPuQ+lEiI8VI/41UCmMBgn6dydm34N8NhV1/mE7ItEdN5AaV+8RTPkj2PxcdMTAp2XaRonuHOvw6CGcntR/+LBYooYN39IQZbP/hlPkfIHl5o36pVmp2CMNnysGZdyGEJHeBjyjzGchfMZoTtClPXpLDd/iI8erw2wpGHFp+PyvhJf0E4yh1jMfvwFB0rq+WjiIDsAvYFrqFICLyV7lSyU4f4Ao2QPWqFQU4t21W8N/fbo8TQJ/tWZHy/dU5ZGLoVwL9r8eYaRPektecVu/v30tYSRmTXLqWuzd9BBKVhHUnqoaKKjxWXyNNkDe49qOsbhRPCz6ruJteX9qVi4z1VOJqjUsLXu2W39/PXuwIfw/DwUhGqvVZ0+EVrm/q3viG97bzTWtlUB5S1oXnfhobIyouuK2DSqU3PStxUOf5smiUstLiP8VGuypiMvIhKoKugFlE+olwgRtTdN8wG/+e74q5TTd425jlC8GWZMzv4966z/qYGRNxZlWEkuOOasOMNgkZ3Bvmy6g98xftWX3dOG0cBichTzoN1qu2qL9l6Q/NVh5xkEQ4uuRVUD6Vbd9LDZL+y2QtoM8tYLZ7lOr3uVTqtrcdLGVB+1NZBhqiekQDzKDj8aPhOKQikC704oGqMP2urCQ5MoTo4Pc5GD2v80d2R/S+DX8gfer7CAcoOlwsmd0Ehm7uY0nLfq5ZMuwxvnaGUHS6oj83nIXzCmB8hJhfGGDLuymVufp6f5SyYkAXvr1UjLOpVVfvlkWMpdmPoEzYFxkfn1OOVb45B+1doJuS2Jbfk6G5m7a4DAD+fweqF2+29I0QbVPU5tnoFSRt+/CcpQ6e+Tvxie7hUt/kEUg7LkbSjv+TO6WhvK/Uz0KLcfznN+zWAbYnrtf6
 sghoNz3N
 ykow0XG3vXk8FsGlFDLHQvMmMpURIvxJ0cz789CJPaR702elGUFDqavpKORRnuG47whJGfsgXeV1lZMmq4pJYdJcQ1seodqEeUDUyD+mJfICdLwfe/NiOnu47V68i6glrlZdFOm9B7gcN6Ws61Qt3LaSRjSusBI4PdMYrCxK6eXD8YnmLe3LGIH4t5Qk7WP5yGEET10vVtqqhg/4BU+AvB/VzajXB2uLb0YH+Qxr0GjyJ9v93qg9MOnXyZWoAXict5H0CLhxBWIBejj+BtFp48IZLQvoRE2piQP5Yjz+NI9i6pofb9RqW9YBLmREdu3MXbutRQAW8zxuXTDN5febGKr3rEE0W0q1Gkpjzhnfc5R5XO8F1HYlJ66qBGn+kBEg8lDoWGAQM5MOvrdY4ZAvgXCYm3rIsMpvkVLKYfGdJPJjj66lGLwHo3yNSUA6aXprdWddF507bOWFcuu/yWbpqmMsTit2BdUQBidJBs/iADwltf0sfhsQq5rY7RVW5xnrf8QLXwIp9cW5MPsmuJ43/VCw0O+6QGiBsMfB7fMmJo5xeQGP3/Bof8fl2XTCn/wrSXGhOfRTGFHXG8guKNyYUkbKYI5cw5/zF+4WzTduHtL8/5YUfogYqWO58Y6F6ZJO9ZLMNbvrHSAp2DFEgBxw2yJ+GX+M8yrsu0R8kGh/aEtzRMQNVbBQfmIaCvvtp/GSr8hJFEIp1KSy3/h7CNyiTZ7fT8RhfLv7OSXqu+mA0z+Ep66c9C9duHC8Juc4TPS1Gg6NMsYYbKTWib5JLRlshZxVRjTe4rWi0qZwRsXklaICFYKhYtVwVvgDRkOHtJjekxkv6a7rrpjo5kQAArQ3U6bfH/xrZEgfUKK/Lbs7Zpk+jz105/V8/PCsTZqTqmkT+0Cn4UC+i+K+ar8YdNYV3guv/aNP1wlusHhFS5WmPC+00T9E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A new batching implementation of zswap_compress() is provided for
compressors that do and do not support batching. This eliminates code
duplication and facilitates code maintainability with the introduction
of compress batching.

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
latency by a lot.

Performance validation methodology:
===================================
Validation was done with ZSTD as the zswap compressor, with mm-unstable as of
12-4-2026 (Baseline: commit d94a8e56e35d) and with this patch series.

These settings were used to minimize variation:

 - All cores were fixed to run at 2.4GHz with "performance" scaling
   governor.
 - Turbo boost was disabled.
 - CPU power-saving C-states restricted with:

     GRUB_CMDLINE_LINUX_DEFAULT="intel_idle.max_cstate=1 processor.max_cstate=1"

 After booting into each kernel:

  1) Enable PMD mTHP (only).

  2) Constrain the cgroup's memory.high.

  3) Run 2 warm-up iterations of usemem30. Don't use this data for
     benchmarking since sys time typically skews higher for initial runs.

  4) Next, run 10 benchmarking iterations of usemem30:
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

usemem30 ZSTD Benchmarking Summary:
===================================

 ===============================================================================
          Improvement over mm-unstable with v6 zswap compress batching
                (Average of 10 iterations of 30 usemem processes)
                               2048kB mTHP
                         100% memory over-commit
 ===============================================================================
                       Unmodified usemem30       Usemem30 with Silesia
 ===============================================================================
           Cgroup      150 GiB                      90 GiB
      memory.high

            zswap          20%                         50%
 max_pool_percent

      Per-process       10 GiB                       6 GiB
           memory
        allocated
 ===============================================================================
                   Unmodified usemem30        |       Usemem30 with Silesia
                                              |
             mm-unstable         v6   Change  |  mm-unstable         v6   Change
 ===============================================================================
   Sys time     2,114.72   1,970.95   -6.80%  |     3,714.78   3,701.73   -0.35%
      (sec)                                   |
                                              |
 Throughput      248,367    252,420   +1.63%  |       63,297     63,829   +0.84%
     (KB/s)                                   |
 ===============================================================================

Details are as follows.

========================================================================
PERFORMANCE TESTING PHASE 1 (ZSTD): Unmodified usemem30 with 100%
memory over-commit:
========================================================================

 Workload: 30 concurrent usemem processes, each allocates 10G:
 -------------------------------------------------------------
 The vm-scalability "usemem" test (unmodified version) was run in a
 cgroup with memory.high fixed at 150G. There is no swap limit set for
 the cgroup.

 To quantify the performance benefit of zswap compress batching at
 scale, 30 usemem processes were run ("usemem30"), each allocating and
 writing 10G of memory, and sleeping for 10 sec before exiting.

 Phase 1 uses the default zswap max_pool_percent of 20%.

  usemem -w -O -b 5 -s 10 -n 30 10g

Unmodified usemem30 ZSTD benchmarking data (2048kB mTHP):
=========================================================

 -----------------------------------------------------------------------
 2048kB mTHP usemem30 benchmark suite: 10 runs (Limit: 150G).
 -----------------------------------------------------------------------
               Baseline mm-unstable      zswap compress
                              (sec)      batching (sec)
 -----------------------------------------------------------------------
 [Run  1/10] Sys Time:    2115.517s           1976.557s
 [Run  2/10] Sys Time:    2116.837s           1979.689s
 [Run  3/10] Sys Time:    2127.673s           1974.225s
 [Run  4/10] Sys Time:    2095.290s           1979.045s
 [Run  5/10] Sys Time:    2091.001s           1950.481s
 [Run  6/10] Sys Time:    2092.960s           1967.414s
 [Run  7/10] Sys Time:    2120.231s           1976.259s
 [Run  8/10] Sys Time:    2128.142s           2000.837s
 [Run  9/10] Sys Time:    2119.838s           1959.840s
 [Run 10/10] Sys Time:    2139.734s           1945.131s
 -----------------------------------------------------------------------

 -----------------------------------------------------------------------
 METRIC: System CPU Time (Sys Time) : 2048kB mTHP
 -----------------------------------------------------------------------
               Baseline mm-unstable      zswap compress
                              (sec)      batching (sec)
 -----------------------------------------------------------------------
 Total Samples    :              10                 10
 Mean Value       :      2,114.7223         1,970.9478
 Std Deviation    :         16.4955            16.0797
 CoV (Variance)   :           0.78%              0.82%
 -----------------------------------------------------------------------
 METRIC: Per-Process Throughput : 2048kB mTHP
 -----------------------------------------------------------------------
               Baseline mm-unstable      zswap compress
                             (KB/s)      batching (KB/s)
 -----------------------------------------------------------------------
 Total Samples    :             300                  300
 Mean Value       :         248,367              252,420
 Std Deviation    :           4,369                5,388
 CoV (Variance)   :           1.76%                2.13%
 -----------------------------------------------------------------------

 -----------------------------------------------------------------------
 vmstats & zswap stats (includes 2 warm-up iterations)

               Baseline mm-unstable     zswap compress batching
 -----------------------------------------------------------------------
 pswpin                           0                           0
 pswpout                          0                           0
 zswpin                       4,336                       4,377
 zswpout                549,557,404                 549,558,984
 pgmajfault                   6,032                       5,845
 2048kB-alloc             1,843,200                   1,843,200
 2048kB-zswpout           1,073,345                   1,073,348
 2048kB-swpout                    0                           0
 2048kB-swpout-fallback           0                           0
 zswap_pool_total_size            0                           0
 zswap_pool_limit_hit             0                           0
 zswap_written_back_pages         0                           0
 memory.current           9,551,872                   9,932,800
 memory.swap.current              0                           0
 -----------------------------------------------------------------------

========================================================================
PERFORMANCE TESTING PHASE 2 (ZSTD): Usemem30 with Silesia dataset,
with 100% memory over-commit:
========================================================================

 Workload: 30 concurrent usemem processes, each allocates 6G, and copies
 the Silesia dataset into the allocated memory:
 -------------------------------------------------------------------------------
 The original usemem creates synthetic data, which compresses to one
 size uniformly, which is not representative of real world workloads. To
 study how zswap compress batching works in realistic scenarios, I used
 a locally modified version of usemem that does the following:

 If a --read-silesia option is set, it reads the combined Silesia
 compression dataset [2], which is ~202.12 MiB. After each of the 30
 usemem processes allocates 6G, it fills the allocated bytes with copies
 of the Silesia dataset. Hence, we get realistic data being
 compressed/swapped out and swapped in. This helps to quantify the
 realistic performance benefit of zswap compress batching at scale.

 Phase 2 uses zswap max_pool_percent of 50%. The cgroup memory.high is
 set at 90G.

  usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g

Usemem30 Silesia ZSTD benchmarking data (2048kB mTHP):
======================================================

 -----------------------------------------------------------------------
 2048kB mTHP usemem30 Silesia benchmark suite: 10 runs (Limit: 90G).
 -----------------------------------------------------------------------
               Baseline mm-unstable      zswap compress
                              (sec)      batching (sec)
 -----------------------------------------------------------------------
 [Run  1/10] Sys Time:    3688.172s           3684.837s
 [Run  2/10] Sys Time:    3714.288s           3712.722s
 [Run  3/10] Sys Time:    3774.881s           3677.113s
 [Run  4/10] Sys Time:    3713.349s           3712.813s
 [Run  5/10] Sys Time:    3729.281s           3748.165s
 [Run  6/10] Sys Time:    3704.226s           3699.378s
 [Run  7/10] Sys Time:    3697.578s           3715.696s
 [Run  8/10] Sys Time:    3705.242s           3710.940s
 [Run  9/10] Sys Time:    3734.016s           3660.980s
 [Run 10/10] Sys Time:    3686.813s           3694.715s
 -----------------------------------------------------------------------

 -----------------------------------------------------------------------
 METRIC: System CPU Time (Sys Time) : 2048kB mTHP
 -----------------------------------------------------------------------
               Baseline mm-unstable      zswap compress
                              (sec)      batching (sec)
 -----------------------------------------------------------------------
 Total Samples    :              10                  10
 Mean Value       :      3,714.7846          3,701.7359
 Std Deviation    :         26.2110             24.2359
 CoV (Variance)   :           0.71%               0.65%
 -----------------------------------------------------------------------
 METRIC: Per-Process Throughput : 2048kB mTHP
 -----------------------------------------------------------------------
               Baseline mm-unstable      zswap compress
                             (KB/s)      batching (KB/s)
 -----------------------------------------------------------------------
 Total Samples    :             300                  300
 Mean Value       :          63,297               63,829
 Std Deviation    :             506                  482
 CoV (Variance)   :           0.80%                0.75%
 -----------------------------------------------------------------------

 -----------------------------------------------------------------------
 vmstats & zswap stats (includes 2 warm-up iterations)

               Baseline mm-unstable     zswap compress batching
 -----------------------------------------------------------------------
 pswpin                           0                           0
 pswpout                          0                           0
 zswpin                 566,343,164                 566,308,777
 zswpout                897,048,573                 897,014,217
 pgmajfault             566,382,127                 566,339,872
 2048kB-alloc             1,107,120                   1,107,122
 2048kB-zswpout           1,107,249                   1,107,261
 2048kB-swpout                    0                           0
 2048kB-swpout-fallback           0                           0
 zswap_pool_total_size            0                           0
 zswap_pool_limit_hit             0                           0
 zswap_written_back_pages         0                           0
 memory.current           9,400,320                   8,622,080
 memory.swap.current              0                           0
 -----------------------------------------------------------------------

Conclusions:
============
 The v6 data demonstrates how the low-level zswap_store() bptrace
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
 with zswap store and compress batching.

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
 mm/zswap.c | 344 +++++++++++++++++++++++++++++++++++++++++------------
 1 file changed, 269 insertions(+), 75 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index e6af4c483f3e..d5824e10b0b5 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -151,9 +151,20 @@ struct zswap_acomp_req {
 
 /*
  * The compression mutex also protects the output buffer(s).
+ *
+ * @compr_batch_size: The max batch size of the compression algorithm,
+ *                    bounded by ZSWAP_MAX_BATCH_SIZE.
+ *
+ * @sg_table: SG table holding ZSWAP_MAX_BATCH_SIZE scatterlists for batch
+ *            compression. As part of the zswap_pool's per-CPU
+ *            "struct crypto_acomp_ctx", each scatterlist in @sg_table->sgl is
+ *            statically mapped to the dst @buffers at pool creation time for
+ *            fast per-CPU processing of batch compressed data.
  */
 struct zswap_comp_ctx {
 	struct zswap_acomp_req areq;
+	u8 compr_batch_size;
+	struct sg_table *sg_table;
 	u8 **buffers;
 };
 
@@ -239,6 +250,9 @@ struct zswap_store_context {
 	unsigned long folio_start;
 	int nid;
 	u8 nr_pages;
+	bool wb_enabled;
+	struct zswap_comp_ctx *comp_ctx;
+	struct zs_pool *zs_pool;
 	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
 };
 
@@ -326,6 +340,13 @@ static void acomp_ctx_free(struct crypto_acomp_ctx *acomp_ctx)
 		kfree(acomp_ctx->comp.buffers);
 	}
 	acomp_ctx->comp.buffers = NULL;
+	acomp_ctx->comp.compr_batch_size = 0;
+
+	if (acomp_ctx->comp.sg_table) {
+		sg_free_table(acomp_ctx->comp.sg_table);
+		kfree(acomp_ctx->comp.sg_table);
+	}
+	acomp_ctx->comp.sg_table = NULL;
 }
 
 static struct zswap_pool *zswap_pool_create(char *compressor)
@@ -900,6 +921,7 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 	struct zswap_pool *pool = hlist_entry(node, struct zswap_pool, node);
 	struct crypto_acomp_ctx *acomp_ctx = per_cpu_ptr(pool->acomp_ctx, cpu);
 	int nid = cpu_to_node(cpu);
+	struct scatterlist *sg;
 	int ret = -ENOMEM;
 	u8 i;
 
@@ -924,6 +946,13 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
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
@@ -946,6 +975,26 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 		}
 	}
 
+	acomp_ctx->comp.sg_table = kmalloc(sizeof(*acomp_ctx->comp.sg_table),
+					   GFP_KERNEL);
+	if (!acomp_ctx->comp.sg_table) {
+		ret = -ENOMEM;
+		goto req_fail;
+	}
+
+	if (sg_alloc_table(acomp_ctx->comp.sg_table, ZSWAP_MAX_BATCH_SIZE,
+			   GFP_KERNEL)) {
+		ret = -ENOMEM;
+		goto req_fail;
+	}
+
+	/*
+	 * Statically map the per-CPU destination buffers to the per-CPU
+	 * SG lists; crucial for performance.
+	 */
+	for_each_sg(acomp_ctx->comp.sg_table->sgl, sg, ZSWAP_MAX_BATCH_SIZE, i)
+		sg_set_buf(sg, acomp_ctx->comp.buffers[i], PAGE_SIZE);
+
 	/* Skip the per-CPU request when decompression can use the stack. */
 	if (acomp_is_async(acomp_ctx->acomp)) {
 		ret = zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp);
@@ -962,91 +1011,226 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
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
+	for_each_sg(zc->comp_ctx->sg_table->sgl, sg, zc->nr_pages, batch_iter) {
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
 
-	dst = comp_ctx->buffers[0];
-	sg_init_table(&input, 1);
-	sg_set_folio(&input, folio, PAGE_SIZE, index * PAGE_SIZE);
+			return false;
+		}
+
+		entry->length = dlen;
+	}
 
-	sg_init_one(&output, dst, PAGE_SIZE);
-	acomp_request_set_params(comp_ctx->areq.req, &input, &output,
-				 PAGE_SIZE, dlen);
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
-		rcu_read_lock();
-		if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
-			rcu_read_unlock();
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
+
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
+		dst_sg = zc->comp_ctx->sg_table->sgl + batch_start;
+		for_each_sg(dst_sg, sg, nr_batch_pages, comp_batch_iter)
+			sg->length = PAGE_SIZE;
+		last_sg = sg_is_last(dst_sg + nr_batch_pages - 1);
+		sg_mark_end(dst_sg + nr_batch_pages - 1);
+
+		/*
+		 * The per-CPU @zc->comp_ctx->sg_table scatterlists are statically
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
+		 * For each output SG list in @zc->comp_ctx->sg_table->sgl,
+		 * the @sg->length should be set to either the page's compressed
+		 * length (success), or its negative value compression error.
+		 */
+		for_each_sg(dst_sg, sg, nr_batch_pages, comp_batch_iter) {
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
+					rcu_read_lock();
+					zc->wb_enabled = mem_cgroup_zswap_writeback_enabled(folio_memcg(zc->folio));
+					rcu_read_unlock();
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
 		}
-		rcu_read_unlock();
-		comp_ret = 0;
-		dlen = PAGE_SIZE;
-		dst = kmap_local_folio(folio, index * PAGE_SIZE);
-		mapped = true;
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
+	for_each_sg(dst_sg, sg, nr_batch_pages, comp_batch_iter) {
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
@@ -1764,11 +1948,19 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 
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
 
@@ -1834,6 +2026,8 @@ bool zswap_store(struct folio *folio)
 		mem_cgroup_put(memcg);
 	}
 
+	zc.zs_pool = pool->zs_pool;
+
 	/*
 	 * Store the folio in batches of ZSWAP_MAX_BATCH_SIZE, where the pages
 	 * in the batch are compressed in batches of the compressor's
-- 
2.39.5


