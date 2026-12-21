Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CDDB606A682
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0THOvfh1
Received: by kanga.kvack.org (Postfix)
	id AFF806B05B7; Mon, 21 Dec 2026 01:42:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD5C76B05B8; Mon, 21 Dec 2026 01:42:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99E376B05B9; Mon, 21 Dec 2026 01:42:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4E0596B05B7
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:42:49 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9DC4B1612FF
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:42:48 +0000 (UTC)
X-FDA: 85567047216.13.E4863C6
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	by imf28.hostedemail.com (Postfix) with ESMTP id D466BC001A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:42:46 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0THOvfh1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797835367;
	b=OZOS8ckn6Fojg+GzISwDguK9rZRj5lnCe2lzZVxrawrJfO26e1g+cvJ6n+eoFjpewf3N/S
	5oeuJsRdM6Rno7O0bpnasTfYb+tb9g2u4YoWB8xQ4YLvzA1/POA/MdMfz7BdzkXObu1djW
	jVo0O23bZ1zsxQYSZfRaADbAYb4BsJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797835367;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=J2cOYW/dk4A9wNB00zbxpDA3iEH2qB7pccG93Wak+Wc=;
	b=MbcdGtrhpLgxNhPivtMrTmRzj8JDPNfw9NjQSuy8PVQWRorZ4WkgLaVuDpz8TlebiKgAa5
	YMJJn2opWcfsisFZc43wrUO8cMusbtBf1Poclu4KD0l63sM1HpIaoopTTxVlkzMnhHnCa8
	lHRBHv77EhHr1rh22bqrmDNSA13P4uM=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0THOvfh1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-15ea896ddc8so4857525c88.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835365; x=1798440165; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J2cOYW/dk4A9wNB00zbxpDA3iEH2qB7pccG93Wak+Wc=;
        b=0THOvfh1Wp4l8faBoTsTeYIx79+zgnp3i90IjA+gCvZ66iP3AKGzFMvhT2g2VMOZAJ
         In3sEuDzK8T3PgSiSubc/P1pyBGM2YsuCvTH/F6/to34egwniEOKkQiBFEnqkGrz63LZ
         ICjws+PoU7JOytIYrnRADqWzsaFWoDyJM/glLgTHvKvMBOUwIUppadair4Zl8nq9avVI
         EAAGB/CQ2F9bHSOMKXUqcJtJ2Iy319QEjyoxZzhmm4xv+I3WJ3iJAHuIBmQlX2ZFTrr/
         p1DKGwBbughxZzmoxpJjy82GSLfheC7YY9H3bdbPXnNMinGhzV7ca1Tu96U3by7imwXF
         FKuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835365; x=1798440165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J2cOYW/dk4A9wNB00zbxpDA3iEH2qB7pccG93Wak+Wc=;
        b=QcWnI0oIHnwE16OWVP0y4nMBC1MKdipDYX6gs5H1qAZM2GpfldqbxsbfslDQKWz4k1
         Crb1q9qWRrxpRKdlEzBVhKU86L1JqVqXleynYt8M1Ah8vDManueyYvsLFOmsDiLuBqWa
         ZbMCtHAupOgO3HKA8LuTvYZ/aui5HifXntTB4pH9+JlcmQdCJtUXIHjziYk4bXjqK7Dv
         PodVh93olMPb6a7kjNavb/AJfTJLjVcTWk7rsAS8PQerEO8MDfMOYfwOeFV7AFsioFd6
         4m+hBqHcDYgi2kzAl8RP9mrp0P42smpERgovnh20NOc+VJzMi+vPtEz+5Vvi4ww9iHgp
         0QvQ==
X-Forwarded-Encrypted: i=1; AL+hErHZn4X3SCIyvcp3BtNSDJ41s7CTKvvmwX1WgwDSGEW+YQbJ/OB4qCDY2WFiU/Xma74K95PgojHMdA==@kvack.org
X-Gm-Message-State: AB4q+uHpKS6To8RH01k8yjDgnuz4q07XjOJ7w9EokSH3yJsUYFuNVnrK
	ORPBM6kwrAtNNgqRuXkWCsqSH2b396+T1RAJ+M64S/SkEDyBssI5v+7f
