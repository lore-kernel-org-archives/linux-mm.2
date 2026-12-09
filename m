Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFE1C606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=TbuAnmOP
Received: by kanga.kvack.org (Postfix)
	id 4A5966B05B2; Wed,  9 Dec 2026 09:32:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47D1A6B05B3; Wed,  9 Dec 2026 09:32:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BB816B05B4; Wed,  9 Dec 2026 09:32:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D1C2F6B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:32:03 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 645DA4041C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:32:03 +0000 (UTC)
X-FDA: 85524684126.18.40940DF
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	by imf25.hostedemail.com (Postfix) with ESMTP id 344BCA000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:32:01 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=TbuAnmOP;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf25.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796826721;
	b=mOiLrr7Tl6WvcwrSjoASk78ze2vaG9skfckncbAZd0NtVcyiIfX9WapVmHU4j4w0mTVNtj
	W4gex6yAIN3NEkRoxyq3efkpzhw5EjPgpVFiE5cLgiz+5AYF1uTRp1o4xnD+gT1QywsgPH
	IKcoIjaD8lwLp49nhpeQrhWguF9wJUE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796826721;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=s9EbPz7rUwxOnZV9MtEEDOvxNPyclYg5z+aNRGoiB6I=;
	b=1bRr0mlBPA0m9ldwuG8O8zrZa10fId919dY9mqJCQi8nocgqDQhaa9mcGW2p+vjmfD1+f2
	VA3DlWDMj+s5BhE+7OPGKb4Pt/V+Qs/0JGkCk03GH1sSzKIKAmUCl7RVq+VCJfeWWEywTW
	Gzogs+Yz+pUCz9oxyp993yqvqF6gFYM=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=TbuAnmOP;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf25.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796826716; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=s9EbPz7rUwxOnZV9MtEEDOvxNPyclYg5z+aNRGoiB6I=;
 b=TbuAnmOP5e8UyKZ1ZF8hl3RS2e65MOMA8+iPuQ+ljV3UJl2PrHLDj7Pj/lMlVP4yzlbMib
 YI78/jzFyX7Bl7km5twkBARBRJFHKZxevQ/aWlJkWynlYIBBxrrSmGAu0t3DY6ELmc8+FZ
 oK+P45PzXTq8i6armhUN7fjkegeK2/mu9wzDijijReH7f+u+RccZzGTBhccuiwBzJoh34N
 CbGxYImjT4pzEMgtdKhrTfSFN3hKCl88KyCt/GUznHXX3t+HcWDJjBwLmfGeAJRv9JquRE
 eCTuKFOrGp86R+HHM2eYwF4ZQV+bZIAcoRHjxGo7Ufq7gNgYAnv8F8XrNo+X1Q==
X-Lms-Return-Path: <lba+26b19665a+f85ead+kvack.org+liuxiang.277@bytedance.com>
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 0/3] mm/mglru: fix premature OOM under min_ttl_ms
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
Message-Id: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
Date: Wed,  9 Dec 2026 22:31:30 +0800
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Content-Transfer-Encoding: 7bit
From: "Xiang Liu" <liuxiang.277@bytedance.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: fpq6saacbfwofp5ayufgft644gcuwha9
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 344BCA000F
X-HE-Tag: 1796826721-132111
X-HE-Meta: U2FsdGVkX1/jOahvkPpveUYl7W34dJ0R1w+i3FKNDWCkBsbGX9LutA2K2bWSDBIYpgacCrFO8JEnKjZ8sNmYkI0jqg5Zww9xLAtQXbvju5BG1i75cBBV70JvPCO+Rrs0FT7JWg44c0MWPIo8guBLBgSTcyyvqYVrzG+DnnK3Ttj4+4fGFb+GdVOM3XVt41OXChnw+OLM4Psx/B63uwq93HeIYWRNKazzgPhKJ5NqTlu2UV9FsHpFL4X2mggPa3HJoinKQqcCx1vPt4lBmS3Hl1zEBJwGPV6KnwG9cPnRJy4fTRcrWqk7B2SpxYELC9mcO3MPKewMmGbdnJtXfuMUgk3ZzaoTzl0/mBID635jIks6LF8+jP2B7+1WbZXGsTEn9zUAlhBGfAgE+PoaowS7Fz1Ld8MR02YvNlkL5ZA8O+bErWnwy9Tji/SzEkgj95007TWc19pTKNnxzkg1xUeOtgShBI3oQs3Ir6mOiU4x78I9rHYIPgAGs3Us2TD8jqIfisNqqnCEdsiPzFzUF4vCtbNP6M+EbajbUQu7sE8oiDRtVop+jePPKoGGNzvq0CTsBvUsegmSXFYlzkINvnjDQ1jVnkvJ7deoV7JzjwwEjtXdRSEBrPL2N23DLT9/aj77hDkEvTBZAZdD38QI3tWfsFTeP7XrOcaqPogjVfrEmYs+qGjxsGHnYS7dYMiibGW6syKxV5dKPkutVgFFkVTi9u/eGz4AyfwBXbHQ580tbsoMJBgYo0hyvRGfqjAx9tY9uUTPUzvMdc+bxL/khhXsRdosaT2YiUzR9I23QQtN2g1aE0xxZhTiyAuy/cSmYNsEKTDvNR6O7ixUya9pv+ZDNwNscDy5WRv/foe6Z59LaUUb/uPAH6Dv1SEZ9C/YjimB0ukp6hngiWL/i+lkwW/xj41uSeKask3wA58jLyzog6iP/GRcMSnk3yZT3Dnrxdjq2ainSMXZaCFTOcDqrdT
 fz0ULPmt
 ztrQSx3qx1A6iLVdER27jLrmor6C8+pfvS/B8v/pG6R4hxhEkWdm6MHwRXF351Wk8MFvw24d6r2SM1FmBn8lYq2FiomKH/Y1oF7RWGPe9g16TmAO0Tf7dX35G5PLpYxGyQglkge67dSIHqnqQtGKJ65HyGDOPZBK6vqK/sz+AGaExRwCG0E8EpZ/5wEuAv9N3KW7cbOdjT01OhuoUpuTKlcv6XdLlIS64axM72SESNI/m1FfLmXf3Ou2nFGhDexxnChhOebBgtdEN6WbhG41eUU5G6r0Cz1UljoGJgc5WQb3bbfsjybXYeXtjNxOSs5WGWrxUYWPBPWFlBPY7UHUGLvg9Fge/4WwPAlv8TAC0wZcTs/k7LRmYzqg01H+9bM8er3K4QkXbrFPDXy3PVbxmuZ1v9gI61MFm42WsbpsoUEEcT+5lkuIlnscuuuyXGOf85kE99JyHoQHJSPfdWrmHN9IoqoLswuLSOp9o
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes premature OOM kills in lru_gen_age_node() when
min_ttl_ms is enabled, following the discussion with Barry Song and
Bo Zhang [1].

