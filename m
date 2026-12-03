Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 582E5606A6B4
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFWzkoRC
Received: by kanga.kvack.org (Postfix)
	id CC6136B05C5; Thu,  3 Dec 2026 12:03:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C77356B05C8; Thu,  3 Dec 2026 12:03:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6B0B6B05C5; Thu,  3 Dec 2026 12:03:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8ABF96B05C5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:17 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3AAC51A07C9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:17 +0000 (UTC)
X-FDA: 85503292434.13.A39C679
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 003101A0013
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:14 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mFWzkoRC;
	spf=pass (imf19.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317395;
	b=4DrwnHk2AwqMHeS4Lx32JSu8d5cL29ApimQY9VPCElXpFNW8XlFhLRSUnUueTm0WMBACtf
	KpiES2jghKsZ1snUMJ9DCYWPX9eycLhcBFaXHolTCSVqmAlUDy/9GoJk2ClGQGdiboTKHN
	vCfJTUu+3LG4U/61xHbTvGVuQ8cD9G8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317395;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y4mgMr50lSfrURPFB+ZXuH558ScDiY8tZjvNqYcPvks=;
	b=LnpRqWJ24hU5FJU65B8X9N0LO7+Jk0zw5ged10I+dTGkjgNauskQYoLq4f1gvMvfn2yKha
	XulsEOiXbFqUUV3dSgKSX/IfIX18cEqxx+QDKsBd8ejPudb81SW3dlcUtW4TS4+DXHFF0r
	LMI3yZDnyB1LV1nQHREYlRhQ/gB2mHs=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mFWzkoRC;
	spf=pass (imf19.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7D5D262BFA;
	Thu,  3 Dec 2026 17:03:14 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317394;
	b=L1uqZx/4zyevhcwtnWH145SWAVdYA2vy9x3r8gGEacBBrv9tSfdLsdlz3t7dYnLomF2F
	 2UMVDLuX1z5YRwymEBYTyb4l8UCWYYsalzF6XNSbF1wJkFXjwoNjZhQ3+4m0Yy3lM6202
	 GQebgmFvZQnPBKenglyU7ZjIxiV4ty8k24JbOxdOpqv3anP9S9qndg+6gkoorrJa0ts3c
	 JRXJ3zXzqK6w3N+2bZpr9geRpjJTveex7myScaOBezT5M9YJnH4453dQ0y8xKiVBu+6jR
	 yNe5ErsP7YxYnq+eN5i5Smjd4W8nqDSjhE4twYSjQ2Wx9D8qcPMcLHxBh5IPgR2muDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317394;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y4mgMr50lSfrURPFB+ZXuH558ScDiY8tZjvNqYcPvks=;
	b=NS1ahREltEI84NnClSGwA4MSmvm3tplBjevxL9pn0wuHitBdkJbMDuaKzxvyvCGwPHOt
	 jYc6CnZ9VGLnqWLjRsgAaw9Yipl1ToNXA2FL+GttggfQ/XzWbk/vCI3EQVaOHaDHnMWLc
	 6UkngvgnwcftMHG9ByGQ8VaStETwa+MDirNVntanYYm+qM/aODk7+lvAJ0kTRJs5DRQBy
	 BzNIBK+rG0hBEJeNu6CnFBLk327YUjxg1PcGWX3ETJRARttmLWLA2H1SRb3U3WZksPsh6
	 9zGpWJ2W2Ew+doihSZcdPT/vzvSP2EdRXCt8nOtuc05YS6mCZP8CfWpj6xOBwQAVJPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A44021F00896;
	Thu,  3 Dec 2026 17:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317394;
	bh=Y4mgMr50lSfrURPFB+ZXuH558ScDiY8tZjvNqYcPvks=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mFWzkoRC5pdf6i3qhUrrsfdyGK8qGKLjmwHaR937n/FGrmYHhlNo7ADMERCRB8Wwm
	 6PVF9enH/92BDl7fzln19tlG2bzgdQX+l/ZWB7mhRcoU4OAP8Y/LNGF0hSD26KU7+D
	 iN/+E0la2P8yXjGW3Z6NFpHND1PGv9vBr2gD53xO/x6kC+bJzlhEMMF1bQWGFitSHg
	 zz1bBZ4VDTr6YC4lZgW9mjqWdu12e+oDCG9BjyuNTwJESRgK5hF5lQeIrYgxChirgp
	 v2SJtErHHrx4oD092lo11NXtwNEqz/a699sctceH+VzYG8U0wCukdVPM+aQ0cCMDjl
	 E4yfYdw2vKKFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2DA3F4FA09;
	Thu,  3 Dec 2026 17:02:50 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:32 +0800
Subject: [PATCH v8 01/19] mm/memcontrol: allow update of LRU statistic
 without holding LRU lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-mglru-fg-v8-1-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317365; l=2011;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=QynBJfdaa/sFwF+BQ1CMao8O32YlJ/FMth5MT4ifFyE=;
 b=J+Y200yGyz36vcPqLhWyYYQJMqGQs4Zp6mhK0ZecEJ7Rkl+plDRRK8UV/XKimne9GJMmWJAGu
 WgP1/qQKJr2DYRvk6kRH1trMX1xu6IoOuHiN3wKDdAy75DngsVv8twC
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
X-Stat-Signature: bjqqgu6mdbhqx56i9s1tnj8pujpurj15
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 003101A0013
X-Rspam-User:
X-HE-Tag: 1796317394-88359
X-HE-Meta: U2FsdGVkX1/Z7/rW2FxiGazb7OYZ1KTMwSRIQWQXqN89CPM2xqwCmU/tXSkobj2av0wPUaioB57QAFqg4quOR1yos4N344wG/Sly8EkNAXTS0KnZ/vr1htxDEV4O/9i2zUTDPQaaTzweT+ErVE+MJs+pL3m03Fht+muqb9ib1OJBULOxSayO+NFS5sEK9N3mJwta71bgI4tFJGT4N0+7xzX0qxns60EzLnP7Kk+Z8JAkADw+LzWuHkEfKG2tdVy1WRjFzUPFbVVGfHI4Q5n78BUA2huCErWidzod8IpEcmNJkvb8s4obGT2+adu8beTnW7whlyWkuxmJF2LZWYpn3KvjX8Le5jAO0a2YXfWFZWs2k/UHpaw+KkIdnuXx+ANmekqNoRavWYYNPZHMMIzAwe2LQZOqHXjsyNIEEHlPVH0isJsZFdfNCJvC08fmp4Nb6aReTQkEiQW0JCcB+58fmp8NqF1t5MXz9GvmtyDWEyM1QgexYlrKXLhS9FkfSwI64LGq7TggwB9mycNmmrDahJgmG1Muu0HM22E1DPnIurKnvSBKwGW5uU2qa9mTLHQjRycg78MRHkeUwRT/BFQ0AUq1O7x7zm09xZLHhRBwxhvPlL2neDO2M2/lcTgKL2PjrKroqAIuKS/heMT2DkZyQEzADOZHq7OHrdxtpEZ8cZs+aQVsk2JYOYZYUB+gnysRyGsc55ynOn78ix5oi5739rFxyFyaVB/v+3x+OhvG5q9H9lsLJpEKmQvD377fPTR+4GjUlYgGplgABMDM1z2EHkwp/gCvqbUBYNZ1V8H8vPPF1Cw2fjMJ54CNYeYOtEf2zir8XjHyR5XaBgmLaJ3+O+7KkuhULPxgXydN5R8xSeedU56SrZlSL23frzCXoRK7HMJ0Ju8wTzkjUcLDuNQl8g6rjLHx8tYLLKsHLiCaq+c72Prdc7lDifRoNYsXnBV7+OeJkqupAs1jaJHpCyv
 bk3IjWMS
 BNCxB2F7zuqWM4/Ps5PAiaITlf1GZki1BzOkkSeCohyWWknT1S/m/e1PBa6NoVVZ+TQbxZV7Ta+7KETB7TCYFlO5XILo2jcKs4ux1fw6iUtfIi6beHYHi/hgKwq0H49nRJM4xCO/U31hJ5gHvUwm40fT15mJ8fGxhMmi1dJURqMXcl70KofqIdLHUaarvGw36c8N2Lny9RPcKWIm+KR8ORjbpIeJWSsITotY/CjxGm/1GYgHKt0ZHkkUa6e4nbUfMRGIgHrFvALuUOZLGozp9iCt6MEbp7FLSz60KRqhJAyyZTD+Bx2a6R0A/PgKSbB+KmcaM4B4OPkebzMgkrIQ9pbrV2gCPKS3PmiPp9ja0XY69QIT2cENd390l5XtP5hHc2WspUJCglHmLdEL3MkW19siAjf8TF3kAa0UQsfM8Em4pvD40e3FI8wkDE7KLjMCBxH1SorRaSJt/eMb6XChPOR/Uc2VqBPDIDcYGmIafi4fgplg2isREwIV79m53qjUl5DZcniR4TrhbC5GsmekSWTjKrU8x7/MVRUJfcOEjkvr+Mu/IuAaIVjKw3SqHrys6iOkVP5D4COWWcYBP0rqOan+AalmJ1wgtNUTn4DmPMmn3zCzFSyr6chel7o7CnW2xA3WJ5LEXK09bjjgMt3w5VG2hnpFqbBEQpuoqmlnYEE6beOv3q4GBlHjP2bWMC5LMj68I4vfWYTKQuiP9H50js/ahRcZPDVvxoqq9AommATdPEHreWdU1v5f4G+a4zSwCeiz4Rg7hyDAqzZI3ocSeA0RfEBKeRsexb6IgCZ2WxejfkEu+EHjV/Ln2W91wUSBqnn7BYkr9RhAY5yt5OeDo/TLsbQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

To enable moving file pages in folio_mark_accessed directly and lazily
for MGLRU, allow updating the LRU statistic atomically without holding a
lock. It may cause temporary counter underflow, which should be fine as
the counter is eventually consistent and only serves as an estimate.

Use a standalone helper and leaves __update_lru_size() with its lockdep
assertion to the lock holders, which may batch the updates [1].

Link: https://lore.kernel.org/20261029204157.117879-1-joannelkoong@gmail.com [1]
Link: https://lore.kernel.org/linux-mm/387237c3-c2f8-4782-9ba6-481f459cf7f2@linux.dev/
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 27c7bba542bc..02a09a2aaf6c 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -55,6 +55,23 @@ static __always_inline void __update_lru_size(struct lruvec *lruvec,
 				NR_ZONE_LRU_BASE + lru, nr_pages);
 }
 
+/*
+ * __update_lru_size() for callers that don't hold lru_lock, so can't rely
+ * on it disabling IRQs.
+ */
+static __always_inline void __update_lru_size_lockless(struct lruvec *lruvec,
+				enum lru_list lru, enum zone_type zid,
+				long nr_pages)
+{
+	struct pglist_data *pgdat = lruvec_pgdat(lruvec);
+
+	WARN_ON_ONCE(nr_pages != (int)nr_pages);
+
+	mod_lruvec_state(lruvec, NR_LRU_BASE + lru, nr_pages);
+	mod_zone_page_state(&pgdat->node_zones[zid],
+			    NR_ZONE_LRU_BASE + lru, nr_pages);
+}
+
 static __always_inline void update_lru_size(struct lruvec *lruvec,
 				enum lru_list lru, enum zone_type zid,
 				long nr_pages)

-- 
2.56.1



