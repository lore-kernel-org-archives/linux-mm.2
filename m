Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB21B606A6BE
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 19:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1WW6VG2
Received: by kanga.kvack.org (Postfix)
	id BADFC6B05B4; Tue,  8 Dec 2026 14:25:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B5EE36B05B7; Tue,  8 Dec 2026 14:25:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A01466B05B5; Tue,  8 Dec 2026 14:25:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1FBD36B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:25:42 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5D2B11C2496
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:25:41 +0000 (UTC)
X-FDA: 85521795282.07.F25972F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 493C0120006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:25:39 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F1WW6VG2;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf29.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796757939;
	b=GgqnlN+vqJ7P13NUwm36E5IkcPcXQvb8QNbdbbm6kpEpMq507QwXyPfOvYXuSf06ourxOT
	Sgr2gl5jDFARRmsyNluTZoJKtG0AA8xfnATEr1mrJyxka2KTxILWFl1pSeFzkE3UppT1OW
	yTtghnvY8qD24AxGXSmvjxlrl/N3VVs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796757939;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6hX08rADMW0SNUC7z6SWjpoCz/4F6k02lnqj7lM1nmo=;
	b=0nQmteEFU7iLVyoQ/qcHrHH0XEt4Virx8cE1oAKvUWmO0C0wf8OEFZJXC9EZkbbtO7yfci
	FqaVI6gB8tPK1BEqg/08/HQ56iN07KWI6q1u91juEiuIllWPeNdXZ8V2XnWN6oSSES+cPU
	8zL8GjxoCSxrDiQBo84o1YzWdAYwf44=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F1WW6VG2;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf29.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 972D445572;
	Tue,  8 Dec 2026 19:25:37 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796757937;
	b=ZahYRTBQrpB5+KrOt9RoGYlZrskdMXVZnQ+XK1hgkBDdeWviD1KIabnToVlS1QB10bjD
	 V7FYolsKaq2oRQS0m3Y3ogWm7AUV7nUSdhytj7wx7qg21vGcbOvM/5VUodyQgYehfUxkB
	 i8MH0gGQAvx77Z0sGCjir7bYlqVTgReTFfNZZI065jGCf9JhumQO9LQ/1Z2DeIiQWMTGg
	 /JBQYgfpaVd8pGJRAXXsufNW0q203TTW+xVCXlEHJbOMYBokJeKtSU/mr1kkOAcuNCu/T
	 e+KWN5unmaFqu5MUn24Tywz0+DhJMtDaCBE2AEQFwwQ/+Ut9jP5ZwKKNQ8Ww1pYSIXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796757937;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6hX08rADMW0SNUC7z6SWjpoCz/4F6k02lnqj7lM1nmo=;
	b=tqN+DJMO6o+GZfAQQYPMzdln8Jo35D+iLFuQkzNEC2wlgmm8ZSuIdBXELQWz5Uvj1juk
	 n7qsT4L33ftAI5OLfdiDZTtvoGfVW+bQmy/4EzfMGhTMUalio4YZWNEMcCkk6yYUhOg/G
	 vwM8NWkOYQ+EjFct5/38Kr2mYJw3a4YKlTuisvsEtlH7ouYRIYYf60eg/ZH3GqkDRsHr/
	 TabE53W5GufJBgzq05mFXGZGRVBz5ESoBbQgKuG0Q/LHBNTuwNNKzZQ61sHzlelguoOUz
	 H0Bn+e8lvrYfGpXyHfqHN3n9zkcS5y97kXQ2NUrTuyLD7x1R0spLt5O1CkbZlOOCpWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 52A811F00A04;
	Tue,  8 Dec 2026 19:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757937;
	bh=6hX08rADMW0SNUC7z6SWjpoCz/4F6k02lnqj7lM1nmo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F1WW6VG2yXLRn13CL9+LklDi/Wc05A5w1Rk4BXnRlY0gAQmN2o6gWeAmljMbfC8Sn
	 15GU7TSwvklEc0V5UGd+9ND+VBKFVF4VtGaYbTI8y65/E5a3oMo9rq3FZwAsKeDvvP
	 S5M1F8XlauMRwLvI2jwmVL7p+V0kqtmybkUee7Fuk+1g/sM1XTMAADN+FBWOZ54ysO
	 G7c/MYsFADnO9tSO2/Ij+CE6/LLkLHg8Of6GCXFdwtMB5WkouMgkI7sNBmOmxwSBLC
	 otqgjbaaj9jSHgdw/a8aT1BdXvB1SD0hjf/TPK+46OqAwLqBaJwUtzzSWyWXuDg/WF
	 iaJrsbKhdv95Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D301C514FD;
	Tue,  8 Dec 2026 19:25:35 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 03:25:19 +0800
