Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FC42606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dLXNp7Je
Received: by kanga.kvack.org (Postfix)
	id B4B896B05B9; Thu,  3 Dec 2026 14:47:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B233F6B05BA; Thu,  3 Dec 2026 14:47:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A38436B05BB; Thu,  3 Dec 2026 14:47:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 869316B05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:47:15 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 81976C012E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:47:14 +0000 (UTC)
X-FDA: 85503705588.09.8DC2318
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 002A1180010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:47:12 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=dLXNp7Je;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796327233;
	b=TZwWewzOCBZMotjLW76LLfOi/J1V3ovLWUwWBpNOMgZaTRz9GO+0EdmXcOHoBJE87jwheJ
	RNvK1bEUz8undxnIzMNIDghWJEJXzBSJsPk6mAR5cfDv3hXWJGjLII/mmjXq3lSjwNmenv
	zwr55E2PhRK4AKhCxg6pJzu0iHHd9Gg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796327233;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=ELX1xGxSubAy152j5LVrkbHZK7OkJmX2/c0PFUCphMg=;
	b=b+ZKdaMUBRaSmZCG50pEgifCW1OpwKQR18tMmlYj24dUW4sufe5QfTQEn+241pKhm03SAT
	iqupMbrkJqBNcJM/Seu/HSYgn/vUHK833JgwbnASYEBHvKln8lV+l6DYULHv8Jb2lqTf+D
	KjYWl0OSdhgSOuN5EEAMff564jG0juc=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=dLXNp7Je;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5DC5F60176;
	Thu,  3 Dec 2026 19:47:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 041101F000CE;
	Thu,  3 Dec 2026 19:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796327232;
	bh=ELX1xGxSubAy152j5LVrkbHZK7OkJmX2/c0PFUCphMg=;
	h=Date:To:Cc:From:Subject;
	b=dLXNp7JecMyucJz6QO5bFvn1yPX+wp9Uf5XHvCnIzHm90N4671rLYMpe5Gg/gJ8Xc
	 G0NL/jdSlGwH5H+xdhgqEDWDoDkGNWzN/bmvUQUIb37AMSGyl1jsUoY9X9P9HaSBmA
	 DXGpNaL9VCgobvaFEC8t8QQqMKCGByv0cszZl4W8=
