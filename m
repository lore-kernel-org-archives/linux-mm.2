Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52664606A68B
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iouamWzj
Received: by kanga.kvack.org (Postfix)
	id 80B6E6B05BE; Thu,  3 Dec 2026 12:03:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E2D36B05BF; Thu,  3 Dec 2026 12:03:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D1176B05C2; Thu,  3 Dec 2026 12:03:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 408706B05BE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:11 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9B7488078A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:10 +0000 (UTC)
X-FDA: 85503292140.16.E39E0D0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 67E4880011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:08 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iouamWzj;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317388;
	b=te/3GC17Re3xKxGO1gLZ1dBQayyowGfzIc/YsvZ0BH0zgXmSrtOj+evK4eEZEzuHsV318w
	UVkNS6R1D0ObVDDejP9RqML4v+lqhFPl4GUG5EQOX3h8kATDVoQsRuW/NHBvNrtYMMWDaw
	4eVAqslQAB7O5Rp+71bXne3IhBLNI5s=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317388;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dx5Bs6FdPWdKTnqXdlXhtNoLUIGZSDrKbx2CuNlATMI=;
	b=YaNJCyUwhG3OezwVTzC0QWhee4MRmkF7dyQ8NV5DmUdGheaQbbcEIoAvTWMoKi9kHTTtFX
	IvC1t2wuV9qoYzF1GizkFZ1oE/aRzQjnvny50qNxcJWvpevvRvpZqrbEPIgXli21PAZ6ze
	VEs6jnDdFq5oqg3M0oUoxP77K893Abg=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iouamWzj;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B20674035C;
	Thu,  3 Dec 2026 17:03:07 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317387;
	b=K6IsFM4lrKflE37T+rvmN6Iz0xdtJsGfjNXcq/wHJVnPGYybtG85WJGJ6dBuG4FQsq/Z
	 vHamcJg1ZZ5AwYPp87B0lOUidrsXoHk7py3h+81HcJtHnKNMR4bdUf4lUnxjCSwYm4n9X
	 zMSvbcDxNOxafQxp0owk8XqSXrj9l9HmC5yprk/Qq8BOJC3rR2BydB2jPlHdzovo2/K/q
	 EWUSYj8spNF2W/D3zLgHWgE94uazuqVSkaWK0Bk6IL3hpy6UW3kZUmpssfTMsebZXTKin
	 gn8NfeY9nhr2wTe5yxpGv6lpGHOqJfXfiCtwaxvbhhBq+wq1yRkXj3G4nz7mSPOndsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317387;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dx5Bs6FdPWdKTnqXdlXhtNoLUIGZSDrKbx2CuNlATMI=;
	b=F8U4BnXcF+M3S9iOBErV/COS4f5Sowyp6kzFVEdqbjwxDr/jUs7ENkYy3qrph5beD1Cf
	 bhAKGEdaqqAYQy1CON69LnB+HidBd6D8jgfAntPHNtlU1cN3GJ/7+7kNGnwHXdv1/XhiK
	 LFVSI5E1PBpjeq6T6EYFn1fDo3rbUld5DMkbIxKP6ZJtBQqDUeNxEGCC62K6bVO8/K0BH
	 oJuwgtSrohNwhu9A+50VLkH0YE8S2luAvr/2wc9A7cgvUMjsaJV7UONZOJwPCwI1+pdnV
	 9TbyifXniWqMI0aPStu9cUBp9XSp0kkXaz3qkBZmXKCa/tsVxH2yOpf5ibL0DAfCQJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E2CB31F00899;
	Thu,  3 Dec 2026 17:02:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317387;
	bh=dx5Bs6FdPWdKTnqXdlXhtNoLUIGZSDrKbx2CuNlATMI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iouamWzjGP8FbCzwbULcrxzrL2Q8RIFdkbU5cOaqM4MTZcmR+sSQ4mTCldX2huftJ
	 wmt15TEshfprUcYbwPxNJBAoKx5a2eAJPi6RCRy9FxW9MLWYC9HDGkyJtH7HzpV18Y
	 ggvKZSehuEayfXCdE4dUiFEGO0p3WzOPKLL41FWzDgPpfdxRFQrP52Ch8H+NVwM7Kt
	 GYsBlDF5u8026aMqjDPovSop8y7tFMaj3Eq/EKVUing7uP5Pq1zc/BGBXZ61O/TGRY
	 hC/qZfJ0nVJBrKiZ+z1QvJDr09guA/DjHjYb6SKNM6AvoLkV3K+sRImbXBFrrXfAkk
	 S5jO4mKf18t6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 83B764FA43;
	Thu,  3 Dec 2026 17:02:50 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:34 +0800
