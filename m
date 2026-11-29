Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8617D606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 14:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rDfVbtRV
Received: by kanga.kvack.org (Postfix)
	id 7256F6B05B0; Sun, 29 Nov 2026 09:24:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6AF646B05B1; Sun, 29 Nov 2026 09:24:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 59DB86B05B2; Sun, 29 Nov 2026 09:24:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3C74E6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:24:26 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A19E71C3EE9
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:24:25 +0000 (UTC)
X-FDA: 85488376890.20.F7D5610
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	by imf18.hostedemail.com (Postfix) with ESMTP id 8C8201C000E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:24:22 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=rDfVbtRV;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf18.hostedemail.com: domain of shijing.wuqi@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=shijing.wuqi@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795962264;
	b=S2QXwl+xbM7VhPrVMGpqUJNXiPwR/+tEDBYqo18ILUuH6nhb7VBFaui4h6vZ9kD9UryUas
	/gr6h6FQl+LF53XloiIqUATr3aYGfiu9cXQEDzss8Ofl7UkxBOL+rTVUmbf3SvNoOt19Ef
	AfKyO5EbPZAX/qUySxyO6+NXKKPyGLc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795962264;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Le2Eva2YKukjLTlUapKRIIG4qmX6Xkfwrjs9tC1GITI=;
	b=TNWmUEdXhb3JlZAZK2gJaPQDxc/zOw8oTXbmUZI+zcSQMk+e1xzzJhUGLMOeJJrtqPVhrY
	AnYZQRxs+PTccdaFnJVeyeNrcnFTcDuPYyf3PgjNVuf7FFZdXoZZR4tatn8RzYAVCFE90W
	E34/Ta1kpd/T5zPE8sGhtoid/E+eZy0=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=rDfVbtRV;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf18.hostedemail.com: domain of shijing.wuqi@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=shijing.wuqi@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1795962259; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Le2Eva2YKukjLTlUapKRIIG4qmX6Xkfwrjs9tC1GITI=;
	b=rDfVbtRVW/6bKG8/N3RNqU3+OIoVwJYkibXfL/S2W0+6d9Dlrk/eRcdmk4qfM/qcnZ+ogFIVq+pp/t7OtdqMhnyWRBKfj/t92CGLgMTlKgRDlDFU96e7oCY6yfl0J6qO+iV5kn0Qp8VFjXA4OMVifGcGWRWFmHjirSCknMNIVrc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045133197;MF=shijing.wuqi@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XFcpHDM_1795962231;