Date: Thu, 03 Dec 2026 11:47:11 -0800
To: Vlastimil Babka <vbabka@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 Hui Zhu <zhuhui@kylinos.cn>, Dev Jain <dev.jain@arm.com>,
 Zi Yan <ziy@nvidia.com>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, stable+noautosel@kernel.org
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <c2d7ae8fa2bb4eda87566a19f945d11e.1@linux-foundation.org>
Subject: [PATCH] mm/compaction: annotate data race for zone->free_area[order].nr_free
X-Rspam-User:
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 002A1180010
X-Stat-Signature: 6suw4smcmzjx3gdwzbp18pcrkfagiqe7
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796327232-49481
X-HE-Meta: U2FsdGVkX1/xSLyVS97OG+OsaqrtXx9ajrNEcGNWN03kyDt8KrMCqx8HRH4YNxyVT+9ZtDRhLFGx7ckiIMLPRIkh/XczvIxYSEE8xA5yA61CiEvu68QYdkSjoiCHnu3lntdjmHysV8kT065M4k6K0Y6o2WfkcV+e1FdqDTYFqKM1UIciw2UDFMyWTaH80yTs6S514QbeNRI8gB0CEesjvrVugEhpj+sdXT01SiFDU9ebykBXmKDrE5eX95RCHomVTpwOxx3+rcU5xwRkH9IUTYdHqP9aCoNPaccw6L4KXpqQqjYIugqzG8l+PEsZf5xoivxa3psnZ57BLjT6CV5BlUDC865It64DG2B16rD2l+83deCn3FokGxgwkEf0H9qPWHfZ/o3p1HqCh7KRRATZS1GdNktz74/ETiHZsF/6onei2s/ZdNXgWUChdsNpJ2WPpn2Qroot+Syi7nmUUtEUZnYTqatR9lC2qEAPY7JxHjx9GYeI58As7mZAxo8IkFitki6yJQLymOOMc3y4hyk959WhNHyQT0ZBsBuSSZzhW1WzpvxnuKIRSxbuCdQnGFKVsYCtuWhpJhRnmpCIa8spoMnmGoAPhlRcteYPFg9/FrGmE74G3AOfvqGn6VNFoQk4QIOEkgw8qD4j9yOLaYB/iKTyV5eCS9ZreNFis5knd60Wf8uvcX5cMF1XhqCPC5AuJ4en/niNGdedRUnYAukM+LerAr+zg908OMCIuZL3eXeHRE8F8bp+4e5gen0BUXvqhif6KOoPS+YO8qlzuLM9xn35jZFftaF5uGNCNo2ZCFRsToqOo1aFF8T50va9zBytsv8IaiiPkGVICGvh2I6sUQjUv8Pnrr0TkW5/hWCSP/hEtcSem3LMSquLePb5k7RYuJi8w+pvRQiuseisvBCppgcrEoPKiwwEqy9tXW7WEkc7rPspwHhf5zSQedmSgdBo/+K6YfSLB8rL+/ORU3I
 bHj9qcoy
 P1VofQ/K6Z/hGVOENkU2600Hq0RBTxWSzKPOufqsayeGaSr1EWXnNVXOgPEGFhobFg9Hl+4GAI9NNENqZ41zFUdvn0irovlUaFuMuLg/eh3GLz+cQOWbAbIxw/nX8dPIbQ0pFW+vCR1sCM6i3FQsnZXNGVJS7zX1bniLJ802WfQjSQearZhED8gM7OVM6pM3pagoysNMMQ15pwLDgyzKCVL1CTlobm15nMbY0bIvzLZGNo+YSPAqR1RvBVh2gntsDT/wIQdH3nc1FDmPSSgbPoXvJwBHzcjgbT66xSkZF6ynN8IaUQK56QaJuRPoqaMi6lUFdS769zboMwLPjWmHFUyjVFt7DDWGTdcSKs1vk68vmaHMVuo5FRYqvnBNfmA/P8NeIlaTE1SfqGmHVB/4fvU0x3dEuJvMt/mUjThYBa4Sf3xJFNYVqhpp7M+1Ny9wlPZ00WepktGjJoj9lTau2PJyZHPSFwKBDpxiAjmAs6XCPtwxXmVy0V7gPlOnxI+bnUDG2z72pn0T+qeblxEMtnxQCqBsQTgao8CqE8DGyFysQ4tj5CHAqFCDtKtKob4RcJqOWkZBgWawt8oERHY4BzVxx5JcYyxCFBRuAjxxXpiP558+VcJe62YhBDD8oltiMtD0oAaxMcIYQZpeTj1bZrWljGxuGXLyigK0KDJe19wPWtOKmWIPIVly4IdI6WeMDGLQyCntw8cWqDlDkce/VbObqtzdiGqnzCBh4T93DqeQZ+rsRUKy2v7DBoeghWl2hhkRedXnYycH4RgtjyoieDjIiktmwuJUMoemJUquxeCdbMoveDJn4X6rHWe48JaDKmEb7DXZMAqg287aYIdYEaM1SyU1mjZb3zD1JHAKDQyi9ZPNRZIoojJRh5Hui+hCeFUhYrAADzDw183KjOPSuxSuYLyIsD1u9uKRR8X1cI26nSEkH7mUT4ISFDxgpznz/FH02kiFWKZEW54aZeKjhnfMTEgz9
 aZWpJNSH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

From: Hui Zhu <zhuhui@kylinos.cn>

