Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8DC0606A33E
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=fwhf1jTr
Received: by kanga.kvack.org (Postfix)
	id A026D6B05B8; Wed,  9 Dec 2026 09:34:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D9686B05B9; Wed,  9 Dec 2026 09:34:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 916FF6B05BA; Wed,  9 Dec 2026 09:34:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2DF256B05B8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:34:41 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C6123160147
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:34:40 +0000 (UTC)
X-FDA: 85524690720.27.4284FC3
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	by imf29.hostedemail.com (Postfix) with ESMTP id DF282120015
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:34:38 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=fwhf1jTr;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf29.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.115 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796826879;
	b=FwIBTRbKT59A7junOHe4ZOMynrmHf8asTdN1FQr2B7kO7pOpsS0CQyu7zGZbbXUwmIDUbA
	SLL1nmyXd1O8JAbdu8QVTAOTkLdlGN5HJObRQsrWTB+BLVULSKM1ZOhOQn4dmngd7tO6P7
	sCpJRcx9SGeUOwRagTMNUbowuL09dQw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796826879;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nls59bcTUOl6VjdXvqQ9wUdBdUPNeqcWN3IZiu5tIjs=;
	b=urx8RAHcweJJ2UfwCwwlch1yWKXzatDH37628CalBwTEi+COwThKiD1bM2TY5jX9nQmvaY
	bBxmOC1zeg8GqnDb1T/MYjYtq8wwzKefsPGhdgAQD8Lj380C1DLnYnlIYQ1rEidSaO0oUB
	FurWUw1AR1STRKspt1lFTtok5e8ydy0=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=fwhf1jTr;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf29.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.115 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796826874; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=nls59bcTUOl6VjdXvqQ9wUdBdUPNeqcWN3IZiu5tIjs=;
 b=fwhf1jTruEDfSEoVS7HID9G8x3RUkcK2Y+xCnLxhBX7p0wBwaUkk+ch1s4ZJuW4nurZlVq
 KmECDsmGdHmO/qFqrIo4d2jO76KIyKdnV83sYWda57zZE8fiQWvJG2DjOcXZzmHS8qimhO
 9P0AUm2YH4jt++U6SrTalvD/WMVAQJfGpaWMtMwOYh0gJp+5gOXfyRzfofvkN6KHONIfpv
 4FKMq+WbMIfPvXqvKe7/7FWF1FQTSYIaxu0okRuOFzP9TxPUgyYgvqnTPcnrYNSRFuS5z5
 nb8Mg/bU/725lBXXn7CVcxqpQOrLl9I6wo84MVM81HiBO8+diprVwIAyeTQPRg==