Subject: [PATCH RFC 2/9] mm/memcontrol: record the NUMA node of each
 obj_cgroup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-b4-objcg-map-v1-2-a896dc7ca970@tencent.com>
References: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
In-Reply-To: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Matthew Wilcox <willy@infradead.org>, Chris Li <chrisl@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
 Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
 Jan Kara <jack@suse.cz>, David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
 Michal Hocko <mhocko@suse.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796757933; l=2719;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=k7qmOJKpy1GKa55Y/dGGez/BPoF8h6O8ZibuzvPgk90=;
 b=KlCIecOGF7Lj/ZxxxKQ+0zDXbhiduWtk/AnBpwBbVstMa+gQdXU8xjrNajqeHjqAcP+5xHPct
 ZClkgtY1LjqADHJriLCorMQu3fzWoyA6kO5tpocrSQ/PvN7YhFHUXzu
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 493C0120006
X-Rspamd-Server: rspam03
X-Stat-Signature: wh5sa5ce4pwpky3o7btgk1cekuiniqqj
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796757939-95164
X-HE-Meta: U2FsdGVkX18bFjxfI+UZxJDxnsDm48xfM50lTpKl6Xn4WqZcceP2kz+Ej9n9C7pLnrQuuZfkANz9LgAYi3M7jQKzDf/Ta4xo5aBP3HV0C2NNMwhc+AhaBTWtOGZ6EZ/hltU+bkd8bnpm1B/x3z1xarFIOpFN6LDtfeikX66pUGhl1j/eiDxyAl8WbIjwVnFuZPDUffNYf15ywSGRfVsnXQJEVOS7KicVnfPLWM+sAzBwcyMqEVyNLD31CF/zNWZzhBRmxFoKkNYSmA4B6wOLHCkn1s2Vej5aY1QFz8dInnsqukNa7bB4lpX6a3KwqXCIXRzy6QO/qjb0cYMTFkdqTUqikcK16qb//z01bM/61Z0WLf5BJTqW3myPryVXrZ1L3KCskQDsTJm6lU432s2Tqqlud9BbFnblc0bOicgejju0tzeS8WQHO6TlIlvOiBZlzYKGT/kQv1/XS9iBSy4VKZGNfXNm+OfEAW/Gx48/5nE9124kNdTsSFVeZRegTT2erxcYajbHTUdMc8Yc1qKiUXpXpXL35ue2my2ogFISuPE/spMmfjMrk0zu6J2oIAKRNyYMFvqU8BOABF22N7n5K5veYrDHrudAivdJbaP3vxK6HiK4Nqh26xQWdx4jyo/CrtUd/qtskJuvPI15zgjB4vM40PIMAELHL1Io7YdUdDSdOav7PO3A9peWfb5n4lYvDI120Zi61Q0PLpzCXO4BluA0nPdq8yLSMDu09FsCTgcyQ97KuwMuTmvphdx4kKqLKVkm+hBBTy4BMb1y5ipQgMYxE2zjM0dP4VZEQ+KR1uSPc3h5c2voHpVS4ZGODBC/JdJdXF7dv0uyMHMepHotdH/KJ1G+B6dpfkFBPYudBaOw9pHILQe4WS+qSPIXORmr+iJST48w70DWoGsItzu1Eu/P8De9o2q0B/yS3qPigc2UinVt5SsSRoRhgOcgcv6amEviydjN6/qLDs3pufR
 A0Nyd1wD
 weIPXKinCtuqPQlSesxJf/iW5z2TIlt+f0i5XChdXm/WFmnJrjYUr0A5HTu4F9Gvpfa2Gp123mpWpW8Az4+hT+TCj+Cw068IXExmnAysY5MRzFZYqz0tTCKpe0br03dV29c8tb9kxOZZ5BBj7yxjy5ePGYcpaU47giFfduU2ktZKupkTTBVpcEW3B9GOXnUoUlsBHIDXOemBp0xTe0Y6NVqRBvSbX0Zs7uoQ1snvYyavbvdIgeXC2Ku567UyKNG+lW4+GqMJUj8ddbXzNU1txsdyLUv10yXE5KzNPAOu+fJBruCDnpHyGPnWbSjXYwS6baeYUgvShzyXSeHHsjafm5OCS5m6QAhV4vXl3dX6LJKeRk4hVzi0J79fwHKzZgLAgSXlEDYWntgKyrYGFh6DejM6sgE2w8IkJEeQ/uw4kisS2hCHTgfGSIj+rWs9Y77h2HcnAmz5nM0d9oxUgJHeQKX9CIQT0GM/azv049nRyhNp8H3GJ8BUTteTLavnVDd86fZtA+FHrnvs55bhVyP7cjXUwTTWQhE8stCpEc4Tp/WRp+CCpGsn+006ZXoYJ78kG/7i91KiyDWK9XjQYY4PSFEH3u6aJgwjzL2KWkqx7ISkhbHbZR13d3LZnGGVY+ZXoGUzJk7rdwp3B4QwVuiTjeQLHBpO8Rw9jA+s+HZ6SzKZI0jVr4/FS3qKjsozvdrnEY+F6YHWZLulaWIMW0y3lvtajVB3FebbdPUMPuXWSHTcvC2s6OeBM3SBZKA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

