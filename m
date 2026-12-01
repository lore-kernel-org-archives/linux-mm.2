Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED3A2606A6A1
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqU6Pa23
Received: by kanga.kvack.org (Postfix)
	id C13C06B064D; Tue,  1 Dec 2026 15:19:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BEABA6B064E; Tue,  1 Dec 2026 15:19:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD8AC6B068F; Tue,  1 Dec 2026 15:19:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8CC586B064D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:19:37 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 096D3A9060
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:37 +0000 (UTC)
X-FDA: 85496529594.02.0035DC9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id C1BDD40005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:34 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nqU6Pa23;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf04.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796156375;
	b=UdBWHG+4Enlaa6kXc2GR1KAWcGH6tftWlVsGOwa8DKAYBBlLg1yVIdUjHEaEEP6+OCJZlL
	29xaNNvpXrv8YfJdEput3e2uj8Ve2u1ZelPsW8hCRDafnEDiaclfpgywbhzj0gJdUASuC/
	Qq/duoXp2/oVqFY9In24GG+a8IyvcQo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156375;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ADtxp1m2CU2f66SsBfVjXk0iWj8z6vqdHngg3ft2pHQ=;
	b=o+QKL1ufAPwdkDZ3gsKN4+bY0QsQzgv3jbLHeU9R3IKV0I/yIMYISXWhQIF9HCM000SKc3
	ob8fXvWOHsr6g1/wqCra1Nxivw1K9y0q0CVMuG89smCrHMuCGXYNrHGzKivUdXI9GNY5fe
	Kt2SljzWU+U091ojt3r1jD9fPJMEEDo=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nqU6Pa23;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf04.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 16BC3448C6;
	Tue,  1 Dec 2026 20:19:34 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156373;
	b=ZqGIxtGlcdzdN+BmSJycA8gIvhR28n5BkN2HR/PX1/b0MwVIjF4PyK/aJRywuTDJhCPY
	 9u7babGv8gUIKJU1rNpKDWMPjzvtgMhpXMSLdeTkZEYYmWOGuuq9/n+KdMKzSZpKb15zF
	 NvoGanYwJmYF8FlQMbc2p61zz3gn7BmTeZvoIAe1sbgd+eWnqLuK6+1DUfTs2AO4+sMjH
	 Bt2Otoqo7e4HprEyiFBXBXZbLDeSmJYlEWMkZbiKrz5rmy28u4UREuUgLOWCwhi6aZBEa
	 KmW6r65x+ranDtZ7TLCIzOhQc+BFTSrM6JoF07GJpb+x5gC+w9wpHdbYgUsGIBXnTpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156373;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ADtxp1m2CU2f66SsBfVjXk0iWj8z6vqdHngg3ft2pHQ=;
	b=AFEaQvdJARrVN01rRkm26dHfOxXOdf4qG95vqhsO/WBg+6EY2AYj+5NfJOPTNZbXumkv
	 RNQRwk4fPSS15Fdy18bauiMifetNgGSj6somsEts5Q45frm+3Z7kG9V7Su8YlxU0bApiD
	 qATzSD8jvcSBBHtLSsd5fBcO+97FjCnejoOYMGMJ6cjJqIKBnlWkd/61KR/PIeOS2cZ37
	 7QS4eXn6dehiNHozGTUl06CNPpCkmrWTekVGmZc+9RlntAGZOQZeusYrWIFGSHnzdiSNr
	 GKCVKUDply8iRTw6PEdGn7ADBsHFhtCwUUIGHqtces98qcVrt7Cjm3EFc2WJq+kMsWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C775D1F0089F;
	Tue,  1 Dec 2026 20:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156373;
	bh=ADtxp1m2CU2f66SsBfVjXk0iWj8z6vqdHngg3ft2pHQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nqU6Pa23INYRa4V8Bkb5Y8hUrMiAWyOvAp9oBO80Gbp1IYbAvhmw6Fg9KYfnE+HgK
	 OWJqrZSqD6LQaVnbvxraj73x8+40wVpdFEX488QM17pN60WmGXWK9n2N8+TSA1d5Qy
	 5AY63IWDtDxslmFfARycwB3RyeCHtZPSvYXyKv2JsfRaST1JAR/DFp/kcELfxI/kzw
	 ocarnfnKkGnaHiUbd+1oTXO+n2RTPwmImurVYjZX3lAYc+2uZekAtwHKe6JNZ67Da2
	 HQuuJMsg48J5fu2jAWAmPpRysEsQ9rGBcRxmO9r1myEbi4JT7eZD7C8/J4V952f2ac
	 QkE9TnPLDepeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0AB534F0A7;
	Tue,  1 Dec 2026 20:19:21 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:45 +0800