X-Gm-Gg: AZFdTZeOHwskpLGjGZM9yvPboe4y47JsuJJx5pgsh1QrBYeKB1DbMqt+X+KEQM949ak
	RWJCn8R2kor60U7iwcpGFZvYp6ozK3UJEEBfDX+rb0efWdZlOJH51KDV2x7KWZzs7hOYFCOZ5I6
	HwvkUa79UYtA6r5bJIC0tVFtcFtRDKhhP4F7bo456hSp868AjsNnSBRQAJnt2YPVSpXhEcJtaK0
	fBAQKI5Fd9yIXRYvtF0R9VsmDxASQF+qvXxNwAaIEVriskXaA7rXpFlL2l2GZBxwDnQtwVMq/MN
	MCsILqPsrhwxhOkC1Z1kozmjsWEauioZWhGPJbuTsW2jrezwbtgcHd7we/4znGtCrznDnH5taNJ
	+9eU7jsZPFUxbEwEGHiwNBGEL54Hyf6ZzpQ7FVjZJ8a9BM8dFk354FEWo+r5pwRWNiKq4aSGipy
	4ke6HyvJ/+h/Rr13LpqYs4E5M2jgQTs2EVGUKC0C4yMd7KbvQaIB9zfmLhGBZAhdiKaaUsn+gg7
	Fa2slJ9cenNnz9q7JBs4IqN7SvBTcOe0fcHwlEBfENm16dLSlOzbZTzctsFK+o65/RD6S6vfw/V
	OB9RoVzx5uR4gnUvWxt5S/5KlxRkb+LWWHMg6KzEjzuf6vBfu1TU2ctBwznIjO0=
X-Received: by 2002:a05:7300:f692:b0:389:cc57:b225 with SMTP id 5a478bee46e88-38a9a32f075mr9639185eec.10.1797835365097;
        Sun, 20 Dec 2026 22:42:45 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.42.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:42:44 -0800 (PST)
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
Subject: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
Date: Sun, 20 Dec 2026 22:42:28 -0800
Message-Id: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ss98kxnrrym1cbwkj6jhnxy9un5yejqo
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D466BC001A
X-HE-Tag: 1797835366-641522
X-HE-Meta: U2FsdGVkX1/ncdeTstZTSPxWVdTcmComt4K4VrfHiXx2nkZlzKxbVw+aPaNxx6gyjabvzrJfe2VmkScwzVLKT9uNmdAIZSJZYjvK2tA3jAzyAO6b21Ovq/++wwXfqA/vPZexSNBjBROCts2nG5B8QSNJ/CwdhGNVXBkn2ECCK8eeRP2LslmUHxAqBU7ZYsZXP9YPWwPP5wKJ8dneT90U0KkuuDBDwzovLI6LGirR8D0eruiC1wt00nCzFdAGzccRc7+mqpl5cZZeazEv/iBVM5J1w5i2yzN/t/llVXdMfDGJXJ1+K/2dwhwLmuAUsbO9kbTEgnt0cMyWu5wStNoEcYOEORrU82AF52zz9j69w83q8KsTiXfHg6kRVpDF49nrfRfCKbWgburnt90/eZ2r3fsk2fJW10pq5yIDLFXud3LbUOCxhLofaMhq54zoepk7tsgpk60vVW8rvjmYMKuekGv5/D95fAnRRugW/GtSzpiqEWWWOuTa3agTOR0lCZJ0p1rs15bP1KSBtZA9upsuxc8qCLk2tUvwmibl0DLcKTVbde3UlW9VujaTj4M6IgmgR4nWvPzk9j+O/hsP2lBDGjgpiR3u1gRL3fWc3w74zH9lCVFODqQQxJt031SO+GjzzwgNO5GjsnntCvQQufxNYgNCrXTUIrKoG5rSYRgnH7tU20GvQuOuAM4KaN87dz9Sc9x8RKhkUniMclOzlGNUSpUdJbUNgxd0eo294S7vrL9X7xpDzDKf+94F0sDcSaLRwppqX0hN7hvOOjKnhkXL5GfdqD0dNBosmEh1eigHWz/eCca3Htvi/0/chZntHv2dnn2O5WRINfxcrGS5L4LzhCtIu5q1kEbHuu3IhKgV/vV4Ew6xZ0zkS0FXriBJkOHwKhJWVfiS7GFKx+5VMmJ8gWuUD0SzSyTPrzTAhuaeRdI2aNlmLNnCMtNp4ccDayuirdSEtV8Afca3aQ28YIF
 ir8pEQYQ
 V8TTtd9nsJz+/AvmY8m6QnV2WQ1b3jUXVHNjPVZz8QnzzH07QKgwK5yLVcaAVO4+xaU98QNCl6HwafTwDvrFtn5p2ESHQNVQcUoGgzAJQRd14PWfE+p7yyUTSULZLy2d+ohSqkMckAD2BZ+MO/lIePWPReGiVL8RyKmRtBpRAX0UnXMf4ZHQldtThmUkbgfjyzEeueeYzdRN/P9zrwyih0UgIfwpOGX59zrTx5UZD5wg/2+ZUuxYxVOXQFtE8RiS7w64hWT/TPekfPrfTxVAjD9CX6ViMyXGWDN5O/NIeImO4kmON8qkjicQ+6BjhBsMxzEBXByprBBVX87M369qmsd5S+87M3rGbWzqUGEnJuMi1DHfJXAF0jMTSXLi+F0elx/dsIyB5NVeLDG+kVcUEIjDAbmDGWGzHXImnwF6bs+6ulipBtEuBP0J9gyGAUrd8ssSuSZPT3euZW4f/r0qBtxIFEb31JiYxvGwE1PKmjcbcecKool8O/OllR7noUWmh8mf8o74308dQfoF418Y9GtNjb74o8NypqdqCLS2D3VqkxQmgHhmFdSSrHfUbEYKmzSA3hTaTatiJ/lStOy+BEqOZ0BtYyV/MDMUhAdVH+ICqPlINTAa5E1E93yY18ju+meU1DMK4nikSd57MszHvf2EcHy/ECTfLzJKjdsfNuxbWhEAbYfE835UH4KXnmTbXV0041rqK94McNn0odCWeHI/8piXcE/gVslQP6HbKeWDjuBH270gxXX852UZ0gG9mtF9hC19YeycydtNxnvpzhkZWVQ9+6yWzjUre42PKbEJLB/YVMBYgKjrZ7nOzhKjV0dwpcXSZnbIcEkOaCQlNsHa+XRaPxUsKMBdcA++q28h4A6E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