Subject: [PATCH v8 03/19] mm/memcg: add folio-based lruvec live helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-mglru-fg-v8-3-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
In-Reply-To: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
 Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
 Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
 SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
 Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
 Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
 Kairui Song <ryncsn@gmail.com>, Xiang Liu <liuxiang.277@bytedance.com>, 
 Ehab Ababneh <ehab.ababneh@intel.com>, 
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 Aveline Noir <jm5905938@gmail.com>, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317365; l=5616;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=MeHFvHRQpjbn5jOboJlk0rKWkdFTToqD5FCnNlWV7YI=;
 b=OC6M1d16DUhWS8Ek0NGc2HnSRoC3prRfSK+4ePaZZfZRSN4YuzeEnzZBR2tWRGxsDvo8RxrPW
 pCY/Tjr3zfvBpKCMNoCNQJUuvJFkj3es501OOS7ajwAJHNlb1e+gOUL
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 67E4880011
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 7fsud7nxkmjcdgxbuef8yht7n8bd6633
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796317388-184315
X-HE-Meta: U2FsdGVkX19LVTC1iyNv5D1nXmTU+wcavbaLBAEJ2NK2LGkgnwgNvAnkMwL/CAfijLjMDZDf6aIGen6hBDSBw/zAo5EoXkEInrQn/nk24wICZYd5QU5cAcpGJezlT4XpCigZLG6RVKA+Qmm0alULSOzOSsOFfa1nSi6IF8XBDvQvY+3up75mMO2tTKNf80qlR7X8y60vGIzq3XZOLcJqSYjW8GsV3rTADtuxRb6iyVXN7pCCaGnT2EIUfdooot239NOXsZat8oieaeCIun8a/1dW5I6P3Sk/R7/28QFUf79G5U3PEuntbMoz4S5Qt40hT5XuHFVB3aDoyhYCKq5jmcv7hihq+tHx7yvn/mN4x+npQhj9XgYpzjcYAGbDu+KbQJ7u2wvegMHlT28fzIVciB8N3LBBWbGq/QhajtP2TXlHJJO++5qLzr/B2qjNUOqV9PhGBPtmr9Z6w+52uqfLmXIb/bZtpU3iAhIGkFEFavmDxNRyK8vC9JeNvxtWqbvJhg+ueAco1jZi3mCxwJIvlqr0WpjvVcbr6aTlERuPwHOb6Ve6WvwsMIvpv+Qro/wsljoM5wyc0KJeZutGunjbmdPAciM04w4yJjq8Wt/lWaf/c38BSfob2m4lQDoKqLzEOe+4AoD8F2a1q0nUa1RRUiLsfzVPf/Yra3GntZ7GMBWmfB3wMX2H0f5Bz82rIb3JqyrtmKic48t1Gc7vOa95ifIvZat7NWa6/ZrDhBgBBNRZpOCjRX5CPglU+fYSEIY5RtIJPjSTsCGzrI9M8OtzF8maP5/MR1H5xXG6MhJSkG4G9b4x+x02H5AIc0XxMUjai8o7BLHOh8Zr7INLnDcKDNytbnKlCCv8zO2nB9FMTVha/yVWNcTKjXukTZkENA1Mhw2r/NZ3+DA4gfA8P9g/CPsiFOyK0CVsE/aOUZpyQW6/ut0DyjK9P0BLvWbvJLxYgjSsbwunI4jqmtEn9Lm
 Tq791kV5
 ieAw7+K9rCqN1XTHc2sk6xigvbVGBSPPuGG10am+lk1hO+4PZF9YwbhroeiXkxzVlX6GEbDQknKRsTTHynQD2PuTT1SC0aaZFr1jLCxMGf47xVlQi9kYLNPieypNMDIurDOggPLTgeFgno7wCAjJ+BJwTHPHeDxAK3DPiusoKWCCWjxtbHYNpFcI9+/vAwBfnGVsiUsoOSRj9neitIWhsFA29RUgESTIupuQVZMXKFFvNXx8XZ6XxdwBEXafzBA+k3jFAapoSWFrremY+3xxu8Bh0sZpLXLnECM9NccbpbOop8rMo1wu/j8BKGYj0u5eI1BlPqTa7NHNfkgWrM6uuDVbZ1NySaHxoIqZqa1EgyNXEa1DRuEvt8nhuxrUq1Mb7uBPLX4ms797IOQ2Pp3VuOunNORs+gxOJhc38idEiwww6lAJkGOAHavXisIjxJ3YoDK9y62NIVauRm01M6RKRBCOQCbl9uOx7iWCoONMI4wy/AVkCIDAwKilpIbIs+f3X5Iyai8Dy09ogmVHCujMP3huY0kxjW2kWLt7uiDe2n2FY2PYeZ/4S4d+HohAzeoD4JqwkKBMa6DOyqrf5vW3Lku4YaLF971TTo0vJGA5H/hS4hBSxNyRqaupO5f1cwDHk1KPIqN5N2G6I0J4IoWVi3t8QLmoKVXTpcNdcRQ3Q+GjhbmpFUnd5Nwo+bVtJEyJGzTgQZrf00/GW7E9Qlk+3WT32umjPZuyrSo/gmWJynrY8RLJIy965R336bndupZZVy23HB6sMTWdl2K8xx3w08ih0r0a7ibGoTO4HoFoo+1yi192mkZ+7fn9BnRtVN1y8DcOmUT2+CuBr1H6JE7v2Il9XqSOwhFkEZooNFrbP9CAVoYTST0Svg703Zg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

