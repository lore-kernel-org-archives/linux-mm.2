Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0314606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5rNki+I
Received: by kanga.kvack.org (Postfix)
	id 96C0E6B05BF; Thu,  3 Dec 2026 12:03:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F5D86B05C5; Thu,  3 Dec 2026 12:03:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76D4D6B05C0; Thu,  3 Dec 2026 12:03:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 322716B05BF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:11 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5DFAE1207CD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:10 +0000 (UTC)
X-FDA: 85503292140.21.5216420
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 27C63A0012
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:07 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a5rNki+I;
	spf=pass (imf25.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317388;
	b=foXZ4OIrZz/sis1MZHRsyZXteQhlBm0H8XDknha4u34F1x1XDZblBMaT6h7CMlSe8TVKsT
	lB3UP58AvESBiQVyWyFhjoOkoHAe9f7wu7CyPIqORybH6UIe33AEASfHCCNVb13TsO5sfj
	90vaspNegtah2f2YOS2IgpTogaS5Y0c=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317388;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5YH+J/jb0lm8KmIhhkTBWLKhsgYVw6dPO+2dfk+maxY=;
	b=zdSDUbsu4VSmbeIR1/87/hmvgW2aMIiGsX9GRzoI5t6hnNT4dfcwh2epGrld4XcdcrUQJo
	57Ayt5h6JEti83yKym2n22daCFq4gUMaGzR2HWlttyS1wqxsHwXXlSoV/gtjcAoKVQT9pf
	bSo/78k1lwnhsfNUDf2LVg0I8So8v7g=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a5rNki+I;
	spf=pass (imf25.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5B3DF4137E;
	Thu,  3 Dec 2026 17:03:07 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317386;
	b=V20lqEUafCx+6Cunw4zT3Lil6JZUDTjCfnabGK+t467k6R2FJurGRxrGV24gZ9gkmAaA
	 /U4qIzNWAOe4MkEpqE3kd4Z89u0MLw2+GFakRdCVOtwtGz1QZcZSWVdihbLDzOPcK9Odh
	 bP1yGCrbAKVGiHOZtnbuFZ+zMR5/IQ9DaABubeRNHRSfyPB6iWGoxa400OVVnzPHdf9y2
	 cE7JZaPEqZD6oIK9MbUPFy4EK9Kc07jSCrqkYtXjQt0ugpcL7J2Fgbncj2yFWqrVVZ7hO
	 3bCuQ1r/xB0oUdRgyWRYuc7ZKqyb1aq4/UtQQ6bxQnFkdxeW6gadTRB5IygjxWOptqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317386;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5YH+J/jb0lm8KmIhhkTBWLKhsgYVw6dPO+2dfk+maxY=;
	b=NQlyIm02eKirvn18TRUi3geJw4fL/w90qSq+BUBkiWDUHZTkMkMPL5abVNkVlWsLXole
	 s2L4/YUz9/vVoyP+asWNDZTLF6A3e8LQO+BqsHQ5K1G6TUihHF/u6OgOm303SrMsZOP2s
	 ESuWFmQ5Weq77pGrWX3+SJDOWYyMWSmcBJ6TXwbknlb+lb8PbKLQy4Uf0fFg1u+zMRoCr
	 +YLCRdRklQ0U7Jd1Ig6m6Ce1/gIMyYKMQ5uL83l4XGBWMvuRFIPWjhXHZ0zw0knY0OKKo
	 ElAEk+RvDu/7nCzAqDuU5DkQQTzPZ1HIbaeMygIsz5yPGPb7t31MkCEzHMk6e6aP3Jw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE8991F0089A;
	Thu,  3 Dec 2026 17:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317386;
	bh=5YH+J/jb0lm8KmIhhkTBWLKhsgYVw6dPO+2dfk+maxY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a5rNki+IX+lcJ6S4soD8fYPpruNCfwi7o++90OLZi5hz2bzNEz7sZyUQc55LzDExs
	 RxShPNJpPJeWCII33tbBhqddThu04M2FoaRIlqH9Lb/b/PjDVvlVboWPiB8a+IEUHN
	 yiVfj+7pOiI0hE5OMra1/6bSBcW0y23jqgrz7ljyfH/myJNJbdILz8c1TeZQbL2l4y
	 a4icEw/XAJwRdS3GqeH1rAgyXhoo1Fx27rv0YBDdIlNXk2iwkAhDXMywOEN9yQEvRx
	 Z079nJC2diVZbwyWp1Smni/SgVQ6QErpwwXt0e6F0N0Cz0KHuYjdIUbU4G9IpSELdq
	 zESAd7qPCbJ4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5AC3D4FA3F;
	Thu,  3 Dec 2026 17:02:50 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:33 +0800
Subject: [PATCH v8 02/19] mm/memcontrol: avoid potential counter leak when
 reparenting local stats
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-mglru-fg-v8-2-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317365; l=3543;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=HhIgm7kbmg392KUqchNv7aRfD7tIM1GUt4SiBxG7mHY=;
 b=M6d63W/ch4Ptps0Y+TVuc6XwvZbUxCH9WqV8DsKAnuFq+M3zTs/YYNrvUkXqBHuPte8EYV1Jp
 yIk5nI9qwznBVhfURTl+sXit5QKgyZzmSk4dJd3PG2gOKbRg3gmqBLp
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: rhdcx59a53as5sm3tjtfdj1dn9sdpa38
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 27C63A0012
X-Rspam-User:
X-HE-Tag: 1796317387-261548
X-HE-Meta: U2FsdGVkX19zCyz5/VwJn7kDvch0yGDeKF18nKT2CQ9ipYxqfbArDI0Y67RAFm7F5CG6SmKNprWCLC/voqO4PtYMnVVex3C4q3N9vKzkBrvntOmHg56ZmlWt5PVXsUWbrPE0n5Umxhw/3x8nq/uRr61sOdDV/kXiYLGu/6jvz25rMiC3t7Q3zZn+PE87ZJ2qnUpMKBF1mhcqxRd6udEqwNVec0I1jVVfVtu1d8aiLFjPwpHJhpbf7fCE7+dVR5bWNTYFOkfD80OuY64IA4v12BLj+tSXoPLRPGiCqBE2mxIl/f4GTH6Tm4SxvmkcTwbjpuDKgsOifB96+FKSqJzXpWADIPywdJsXH4zAYUKgnkDvrjrMaTbBzwgHN9kE7opCjSKgZx5oQsY0TPTzXVYHeDt9o5Jcg3ylzjnmtibIROh9PBMwT59gBZ3HA6VPt55dVKvC+rlUVboUDXBJ9pBW7tcTmu+9KX/aIkh4TgcjWl+Efkkbm+lqnozjTHN2ZRWnTyYx5I0p1fiqbB0s0fo2+YrDc5SH77vharS8iU5+6pExFnJLZN9wgAx3te/bIuJeleNe9nf2wXtIiovFOw5SJ2K65VhtOJt0aLhFJZl1bMlQf2hE6VGkwLsQgD7x7ELKpCyMqs43CQVeP2QuJedDWciI646aLz9yFd7FJ3sKkSc32HPf4q1MUf44hVaewfoFrM9YPFXzrZ5H8KGCiP+XjGCUtgQstVv7yTnBt6Mz1gS/D1nRG7ATX97MauBQ+S9vS7+WLxTMTRyFiO+8NVOMR4UbcMZgwDDmZBQgEW5ikPiFDY78g7FyP8pPOHT4ZXDmJqnBlgZNUUvdd6qp4eUeOOxJfzfW8P+FnwpObY2OCgTXgRGOiatX91vip/wk3Qhio4b/OoN6XMFvUCMzob6fKJ4qcTAtaKsj2lIdIM75AdpklDc5lORrjRa/ru46mG9qIe2FZ//WXs21jSH3fie
 EA8KOPCp
 ZVjflBuJ4t2gqUL1uXw0tbdkAazWUsiqZfTn6UvG6aURztO7n4WSlXcz/7DO36tcwez0H9WsBXN4N0lZezZyehNeZqxn1XfoS3PM/XEDPvx6RCIlrppW5kcHK19BDJeS6a9eV72doP8k93kajI4a5kNOcjEILkCMSq9zdNuCfUebXcoX3Lmy0DVWBcATx4veW+j6QbpHbaJPwY97X12CyvUVhz+RXIctB3VYAwSUVeskHhaYLWJJgrW8zAT3NCt9QMr35fV18HBAbHFW0kniNb30nzXfEpHsIS+LCW80W0Q6q05H8UFF13m33J8lOAAe937wnUCnIn3s1WWF1xdtnzj4IB7rgHEHkpwC3sTQN6jxc33eJw9AoS5qvrkATwftMtYzWKnpUCHB6ZnPKRcCwsXN+CBxl2CskGvfNm03C57FBrX1z0AIThcDKFvAlIOcjpg6/ODnHM/1dM5dztF935daQZRNRHs6o2umM+LUGqBghNl1zB28MxYDF4elM+DEs9c7eW7CBRNSBgVH1Rv0bhBMV7hWe0sEBGll13H9tTw8Cv19LDgNpvyc/q7dMVSRiKhnw04ZFRTwl2rBjuCEaxOpCDbX8l8yPe6uuqmhDj7DYC9oHsZUDK22EK42NTyTdHCyTsVgS9VlkQLGhgDIhZMEiUNfB5pWF6+Dt2x/onY7Grdrm7h1tXKxJEjwae3SN+d7TD5S+xGIY4a9WwjvsE4LLk7Wgc2HERKWYwOYz13YM6lmLWAA+H6kVEPdjIa8sz5cv6DKayILe48ZaTPASZzBuHQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

lruvec_page_state_local() clamps negative values to zero on SMP.  That
is right for readers reporting page counts, but can be wrong for
reparenting once MGLRU updates the counters without the lruvec lock.

Reparenting runs after the forced stats flush, so a negative is a real
balance that has to move to the parent, not be discarded. We will
introduce lockless MGLRU promotion which may cause following problem:

 1. A refs CAS on a folio on the child's lruvec moves it from
    inactive to active, and its active/inactive counter update follows
    as a separate step.

 2. A concurrent isolation of the folio reads the folio as active,
    debits the child's NR_ACTIVE_* by delta before CSS_DYING is visible
    to it.

 3. The child is killed, and the two __update_lru_size() calls from
    step 1 land on the parent: NR_INACTIVE_* -delta, then NR_ACTIVE_*
    +delta.

The child is left with NR_ACTIVE_* -delta while the parent holds the
matching +delta, and reparenting the child's raw value is what cancels
the parent's credit.  However, if the child happens to hold few enough
folios for that counter to be negative, lruvec_page_state_local() clamps
the child's negative to zero, which drops the debit instead, so the
parent keeps NR_ACTIVE_* overcounted by delta, and its active + inactive
total overcounted as well, permanently: the child's local counters are
gone once reparenting is done.

So use a raw signed helper and reparent with that.  Ordinary readers
still keep the clamp.

Reported-by: Kunwu Chan <kunwu.chan@gmail.com>
Closes: https://lore.kernel.org/linux-mm/CAN_Opa-+nb0vxQ+HsENCG2fEEMZoxG9Sy_DBC4CLkWjNLzDWKw@mail.gmail.com/
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/memcontrol.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 475201bf762e..b75a61ddeded 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -569,11 +569,10 @@ unsigned long lruvec_page_state_monotonic(const struct lruvec *lruvec,
 	return (unsigned long)READ_ONCE(pn->lruvec_stats->state[i]);
 }
 
-unsigned long lruvec_page_state_local(const struct lruvec *lruvec,
+static long __lruvec_page_state_local(const struct lruvec *lruvec,
 				      enum node_stat_item idx)
 {
 	const struct mem_cgroup_per_node *pn;
-	long x;
 	int i;
 
 	if (mem_cgroup_disabled())
@@ -584,7 +583,14 @@ unsigned long lruvec_page_state_local(const struct lruvec *lruvec,
 		return 0;
 
 	pn = container_of_const(lruvec, struct mem_cgroup_per_node, lruvec);
-	x = READ_ONCE(pn->lruvec_stats->state_local[i]);
+	return READ_ONCE(pn->lruvec_stats->state_local[i]);
+}
+
+unsigned long lruvec_page_state_local(const struct lruvec *lruvec,
+				      enum node_stat_item idx)
+{
+	long x = __lruvec_page_state_local(lruvec, idx);
+
 #ifdef CONFIG_SMP
 	if (x < 0)
 		x = 0;
@@ -602,7 +608,8 @@ void reparent_memcg_lruvec_state_local(struct mem_cgroup *memcg,
 
 	for_each_node(nid) {
 		struct lruvec *lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
-		unsigned long value = lruvec_page_state_local(lruvec, idx);
+		/* Reparent the raw value: the clamp drops the child's debit. */
+		long value = __lruvec_page_state_local(lruvec, idx);
 
 		__mod_memcg_lruvec_state(memcg, nid, idx, -value);
 		__mod_memcg_lruvec_state(parent, nid, idx, value);

-- 
2.56.1