v8: Batched zswap_store() framework with compression batching
=============================================================

This series is a spin-off of "v14: zswap compression batching with optimized
iaa_crypto driver" [1], and focuses on the generic crypto_acomp and zswap
compression batching enablers. Resuming work on this series following a gap
since v14 (January 2026). Please note that my email address and affiliation have
changed from kanchana.p.sridhar@intel.com to kanchanapsridhar2026@gmail.com. I
have retained the original Intel sign-offs on prior patches for historical
attribution while signing off v8 of this series with my current address.

Prior versions of this series unambiguously demonstrated the latency gains with
the new batched zswap_store(), that includes both, store batching and compress
batching, through accurate zswap_store() bpftrace measurements and co-relating
this with the higher usemem30 workload level metrics such as Sys time and
Throughput. The bpftrace data also established clearly that store batching alone
was not sufficient for the latency gains: compress batching improves latency due
to various optimizations such as reduced locking, compact set up of SG lists for
crypto_acomp_compress() batching API, consolidated/localized error handling with
minimal state unwinding, caching of folio's writeback enabled status obtained
once, upon the first compression error on a large folio, for reuse in subsequent
batches of the same folio.

The main focus of v8 was to address Sashiko's and Nhat's comments, and stress
testing to quantify the performance improvements in workload level metrics and
zswap_store() bpftrace latency incrementally, using usemem30 with the Silesia
dataset [2] as well Kernel Build running at scale on 94 cores of a 96 logical
cores server.

This was done using an Intel Sapphire Rapids bare-metal instance with 48
physical cores and by running "usemem30", i.e., 30 concurrent usemem processes,
each of which allocates 10G for 10 iterations at scale under stringent 2x memory
over-commit constraints applied via cgroup memory.high.

Kernel Build benchmarking used "allmodconfig", 94 compiler jobs and a cgroup
memory.high of 7G.