Each obj_cgroup is allocated per (memcg, node), so it can identify both
the memcg and its lruvec directly without a NODE_DATA() lookup.

In preparation for tracking shadow ownership with obj_cgroup instead of
packing memcg and node IDs into shadow entries, store nid alongside
is_root in struct obj_cgroup and add a helper to resolve an objcg straight
to its lruvec.

No behaviour change.

Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/memcontrol.h | 28 +++++++++++++++++++++++++++-
 mm/memcontrol.c            |  2 ++
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 506a8b0174f9..7b5a336f536e 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -188,11 +188,12 @@ struct obj_cgroup {
 	struct mem_cgroup *memcg;
 	atomic_t nr_charged_bytes;
 	refcount_t private_id_ref;
+	s16 nid;
+	bool is_root;
 	union {
 		struct list_head list; /* protected by objcg_lock */
 		struct rcu_head rcu;
 	};
-	bool is_root;
 };
 
 /*
@@ -410,6 +411,26 @@ static inline struct mem_cgroup *obj_cgroup_memcg(const struct obj_cgroup *objcg
 	return objcg ? READ_ONCE(objcg->memcg) : NULL;
 }
 
+/*
+ * Return the lruvec of @objcg if it is still the active objcg of its memcg
+ * on its node (not reparented to an ancestor after offlining), or NULL.
+ * Caller must hold rcu_read_lock().
+ */
+static inline struct lruvec *obj_cgroup_lruvec(const struct obj_cgroup *objcg)
+{
+	struct mem_cgroup *memcg = obj_cgroup_memcg(objcg);
+	struct mem_cgroup_per_node *pn;
+
+	if (!memcg)
+		return NULL;
+
+	pn = memcg->nodeinfo[objcg->nid];
+	if (rcu_dereference(pn->objcg) != objcg)
+		return NULL;
+
+	return &pn->lruvec;
+}
+
 /*
  * folio_objcg - get the object cgroup associated with a folio.
  * @folio: Pointer to the folio.
@@ -1131,6 +1152,11 @@ static inline bool obj_cgroup_is_root(const struct obj_cgroup *objcg)
 	return true;
 }
 
+static inline struct lruvec *obj_cgroup_lruvec(const struct obj_cgroup *objcg)
+{
+	return NULL;
+}
+
 static inline bool mem_cgroup_disabled(void)
 {
 	return true;
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3d040fea074a..b1fe07513e5e 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -4460,7 +4460,9 @@ static int mem_cgroup_css_online(struct cgroup_subsys_state *css)
 		if (unlikely(mem_cgroup_is_root(memcg)))
 			objcg->is_root = true;
 
+		BUILD_BUG_ON(MAX_NUMNODES > S16_MAX);
 		objcg->memcg = memcg;
+		objcg->nid = nid;
 		rcu_assign_pointer(memcg->nodeinfo[nid]->objcg, objcg);
 		obj_cgroup_get(objcg);
 		memcg->nodeinfo[nid]->orig_objcg = objcg;

-- 
2.56.1



