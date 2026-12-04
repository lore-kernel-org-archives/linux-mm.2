Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29A7B606A6B2
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 21:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SKcNYCvi
Received: by kanga.kvack.org (Postfix)
	id 622236B05B1; Fri,  4 Dec 2026 16:57:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D3136B05B2; Fri,  4 Dec 2026 16:57:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 511596B05B3; Fri,  4 Dec 2026 16:57:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BFD056B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:57:26 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2C4A4140547
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:57:26 +0000 (UTC)
X-FDA: 85507662492.13.26D93F3
Received: from mta1.migadu.com (out-54.mta1.migadu.com [95.215.58.54])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1BE54180004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:57:23 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SKcNYCvi;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.54 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796421444;
	b=vx0Kx3uRLJ/waly1mzZZUdUnIZLlrraXNYRvQAalN5mIFgbHVP+HygptFkZguMpnUr/Ia+
	QSbigbCqHo7Pmv9MusmmJjSdC+/e5r2gCBnO5JLw5v0tfyTywnqmEWYld+Pf27Y/oYlPjf
	Jk0sOFW6PDMw+EMpnWJhWSSIWpk2X00=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796421444;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zs7kFyJAO7P0Xz0KHFYYD7mngFzhhBRL42x4zQsfLPE=;
	b=urP9i3W6f0EwLek89dofQfzJ5gxoJqqihwymuOq6Nu7SMHgmh3637G/l/fOr3qcaE6WX+S
	p8lxlFs2E9AbbgcIoFtSx3oXtsXXm4pAVRAixbzN6ggwA4t3SZB+EGbMAC8mgIJVVSEn7D
	klXQZUmj7vrFIhBUuULTqsVFsogBll0=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SKcNYCvi;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.54 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=9Ut/WOtIX/IT6tQ1WVFks8ZWaWPvdx/pBwRL+EflUCw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796421442; v=1; x=1797026242;
 b=SKcNYCviiaWqP6sHModKu+rpKeq0NtJ3f83aeeAixrTzsMpjkQzg1aS72oyqnzUeOdEn0Yeh
 6JaI//NU+YZIa6qs/SR6TvaFXkclVqFgp4V+OP3DgU1CinG0N/ATuZD6P4OY0bok3WTvwjz4FxO
 OJPuTmKpyonDU4kjaA5eUouI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7301218105de585b;
	Fri, 04 Dec 2026 21:57:22 +0000
X-Mizu-Trace-ID: 7301218105de585b
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Meta kernel team <kernel-team@meta.com>,
	bpf@vger.kernel.org
Subject: [PATCH 1/2] memcg: add NMI stat deltas before marking the css updated
Date: Fri,  4 Dec 2026 13:57:08 -0800
Message-ID: <20261204215709.4129739-2-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204215709.4129739-1-shakeel.butt@linux.dev>
References: <20261204215709.4129739-1-shakeel.butt@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1BE54180004
X-Stat-Signature: s6m5my3p7od1saajxr99g83rtgcoy43d
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796421443-392663
X-HE-Meta: U2FsdGVkX1/LbHhblZmXR/rh6g7sTTktrPqLN6sP6suThtufjoDX9FfHC35BLjHlFQf2t2cl00cW7LGLDg1QPvnoOqTstCUxMYkfdjjSaycOknWgz2nzu+L1EgYktxQmXOqzoQGimntCd6byAKJJhUCfKpCICP/G6+R8qWTiSf17x+IZ/wsIh7ojJQRDSzG86onig6HFy66dj8sNYlVVUgKOsm95JVebGZ9RSOjTjUU6gs8yuFNlUMg/KgE+/BGqQ2+uveP/oBoWb3Y/i99x48dQq6CwS87B7dFari0ogkp6FG9fvBb4kUmd3ykpzBMF0+8xj0gVlDaqOH0A53Dv8kwWE2qFJeOLp1Iysr8tQataQXS/d9nCYbh9iUdp90qz3txpMSAnLAEji1sFIYOCTheoaT6JeczszywElRgNgfh2ulQZWmBjfgKtqBH2PhTfARbw53D7EK/bnOvX7vWyo7cdWa7rS4xrK60wS+nBfuwrNT83cMF8BSwt9VFxVVnENRrkexSRypBPO7k/kVaRoQGwhqjhJZw1Mc4RsMuUsT677f+/nV87+BeaAh9/fjMxMt7BA+T6KnRjGs5q5qLcIADVWMji3NQKMuJApyUzXiF59CD461NTg3caik4ApSXi6KOh8kONQ5ytmGo3GZj8qun0dUAIOBQxjUhCGCBzHpYmZ+uwaKoirYv4h/E4c+QJrAhxCf2/OOb2UES9LYRazpZaf74YJbuYJ/ufpxw96KrYEIggZeMdLip+mQoA9j15ogJuSyQA0BBCulb86jXd930gVKw8PWZWjmqGBv6beV9qIZuzDzuWdroYypTuMOGThd2jWLuj62pL5Tvx3WxUy/4aiFVOiZtLtFVJZGB2+5Ri/cREWFqg+TUgaQl/T4hhXOKxiv2JOUiswo7FUjPqRDZro3lCogTy33f7H5KuLpDGk7k2g+QyVIqAHLUIy3V9AXljuvnXiL9PuhJqL/a
 PRNKpcAZ
 SgKttzDDelXgmDGI7LvEcxcfrI1yecfapi+wmJskn0dDBLouB3VIAVGuQiD5ygF6+I0wKRKUULNmwBb+kZYRCy2P12dvcUff0jGAfg+qH3rd/YYMjxabSBBysH2JFkxmF+8wv0ZO2bnLZpS7GyvbcYs/6aA1JxzGueFoSzQTZkY12iX5ajwRsEJaLwprr5GznX5RSFApYgt3whf6jr3moMbqezjaNkyjPly4gazThHvQDA749o8OwtsAPcoVgzygX4WDcXN6m358T6fflayCGZlpijE9sFfAOpL1hfV0/AD45BBJm7U7sKWHIvoNN0MkzS6B62z0XlYJEidZOOsoNZgO9mVikSVDlaOzzEX5J8cmVTHeYo7dlK6nONk2B1sKvJf1BMEllLY9nQgAUIrzCxn6dkA2jMgf4y1J/lao3ztGmBlv7lczBXDo6DrCBvXnqHuaJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On CONFIG_MEMCG_NMI_SAFETY_REQUIRES_ATOMIC architectures,
