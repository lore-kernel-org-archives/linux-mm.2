Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9DB7C606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 13:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=be0alBAN
Received: by kanga.kvack.org (Postfix)
	id A05546B05B3; Tue, 15 Dec 2026 08:16:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 98BE46B05B5; Tue, 15 Dec 2026 08:16:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 854D66B05B6; Tue, 15 Dec 2026 08:16:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5D4B16B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:16:27 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C7D9A1A065E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:16:26 +0000 (UTC)
X-FDA: 85546266372.27.7C6C0B0
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	by imf10.hostedemail.com (Postfix) with ESMTP id A2212C001C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:16:21 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=be0alBAN;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf10.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.114 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797340582;
	b=hu11iCrzu7wjErasjjnewBMLp0bQmfIAdab4xTMzAaVkNa9B/ZRld6E4KNQMzc/0dlPiUF
	w4TpC1PztevXbMOtGOgr83dCqcWzce8QrNiMfgIO5o/L/UGBr6zlz2LDsDqXqf50ZSO3o7
	iZpo/84JzV1MEeoLFIebxxGBSbkX9Ok=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797340582;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=oax0ltW+gIxHnLvW6CMUNEv4aohrxyCB7poiE4wbUt8=;
	b=OmbgQs5N7GoEg0f6uWHfCScQtGWee7LQlk0DwXvRI/tC9g9PDcLJf71tX11nFEn8Icym71
	9WCegzZMJZQqAGZsw2CxIFw7ZRztn5GvqdkVD7ACAGcGIgzy0hCxXALqPXuRFDCui/8dAw
	FMYyY9Fu2Q3SQugK+JwwRDwYRZmVqRo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=be0alBAN;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf10.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.114 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797340576; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=oax0ltW+gIxHnLvW6CMUNEv4aohrxyCB7poiE4wbUt8=;
 b=be0alBANSWJxJmNTS7T/Sni37vGKu0nfHR0vFBwXRnQZ4cBUnY2RpNxqWebxCRr4OMJxEN
 6H8nLzFQczFHvLAFQZ1ZxEqp8S+ByB9JUe0TRhHW4P+Lew4hDMzjJC5gA0ubdRcIM7WiCB
 q903fL6GsrPS5R7GGxdElYxihNZSTelq58rPefPM5kqMUeqUfrmFzde5S3YiUCs147SlFZ
 qctT4Gm7m8UP+RWzq9MPqJgLiWqt/s6ToXtLEKunZKhSKZ6Ur8+GvOgOcBuqDBr0o3ndCd
 FqVO8QCuqJWOjikg/4bh66ImOsJO0yVIcA0LuzDf6o2EX4BN1oQPl2d1rbk0dA==
Message-Id: <20261215131554.799168-1-liuxiang.277@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
X-Lms-Return-Path: <lba+26b213d9e+6963be+kvack.org+liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 21:15:51 +0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.20.1
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, "wang lian" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: [PATCH v2 0/3] mm/mglru: fix premature OOM under min_ttl_ms
X-Stat-Signature: ou5cfjswu6yxut4558p9sfimh63ku3k8
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A2212C001C
X-HE-Tag: 1797340581-738900
X-HE-Meta: U2FsdGVkX19flxdkbT4ogzhQqQOQsT7gg6ixAlVfKTxunsCARt/8no0qtthbpBuzPUsDHqv5t8UJbkYa+rVl9lpe8gQJTdqqbNcY5zttDj5uO29INdZZYgrkrZfnezZlvAQ3XqHGHDjcI4dc7Na5TgEhlSoEwCECM0b41eOoO+9MDA2y+Ag+7elwJ83mz9Cfmxt/MA+lIC+J7VNInfn8WbCxlv781HUjkWnYFhrYQDnccaMaxYf5AeynjrgCGbt5J4SMXCnqG+r6kD0Ab/lww3GYbEIpsQVxqJfi/IF7Xcy0pSOpQlBiRn+57B3PW0FaEi8UfgbDsYqGHiqIBH5iMnvFXMSTC+7xxKq1Qw9dCsvnazIyIEYcxgcjFXKb7AE3Fv2lMr1D+R8d3Hl/zdD6R1Y3lppSJQYPQXFLXRgOaD+PqWMtY4ItejjFp0vojj6RanWNm+4J+Ki/sJS5OP69Vgf330uaSPpM8Jj0jZL+807ogFlr5CwvC0c22b/buIGcF/+7+zHRvwTqY5Z45e5JMrq+Xl8VDWSZxV79XlsskiAuqWFal0FE8SkVQ47P5XNHHIuO2+PT1rPPJhdujC1wSLbHELU6D85chzRJs3BkTmtBloc8dCLppnAy7wH9kqhvKnWmdHrrcuU1tROaV9GUPvrrC52idD+BH0alMCKS1iOrn8+BrvU7ezT0DOcGaP/8/r2T9CioWjP8/RrDpuutk005tOqTCpfTu37NRQrg4AzpqVUc3vzJgMtBwHcOHUnc18kOvjRTs7pXPCTbjCYdAqO1bQPeQYgB/8zFy1OfOqarUlicF2IIFCs4m27c2cxwzsVMehiLZkgnjmveK6Qe9yVv88yHcJSWN2mRV2g1LIGvJ006JZVz8eq9NTgfTlOQkeRJrw78FXW4dFqedGDF7fpoARq3rD3okgswvvMrX6uke+2e1vde0rIv7EDQWFu/+OvmEMiw4rp453T3Jb3
 Q9y9bAqK
 yIB5g2jhfQ99zQLmQcGW50qKIMy0qHPLB6ciq4Lbztyr2LGBI1AkV/+/UCk4UDENzqEhQ53VSRayuDWeG7ua1YYhfWGbHxx/30GC+BSGa9nC9ouwYWU9eXxJMcVIN8T4Rfk2HrXmIfC49Z8Hh9YOcLOzYooo/h2U2dW89fBONtQzkDm597zm+0wEHidRGf2mbmj7yV9U1HyNZ7AyBJtGYHWJ7Dl1pH1a9ZLEJPDoF08bGwEKud6gs96/XznGnRwcyE8waGis8MeNmw25fJe8qvJwVJrxR1y68/jlO9mIE+FK8iSsn+sjdeA26/lNX9BL+iXo1H1MRzVgAK7sGIMOPf0wavw8fviE+VwHcF73djJ5TkKOoJXLVbk5nmLAjl1pEusU4vgcIkWdhvkbYqi8lV0rNIM5Qq7yBA6IQhDYneZEDcVwyQMAzjwR7H27bzLeecVFfkI8jY0O4jMDU9KonKpNKVlXpBxaxtYA3Qk17g58nZk/SSza/cOEyrTurIpAJn60Q9vPYxASsNm14syNrZmqLW8ymM9o6aH3MCn+4yii5PVEvSfRUzvlWXg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes premature OOM kills in lru_gen_age_node() when
