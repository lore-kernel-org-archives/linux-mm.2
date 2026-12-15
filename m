Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D2EE606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 13:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=mDjJTI3v
Received: by kanga.kvack.org (Postfix)
	id 3259C6B05B8; Tue, 15 Dec 2026 08:16:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2AF786B05B9; Tue, 15 Dec 2026 08:16:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 177BF6B05BA; Tue, 15 Dec 2026 08:16:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E0B866B05B8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:16:40 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 531E01206D0
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:16:40 +0000 (UTC)
X-FDA: 85546266960.24.FD598A9
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	by imf06.hostedemail.com (Postfix) with ESMTP id E954618000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:16:36 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=mDjJTI3v;
	spf=pass (imf06.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797340598;
	b=VSK2ErCh8sLtWsgYgHPnwq2c6dM6SskKr7cyWnikMXIw/Qm28MdPZ8lG0tqgyyW7yfdr/b
	TVLQYUuppelr1swJMPvKwpatkjQHhrA7LO2R0aASIcczhanziqxsONTBkLOWK73OsryAT2
	DuEMHkR3noqkhpWgevJqANTcn+TUtHA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797340598;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VjSIkb4YswM3QxsXzpgSxbHXIuIOv6o2GIaqshJkncY=;
	b=ZVtrNzg+btMxXc8kuc29JHBdi6FuajQtSR9txLmn5m/kUUO59P++P48XJwkyNiE2r/4Hv1
	VoSIvP6S7MJAH88WAMXh+l2JWDWVbG275AgRE1uTS86dkwTggjBrKyJAx/4QFUuMeyWT67
	4ftU09pSZUicEHb2p/X0XEiD9WwK6a0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=2212171451 header.b=mDjJTI3v;
	spf=pass (imf06.hostedemail.com: domain of liuxiang.277@bytedance.com designates 209.127.230.111 as permitted sender) smtp.mailfrom=liuxiang.277@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797340591; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=VjSIkb4YswM3QxsXzpgSxbHXIuIOv6o2GIaqshJkncY=;
 b=mDjJTI3vCO+WSq22/CjRHOk9OmlGtQAFy65daIYPFVVF3PoXwZFR19XJZFkER1oWE9y2ac
 +diS+lCp7F0QWBnfM3SblIFUVZzmdqOR34UT4hyPF03Y99gAsxxtDna9iZH7igoqI4xCzx
 wP3nMxqfDmDMmhl7I/l9wrO0HmPVbTI8ZOZpKa+Y3xC62bWbwguzyGxT6JkKzjD5a4iBfm
 TKanS7KHSA0qKA6+3F+KF4q8BcVXYCJvaZny1pN9BlNHt0aJxS62mdaKt1WxqdqcRhnk3p
 xX6KMFTehDpEUlHAIdtUIdv775HolTdhtO6oylN9uyywlqX12+tWF3vnIpluvQ==
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Message-Id: <20261215131554.799168-2-liuxiang.277@bytedance.com>
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261215131554.799168-1-liuxiang.277@bytedance.com>
References: <20261215131554.799168-1-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: [PATCH v2 1/3] mm/mglru: skip lru_gen_age_node() during boosted reclaim
X-Mailer: git-send-email 2.20.1
Date: Tue, 15 Dec 2026 21:15:52 +0800
X-Lms-Return-Path: <lba+26b213dae+bd50eb+kvack.org+liuxiang.277@bytedance.com>
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, "wang lian" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, 
	"Sashiko" <sashiko-bot@kernel.org>
X-Stat-Signature: i5kkagzbmintf34hr14u6oaq4fysierb
X-Rspam-User:
X-Rspamd-Queue-Id: E954618000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797340596-881375
X-HE-Meta: U2FsdGVkX1+37JilwxpOjniKyKaZOd4yaTXRp4P9tc1LUWSP+i4F918G/6N52RpfrwgOTbwMj9Uao1VvS/Gbvo2oVexO+6v9HNRAKMARUCObKP6BHMRQ/m7SUYufHDg8iKgupcfYdlfD2Y5NGhof7UHhnV1s7YxRE5c0GAjvzwp4FQHAGT67ObdlsbDsNkTIg9Oy+MxdHDIapQ3d+p6TMpNTBbsMWdb47fTxbl7xXLlbYLSGA7JkKU5KztysZsaMWoOV5wqCcVxu6b4H4hypqgi2QgbwPemHwfhvUe3/Fzi2yP5BRfsTq4/lxsBGPvrmORbkiGQOP557NEuhdhq74pMQrosaO07tsH2+jfBbZRCoTINRF0Is+jphDYZ9A9pa/7agfMeOZvL25Ytx5AwW8lsrad4zqLkKFaaE5a3/E8a1HHHKPiYBazniJop7P4NKHxmO4j86Oa8gQ2Dlnt7XROPT807GsmmGn3lkOvjOBFw7ArCnkhpmjs26+v3UiGpGR2WyTmV/NF4p+x2+7K5hrYofpQejBGBeqcbXIRLosEo0kZKR2J2PwkXXeMmRPEUripchqUWizfT1sB2Ugkrd3rWTcnIQwnlVkoDmvJIEYMQKZ2IIq1wgOcCINjDjKuM+c2eZft6rlHPNwWSnC491uCIYvdZxgVBtr6skyOiQJmo+yXW0UkT8leau12lcnjgfq+bgVMkb6p/f8zTAYL2UkUESM7ng+HIfw7HDty4NhJx40ZGY6TxyRmHk2kVuCnY6obX1ji0Hipn7qp8kJ5+Lp5mLnZpisXUUlVNr1CmINsimtH66HHXufG06BR/Ytwu8IqzruzpjwlTuackD7Ami9eAZ9K8M+mgxUqV+c7Butq2inhYvLEyzkTD2VNXgkPurxdYqYhX7DyO6wB/7THCyAho7i+vtzBGf+vjFMbf36nrWOEdW2Y69amv8rzdoA+dzt6lIPkleOOS7JScAW4d
 AqrT8Nyz
 ULn8qBv6eam2JQ3lapJk3mMz4kSI7s+M97EDG4JQ/MXcwhG7435bBPR0oDoJS6741wJMixDlojhdYhBwOitLW1PPiowUfP2fD1w2G12/tNgiVYu40fxRWUf6E27NR5o6PJTql9lXVKK929vujx46lvuf0U4DrTCoU8KVNPXLrbsCgBJycc3Hclf5IIMllnVeaCqKK+09QIQkPFXCwOTB/vTaI9g7jMl+aYdwqzSkMIRL+6NtKlYTuSL8n7I8eJXYjHk/M5LBKnxBkAM8Q8YQ55f3FneLwJTEohWJOKwZJTBO9n9ejC0QD31EHzAtofgh0NxwH0xP2MiAV0I6g2++f4SOI8JDDQw5FhWRjrKy3HZg6wYfcTY2YW/jMJ713PBf6cAkNVRwwYlaVh1sZZOSxKCZEOULw7SaJMqEKEvDZ4cQkY5LTrjXM2zaC8f5+I/Q2slVd49B1GGNxD6VKxKwrU3HHQ8TTCw+JkFioT+W2+pQHYKz39R2RCPiWSbxwPQIfs/27zCi18/SVIshDpyJx2qpk3+lIFw3Rn8QXlQ6CLMDQsvbC4Czw04VOKzz3YEZhKldvBuyBuwLx4TYemtEv+f0s2XS04nhWUMT+0Kv4mDStEaI=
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
get_swappiness() returns 0 and all anonymous folios are ignored.  As
also described in the Sashiko bug report:

  "Furthermore, during watermark-boosted reclaim (nr_boost_reclaim > 0)
  on an already-balanced node, balance_pgdat() clears sc.may_writepage
  and sc.may_swap.  Unlike lru_gen_shrink_node(), which skips reclaim
  when !sc->may_writepage || !sc->may_unmap, lru_gen_age_node() still
  runs with sc->may_swap == 0 (forcing swappiness to 0 and ignoring
  anonymous pages) and sc->priority == DEF_PRIORITY."

When min_ttl_ms is enabled on an anon-heavy workload with very few
evictable file folios, kswapd can trigger a false OOM even though the
node is already above WMARK_HIGH, swap space is available, and no
shrinking will take place.  Note that capping priority at
DEF_PRIORITY / 2 (64 pages per memcg) alone does not prevent this when
evictable file folios are below 64 pages.

In a 512 MiB QEMU VM with 512 MiB swap, ~270 MiB of expired anon pages,
< 64 file pages, ~172 MiB free (well above the ~10 MiB high watermark),
and a ~6 MiB watermark boost, kswapd invoked the OOM killer during
boosted reclaim even with patches 2 and 3 applied.  With this patch,
11 boosted rounds returned early without walking memcgs or invoking OOM.

Mirror lru_gen_shrink_node() by returning early from lru_gen_age_node()
when !sc->may_writepage || !sc->may_unmap.  This prevents the false OOM
and avoids a wasted cgroup traversal.  Skipping
mem_cgroup_calculate_protection() here is safe because
lru_gen_age_node() is kswapd-only, lru_gen_shrink_node() will not call
shrink_one() under these flags, and non-kswapd reclaimers calculate
protection themselves in shrink_one().

Fixes: 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-bb7f3c07-5870-4b5b-b75a-4316b8d441a0
Cc: <stable@vger.kernel.org>
Reviewed-by: Barry Song <baohua@kernel.org>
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