account_kmem_nmi_safe() and account_slab_nmi_safe() keep stat updates
made in NMI in atomics, which flush_nmi_stats() folds in when the css
is flushed. Since commit 8dcb0ed834a3 ("memcg: cgroup: call
css_rstat_updated irrespective of in_nmi()"), they mark the css updated
first and add the delta second. Regular stat updates do it the other
way around.

With this order, a flush on another CPU can take the css off the update
list and run flush_nmi_stats() between the two steps. The delta then
lands after the flush, while the css is no longer on the update list.
It waits there until the next update marks the css again. If the memcg
is freed first, the delta never reaches the ancestors, because
css_rstat_exit() only flushes csses that are on the update list.

Add the delta first. If the css is not on the update list yet,
__css_rstat_updated() puts it there with fully ordered cmpxchg
operations, so a flush that takes the css off the list also sees the
delta. If the css is already on the list, a concurrent flush can still
miss the update. That is the race described in
css_process_update_tree(), which regular updates have too.

Fixes: 8dcb0ed834a3 ("memcg: cgroup: call css_rstat_updated irrespective of in_nmi()")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 mm/memcontrol.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index b75a61ddeded..53e688083350 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3016,12 +3016,15 @@ static inline void account_slab_nmi_safe(struct mem_cgroup *memcg,
 	} else {
 		struct mem_cgroup_per_node *pn = memcg->nodeinfo[pgdat->node_id];
 
-		/* preemption is disabled in_nmi(). */
-		__css_rstat_updated(&memcg->css, smp_processor_id());
 		if (idx == NR_SLAB_RECLAIMABLE_B)
 			atomic_add(nr, &pn->slab_reclaimable);
 		else
 			atomic_add(nr, &pn->slab_unreclaimable);
+		/*
+		 * Mark the css after the update, like regular stat updates
+		 * do. Preemption is disabled in_nmi().
+		 */
+		__css_rstat_updated(&memcg->css, smp_processor_id());
 	}
 }
 #else
@@ -3240,9 +3243,12 @@ static inline void account_kmem_nmi_safe(struct mem_cgroup *memcg, int val)
 	if (likely(!in_nmi())) {
 		mod_memcg_state(memcg, MEMCG_KMEM, val);
 	} else {
-		/* preemption is disabled in_nmi(). */
-		__css_rstat_updated(&memcg->css, smp_processor_id());
 		atomic_add(val, &memcg->kmem_stat);
+		/*
+		 * Mark the css after the update, like regular stat updates
+		 * do. Preemption is disabled in_nmi().
+		 */
+		__css_rstat_updated(&memcg->css, smp_processor_id());
 	}
 }
 #else
-- 
2.53.1-Meta