Received: from localhost.localdomain(mailfrom:shijing.wuqi@linux.alibaba.com fp:SMTPD_---0XFcpHDM_1795962231 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 29 Nov 2026 22:24:16 +0800
From: Qi Wu <shijing.wuqi@linux.alibaba.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Mel Gorman <mgorman@techsingularity.net>,
	linux-mm@kvack.org
Subject: [PATCH] mm: page_alloc: do not capture HIGHATOMIC pages
Date: Sun, 29 Nov 2026 22:23:50 +0800
Message-ID: <20261129142350.123923-1-shijing.wuqi@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ts558n4pkk8967ctafifejhms3p8g7of
X-Rspamd-Queue-Id: 8C8201C000E
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795962262-920876
X-HE-Meta: U2FsdGVkX1/MB76hzT3YlB1kLaK95/9PJ2NcarXmNH7yqdnPHmAT48hSOa7YmurDIR9y6p0V90Aak4FYQehBh1QXojer5jV8ii3AVoa1Dw943FINamrBC4fuJwd1GIfaDDUpUdOMF1TAu0aLQdb/OP5OJ5bC4eGRdwZYmrmrpwTcfH2KcfLL+V97vQ93Wyt5z7xyY+zExVmjlS1E3BPcCaC/+7azWzzKrYKJMmDPZnxVQ3Cl45EyrveSS7lDd9ip4lZzb9ynAkMXdlQKEBlv8asv3ai7/KYAnlsI+eTcEquHUDpJmKFTZcyIsYr2/ox9dngQ8YDoIDqOs7XCW77T1+6cEQvMoKdAteFm1ivv/yoUNTe1VqC/lFJa7U9ucK0CXv59Lwu4S8zBel/Tftn+bjQkOlbQcPk/Pi7XcCUnKTjhZJ9L+MlLzIZHCol0/K4a0wFrcxUg6GX0FTRPq1TFAT0naK+XkjQ3dMoxB9INr6emC5COwVQpcpxofBsJWzzaHhFvNAzxuITwEeZF1k4UPMPPyxum4eRmcrPXTBP8/QmAcaPmzliDavtnZE8dPUAM7IZB6l5G7cm75UYudFna5tVnk1dHerLUgO89EcCuK1sNZf/H7XG7tZBhI9NlFMncbsIq7cw4+1/Nvij5VKCuQpbnpdrSd4qSPQyq3dKJf2AX+M8TSd7e1T/7pMs5kFyQxwRt9LCuFaupNQZW+AC0SoCuycB7cVinfiTRSS2sxasH0JNEVvkUYFMm9DqXdqNGOgR+ylJQhFGHbIAWhdsFw7Vs4YSpSGSrFxc+42a6rEjkJNIuL97i+8w5I2jhWarZFp0ZC+roNZPk/b53sgQotiqhs2Ir+IoWw3KSF72g8gtn1fs8GHcqxlTSh6C2ZX7rhnTK10U3KDipsWHTVp1axoKJskoF3jGOEOA7daj1spFnB2VAdNrVjAOUlsrlavvU5iWigggCL7f1Vn7Agwe
 jMo7LQtU
 2xVWqjo4YGDSiVm6EDmYajw0bRVnhI0uRxIK43Fy1rs0AtOTJMlJfO5Z63mFR8sG6B5/zG8o/uQpMzP4GQydV3G5qLHbbu300Q0H2UsnaIOfahHvV3U1Kt6iND7GqNbeuK2Mu/PwkScbT9dZC+uhULx9bsE4VCIZKdQ7R7uh/ql1a0Mt+IdPPMSOA426rUBNJg886gsS/34rIEUyc8GKx+A9y0AfwY+efEkYQej1YRkmnrPivJVlKDVQLd7bHNHIgTd07A6y7PksvR2JoO3pCoXKg1ydI0QqGHnd8M4DRZyLokOUNoP1NWHPKiRDOi1p+zn97KjtV5fAskHuBRm+0nL10hWs5a2qLkBGKyR4se0JHpdscMwDrAWg+IdvkonAGv3VBRjnt0oQMqA8GCqExqUzdX9tpIaKiFfaW/NOtKqmck/fJ6N/3YtBtz0pOZPvFefOwpoBS6fh2/cHSscuaonHPig==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

compaction_capture() filters CMA and isolated pages but not
MIGRATE_HIGHATOMIC. A captured page bypasses the buddy freelists, so it
escapes the ALLOC_HIGHATOMIC check in rmqueue_buddy() and the
nr_free_highatomic watermark accounting: a plain blocking allocation
can consume a page reserved for atomic allocations. HIGHATOMIC pages
reach the hook through PCP drains, which re-read the pageblock type
before calling __free_one_page().

The gap has existed since capture was introduced; commit 7e8756d7ad22
("mm: page_alloc: fix non-movable reclaim storm in defrag_mode")
widened it by sending non-movable order-0 allocations through direct
compaction when defrag_mode is enabled.

Refuse HIGHATOMIC pages like CMA. The page then enters the freelists
and the allocation falls back to get_page_from_freelist(), where the
reserve checks apply.

Found and drafted with AI assistance (Qoder); build-tested only.

Fixes: 5e1f0f098b46 ("mm, compaction: capture a page under direct compaction")
Cc: stable@vger.kernel.org
Signed-off-by: Qi Wu <shijing.wuqi@linux.alibaba.com>
---
 mm/page_alloc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913..4443d715df2d 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -735,6 +735,10 @@ compaction_capture(struct capture_control *capc, struct page *page,
 	    is_migrate_isolate(migratetype))
 		return false;
 
+	/* HIGHATOMIC pages are reserved for atomic allocations. */
+	if (migratetype == MIGRATE_HIGHATOMIC)
+		return false;
+
 	/*
 	 * Do not let lower order allocations pollute a movable pageblock
 	 * unless compaction is also requesting movable pages.

base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8

Notes (not part of the commit log):
- Checked against akpm mm-unstable (890dc639d8a3): compaction_capture()
  is identical there. The in-flight freetype_t rework and the
  "claim blocks captured for non-movable use" RFC touch this function
  but are not queued yet, so this applies cleanly to both trees.
- The hit rate of this path can be observed with the
  mm_page_alloc_extfrag tracepoint (fallbackmt=HIGHATOMIC).
-- 
2.47.3