Message-Id: <20261209143356.4174114-1-liuxiang.277@bytedance.com>
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Content-Transfer-Encoding: 7bit
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Date: Wed,  9 Dec 2026 22:33:56 +0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
X-Lms-Return-Path: <lba+26b1966f8+d2dfd0+kvack.org+liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 3/3] mm/mglru: clean up redundant set_initial_priority() and max_zone
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: t6mx6ykea6dsmt8ef3o3srqufbsz8gu6
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: DF282120015
X-HE-Tag: 1796826878-54082
X-HE-Meta: U2FsdGVkX1/q65dIB1f3HhoSYHmon0vdWh7LYnHABEqh4M9xS/KjOJNXl4P5DB57Uy3xgW2im/jkEEqniTJZZPvw1PX14rw1bYtJ4869j/eXOlrzmNPnp8h7Bvv8oD5V7tnuA/tyV5kEdljaJ/O1ETj4U+Rkgxz1zchxfEm6IIoNmhNkKHBqQvGl9C9DeLvc5A6sOb0norO8S5bwdq44jFFQYkK8K2ojZBGsdvikFrnrhlVtEJYdgLW6euqv/uHCod8kay5VIDiz9R63hOeLpJLrV8zYJJL5Vrf2AoaJZdyIGn0FiGSZDXYNE0cXxt2owcgy9MvoE1W4WN1gOF6mJq0z0MhyOu2vGC4By2i6HSm3IVCEAvDfjIL3oEi2ZIVERQ+7+09nSI+cvIj/Qeot9XU28qYaqzF6Ty2EMKsEEQlfrXXUoDfVY5FZ19w1a38pIWeCx3CRa97/iGNzof35GDPy6jpBDDMMiLBL93QVjQrtf2WKgrQdzOEIN68IsNB5CN4weXCkzieyU0U5mNgMU86vGIWrh3yGyDMVjxIQuT6NL3t3a5VCD63liuwNzBFisYU3bhPyiI8vF3ek2lDUoEcCW/JMPNVQv2ZWa1hskwOS7KfFOY1AqdjIl+GTjmk+gDeJGxyLJjjL2JPtPtdOOCZHFSpW45RPBZZVTF9BQ5Q/HXrT9GqDVCxxaC56/exCDxDiLGEfeIk5vGvBWrVvkWx58/x5cXL1/DR224GinPWvfhq8k7s6incJwceOtjG3YWKSbyzAzjrgXzkiHQstHkn5dBH+jfVVncgtsmYGRWtsUcScXmdrg0DHp3OxHvfmOdg/wKGgjUjAeov+FoMnKXg/JJPcea2J2kjzoBwymDlQSdTcMSrX0Y0a5CHnfvfEK7p6Fi3IFWHAKJWni0oppiGpfZgzbbQMvz9aLB0sbwSvBErgowNGz2cD3dLRkyfcGuGwkSaPO+OV13JKUeF
 XJOZPnrB
 2r5fHUUfrJw1xrlHIhoy46cYC5+Ntv0Np2GK3pE40Rixzzrpju+VoKc0GVgDzi4Nvh3bXBXddOrTBZvR+yxVvGiYo3V3f88GUxBw+H1cVKkEQ8oSTP4K+IcX2/PWsxfbk5hfktT2UftJ5E+u158JVr6I5kNRBn0B38AVflheI2avrIU1jIPe79djndo8muEQQNI4Ya008X+ieYPDI/3IWfh9TtkjpQsPZQ3Ios9hW16zvZZTqqqiFBd2YmSUL6CWwApLQ+d/tFAyfmZ2Z4a00a+CgNgZa71j9pDHhbBoJMAtuFS1f7TQmruxKjB4MBL4BehDWE/o/Y1ag83asVpsTekwD3pxsGEj8BVVVayWo2iXDXETZr/8oALjoSmgaRMlnz3hoYvyCge7TGP1PmWPJW144MzO/2Q4gZnD7yzdeJm+fB9ktQwF6KGOYR7cSmRU7rRhd8dfMqgQh7EkoSrgPSBpjI1SGkmWSWkxV+Mh6S7Skf01kV44V3KfXWg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that lru_gen_age_node() checks the summed expired evictable size
against the priority-independent MIN_LRU_BATCH threshold instead of
calling lruvec_is_sizable(), two pieces of code are no longer needed:

1. set_initial_priority(pgdat, sc) in lru_gen_age_node(): commit
   30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
   added this call so that lruvec_is_sizable() would see an adjusted
   sc->priority on the first pass.  In practice it was already a no-op
   on the first pass because balance_pgdat() calls kswapd_age_node()
   before kswapd_shrink_node() initializes sc->nr_to_reclaim (leaving
   sc->nr_to_reclaim < MIN_LRU_BATCH).  With lru_gen_age_node() no
   longer reading sc->priority, drop the redundant call;
   lru_gen_shrink_node() still calls set_initial_priority() before
   shrinking.

2. The max_zone parameter of lruvec_is_sizable(): shrink_one() is now
   its sole caller and always passes sc->reclaim_idx + 1.  Drop the
   parameter and pass sc->reclaim_idx + 1 directly inside
   lruvec_is_sizable().

No functional change intended.

Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
---
 mm/vmscan.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 35fc2d5e0593..c4c7c55aba61 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4511,13 +4511,12 @@ static void lruvec_evictable_size(struct lruvec *lruvec, struct scan_control *sc
 	}
 }
 
-static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control *sc,
-		int max_zone)
+static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control *sc)
 {
 	unsigned long total, sizes[ANON_AND_FILE];
 	int swappiness = get_swappiness(lruvec, sc);
 
-	lruvec_evictable_size(lruvec, sc, swappiness, sizes, max_zone);
+	lruvec_evictable_size(lruvec, sc, swappiness, sizes, sc->reclaim_idx + 1);
 	total = sizes[LRU_GEN_ANON] + sizes[LRU_GEN_FILE];
 
 	/* whether the size is big enough to be helpful */
@@ -4566,8 +4565,6 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 	if (!sc->may_writepage || !sc->may_unmap)
 		return;
 
-	set_initial_priority(pgdat, sc);
-
 	memcg = mem_cgroup_iter(NULL, NULL, NULL);
 	do {
 		struct lruvec *lruvec = mem_cgroup_lruvec(memcg, pgdat);
@@ -5678,7 +5675,7 @@ static int shrink_one(struct lruvec *lruvec, struct scan_control *sc)
 	if (need_rotate)
 		return MEMCG_LRU_YOUNG;
 
-	if (lruvec_is_sizable(lruvec, sc, sc->reclaim_idx + 1))
+	if (lruvec_is_sizable(lruvec, sc))
 		return 0;
 
 	/* one retry if too small */
-- 
2.20.1