Add a helper that resolves a live lruvec for a folio under RCU
without taking the lruvec lock.  It takes a folio directly so the
lruvec lookup happens inside the RCU read-side critical section,
which a lruvec-based interface cannot guarantee.  The first user is
the lockless folio_inc_lru_refs() path later in the series.

Factor the ancestor walk out of lruvec_live_lock_irq() into
__lruvec_get_live(), so that both entry points share it, and spell
out why the walk is enough while only the RCU read lock is held:
reparenting of a memcg that starts dying waits for a grace period,
so it cannot race with the caller until the lock is released.

Move memcg_is_dying() up in memcontrol.h, next to the other memcg state
predicates, and use it for the walk rather than repeating the open coded
css_is_dying() test a few definitions away from where it is explained.

No functional change for existing callers.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/memcontrol.h | 71 ++++++++++++++++++++++++++++++++++++----------
 1 file changed, 56 insertions(+), 15 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 65bb82c8df1b..c683b1a15ae5 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -573,6 +573,11 @@ static inline bool mem_cgroup_disabled(void)
 	return !cgroup_subsys_enabled(memory_cgrp_subsys);
 }
 
+static inline bool memcg_is_dying(struct mem_cgroup *memcg)
+{
+	return memcg ? css_is_dying(&memcg->css) : false;
+}
+
 static inline void mem_cgroup_protection(const struct mem_cgroup *root,
 					 const struct mem_cgroup *memcg,
 					 unsigned long *min,
@@ -1352,6 +1357,11 @@ static inline bool mem_cgroup_online(struct mem_cgroup *memcg)
 	return true;
 }
 
+static inline bool memcg_is_dying(struct mem_cgroup *memcg)
+{
+	return false;
+}
+
 static inline
 unsigned long mem_cgroup_get_zone_lru_size(const struct lruvec *lruvec,
 		enum lru_list lru, int zone_idx)
