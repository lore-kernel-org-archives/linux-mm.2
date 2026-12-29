Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2124606A682
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 07:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ISqhAQuE
Received: by kanga.kvack.org (Postfix)
	id B3AD66B05B2; Tue, 29 Dec 2026 02:02:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEB316B05B3; Tue, 29 Dec 2026 02:02:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A00F26B05B4; Tue, 29 Dec 2026 02:02:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7BE526B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 02:02:24 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E995DA85C8
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 07:02:23 +0000 (UTC)
X-FDA: 85596126966.03.64CCDE4
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	by imf26.hostedemail.com (Postfix) with ESMTP id 3A737140002
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 07:02:21 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=ISqhAQuE;
	spf=pass (imf26.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798527742;
	b=y+ANqjGkVNdcKJgKjGbAXJKeDpj0XObsHgt6sVleIxmFuGYrdYUTOUpji5JNmXDnCU680U
	lsiIyS0SDi5UmUOxJAMZwPqq0yaQEnams/64suGZxdJN+wuUSr7e0xRARifz/QY+jK9CoY
	Nw/H8BkYdHRN0Z2/mf2e5TirmwY8xuM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798527742;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KssMuTGC4HspKEsy7ANm0mDaU7/xt7S6TxpW/ENaL+U=;
	b=KiyKOuzZOn/3KG/qkqH/2b8ItmvUvFqCSRvMzIoyldzFDsYXvUM/txpxU3qYqnsd/5prkm
	QXyzWBd62Pycys31VL3rxy2UEbH2R2dkKt8ewZ4vuhyy0T+xaOp0GqdT4i+wdSYbwTQWqh
	9QCjt9EmKqbEunylqYpCR8ZfOzLWqH0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=ISqhAQuE;
	spf=pass (imf26.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798527735; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=KssMuTGC4HspKEsy7ANm0mDaU7/xt7S6TxpW/ENaL+U=;
 b=ISqhAQuEw75OOj/Q0W8jnm5Wle5dD1pTwC3BdBfFGZY7xU7QYY/yiOY7CAb8uOTDFeLRp2
 4Z9Yk7dPaIwqAuCl4wtDhhegbTI6MMEvWgEZwFbYJUnzDI97orOp479jua5kmLqB9sWJFY
 X7hvPJTrQLkpb0Z2g7toG9btn8OfE3zTyXm9W8rE47HGM6Wc/5hh1Egx2bqv5jSl4fKQaK
 c2FAbr4O7KYCiwfF0vnxTugk0Bd8Omh1iWZLJakcNoNqJG2JjiLT4GpGL4VTbpJTCFqjTu
 iYiuXWkoprNWzBaH5Agua3Yk95+e5oCTxeUlBmC1/BW+H7UoBhjWT8kj/5ihQA==
Date: Tue, 29 Dec 2026 15:01:53 +0800
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261227192558.949354bdecb16afe88423eed@linux-foundation.org>
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
X-Lms-Return-Path: <lba+26b335af6+da7f58+kvack.org+liuxiang.277@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>
Message-Id: <20261229070153.2580621-1-liuxiang.277@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
References: <20261227101357.990838-1-liuxiang.277@bytedance.com> <20261227192558.949354bdecb16afe88423eed@linux-foundation.org>
Cc: "Xiang Liu" <liuxiang.277@bytedance.com>, 
	"Ridong Chen" <ridong.chen@linux.dev>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Barry Song" <baohua@kernel.org>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, 
	"David Hildenbrand" <david@kernel.org>, 
	"Lorenzo Stoakes" <ljs@kernel.org>, "Kairui Song" <kasong@tencent.com>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, "Lian Wang" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3A737140002
X-Stat-Signature: 6u5nhde7hpcdqehnrgnwzomqgpm47efz
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798527741-240584
X-HE-Meta: U2FsdGVkX1++YKxMptiFLFTT+p8ynY6TB6Iiv/yD2OJJ/CBuM2tEk3KMeyIsUnW7soxvUpfVAmxgVYWy9JWYg2YQARJ5V1dkpFpTLI1KjkZPL/pwRI5PEzU7ePbK5XICyL0fBu1KVG8ir57iU0QpAP08hTYCFKQuPolJt413UpovZjinB7x7fuXM1974O+UJ4sKfkFxUyY/d5K5+bQWH7XYBwCgVAzy4Upd3IbdTmWJKxEepGJJ8jIutvXALtt510sPDYDBEP6gzGBX7SVDxPXi9TB+2S10eeMjSTxt5JKDmCsUSwjtqI+T04+JYx5U6hACybdQ/p6waq8gZgjpgdHIDVcWNgSZVgts+Sqd2+MqNTFeUoU1q4qfd9+1ghX7E8tXfFGACpEWU4gwXdIbqnWPCfWC2DlWsYxZ8dvsNUHw7YX8sbAqtH2eQGAy/JHKtDpa/PUYGjbVXfk26SjH1NvXTrbUvT88M90C50a/tF06I9tRdOlVAmy2GkmMZhqHwUuSuxjSwi42nXUz8sKn6lrqLoAv4RyVe1m5p/LfNmMOzrIo5FMF1P0HzS705i99vpF3h/cfrE5jrfYjDo39hxSfGJe2aKuY2ZkKP+LQI0dNfsa0rK+qlCnyrKNI68BmDbQ127ueZ651l1JjziQ7tM/Kt0w2D3K5X77RyGIB4VDyJBfuDrdtgJoc2RaDv/JIMzRpjKQoB81wvXNj2gGzvMs2TZGaZNiA2KCXloFzEPRF3dIlQ4PeeRLFqaXjXkiu6bffibnjjrzKhzdxqxoBM5aVNRELCOsEseZXESfxfm1OwarjZKEI+mjxZu0BE/UuZ204/6x2bPOLjcfc/x03Rus5XQ9Q6iv1M1wVTl1BKJ9fNq0ESDR2R+jveDsHD3Nw/BstDWLJo/QlwYL+4uIFhfZLfVgcekqQyJI1JAxaHshS1i7ZhM5bNdWIS+4fVBlO4ZOZ4dPEnmYqGHlbgoDu
 s2AXP3Be
 R9gt79h+5EBfokrVAJb4x7f7mfMfL3c6F2Ao5iRxg9TRWaR6K59IiU7hSh9tlvMP6eBt0QWS/0MyXh1FLtBssbcyba4KmzDLSDd1H/X/f5/Gcv5X7hr68PsbRcQ10oPbERRsKgS0BFNHjo5aJWGuD3ApeqkFtMfcQDMPM22X0LCtVV1YYrFt5M2lz+sIV1WfY1CK+55YyiDvvVtkC4W9WZseulFfm3dLLF0q4YOJ2MJOko1oQNSbGce7wPhP0uhUH8SWVIkItcISo40vbja9zVdeU9HZSkq+Y0WM/LB3tU6461i57SenGKdZyG1Tkzq4GY3QINkFoix+vuw6VSBoB8GSi1OK5MJtkg0HyM/z4z7MpjhKoHj+jajRbVdKAbA1Wl92Drcrjidu7Vy2REzqHmv2jS9YaPzTAYJy6ty16UjUf1zfCRVLftAuy3uz8JnxLj0cwaWkAgV/Z+ajiXr5Gh3/gNPOqNv24c652wFntfbvHLXT0l6e9xN9OIXBYvxUiVlPy8xMvrwntEGw9TEv5lgVw4Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 27 Dec 2026 19:25:58 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> Thanks.  I discussed this with LLM for a while:
>
> : The potential downside here is that a cold folio which is locked for
> : only a few more microseconds gets another trip through the inactive
> : list.  So we risk reintroducing some of the cold/hot inversion which
> : "mm: vmscan: put rotation-missed folios at the LRU tail" addressed.
> :
> : In particular, speculative file and swap readahead which is never
> : actually used could displace useful memory.  And the new test covers
> : folios which are locked for reasons other than read I/O.

Hi Andrew,

Thanks for the feedback.  As Barry pointed out, this patch isn't adding
a new promotion for under-I/O pages -- it's fixing an unintended
regression from commit 664208a30604 ("mm: vmscan: put rotation-missed
folios at the LRU tail").

Before 664208a30604, classic LRU always put folios that failed
folio_trylock() back to the inactive head.  664208a30604 only meant to
catch folios that missed folio_rotate_reclaimable() (which itself skips
locked folios), and its own changelog notes that a folio with an extra
reference is "left at the head because it cannot be reclaimed yet
anyway".  MGLRU's counterpart (commit 359a5e1416ca) also explicitly
excluded folio_test_locked(), and isolate_lru_folios() spells out the
same concern for putting skipped folios back at the tail:

  /*
   * Splice any skipped folios to the start of the LRU list. Note that
   * this disrupts the LRU order when reclaiming for lower zones but
   * we cannot splice to the tail. If we did then the SWAP_CLUSTER_MAX
   * scanning would soon rescan the same folios to skip and waste lots
   * of cpu cycles.
   */

As for folios locked for reasons other than read I/O: almost all other
paths holding folio_lock() also hold a folio reference, so they are
already excluded by folio_ref_count() == folio_expected_ref_count().
With temporary debug counters right before lruvec_add_folio_tail() in
our mixed NVMe swap + file test (256 MiB memcg), 2,499,745 of 2,499,746
locked tail placements were !uptodate reads, while async swap writeback
rotation stayed intact.

> : It would be interesting to test a frequently accessed file working
> : set competing with a streaming reader of a much larger file, both
> : within the same constrained memcg.  How are the working set's
> : throughput and refault rate affected?  Also reclaim CPU consumption
> : and the streaming reader's throughput.
> :
> : The reduction in pgrotate_file is encouraging, but what are the
> : effects on overall application performance?

I ran a few benchmarks along those lines (classic LRU, cgroup v2, no
swap).

When everything runs on a single fast NVMe disk with modest concurrency,
readahead finishes well before reaching the inactive tail, so locked
folios never hit the tail-rotation path and application performance
doesn't change.

Because all file cache in a memcg shares the same inactive LRU
regardless of backing device (for instance, local NVMe alongside a
slower HDD, cloud disk, or NFS mount), slower readahead can end up at
the inactive tail while fast cache turnover is driving reclaim --
similar to the delayed-I/O scenario Barry described.  When that happens,
the cost of keeping locked folios at the tail becomes very clear.  To
reproduce it, I ran a 256 MiB memcg containing a 128 MiB hot random-read
working set, two fast NVMe sequential readers (generating cold cache),
and two slow-disk readers (80 ms null_blk, 512 KiB readahead), testing
two patterns for the slow readers:

  - Normal sequential reads.
  - Mostly wasted readahead: requesting 512 KiB via POSIX_FADV_WILLNEED
    and reading only the first 16 KiB (~97% unused).

Below are the medians over 5 runs (30 s each, before -> after):

                          Normal seq reads         97% unused readahead
  Hot reads/s             55.6k -> 187.9k (+238%)  77.6k -> 174.5k (+125%)
  Hot p99 latency (us)    147 -> 106               127 -> 111
  Hot max latency (ms)    30.4 -> 1.05             39.8 -> 1.38
  Hot cache residency     33.3% -> 50.1%           40.8% -> 54.3%
  Fast stream (MiB/s)     2745 -> 3012 (+9.7%)     2530 -> 3013 (+19.1%)
  Slow stream (MiB/s)     1.22 -> 24.33            0.25 -> 0.39
  pgscan_file             105.3M -> 24.1M (-77%)   46.9M -> 23.9M (-49%)
  pgrotate_file           83.8M -> 200k (-99.8%)   26.8M -> 92k (-99.7%)
  Kernel CPU (s)          23.9 -> 20.4 (-15%)      32.8 -> 20.5 (-37%)

Even when 97% of the slow readahead is never used, moving those locked
folios back to the head helps the hot working set instead of hurting
it: reclaim gets past the locked batch and evicts the cold cache behind
it instead of spinning at the tail.  Raw workingset_refault_file went
up (+10% / +19%) only because the fast readers streamed that much more
data during the fixed 30 s window (workingset_refault_file /
pgsteal_file stayed flat at 0.96), while the hot working set kept much
higher residency and stopped seeing multi-millisecond stalls.  In the
normal sequential case, leaving locked readahead at the tail also
caused 3.74x read amplification on the slow disk because newly unlocked
pages were evicted before the reader could consume them.

To be transparent, I did also find a corner case where the patch
regressed.  In a heavily oversubscribed single-device 64 MiB memcg
(44 MiB hot working set plus 24-32 sequential readers with 1 MiB
readahead, or 8 readers keeping 8 MiB each in flight via
POSIX_FADV_WILLNEED), aggregate readahead filled the cgroup and
baseline hot residency had already collapsed below 5%.  There,
pgrotate_file still dropped by 51%-98%, but hot reads dropped by
25%-28%, and when backed by a 1 ms null_blk device (SSD-like latency)
sequential throughput fell by ~46% as unread readahead was evicted
early and refaulted (read amplification rose from 1.11x to 1.45x).  In
that setup, with almost no already-consumed cold cache left behind the
locked folios, stalling on locked tail folios happened to act as a
crude throttle.

> The promotion of currently-under-IO pages is most concerning.  I expect
> that the kernel will often perform readahead on pages which never
> actually get used.  Oh well, shucks, we tried.  But giving these pages
> another trip through the LRU makes the cost of incorrect readahead
> higher.

Yes, that oversubscribed corner case shows that keeping locked folios at
the tail can occasionally work in baseline's favor when the cgroup is
already thrashing with almost no clean cold cache left.  Still, that
feels like an extreme, non-representative case, whereas in normal
workloads with cold cache behind the locked folios, leaving locked
folios at the tail causes real stalls, read amplification, and wasted
reclaim CPU.  So I still lean toward restoring the pre-664208a30604
invariant here, and treating any special handling for readahead folios
as a separate topic as Barry suggested.

If this looks reasonable to you, I can fold a brief summary of these
results into the changelog and send a v2 with Barry, Ridong, and Qi's
Reviewed-by tags.

Thanks,
Xiang

