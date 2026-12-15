Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D60C2606A32D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=g/ciwUPa
Received: by kanga.kvack.org (Postfix)
	id 08DEE6B05BB; Tue, 15 Dec 2026 08:17:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 018216B05BC; Tue, 15 Dec 2026 08:17:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4BD76B05BD; Tue, 15 Dec 2026 08:17:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BFF576B05BB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:17:05 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C64B1160412
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
X-FDA: 85546267968.14.0DA7AC6
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	by imf23.hostedemail.com (Postfix) with ESMTP id 75909140014
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:17:00 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b="g/ciwUPa";
	spf=pass (imf23.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797340622;
	b=AocwRajMi8JnIm7E5xHp/WUdSrA0CIpc5DWyf3zq79DfaGHhVfQO7cr9+YcMUa+nYGViyh
	+NqBTtgTFQfTcsIRRW+zLIDetcc0hWEJ2mckzJn7HNQGapsGUVB54TuBs1hV+MDgW7LrAm
	b+ZyRC8cgHJmDksR4mYMeUyeW+6LUKQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797340622;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/4yow9koYCKK14UB2iqBURzpYXcbON8vNW9Eey2xj28=;
	b=5BGOKqb47MbSd4FEmhBMY+/RJgxvHvs+hFrdt0Xu4nRVGW3umjm28xA4YoY71PUfBNOByW
	/+LxbSD8MLU6KCgYdqRwngwCe068qEIZVtt9bv3eYPOfclhUFRu/Gzn05VOOas7D/innMy
	L2SEQW5q0DltF/29zuBC0nJG7cQs+F8=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b="g/ciwUPa";
	spf=pass (imf23.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797340607; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=/4yow9koYCKK14UB2iqBURzpYXcbON8vNW9Eey2xj28=;
 b=g/ciwUPabf9+oF0a3IQmHfzJg09nR7I4kBMguVT+pyH6ui5MSGLLiPAGhY5kJa6amyuebi
 7HcgascX+b9v1/s7TebZpydEnA8g0NrRh+692kD/nGQO4rvVm3SUcwkEqxa92rPNd6TRk3
 7AVDYg2Kul2F3+8SBeykYn1kI4qgHujjvi1dKUp9LVV+W+M9/onQkc7BAgyrWURBljZMCs
 x8atzOZpT0BshuIdxiAMaAbyqjyHS8as7dLEKmT5ZsvtuSesFGnIo6kRbSnnSyFeZLbC2Y
 XmgOuFlUANHjgZKnx507HNGx2fQwQbiB9YQx4yLVvFcU6k0wJ87G5B+7ngjZKA==
References: <20261215131554.799168-1-liuxiang.277@bytedance.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261215131554.799168-1-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, "wang lian" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Date: Tue, 15 Dec 2026 21:15:53 +0800
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Message-Id: <20261215131554.799168-3-liuxiang.277@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b213dbd+4fb769+kvack.org+liuxiang.277@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: [PATCH v2 2/3] mm/mglru: drop set_initial_priority() from lru_gen_age_node()
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 75909140014
X-Rspam-User:
X-Stat-Signature: r1d7jib4rgconhc9sn8358tcawef376o
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797340620-409549
X-HE-Meta: U2FsdGVkX19/ThAfpG+e22dg9Unu6FshErmjyEWhhxjxntW6JtJ6zIjpxFzYIc7dwKv4xTu/oYXqas2mAB4GObsuToHpHd6UilKaRBj79cuxzRWhNL/KC7tL4vqp5PQeXcqA8n+jcVsclrDfYN0BJk9O90o30z9cdDkd6kSyke6mYAfCg6E7fCFcvlO6mq+nI8M9e2fFJ5ipSmedxZ5N6xULkxAhenF+ed3zZDqsSyGHZ5sldq1nyz9SlN5RpHHx2vBfhMtsgaLHEcTN/LQfBpyGFeJ/mUkWZmNFcT8OeODowszas7y5UGso6V21HpXfwHLriFKRnc97ePVgsTTplcxCQblyxBJWPc84XKVeL/GClYbTqNcEP9xMbmSq1nQ5ChQ0oonPBz7sPZy1oYrxOWY71XP7REvJVM4Wqf+5Uro1u8d1srqX3EFuq665/Nh/FtgpqMouyKBkwxDwH8hVW7Z6sPjfW//hPZfIo68U4jKIxwFYRL40vkmH9AflCVsczIP0TKFoOty+mwnBTX+vmzDtAxEAZYi5YYsANxz4M3QsqSnaU1GlaF9Q/Wbw+msSctR6/LiwY8Ck4dgvP7N3gil3svaDjlbFvq+DWVKC0jaj5shJAsFi5vzltKIV/MZuC4pofUiqKpGHTo0sBZ08v5ZEL1Gg+2qYQ1a0ncyX0psk485MYSpp3yaHmZ2Q8AZ929nf6zNaj2FYzL1ZRdalIBJHeq1hCWiYyE0rz0HqJaTyynHjcIz7O1Ic3LOQShdGHZtEX9RH/HM6HIiWyzGDCxqcDf0b4yvwNCrZkFwKzKZuiD+kjiWMQ08/KSH9PQee9pW3oidefg2iYvSeE28itesOq5IhSiiGDCYOlTte11zKXvr+7o+qcc81uvEufO4iq5e+IXf8n5Cci+IDsEKe6792FJb1rwqjd4c/JbH1jmwdf5aEEO2Fo3phANhGozyPJtVR9Nye+dme6ij/C76
 e3WYMcAv
 Obk9HnhfCmOevEwRMhJcIT02xnag4Nc2L69dh9T4x/yOz5S4g4AK2012oFscZ2yRe+gHZJncvm7LEMgCnyf6c9KvHFOTNAdbFjFUq0lVHoJCuN8SsJbXEFOMpJsSyrl2zaslQ5BNfxtBlk1AhytPqKnsZLvsWEoe+NbSpmARjKEOipwJb3PrKcMPQvFhP0JaN/e6owC7/AuAUwoAeJ56TqihtLSute2HQ4lIYiP0MCtKOfcrvcPoZlVVGUlviLIQx8Dr+YsDlKO/5AgBHUsH5yQ5ZlBfgJzSgbBvSK/DBk7cls7hdg7H0rXuq771/LAPD1nrTaGnVg3ssengXdQJ7WMEo9Be6K7e3rpJm+2Ahbv4793Buom2t6tgF+TpZkKFvom1i/obZbHIh/We1G56wl1A181eGpljC8RZOHPgIXaWU9BnYHFc3tMyftfdCGqosL58NphU9gSKUjL2FDcMLAt9539k7DioqSbrCIoZAXmPTZ0ZUkI5uWlEQ9eoa+mxsmlFLlhafJFJvK3rwHZCQsLchNA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
added set_initial_priority(pgdat, sc) to lru_gen_age_node() to lower
sc->priority on the first pass and avoid premature OOM when min_ttl_ms
is enabled.

However, balance_pgdat() calls kswapd_age_node() before
kswapd_shrink_node(), which is the only place that initializes
sc->nr_to_reclaim.  On the first pass, sc->nr_to_reclaim is still 0
(< MIN_LRU_BATCH), so set_initial_priority() in lru_gen_age_node()
always returns early as a no-op.  On subsequent passes,
lru_gen_shrink_node() already calls set_initial_priority() before
shrinking.

Furthermore, the next patch caps the priority used by
lruvec_is_reclaimable() at DEF_PRIORITY / 2, which is also the lower
bound of set_initial_priority()'s [DEF_PRIORITY / 2, DEF_PRIORITY]
clamping range, making set_initial_priority() in lru_gen_age_node()
completely redundant.

Remove the ineffective set_initial_priority() call from
lru_gen_age_node().

Fixes: 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
---
 mm/vmscan.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index fc8153cadeec..79cd1f5ab723 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4564,8 +4564,6 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 	if (!sc->may_writepage || !sc->may_unmap)
 		return;
 
-	set_initial_priority(pgdat, sc);
-
 	memcg = mem_cgroup_iter(NULL, NULL, NULL);
 	do {
 		struct lruvec *lruvec = mem_cgroup_lruvec(memcg, pgdat);
-- 
2.20.1