Both workloads enabled 32kB, 64kB, 128kB, 2048kB mTHP folios to try and maximize
the mTHP proportion of zswpouts.

The environment was set up to minimize performance jitter so we can understand
the system-level/workload-level advantages of zswap compression batching when
running workloads at scale.

Performance summary:
====================

 ============================================================================
 (A) Benchmarking results: usemem30 with Silesia dataset at 100% over-commit:
 ============================================================================
   usemem -w --read-silesia -O -b 1 -s 10 -n 30 6g
   Cgroup memory.high: 90G
   zswap max_pool_percent: 50%
   zswap compressor: ZSTD
   mTHP enabled: 32kB, 64kB, 128kB, 2048kB
 ============================================================================
                                mm-unstable      v8 zswap compress     Gain
                                 12-17-2026          batching           v8
 ============================================================================
 Workload metrics (Average across 10 iterations):
 ------------------------------------------------
 Sys time (sec)                 3,760.9661           3,666.7439      -2.51%
 CoV Sys time                        0.54%                0.80%     
 Throughput (KB/s)                  63,277               64,134      +1.35%
 CoV Throughput                      0.75%                0.98%     

 zswpin                        566,282,193          566,266,432     -0.003%
 zswpout                       896,985,638          896,969,922     -0.002%
 pgmajfault                    566,301,322          566,285,585     -0.003%
 ===========================================================================

 ===========================================================================
 (B) Benchmarking results: Kernel build "allmodconfig" on 94 CPUs, tmpfs,
     with cgroup memory.high = 7G:
     mTHP enabled: 32kB, 64kB, 128kB, 2048kB
 ===========================================================================
 Kernel build            mm-unstable    v8 zswap compress        Gain
 allmodconfig, -j 94      12-17-2026         batching             v8
 ===========================================================================
 real_s                       792.40             786.93         -0.69%  
 user_s                    45,218.93          45,223.00         +0.01%
 sys_s                     19,609.18          19,056.00         -2.82%

 zswpout                 308,609,490        302,862,583         -1.86%
 zswpin                  149,674,096        146,199,176         -2.32%
 pgmajfault              147,704,752        144,205,190         -2.37%
 ===========================================================================

 v8 results in 0.002% to 1.86% fewer zswpout, 0.003% to 2.32% fewer zswpin and
 0.003% to 2.37% fewer pgmajfault events than mm-unstable. These are indicative
 of better system health.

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

3) Along the lines of (1), we obtain the comp_ctx mutex lock once per batch,
   compress the batch, store all pages in that batch, and release the lock
   once.

4) Any zswap store functionality that works on a batch can potentially be
   optimized via bulk-processing/parallelized as a next step, to further improve
   performance.

Performance validation methodology:
===================================
Validation was done with ZSTD as the zswap compressor, with mm-unstable as of
12-17-2026 (Baseline: commit 0e0e2f5d1232) and with this patch series.

These settings were used to minimize variation:

 - All cores were fixed to run at 2.4GHz with "performance" scaling governor.
 - Turbo boost was disabled.
 - CPU power-saving C-states restricted with:

     GRUB_CMDLINE_LINUX_DEFAULT="intel_idle.max_cstate=1 processor.max_cstate=1"

 After booting into each kernel:

  1) Enable 32kB, 64kB, 128kB and 2048kB mTHP sizes.

  2) Constrain the cgroup's memory.high.

  3) Run 2 warm-up iterations of usemem30. Don't use this data for benchmarking
     since sys time typically skews higher for initial runs.

  4) Next, run 10 benchmarking iterations of usemem30:
     - Log these high-level metrics: Sys time and individual usemem throughput.

  5) Benchmark summary data includes Sys time and Throughput components from the
     10 iterations of usemem30:

     - Total Samples
     - Mean Value
     - Std Deviation
     - CoV (Variance): Coefficient of variation (relative standard
       deviation) measures spread relative to the mean rather than
       statistical variance.

  6) zswap_store() bpftrace latency runs were done separately, so as to not
     allow bpftrace overhead to skew workload level metrics
     (Sys time/Throughput).

     a) bpftrace script aggegrates nsec spent in zswap_store() calls.
     b) bpftrace script uses lhist windows: Much better accuracy than log2 hist:

        PMD folios lhist:
        /* 10000 us - 25000 us in 15 us steps (1000 buckets) */
        @zswap_higher_order_folio_store_ns = lhist($lat, 10000000, 25000000, 15000);

        Order-0 folios lhist:
        /* 0 - 500 us in 500 ns steps (1000 buckets) */
        @zswap_order0_folio_store_ns      = lhist($lat, 0, 500000, 500);

 All experiments were run without the zswap shrinker enabled, and with default
 vm.swappiness of 60. An LLM was used to help generate the benchmarking and data
 processing scripts, as well as to review some of the code changes made for v8.

 Validation platform:
 --------------------
 Intel Xeon Sapphire Rapids bare-metal instance with:
 - 48 physical cores
 - 190G RAM
 - 200G SWAP disk partition