min_ttl_ms is enabled, following the discussion with Barry Song and
Bo Zhang [1] and review feedback on v1 [2].

Overview:

- Patch 1 skips lru_gen_age_node() during boosted reclaim
  (!sc->may_writepage || !sc->may_unmap), mirroring
  lru_gen_shrink_node().  Otherwise, because sc->may_swap is cleared
  during boosted reclaim, anon-heavy workloads with few file folios can
  hit a false OOM even while the node is balanced above WMARK_HIGH.
- Patch 2 removes the ineffective set_initial_priority() call from
  lru_gen_age_node(), where sc->nr_to_reclaim is still 0 on the first
  pass and where patch 3 caps priority at DEF_PRIORITY / 2 anyway.
- Patch 3 caps the priority passed to lruvec_is_sizable() inside
  lruvec_is_reclaimable() at min(sc->priority, DEF_PRIORITY / 2).  This
  lowers the first-pass per-memcg floor from 16 MiB (1 << 12) to
  256 KiB (1 << 6) to avoid premature OOM across many small memcgs,
  while naturally avoiding Sashiko's 1-page residual issue and
  preventing tiny idle cgroups from aggregating to suppress min_ttl OOM.

Changes since v1 [2]:
- Patch 1: carried Reviewed-by from Barry Song, added Sashiko
  Reported-by/Closes tags, and quoted the relevant Sashiko bug report
  description.
- Swapped patches 2 and 3 per Barry Song's suggestion: patch 2 now
  solely removes the ineffective set_initial_priority() call from
  lru_gen_age_node().
- Patch 3: switched from node-level summing (lruvec_reclaimable_size())
  to capping priority at min(sc->priority, DEF_PRIORITY / 2) in
  lruvec_is_reclaimable() as suggested by Barry Song, addressing
  Sashiko's 1-page residual finding and keeping max_zone in
  lruvec_is_sizable().  Added Sashiko Reported-by/Closes tags.

Out of scope: per-memcg min_ttl enforcement during reclaim (the first
issue noted in commit "mm/mglru: restrict eviction accounting to
eligible zones") and high-order (sc->order != 0) OOM handling.

Testing (512 MiB QEMU VM, MGLRU enabled, plus W=1 builds with
CONFIG_MEMCG=y/n and CONFIG_LRU_GEN=y/n):

- Many small memcgs (72->176 memcgs, <= 4 MiB clean ext4 file cache
  each, min_ttl_ms=1000, boost=0):
    baseline: OOM-killed reader at group 110 (oom_kill=1)
    patched:  completed all 176 groups, reclaimed 62,150 pages
              (oom_kill=0)
- Protected memcg (one memcg holding 160 MiB of expired file cache below
  memory.min=220M, alongside an unprotected young pressure memcg,
  min_ttl_ms=20000):
    patched: kswapd OOM-killed the unprotected memcg while the 160 MiB
    protected cache remained intact byte-for-byte
- Boosted reclaim (512 MiB swap, ~270 MiB of expired anon pages,
  < 64 file pages, ~172 MiB free well above the ~10 MiB high watermark,
  ~6 MiB watermark boost, min_ttl_ms=10000):
    without patch 1 (patches 2+3 only): kswapd OOM-killed the anon
    workload during boost
    with this series: 11 boosted rounds returned early without memcg
    walk or OOM
- 70 x 1-page expired memcgs (70 expired memcgs holding 1 file page
  each -- 70 pages total >= MIN_LRU_BATCH, each below 64 pages --
  alongside a young pressure memcg allocating anon memory,
  min_ttl_ms=10000):
    patched: kswapd still triggered OOM on the young pressure memcg
- Empty/tiny expired memcgs (20 expired memcgs totaling 11 file pages,
  or 20 empty expired memcgs, alongside a young pressure memcg,
  min_ttl_ms=10000):
    patched: kswapd triggered OOM as expected

[1] https://lore.kernel.org/linux-mm/20261203160122.1562883-1-liuxiang.277@bytedance.com/
[2] https://lore.kernel.org/linux-mm/20261209143133.4163015-1-liuxiang.277@bytedance.com/

Xiang Liu (3):
  mm/mglru: skip lru_gen_age_node() during boosted reclaim
  mm/mglru: drop set_initial_priority() from lru_gen_age_node()
  mm/mglru: cap priority in lruvec_is_reclaimable()

 mm/vmscan.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)


base-commit: edb1ba61d5cb8543fbb3f23d745a5a87c0530ba3
-- 
2.20.1

