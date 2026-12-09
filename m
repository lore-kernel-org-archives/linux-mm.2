Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FDDA606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=b4NCpSfM
Received: by kanga.kvack.org (Postfix)
	id 4CCFB6B05B3; Wed,  9 Dec 2026 09:32:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A4F86B05B4; Wed,  9 Dec 2026 09:32:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E1DA6B05B5; Wed,  9 Dec 2026 09:32:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1088C6B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:32:25 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 98B4FA7EBE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:32:24 +0000 (UTC)
X-FDA: 85524685008.08.9599C66
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	by imf22.hostedemail.com (Postfix) with ESMTP id 9AF87C000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:32:22 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=b4NCpSfM;
	spf=pass (imf22.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796826743;
	b=h5UNUi5RAl4o5T2zD37DWxpo5CuKWL7KOrvGR1Qn+xql3Ihf7bXZkxBndhQmr48ML1Omiv
	hQsyWKknkRDBuH5ZsfHKSyEVzPnqQTOT3h/o2GrcYtpQQB5PhdVRbvZlei6kkY3OHh0MiM
	gXRxYQe6G4qk0oIlFKF3epRnuGmPuPE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796826743;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8GYpfiPSXAfzW0gOig7PY3RreonWC2ZfdJvk8MP+6Vw=;
	b=3Ain2dNeciee3/Pj/zhnXfQVyMy2MRRd/fBmTkwHO1o82CPq7TOWCd/ei9B38Qc6Cl2/tk
	7sDtdkZkmqDicxJaPlNp3QnSNrne9H//xgICbzluiKmSqNJC11lJWKwJmF/x/LlUiZ+fJg
	0ZUGf9qoa2SvPPtkHBObnZ9bAwyDJP4=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=b4NCpSfM;
	spf=pass (imf22.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796826729; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=8GYpfiPSXAfzW0gOig7PY3RreonWC2ZfdJvk8MP+6Vw=;
 b=b4NCpSfMb8JAF5WjNAIGGhbABgKvCxyXCj98CalV0EJ1gt1dNoUEN7JV1rGMeXHkVI8o2u
 SfJ0SBkQHgvDxD1rkHYcROmbM35mlN+BSUfsgdHYivhA53Uq8/056FFzt0ir+D1pwwqgZv
 7gGJhyEFgOIbNv7bY4TbS53985ygxBH81INQQAvsQTHCb4Tgy/cbv8rqkOhdPx/6pWBxtB
 Lz5nojh3+kFhprKEfjE1yVMiCBam9rjMtd61cAwtuiybiatSmuTyNFz/IK+vXsIubf/7lJ
 flC0CAb6bhVhdXEoPt0GZihxK2XxB4Aw0CHjeCessEb+eRkv608SrwP4duUzxw==
Date: Wed,  9 Dec 2026 22:31:31 +0800
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
X-Lms-Return-Path: <lba+26b196667+c2913f+kvack.org+liuxiang.277@bytedance.com>
Subject: [PATCH 1/3] mm/mglru: skip lru_gen_age_node() during boosted reclaim
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
In-Reply-To: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
Content-Transfer-Encoding: 7bit
Message-Id: <20261209143133.4163015-2-liuxiang.277@bytedance.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9AF87C000B
X-Rspam-User:
X-Stat-Signature: ugknre8m4s63tnnk3w1rfe3roq885x5o
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796826742-701549
X-HE-Meta: U2FsdGVkX19xk+qo/SvHKABGTQ4PyY2hTJNb9YJmfHU1ECOpfjIvNljLIBD7HR5uWq/5TqVjB31WkHy4kAjSS3x8/gQeNIBMndEhqZgCfhhlRFOWesNv7hyYGozNwuA0A0lTsi8V676GanPNpwwGcTTnkuODlKbJx04Ab9h19b1+28UYh3Q26gD1FiYdsB2Oq2Z0Z6dymmWGPblkVVWYzfXcj4E2eh3iZedsfuMM4PS22PYDQAOFqoR/gegXvCfTSMc+qyWGw4ghxEhal1F+vjSIF4tHNuYKPos7p80gEu1mPTAZzwtkCZnzY7UlMCrKBcPPBbNaIo0onfnHLgr7k8W4IisX5VZ6pjLKsIiqaM5gpRnDAYokXogVo1VGNMRvfeHOBHF0zwRr7e1wgDFQTyPZRJ9PhE+h+N0nCztkXth2hxGBs2F+LTx6WR9437zS27xszwkdIYSSsxGCYBbWVm7XDFZr2dPkXoy70i5tlL4aGJ9ftL6dPm+hPKAsTh5zNqTSd+kX2N4flWiBks1iT11mXPlN4oO31hYqZtfBOQhXUaQ7qUlR4KsG7OS+kULSosCG866kPOLFq4luq7bikA9BwMSx1mBPCalfjZ6eF90J3fOFQCqq5gBecpGEziAKHqIuZbpzTF0FNhFIp88cQ9A9lJ3VMZt6w4//LtWjT2+cfzWq7ouao/CqsYKTax13O5NGJmC+P92L2PIfl5gm6RZqbxDPy3OeTuR3Vd4vhPQEJuxm/EZsDHSx+Or9hRTOU5uu3NtQC4nvcNO0ifOUq5N0pixLrAvPf5tesLwuCQeQYNWmadSBKGbn7yRSbjhHk62PgmPMauycKaMgOZs3qUGk9Lco5g8j8Va4vbxXtH8C6sCPnXjUMrPrPzdh3PSdefENVkiQoxxNu4uGVnRocCRK3z6SieMAJS0Y78bCmz13O5j16bN4gJ5zY//0M+o9mlWsnN11WPuKXGYLXel
 a98bEhe2
 QGm0HfiNdlb+vyUZbZyyVorOxc+0e6h3n1Z5RpeYmmOg08G0PTHtvdtNui1J3vBsyoqsCyI4nGN/2jeJCBEhAhipgz8Riu66NMpPNEKIJTz8hS2uMBnhtgPGmiQy/P5Vz4sFjY3keUBRNAEJm+pTq7AnkB8PSKaph7xFGe5YI/M+dh7TtkmgvfZewQD2/0qYOXqtqsXcl53mrHXNu5fGVK9srdZ9dDxtSzYEI0WztJ38sOWkCFIE3sfMGkXLrmcqZKUnTZ38J3a4gfEkAW1IaJkJcvXNta2cooHkex35zVtG12aMvsnGu6BGoNaBbOz/pzr7Pve8EGoOk2PczkZjvZ4xZ4ZSp9cTydOVIM+flIQ8dMMdEp/am8KD0uXlPYVchL/oVDccLZaYOjsRwhagUhDMfULMpCiiqHugpgfegz2jXt1IaXFfK9bthVxjsCofIgpMTp/LUMmc1VLFZq0U1WRZjU6D2EXaFeykT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Before commit 30d77b7eef01 ("mm/mglru: fix ineffective protection
calculation"), lru_gen_age_node() returned early when
sc->priority == DEF_PRIORITY.  Because boosted reclaim exits after the
first pass (at DEF_PRIORITY) when no pages are reclaimed,
lru_gen_age_node() never ran its min_ttl OOM check during boosted
reclaim.  That commit removed the early return so that protection is
always calculated on the first pass, inadvertently exposing boosted
reclaim to the min_ttl OOM check.

In balance_pgdat(), boosted reclaim (nr_boost_reclaim > 0) stays active
only when pgdat_balanced() is already true (if the node is actually
imbalanced, balance_pgdat() clears nr_boost_reclaim and restarts normal
reclaim).  For boosted reclaim, balance_pgdat() clears both
sc->may_writepage and sc->may_swap before calling kswapd_age_node().
Immediately afterward, lru_gen_shrink_node() bails out via:

	if (!sc->may_writepage || !sc->may_unmap)
		goto done;

without scanning any memcg, and balance_pgdat() breaks out of the loop
because no pages were reclaimed for the boost.

However, because lru_gen_age_node() still runs with sc->may_swap == 0,
get_swappiness() returns 0 and all anonymous folios are ignored.  When
min_ttl_ms is enabled on an anon-heavy workload with very few evictable
file folios, kswapd can trigger a false OOM even though the node is
already above WMARK_HIGH, swap space is available, and no shrinking will
take place.  Note that decoupling the min_ttl size check to
MIN_LRU_BATCH alone does not prevent this when evictable file folios are
below MIN_LRU_BATCH.

In a 512 MiB QEMU VM with 512 MiB swap, ~270 MiB of expired anon pages,
< 64 file pages, ~174 MiB free (well above the ~10 MiB high watermark),
and a ~6 MiB watermark boost, kswapd invoked the OOM killer during
boosted reclaim even with the MIN_LRU_BATCH change applied.  With this
patch, 14 boosted rounds returned early without walking memcgs or
invoking OOM.

Mirror lru_gen_shrink_node() by returning early from lru_gen_age_node()
when !sc->may_writepage || !sc->may_unmap.  This prevents the false OOM
and avoids a wasted cgroup traversal.  Skipping
mem_cgroup_calculate_protection() here is safe because
lru_gen_age_node() is kswapd-only, lru_gen_shrink_node() will not call
shrink_one() under these flags, and non-kswapd reclaimers calculate
protection themselves in shrink_one().

Fixes: 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
Cc: <stable@vger.kernel.org>
Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
---
 mm/vmscan.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b862..fc8153cadeec 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4557,6 +4557,13 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 
 	VM_WARN_ON_ONCE(!current_is_kswapd());
 
+	/*
+	 * lru_gen_shrink_node() bails out immediately in this case, so skip
+	 * both the cgroup walk and the min_ttl OOM check.
+	 */
+	if (!sc->may_writepage || !sc->may_unmap)
+		return;
+
 	set_initial_priority(pgdat, sc);
 
 	memcg = mem_cgroup_iter(NULL, NULL, NULL);
-- 
2.20.1