Performance validation with ZSTD on Intel Sapphire Rapids:
==========================================================

(A) usemem30, Silesia, ZSTD: 100% memory over-commit:
    =================================================
    32kB, 64kB, 128kB, 2048kB mTHP sizes enabled:
    =============================================

 Workload: 30 concurrent usemem processes, each allocates 6G, and copies the
 Silesia dataset into the allocated memory:

 The original usemem creates synthetic data, which compresses to one size
 uniformly, which is not representative of real world workloads. To study how
 zswap compress batching works in realistic scenarios, benchmarking was done
 with a locally modified version of usemem that does the following if a
 --read-silesia option is set: it reads the combined Silesia compression
 dataset [2], which is ~202.12 MiB. After each of the 30 usemem processes
 allocates 6G, it fills the allocated bytes with copies of the Silesia dataset.
 Hence, we get realistic data being compressed/swapped out and swapped in.
 This helps to quantify the realistic performance benefit of zswap compress
 batching at scale.

 ===========================================================================
 Benchmarking results: usemem30 with Silesia dataset at 100% over-commit:
 ===========================================================================
   usemem -w --read-silesia -O -b 1 -s 10 -n 30 6g
   Cgroup memory.high: 90G
   zswap max_pool_percent: 50%
   zswap compressor: ZSTD
   mTHP enabled: 32kB, 64kB, 128kB, 2048kB
 ===========================================================================
                                  mm-unstable              v8     Gain with
                                   12-17-2026                            v8
 ===========================================================================
 Workload metrics (Average across 10 iterations):
 ------------------------------------------------
 Sys time (sec)                    3,760.9661      3,666.7439        -2.51%
 CoV Sys time                           0.54%           0.80%       
 Throughput (KB/s)                     63,277          64,134        +1.35%
 CoV Throughput                         0.75%           0.98%       
 ===========================================================================

 Runs Snapshot - mm-unstable 12-17-2026:
 =======================================
 (fb=0, 63.21%) represents (mTHP swapout fallback, total mTHP percentage of all
 zswpouts).
 
 [Warm-up Run 1/2] Sys Time: 3740.874s
 [Warm-up Run 2/2] Sys Time: 3807.479s
 
 [+] Starting benchmark suite: 10 runs of Usemem with Silesia Dataset (Limit: 90G).
 ----------------------------------------------------------------------------
 [Run  1/10] Sys Time: 3750.355s | mTHP_zswpout(32k/64k/128k/2048k)=1/1/15/92276 (fb=0, 63.21%) | zswpout=74745856
 [Run  2/10] Sys Time: 3763.402s | mTHP_zswpout(32k/64k/128k/2048k)=32/1/16/92276 (fb=0, 63.21%) | zswpout=74746814
 [Run  3/10] Sys Time: 3786.978s | mTHP_zswpout(32k/64k/128k/2048k)=31/1/16/92276 (fb=0, 63.21%) | zswpout=74749306
 [Run  4/10] Sys Time: 3744.987s | mTHP_zswpout(32k/64k/128k/2048k)=32/1/16/92268 (fb=0, 63.20%) | zswpout=74746004
 [Run  5/10] Sys Time: 3774.643s | mTHP_zswpout(32k/64k/128k/2048k)=1/1/16/92268 (fb=0, 63.20%) | zswpout=74745064
 [Run  6/10] Sys Time: 3743.826s | mTHP_zswpout(32k/64k/128k/2048k)=2/1/16/92276 (fb=0, 63.21%) | zswpout=74745821
 [Run  7/10] Sys Time: 3727.658s | mTHP_zswpout(32k/64k/128k/2048k)=2/1/16/92272 (fb=0, 63.21%) | zswpout=74745150
 [Run  8/10] Sys Time: 3757.180s | mTHP_zswpout(32k/64k/128k/2048k)=2/1/16/92268 (fb=0, 63.19%) | zswpout=74759281
 [Run  9/10] Sys Time: 3791.584s | mTHP_zswpout(32k/64k/128k/2048k)=2/1/16/92276 (fb=0, 63.21%) | zswpout=74745293
 [Run 10/10] Sys Time: 3769.048s | mTHP_zswpout(32k/64k/128k/2048k)=2/1/16/92270 (fb=0, 63.20%) | zswpout=74749710
 ----------------------------------------------------------------------------

 Runs Snapshot - v8 zswap compress batching:
 =========================================== 
 [Warm-up Run 1/2] Sys Time: 3630.111s
 [Warm-up Run 2/2] Sys Time: 3720.455s
 
 [+] Starting benchmark suite: 10 runs of Usemem with Silesia Dataset (Limit: 90G).
 ----------------------------------------------------------------------------
 [Run  1/10] Sys Time: 3642.472s | mTHP_zswpout(32k/64k/128k/2048k)=2/1/15/92268 (fb=0, 63.20%) | zswpout=74745285
 [Run  2/10] Sys Time: 3638.538s | mTHP_zswpout(32k/64k/128k/2048k)=2/1/16/92268 (fb=0, 63.20%) | zswpout=74746063
 [Run  3/10] Sys Time: 3664.353s | mTHP_zswpout(32k/64k/128k/2048k)=1/1/16/92275 (fb=0, 63.21%) | zswpout=74745246
 [Run  4/10] Sys Time: 3667.631s | mTHP_zswpout(32k/64k/128k/2048k)=1/1/16/92276 (fb=0, 63.21%) | zswpout=74745326
 [Run  5/10] Sys Time: 3682.203s | mTHP_zswpout(32k/64k/128k/2048k)=2/1/16/92272 (fb=0, 63.21%) | zswpout=74746685
 [Run  6/10] Sys Time: 3732.466s | mTHP_zswpout(32k/64k/128k/2048k)=1/1/16/92272 (fb=0, 63.21%) | zswpout=74745533
 [Run  7/10] Sys Time: 3662.715s | mTHP_zswpout(32k/64k/128k/2048k)=32/2/16/92274 (fb=0, 63.21%) | zswpout=74747231
 [Run  8/10] Sys Time: 3686.811s | mTHP_zswpout(32k/64k/128k/2048k)=1/1/16/92268 (fb=0, 63.20%) | zswpout=74745327
 [Run  9/10] Sys Time: 3660.370s | mTHP_zswpout(32k/64k/128k/2048k)=1/1/16/92268 (fb=0, 63.20%) | zswpout=74745360
 [Run 10/10] Sys Time: 3629.880s | mTHP_zswpout(32k/64k/128k/2048k)=2/1/15/92271 (fb=0, 63.20%) | zswpout=74753288
 ----------------------------------------------------------------------------

 ===========================================================================
 usemem30/Silesia: vmstats & zswap stats (includes 2 warm-up iterations)
 
                               mm-unstable      v8 zswap compress    Change
                                12-17-2026               batching          
 ===========================================================================
 pswpin                                  0                      0
 pswpout                                 0                      0
 zswpin                        566,282,193            566,266,432   -0.003%
 zswpout                       896,985,638            896,969,922   -0.002%
 pgmajfault                    566,301,322            566,285,585   -0.003%
 zswpwb                                  0                      0          
 32kB-alloc                            859                    861
 32kB-zswpout                          111                     48
 32kB-swpout                             0                      0
 32kB-swpout-fallback                    0                      0
 64kB-alloc                            444                    434
 64kB-zswpout                           12                     43
 64kB-swpout                             0                      0
 64kB-swpout-fallback                    0                      0
 128kB-alloc                           441                    472
 128kB-zswpout                         191                    174
 128kB-swpout                            0                      0
 128kB-swpout-fallback                   0                      0
 2048kB-alloc                    1,107,120              1,107,121
 2048kB-zswpout                  1,107,273              1,107,264
 2048kB-swpout                           0                      0
 2048kB-swpout-fallback                  0                      0
 zswap_pool_total_size                   0                      0
 zswap_pool_limit_hit                    0                      0
 zswap_written_back_pages                0                      0
 memory.current                  7,565,312              7,741,440
 memory.swap.current                     0                      0
 ===========================================================================