Overview:

- Patch 1 skips lru_gen_age_node() during boosted reclaim
  (!sc->may_writepage || !sc->may_unmap), mirroring
  lru_gen_shrink_node().  Otherwise, because sc->may_swap is cleared
  during boosted reclaim, anon-heavy workloads with few file folios can
  hit a false OOM even while the node is balanced above WMARK_HIGH.
- Patch 2 decouples the min_ttl OOM check from per-memcg
  lruvec_is_sizable() (total >> sc->priority).  Instead, it sums
  evictable folios across unprotected, expired memcgs and triggers OOM
  only when the node-wide total is below the priority-independent
  MIN_LRU_BATCH threshold.  This avoids premature OOM across many small
  memcgs while still preventing empty or tiny expired memcgs from
  suppressing OOM during thrashing.
- Patch 3 removes the now-redundant set_initial_priority() call in
  lru_gen_age_node() (which was already a no-op on the first pass since
  sc->nr_to_reclaim is still 0) and drops the redundant max_zone
  parameter from lruvec_is_sizable().

Out of scope: per-memcg min_ttl enforcement during reclaim (the first
issue noted in commit "mm/mglru: restrict eviction accounting to
eligible zones") will be discussed separately, and high-order
(sc->order != 0) OOM handling is being addressed separately.

Testing (512 MiB QEMU VM, MGLRU enabled, plus W=1 builds with
CONFIG_MEMCG=y/n and CONFIG_LRU_GEN=y/n):

- Many small memcgs (72->176 memcgs, <= 4 MiB clean ext4 file cache
  each, min_ttl_ms=1000, boost=0):
    baseline: OOM-killed reader at group 110 (oom_kill=1)
    patched:  completed all 176 groups, reclaimed 63,671 pages
              (oom_kill=0)
- Protected memcg (one memcg holding 160 MiB of expired file cache below
  memory.min=220M, alongside an unprotected young pressure memcg,
  min_ttl_ms=20000):
    baseline & patched: kswapd OOM-killed the unprotected memcg while
    the 160 MiB protected cache remained intact byte-for-byte
- Boosted reclaim (512 MiB swap, ~270 MiB of expired anon pages,
  < 64 file pages, ~174 MiB free well above the ~10 MiB high watermark,
  ~6 MiB watermark boost, min_ttl_ms=10000):
    with only patch 2: kswapd OOM-killed the anon workload during boost
    with this series:  14 boosted rounds returned early without memcg
                       walk or OOM
- Empty/tiny expired memcgs (20 expired memcgs totaling 11 file pages,
  alongside a young pressure memcg allocating anon memory,
  min_ttl_ms=10000):
    patched: kswapd still triggered OOM on the young pressure memcg

[1] https://lore.kernel.org/linux-mm/20261203160122.1562883-1-liuxiang.277@bytedance.com/

Xiang Liu (3):
  mm/mglru: skip lru_gen_age_node() during boosted reclaim
  mm/mglru: decouple min_ttl OOM check from per-memcg size threshold
  mm/mglru: clean up redundant set_initial_priority() and max_zone

 mm/vmscan.c | 42 ++++++++++++++++++++++++------------------
 1 file changed, 24 insertions(+), 18 deletions(-)


base-commit: edb1ba61d5cb8543fbb3f23d745a5a87c0530ba3
-- 
2.20.1