Subject: [PATCH v7 05/19] mm/memcg: add folio-based lruvec live helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mglru-fg-v7-5-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
In-Reply-To: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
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
 Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=5615;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=XMnQOn1VILy0wq9uxdr+Q4Fs+OZkftRVeq3yjk1fu70=;
 b=O8YxPrszpkViRRh26GWzP8SjRj+MZStCY/b0v7ty3EALJk217+JuzXioHm4wRW8G7R7n/Y2DA
 ECniJb5vaCtDy+GZMPNXJFGYrPqOfukkYWUvd1pWTjPuLjWc0bpjVmz
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: zi6erpfm9uo7849oyzt8h9wnyugyh16s
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C1BDD40005
X-HE-Tag: 1796156374-228850
X-HE-Meta: U2FsdGVkX1+FBE1uJLE78emjU2J0OoR+KA1EMrAh6EbiXiLS5ayXNu3SB6Tz+xSr3MalyICjjWiU42n4ynyDt408Y5iMqFe6lwT0Vann4mpo/VgBIVlRWQcHo/BvKpBYZuxzkCOac4WDYYGyGzfZ/PIHFuGFX3yrhi9F0MVTqbzT+f0y+vdZklNQBa+piY8wTYEQE9kPw/+yL1Huli6h7upjoQp0MfTF8aq9PIusR/oAiFxV1n9nAIo56FdNKeGT9rCxFqmUN60E3FxwnoEjBrDShrBgcpkDHJSlBxZVanvywwwURB7PkTdiSMBik8n7gfgN7kPMDfJ1qB91GK+LkkqLMpdcrX6wgy/oQJnH1cwSCuFMaT22KKo2ll6ERXmuNx1GIivEUrZMqBC37vYB8EtDPaLKRNLLvqLRRxarEoC1Szb4mPcNrBKofIO/qE5y7K5rO6gMOjWQAqPY7BBbudLdiRKPTzdGr2HUcptlP0z2GPgHJ40c3SKm7LmulO4AXeRsNwrIkf082Bmp6XEH4lAsrolkhulYRVIan94wyGQHq4CrzUcB8bmvsW/4f8FVNyjDSlraYcbyzSG/ejaxri+VB+UqY66SMuWq8g45iVSTZsWvu8RXBjvHjdDGuF+Ij49O5CBxvPnBbdO4FXog6IM5ZvyO61HXLJOJBNKnrEM9BJqJmm02d+smzNKYq6yBkKT38QoQMO6BTliIyJdbQwlijIvnkMNuiz95b1P5GhKHyAiouFTqjHJPICj6GH8ZOHRRpvaIRaRyazI1FqSMOTboWZVpWa7xKA841ENzMoVuQF+/0U5dMC06YMXMNS4oInUQAJ+OZR4Xo4UTJ99wdepFOBt0zjYmMo7oaOFTR66kJr6QVE0rz3Umpoa5r1b0FudFlvZj9njl5DWnhqtearIivsxUG3dCjftl/qRXqFKBO2iADFd6xrpTMSXB2OIWsTY8YuOHKIZ93G9PlTV
 HFaHDi+2
 zqOCT7c9c1EQhwhIclGXGZ9uhAs3sm/vizYXGthj8H/47a1n+qt3/XrhndTp+/f0cyE3wZXR/BlPIZnwDz6SJowyTClY8xuhLtWHpYQM8N7rrrcH2V12kTUGvM1eU5MnqWkM67KdJ/oieIGEtvk+qc2VlBFy3DD2wWCSBCuk5aCPVDN/yE+Whg/8tpf9JJLOU4McC7gy/qyO8kLhk2E4NXODnOiK+5kuySNBscWdbPmFAtZZs9E+gK0f5IYuk1Sc1gFCntx4Dpscyj4q2okAXWXs2cr6nwIR9BMhh+7q++sint3f4cY2E1KVu2ruxXfbyOOauOQROWfSVJHLX7hmY2uUTyb4XFESAkLfRsVRARDVkpfx8IBj5lrrqxTaRK8WYKo7PHW+oer/3cM2/H7CqtheIaMH1VvIM5/Ivm0QbMaGBAHLX2jAh9WuMX51zYbkFfTEq9IlPHBEE6Rsifqs84a7+KEd2LBk//x7WphQ3vhKeqvP50L4849nHB6Z9UNQlIPTbh0Z8CAbxnGIzJQfRTEV5DGogcuQzWwkTgVxR143Bf/z3wW4PUjbNCIqrI7uxLqElXvS6PUhZ6NcETTmOMNMS4uHPkSXqh1FugU7+aBfEXGhGm4k/rnHMjQw9Ha7UVPMwvrvWf9wBhq0aWvHi+sH+SlcCHIuFi74SObJ5lwvbYsNv30JhoYLGQbmFG1XoiSggToYj1QsyqOoISI1Gr1ELWKOv7sYIo4cf6oxFKpezzmMXW28yz8xSYnTw/zfvxvtnb9yPPUnlkzouLgGerXcz4CTkZcX7+/iuRoPdpy/8VT8f649x7I7ZC/l+I4QPaVop7KvbkqMfFAHOHUQ48mJqgRetnzmyOyVxwHqLYVYlAvimDS7peoTIbQ==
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

Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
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
index 536375a32691..0a4639cea0e6 100644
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
@@ -1351,6 +1356,11 @@ static inline bool mem_cgroup_online(struct mem_cgroup *memcg)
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
@@ -1512,28 +1522,41 @@ static inline void lruvec_lock_irq(struct lruvec *lruvec)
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
 
@@ -1563,6 +1586,34 @@ static inline bool folio_matches_lruvec(const struct folio *folio,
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
@@ -1828,11 +1879,6 @@ void mem_cgroup_node_filter_allowed(struct mem_cgroup *memcg, nodemask_t *mask);
 
 void mem_cgroup_show_protected_memory(struct mem_cgroup *memcg);
 
-static inline bool memcg_is_dying(struct mem_cgroup *memcg)
-{
-	return memcg ? css_is_dying(&memcg->css) : false;
-}
-
 #else
 static inline bool mem_cgroup_kmem_disabled(void)
 {
@@ -1903,11 +1949,6 @@ static inline void mem_cgroup_node_filter_allowed(struct mem_cgroup *memcg,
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