(B) Kernel build benchmark, ZSTD, on 94 CPUs with cgroup memory.high= 7G, tmpfs:
    ============================================================================
    32kB, 64kB, 128kB, 2048kB mTHP sizes enabled:
    =============================================

 ======================================================================
 Kernel build            mm-unstable    v8 zswap compress        Gain
 allmodconfig, -j 94      12-17-2026         batching             v8
 ======================================================================
 real_s                       792.40             786.93         -0.69%  
 user_s                    45,218.93          45,223.00         +0.01%
 sys_s                     19,609.18          19,056.00         -2.82%
 zswpout                 308,609,490        302,862,583         -1.86%
 zswpin                  149,674,096        146,199,176         -2.32%
 pgmajfault              147,704,752        144,205,190         -2.37%
 zswpwb                            0                  0               
 m32_zswpout                 770,122            779,214         +1.18%
 m64_zswpout                 527,230            532,531         +1.01%
 m128_zswpout                567,832            577,849         +1.76%
 m2048_zswpout               238,916            233,277         -2.36%
 mthp_swpout_fb                    0                  0               
 mthp_zswp_pct                50.26%             50.41%               
 high_events               1,509,536          1,476,912         -2.16%
 ======================================================================

 ===========================================================================
 Kernel build, 94 processes: vmstats & zswap stats:
 
                               mm-unstable      v8 zswap compress
                                12-17-2026               batching          
 ===========================================================================
 pswpin                                  0                      0
 pswpout                                 0                      0
 zswpin                        149,674,096            146,199,176
 zswpout                       308,609,490            302,862,583
 zswpwb                                  0                      0
 pgmajfault                    147,836,759            144,337,101
 32kB-alloc                      3,132,638              3,131,813
 32kB-zswpout                      770,122                779,214
 32kB-swpout                             0                      0
 32kB-swpout-fallback                    0                      0
 64kB-alloc                      2,908,235              2,909,640
 64kB-zswpout                      527,230                532,531
 64kB-swpout                             0                      0
 64kB-swpout-fallback                    0                      0
 128kB-alloc                     2,581,200              2,581,140
 128kB-zswpout                     567,832                577,849
 128kB-swpout                            0                      0
 128kB-swpout-fallback                   0                      0
 2048kB-alloc                    1,564,567              1,564,578
 2048kB-zswpout                    238,916                233,277
 2048kB-swpout                           0                      0
 2048kB-swpout-fallback                  0                      0
 zswap_pool_total_size                   0                      0
 zswap_pool_limit_hit                    0                      0
 zswap_written_back_pages                0                      0
 ===========================================================================