@@ -1517,28 +1527,41 @@ static inline void lruvec_lock_irq(struct lruvec *lruvec)
 	spin_lock_irq(&lruvec->lru_lock);
 }
 
-static inline struct lruvec *lruvec_live_lock_irq(struct lruvec *lruvec)
+/*
+ * Reparenting moves a dying memcg's LRU state to its parent at any time,
+ * so anything added to that LRU afterwards would be lost.  This helper
+ * walks up to the nearest live ancestor while the caller must hold the
+ * RCU read lock: reparenting of a memcg that starts dying waits for a
+ * grace period, so it cannot race with the caller until the lock is
+ * released.
+ */
+static inline struct lruvec *__lruvec_get_live(struct lruvec *lruvec)
 {
 #ifdef CONFIG_MEMCG
 	struct pglist_data *pgdat = lruvec_pgdat(lruvec);
 	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
 
-	rcu_read_lock();
-
 	/*
 	 * The memcg can be NULL when the memory controller is disabled.
 	 * Otherwise, the caller keeps the memcg owning @lruvec alive.
 	 */
-	while (unlikely(memcg && css_is_dying(&memcg->css))) {
+	while (unlikely(memcg_is_dying(memcg))) {
 		memcg = parent_mem_cgroup(memcg);
 		lruvec = mem_cgroup_lruvec(memcg, pgdat);
 	}
+#endif
+	return lruvec;
+}
 
+static inline struct lruvec *lruvec_live_lock_irq(struct lruvec *lruvec)
+{
+#ifdef CONFIG_MEMCG
+	rcu_read_lock();
+	lruvec = __lruvec_get_live(lruvec);
 	spin_lock_irq(&lruvec->lru_lock);
 #else
 	lruvec_lock_irq(lruvec);
 #endif
-
 	return lruvec;
 }
 
@@ -1568,6 +1591,34 @@ static inline bool folio_matches_lruvec(const struct folio *folio,
 	       lruvec_memcg(lruvec) == folio_memcg(folio);
 }
 
+/**
+ * folio_lruvec_live_get - get a live lruvec for a folio under RCU
+ * @folio: the folio
+ *
+ * Same as folio_lruvec(), except that a folio whose memcg is dying is
+ * accounted to the nearest live ancestor, which is where reparenting
+ * would put it anyway.
+ *
+ * Return: the live lruvec, with rcu_read_lock() held.  Pair it with
+ * folio_lruvec_live_put().
+ */
+static inline struct lruvec *folio_lruvec_live_get(const struct folio *folio)
+{
+#ifdef CONFIG_MEMCG
+	rcu_read_lock();
+	return __lruvec_get_live(folio_lruvec(folio));
+#else
+	return folio_lruvec(folio);
+#endif
+}
+
+static inline void folio_lruvec_live_put(const struct lruvec *lruvec)
+{
+#ifdef CONFIG_MEMCG
+	rcu_read_unlock();
+#endif
+}
+
 /* Don't lock again iff page's lruvec locked */
 static inline struct lruvec *folio_lruvec_relock_irq(const struct folio *folio,
 		struct lruvec *locked_lruvec)
@@ -1833,11 +1884,6 @@ void mem_cgroup_node_filter_allowed(struct mem_cgroup *memcg, nodemask_t *mask);
 
 void mem_cgroup_show_protected_memory(struct mem_cgroup *memcg);
 
-static inline bool memcg_is_dying(struct mem_cgroup *memcg)
-{
-	return memcg ? css_is_dying(&memcg->css) : false;
-}
-
 #else
 static inline bool mem_cgroup_kmem_disabled(void)
 {
@@ -1908,11 +1954,6 @@ static inline void mem_cgroup_node_filter_allowed(struct mem_cgroup *memcg,
 static inline void mem_cgroup_show_protected_memory(struct mem_cgroup *memcg)
 {
 }
-
-static inline bool memcg_is_dying(struct mem_cgroup *memcg)
-{
-	return false;
-}
 #endif /* CONFIG_MEMCG */
 
 #if defined(CONFIG_MEMCG) && defined(CONFIG_LRU_GEN)

-- 
2.56.1



