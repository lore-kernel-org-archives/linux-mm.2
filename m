Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0BB3606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zb9HahTs
Received: by kanga.kvack.org (Postfix)
	id 9C1B66B00EF; Tue,  8 Dec 2026 15:24:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 94BBA6B05B0; Tue,  8 Dec 2026 15:24:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7EBB16B05B1; Tue,  8 Dec 2026 15:24:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 55D7A6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:45 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D249C401E0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:44 +0000 (UTC)
X-FDA: 85521944088.29.21FD0A1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id A76E8180009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:42 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zb9HahTs;
	spf=pass (imf06.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761482;
	b=Ziku+bSbgfKEKs+w1kw7E28z3LJWc6153Uk79CEnFcejNWRTzpJgwKtaF6BQ3WYLZGhpgC
	Ts6wjkg7s7uSx6PDjiUx5sVxi9oSZg10HA+gnZduBqgb6EdryRLyN15LqBhNlVo5VYtOLr
	WL7fO99qGpsUktC2hjhHcLmtT2Kvnvk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761482;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9u9aczKxk6kGEJbtqkhswtB8ovJ0b4Hq2Gdi0OR7ZyA=;
	b=6CKKCWl3weOmAenbhNzcdW1Fa3VKmABaybNMsqIvOtwvD7XKBxGSIcYQRAj9t84kA3D+zr
	COCz9iy9O0gCbh6AqgfOBVL/5pPVgmhql7jRnLECHN+/CHqnBOkqwUVoypHm8mrqZ2tKiN
	C1+aZtRgFv+Yo/mP4IRdqq26P3OhWn0=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zb9HahTs;
	spf=pass (imf06.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D3EAF40067;
	Tue,  8 Dec 2026 20:24:41 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761481;
	b=uLQ4uMgwkeo3WZ5wI7wzC8IyAaaf/Gc/s3IqspQ92aS/w216POlhrsgL32gsV6BZA70l
	 GX6GsWSYBFVMygqWBKV4MKo4lhhVZKg6ZdHK8ocV05W7R/KozL753Np1DE1Vxhnk7fLnX
	 xAlemJhunXmq5osqqmgA/ApWZPFwrjnzttsHPdU8732ai8pFZlFPJRpPzDO6k1cM5syaY
	 BwaOqBYqH8DrFpXG9V00emkhdZqzpT48NRx1P5GKrTYMqZA9BXtUsmHBhvN3z1zXZ0um1
	 s8cciHvP0cLoKpwE4iEmZ+urrJ4UZlIrV4/SIexEl6TeNneJKUqXXL1YO5SbOHxfH2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761481;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9u9aczKxk6kGEJbtqkhswtB8ovJ0b4Hq2Gdi0OR7ZyA=;
	b=mCXAXqbDM1ihHgT7/65dGJknEs+P2Suwi5SlHrIIW97+IhN0gxuGHQJa+4wqHzDgB6Yg
	 k/e11YHOlNzzAhf9/FOl68p88/oEX4HaPqwem/O0yU23prUY914NyJ3U4s9W8BWBHS/UL
	 YM7QgtKxoX2ZEFG0LrQt4vzZVia+rYuGITS61RYizPzSwaWYIgfBpi0Ke68H/sMZut95w
	 gcCHxFle3LwqpYgwJZgicPm4OXtLb2WyyJ8iganElAsvZjQ2uJ3dWLpX0SJBgiTdhS9gf
	 PbQcd2FnDN4oEOJvJLojKyunpPR13IOUaD4dVkYDxDbF4WYhbTK/EJrBmLjg36adImg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C4351F00A11;
	Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761481;
	bh=9u9aczKxk6kGEJbtqkhswtB8ovJ0b4Hq2Gdi0OR7ZyA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zb9HahTsKHKUBXG/dg/1aryUMFpOhi/3LKkgbjKDJmGFewMKDUcEZbf++8HTBzTir
	 RRS8AiE9bnM/iFiMD80AdOQEdcZzjZnwZnocwD59aaPbUzUDjaJw+rdQI9KQa1EM++
	 ZqBZ4HhvcaThwfOjp7oey8b5ecnGwaiQVmIaZ51AQcg4DI4XbeJ54OT9tihqdRmanC
	 vmDbsL1HMLEa8A05eN0WyMr20lTKXuvd2qHFSTnkHxZZxkzn4sH9DVu29E8jl0eJEx
	 gU7GTl7CpAlxBzwVWvgR39tqqta1aOv4NJzc4pYzKhjm/ib7MqDJw+TKQ/5hHSH+Jc
	 HTwWVpTK8PLeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B9FE451554;
	Tue,  8 Dec 2026 20:24:38 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:33 +0800
Subject: [PATCH v9 03/19] mm/memcg: add folio-based lruvec live helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mglru-fg-v9-3-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
In-Reply-To: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=5616;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=/0TJioq0tFOTt6mLpKrXyNpCY2YfiijRgAsfqMKv+lE=;
 b=j3zkPXNncjgxyinBUUuNLJdgwUGv6UaCb6rdVwIOfnYa34c80tzuTgqWJuliyg/9175SSWJaT
 ZFIfyTeQ/0nD17WAS3FwS1U2Dn/eA7fvnSJxj+2YFqP/e9LPdaD+LzF
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A76E8180009
X-Rspam-User:
X-Stat-Signature: iw3jto77fkkqsuxonsztpxdw5376a3iy
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796761482-72434
X-HE-Meta: U2FsdGVkX1/Tthb9TFsN9sBGZ46OYg4N0x3gwVxcYRPQslQm2n+NisagJZcMAOy+xCbcyj7YW/M0/AXdSqC3pei4I+96Mq+Cl27awM2v7ZDyT3QaP4cfTEjLuNSZTgoavXgX9zN7naj/RpDf+Nu6yUEUPAcGjomyYkA4+W5gWbyXhMRcTPYGCQT4zDDEcOs9C7j6mZ4i+nNlWIUH/uskYMwo1Oi1qAp6M1na/9IYPoXuDEs+Qeg3/q7EcyWWuDGldvm7bQkEBv84BhE7sdzJcQfvZ4tcanFbsxT4qWH+1ja7nWkUoquSPrf+MxMalmcw1C0EORLUjTb+v6XsdFdmAFl+YJEi8Wxl+BP1VS9sZvEjgxHiIMCUSdp4257jwbCptB2vZ4MrPfuz3OVqq6coDWgGPyk/M3J1G+INlAVe+s0Y+FCEM5RBCLXjZblAvWndOn6hWGf2nwzNpC9Z5YavaND2zF/5OQOvUvtirqGeKh+jaTY1EeNWNCgHk7ASC80XoYMRUCKnX7dz3sGp1+rBwke7hXMQXVcejdjkYajSKsoqCacRl4IxytGL/9TrJznQWqPuuB9ktkyuDIOjxV0vbl5IB3ZYiQei/pDWN1RnqeQHfyS+FCNeJO9bBYe8naseg2ySuCZYLZ27hGYS3mOtAaS4RzqK1qR2YYEgmP3yL8NEQwLGV+NS1WKU5RGANGPPhMn2BlMWdDAVpBLu2blU+Z1I5by2Ui+3qCfM0FZAXRdF9bWVGERwQ2sjMOjWMGto47QNuS8r5AHKrWVLnZBGLpkcQ63F2Zx5yyylimq1qXOwCcTjpMpjDJ2Q3wJGuHUXGhXCDa2qRJh2TgwG1pskFycU/qvuh4A6IIvviaGCzVWwsJjiZym/kRAah57c3hBPW+2jFIaPUnk9q5s7WqMaZkHVU1Aekf+4yL1LmvfVVQPhQbmlCwkpfhO1+lRje9QMp7xixaLisX8JZmybjbJ
 LcWM5tLI
 CFr8r35NJoCt51AeZrS7HJUMfCFm5aL8CpmgWEqMkjDozpZ5iG2qlIweK0seQ0vA8Dc3OaWZC3BHCQ3H4bwtLupts47tvqfTJOdqOpgWQ0mAgIv8FN89/UqFeP1Y082Aj/WTZj+1lhyk9cKHafCcuKPTTDPytTzeoxG2R77PmFKDbf/hgIq6g2EY+Colnr0xj8tsNLkvS7/KMPEzUdCV0iBUbM1hIZ7pN5OYAJcPDHfhGyqaEvUiXatnlal01HJNz6EgrXpZ1jWR3RCRBnGwFQTq5woIJd60hFBBUWjbGBFZjmF7Cd7xCCDsOWJU//f782UpuvQ4HVfpA8pVlyEnXZkYVL8UR6VE+V2i2qkXEu1zp6j8sLGyeJoUG5guGfyZSEGBwWZxvvfLZ0jjcdl8zwc/2np5PnYJNArV557LsI9dOdEuZ9Fn+KC63PTfpteof7Ot7/TDcfJ4DqqujImp2A9h6QY5gZ1HmZjHvCPS/VQY20SqejRDUuthQk7EYJcapuiPl5ctcfI+UbAOeHCY1U2mqg1XmC0xTMF6hZbw9nB6czBfWUTuqAkJqIomY86Hp4btG6ofutwanPkH95Hgzu0Op+C3UOHvEsakwwqp0Oe8yG5J1Lmo0/ccWL9+weYU5Gp7RF5kDsfAwJ9pchze8XldoL8rthDO1h4IrOh4GGRetzdt9Armf7LPoLf3c2nQKL9tZuOkA4LfzyRy/micJ4JoWboSgAqqvILve+VZHN2CawInXxaLlb87Dd6Mv+7Z2XXuGN+lxXKvOJ087AlyBNSYuR4XOM/aT4j2asNp8zV8OM3ELe6I8IdHcjwHu2Se7rEO+VWo0bCWFb99UcdBZnkEI2DQqJIPigQhmL5CRcD8uV4klbcHpKGJERg==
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
index 163f2ce061dc..72a2a385b357 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -571,6 +571,11 @@ static inline bool mem_cgroup_disabled(void)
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
@@ -1350,6 +1355,11 @@ static inline bool mem_cgroup_online(struct mem_cgroup *memcg)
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
@@ -1515,28 +1525,41 @@ static inline void lruvec_lock_irq(struct lruvec *lruvec)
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
 
@@ -1566,6 +1589,34 @@ static inline bool folio_matches_lruvec(const struct folio *folio,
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
@@ -1822,11 +1873,6 @@ void mem_cgroup_node_filter_allowed(struct mem_cgroup *memcg, nodemask_t *mask);
 
 void mem_cgroup_show_protected_memory(struct mem_cgroup *memcg);
 
-static inline bool memcg_is_dying(struct mem_cgroup *memcg)
-{
-	return memcg ? css_is_dying(&memcg->css) : false;
-}
-
 #else
 static inline bool mem_cgroup_kmem_disabled(void)
 {
@@ -1892,11 +1938,6 @@ static inline void mem_cgroup_node_filter_allowed(struct mem_cgroup *memcg,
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