Analysis of performance improvements with zswap store batching and zswap
compress batching:
========================================================================

As v7/v8 demonstrate, the batching of zswap_store() phases and compress batching
optimizations benefit zswap_store() latency overall. The benefits are
attributable firstly to the store batching framework added in patches 3-5, that
is fully utilized in patch 10 to improve zswap_compress() latency by giving it a
batch of pages to be compressed.

Gains seen from store batching alone (patches 3-5) are due to:

1) Fewer function calls: zswap_store_pages() called once every 4 pages, rather
   than per-page.
2) Batch allocation of zswap entries,
3) Batch objcg charging/referencing, pool reference increments.

Furthermore, the batch compression added in patch 10 improves latency for these
reasons:

a) Minimizes computes, especially conditionals. For e.g. crypto API that set
   things up for a batch, rather than for a page.
b) The working set is kept focused on batch-centric data pertaining to a handful
   of operations on the batch, to minimize cache evictions and benefit from
   cache locality.
c) Each block of compute in zswap_compress() is doing checks/state changes for a
   batch, which simplifies the architecture and allows us to build further
   optimizations.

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

7) Optimize most-likely-to-succeed fast paths, move conditionals and error
   processing to less-likely code (which is also consolidated to a single error
   handling label).

8) The batching code doesn't proceed to the next stage of batch processing until
   this stage is successful for its specific functionality scope. This minimizes
   computes by failing a batch at the earliest error at functionality scope,
   rather than completing the full store loop per-page, only to re-wind upon an
   error in an intermediate page of a large folio.