KCSAN reports a data-race on nr_free which also exists on mainline:

  BUG: KCSAN: data-race in fast_isolate_freepages+0x284/0x1550 mm/compaction.c:1589

  race at unknown origin, with read to 0xffff9894ff3dcb60 of 8 bytes by task 179078 on cpu 12:
   fast_isolate_freepages+0x284/0x1550 mm/compaction.c:1589
   isolate_freepages+0x52/0x650 mm/compaction.c:1722
   compaction_alloc_noprof+0x36e/0x3e0 mm/compaction.c:1850
   compaction_alloc+0x21/0x30 mm/compaction.c:1880
   migrate_folio_unmap+0x7f/0x820 mm/migrate.c:1177
   migrate_pages_batch+0x37e/0x1200 mm/migrate.c:1762
   migrate_pages_sync+0xce/0x560 mm/migrate.c:1928
   migrate_pages+0x8c6/0xc20 mm/migrate.c:2037
   compact_zone+0x539/0x10b0 mm/compaction.c:2660
   compact_zone_order+0x1b8/0x230 mm/compaction.c:2795
   try_to_compact_pages+0x20b/0x630 mm/compaction.c:2851
   __alloc_pages_direct_compact+0x98/0x2b0 mm/page_alloc.c:3722
   __alloc_pages_slowpath.constprop.0+0x452/0xdf0 mm/page_alloc.c:4401
   __alloc_pages_noprof+0x28a/0x2d0 mm/page_alloc.c:4794
   alloc_pages_mpol_noprof+0x1b1/0x470 mm/mempolicy.c:2270
   alloc_pages_noprof+0x7a/0xe0 mm/mempolicy.c:2347
   io_mem_alloc_compound io_uring/io_uring.c:2848 [inline]
   io_pages_map+0xb9/0x330 io_uring/io_uring.c:2892
   io_allocate_scq_urings+0x231/0x300 io_uring/io_uring.c:3933
   io_uring_create+0x29c/0x9c0 io_uring/io_uring.c:4091
   io_uring_setup+0xb6/0x100 io_uring/io_uring.c:4203
   __do_sys_io_uring_setup io_uring/io_uring.c:4230 [inline]
   __se_sys_io_uring_setup io_uring/io_uring.c:4224 [inline]
   __x64_sys_io_uring_setup+0x66/0xe0 io_uring/io_uring.c:4224
   x64_sys_call+0x1816/0x1d90 arch/x86/include/generated/asm/syscalls_64.h:426
   do_syscall_x64 arch/x86/entry/common.c:51 [inline]
   do_syscall_64+0x70/0x2a0 arch/x86/entry/common.c:81
   entry_SYSCALL_64_after_hwframe+0x76/0xe0

  value changed: 0x00000000000002f4 -> 0x00000000000002f5

nr_free is only updated with zone->lock held, but fast_isolate_freepages()
and fast_find_migrateblock() read it locklessly to skip an order that has
no free pages.  page_alloc.o is excluded from KCSAN, so the writer is not
instrumented and the report is of unknown origin.

The race is benign: a stale zero only skips the order for this round, and
a stale non-zero just finds an empty MIGRATE_MOVABLE freelist under the
lock.  Annotate both reads with data_race(), following commit af1c31acc853
("mm/vmstat: annotate data race for zone->free_area[order].nr_free"), and
say at each site why both stale directions are harmless.

No functional change intended.

Link: https://patch.msgid.link/20261102081919.80625-1-hui.zhu@linux.dev
Fixes: 70b44595eafe ("mm, compaction: use free lists to quickly locate a migration source")
Fixes: 5a811889de10 ("mm, compaction: use free lists to quickly locate a migration target")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Dev Jain <dev.jain@arm.com>
Acked-by: Zi Yan <ziy@nvidia.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: <stable+noautosel@kernel.org> # KCSAN annotation only, no functional change

 mm/compaction.c |   14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

--- a/mm/compaction.c~mm-compaction-annotate-data-race-for-zone-free_areanr_free
+++ a/mm/compaction.c
@@ -1601,7 +1601,12 @@ static void fast_isolate_freepages(struc
 		unsigned int order_scanned = 0;
 		unsigned long high_pfn = 0;
 
-		if (!area->nr_free)
+		/*
+		 * Opportunistic lockless check.  A false non-zero is fine, we
+		 * inspect the freelist under the lock.  A false zero is fine,
+		 * we just miss this order.
+		 */
+		if (!data_race(area->nr_free))
 			continue;
 
 		spin_lock_irqsave(&cc->zone->lock, flags);
@@ -2031,7 +2036,12 @@ static unsigned long fast_find_migratebl
 		unsigned long flags;
 		struct page *freepage;
 
-		if (!area->nr_free)
+		/*
+		 * Opportunistic lockless check.  A false non-zero is fine, we
+		 * inspect the freelist under the lock.  A false zero is fine,
+		 * we just miss this order.
+		 */
+		if (!data_race(area->nr_free))
 			continue;
 
 		spin_lock_irqsave(&cc->zone->lock, flags);
_