Conclusions:
============
 With v8, usemem30/Silesia Sys time reduces by 2.51%, throughput improves by
 1.35% wrt mm-unstable. Kernel build with v8 shows a 2.82% reduction in Sys
 time, along with a 0.69% reduction in elapsed time.
 
 v8 results in 0.002% to 1.86% fewer zswpout, 0.003% to 2.32% fewer zswpin and
 0.003% to 2.37% fewer pgmajfault events than mm-unstable. These are indicative
 of better system health.
 
 Although there is a slight impact on zswap_store() latency of order-0
 folios with batch compression, the overall zswap_store() latency for
 both, PMD and order-0 folios improves wrt mm-unstable, as shown in v7. The
 minor order-0 folio latency impact of zswap_compress() can be more than
 recovered when the batch compression infrastructure developed here, is reused
 for developing other optimizations such as reclaiming a batch of folios from
 shrink_folio_list(); expected to deliver almost double-digit latency
 improvements.
 
 The batching framework improves zswap_store() latency considerably, for PMD
 folios and order-0 folios, under stringent memory over-commit at scale, using
 the Silesia compression dataset representative of real-world workloads; as well
 as with Kernel build running on 94 logical cores on a 96 cores system.

 The v7 performance benchmarking data co-relates the low-level zswap_store()
 bptrace latency savings to performance improvements at the system level and
 workload level. Performance validation is done at scale with 30 concurrent
 usemem processes, with Sys time and Throughput being the key high-level
 metrics. Similarly, Kernel Build benchmarking uses 94/96 logical cores on the
 system.

 The immediate benefit of zswap compress batching is saving CPU compute cycles,
 that can imply lower power consumption and existing kernel optimizations with
 reduced CPU compute cycles spent in critical paths. This patch-series delivers
 modest, consistent throughput improvements.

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


Changes since v7:
=================
Added Kernel Build benchmarking data, as per Nhat's suggestion.

Addressed Sashiko's v7 comments:

- Patch 3:
  - Charge whole pages via obj_cgroup_charge_pages() and pass only
    size & (PAGE_SIZE - 1) to obj_cgroup_charge() to preserve the obj_stock
    fast path across all page sizes.

  - Fixed this: Later commit "mm: zswap: Batched entry initialization and xarray
    stores" in this series unwinds those entries locally, but this commit breaks
    bisectability on its own.  Unwinding entries [0, store_fail_idx) in
    store_pages_failed or accounting for them before returning false would keep
    this patch self-contained.

- Patch 4:
  Fixed this: mm: zswap: undisclosed xa_store() error-unwinding change in commit
  message.

- Patch 6:
  - Copy over unit_size in acomp_fbreq_on_stack_init().
  
- Patch 8:
  - Moved the req->dst sg->length setup to be in crypto_acomp_compress().

- Patch 10:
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
    batching mm: zswap: Set the unit size for zswap to PAGE_SIZE
  crypto: acomp - Add bit to indicate segmentation support
  crypto: acomp - Add trivial segmentation wrapper
  crypto: acomp - Add API to get a compression algorithm's batch-size
  mm: zswap: Batched zswap_compress() for storing large folios in
    batches

 crypto/acompress.c                  |  81 +++-
 include/crypto/acompress.h          |  66 ++-
 include/crypto/algapi.h             |   5 +
 include/crypto/internal/acompress.h |  11 +-
 include/linux/crypto.h              |   5 +-
 include/linux/memcontrol.h          |  13 +-
 mm/memcontrol.c                     |  32 +-
 mm/zswap.c                          | 698 +++++++++++++++++++++-------
 8 files changed, 725 insertions(+), 186 deletions(-)

-- 
2.39.5


