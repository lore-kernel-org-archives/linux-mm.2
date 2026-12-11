Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69F93606A6BD
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1n7c4qU
Received: by kanga.kvack.org (Postfix)
	id E583D6B05B8; Fri, 11 Dec 2026 02:05:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE1866B05BA; Fri, 11 Dec 2026 02:05:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA8D66B05BB; Fri, 11 Dec 2026 02:05:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 93DBF6B05B8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:32 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E7D061208B8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
X-FDA: 85530816462.05.8BA71BF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id CAD95180008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:29 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W1n7c4qU;
	spf=pass (imf24.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972729;
	b=n2y3Q0Uv5A0Geua6IZUhQgPK/6XWaV93T4RdTB+oKdmnWG5/DY1kn+y+BhB1PpjPZfswyD
	y4orbDm4n/NE2PGNc5krdb2Vnj/1X0QCmCJT6oQua0VEh0xxaF9Ht6E7WxMbso2DwUHzoZ
	ACt5dHfKKDCuKt4Pcd6DoIKaF7ei648=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972729;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mbrQaKXDvaHYVPdAxuewZwgKCKODV2ZH8TgDtCbH2K8=;
	b=bjFHgqwj4aOxvTVaD8DLgRbWeFOqWpNEYxSPqdrH8iWDX7wSkF0/E38sTz93eFDgNyrjEE
	ds3+PEcoG21HAhyE6M7J6XcPiAsmdP42EJvbOqtL+gJZ7ix7ri5jeXhtxV24t5YeGPeuQd
	Mgba/Zjno6BDNGTIypLS1/7gOeLYufA=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W1n7c4qU;
	spf=pass (imf24.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2F05061F4D;
	Fri, 11 Dec 2026 07:05:29 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972728;
	b=ZII33SxQQYANzo52NaemqyWkBlGMSp7D6xwOjyT8d40MtAGIqljLQDPiZiS7PS8BScsr
	 +vrvF3PtxezFa5dD6ZcDO9zwgLj5maM0zIs28jMGxYVGImtu8fENn2lgOLdKlPy3tz8ew
	 AU9kf9IR6f6WHfmBySo2TQLaC+UhLXymlvGFRGQEpAb3qX2drmVdT1RJMPu+VrEOLd6+H
	 Zx6PgQ5Y4MMtKSCb83SFNaM3q3S11Cq556ouAuaTmtSIYNXTAFN/dE1WmwZEkwVxyICk2
	 xzsz6nXcnHVmdrvBDj2jzL+CwGksYKt2EjySj/n7OtJASqoHgNqkgrnPPZiSnhpqGFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972728;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mbrQaKXDvaHYVPdAxuewZwgKCKODV2ZH8TgDtCbH2K8=;
	b=f74dY9IllysnmvrvW13tsfGin2wznBzplBMRz+rb/mO52q9s4QQ2EXdgWGUHH0T2v6Qt
	 r1gkjIiFEzF3qusmkr4z/0hCj4gYa3o0HF0CVZP8tb/EkStJMKxHJ+wiBkM9HstrWynYt
	 9PYe5ZQdsx5IL6TowR3OOEMBrNhFfp720gSiFVRLDDyaWmKt1jGUcbSNNy17J16pLXcAb
	 XtZaz2Yk+/hqrDKoJjVYJFoHtBWf1pYsnasr4S2uF/TEecxcbBrV/9Xa7ZU7u3vo2fV2L
	 2q/82drwDzkJ1dFYx5Hm7+4gOGmiemD93wQChh9Y668ejpSAZE7+QT7h2VxuVlzzrsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F347C1F00A15;
	Fri, 11 Dec 2026 07:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972728;
	bh=mbrQaKXDvaHYVPdAxuewZwgKCKODV2ZH8TgDtCbH2K8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W1n7c4qU7omYuHmoDBStKcSIOi3NvT8EKa/OpR635VU0Z3bcUtuV4O4gXJm3Jsor+
	 AA0A2zIWEUln0n61xIshlpHdJ5YV6M8d+VTBNkcQnSTZhc3Jod2otW0hitDLPtBEQL
	 4Hj/tOXMgq/v0apEOIQuvqJV7VL1+nUFx6dtfGC59+PQS6BDHsrsQNYL1znFpq81W5
	 AWoGr+0TylJoyqpWHK5ZjlbDiBUYuoJ+qZPmGpEns31InSCtoCHp7a2ao4ipfp0tsQ
	 upVjGXNlNiO78k882CiBd9F+iwBUcyWxdagTNpYGtHwjsRnHvgCKSLjvLl5ylcCSXc
	 ypazYYf6yJcRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 24088525EB;
	Fri, 11 Dec 2026 07:05:22 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:51 -0500
Subject: [PATCH v7 05/65] mm/mempolicy: keep interleave and tmpfs mount
 policies on common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-5-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972715; l=4938;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=ppdwbEqmL07xZhs2M5vxV5zyHl5kv/H18m8DJcW4eX4=;
 b=oprERyA0sah89pWVwDKQYkZ/aRn7CJPIa99/gHs+Bbg2VLjmn58oBl5nVT35zxUUhO4JURN5o
 wJanwHSo+QvD8oOQewIm+mXG8UzTC76gzeJgj3zfUQSOznaheRQIkBP
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CAD95180008
X-Stat-Signature: 7hqkujc7td85pxh41zcsc7dack61muq3
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972729-114448
X-HE-Meta: U2FsdGVkX18OuL2ROGxQ+H7/g5IoEHYlqUvFROhul+uq4cvLl1xqdVLVyjGJbe79NQ3Mw6N+m2WUxzlrvK8U+EfnVrV01VGZkM+Lc+DSpRKkwaYp3wkuEFj28ZfyqnLtGFSHAtU4/yu1WroMVxfxkpDK9twr50uFFRPC98BrsJTlSThGC8jPxo9E/SK90ug7Vfm3HbnGBDp1/0KTcZ70iwv1/4cR5drjsiXgkjJUu0f1LXpkj3Bd26UiXAORWIRZRscVdDfRv/eU5fxAQTnmBJM6U5Y9pdSAF6RkFge+xfv215QUEwnNzrlbVIXuy1B2TDLr9vIRfngJRoXSk7sUjtvB9J9v+L278QNhUFQjgPjJXvD8b6W6I32q8phwkw6VvZ8iPWvaH0RzA61Fny6LnoYXckjQeqrP8FsoBeRA6FtTwz/eP0NsbAxLAiFnwkdqgkdZInfDSsm9IiuoDkVtXx28oTUoXs4BD2PIiHQ05DRGmOw0o2rPuJlzThkVjSgTLUr1CUVRkIRnv/K8jTZCYqFJ4jTsBYQVx3/1gCBUNKHXLMaH1uOgnFwps4MpV0kNyGUdrAiu3PG3eDNrd7UhKmrTWdttKvIJAr6TDFJREuLtIBiItvOS+4Zfj3CORmOw2oAbFe4q76rOv4sSFA+0xGzQB/2WaHjNTdnD+90y9X8Mx0WclSqdAXGGfaf+/McKSv85qGQ3mVdtY4IVEgM28LzJ3K3YhvushsUJIFTPm7D7pYH6+IfDGWdtYZKhSG6Aq3GdY806/9PFYzuJddntODPcjfAu214AyFIPLiU8ORKCCRPpqHTrU5ypBg+4iUAL+VhHxZ75MGvavOteleO0IrbUtprOqKh5sDNP63UVmEByUxEvFFfj28j0X0ByMwXT9aRHHxOvyOm3gyBql7VdPs1f0SD188Lr4xYYLDnztwQq+JEz/fWmAbT2qiAHVcS3rhYtH1aLm09sqGqHkNq
 KvECXDMn
 81uDy5xRNnjRdbE46wojOFgOIwx4chc5TeitKzaONBSYOblExvVao1c7BANcWGV3k/PBNuWT0yWI/nfTxc6ZirNcMLzBLEBSDsSVXoUgbhtfBME+yPZ2uOzT9ANCV7iiO9AvnqmDs9gq05SJ58x5ypt02KWNxT7/qmKp2lQuHLN2NnATGVXTcEsYCFjqdw3uuM7rlY2WLo8D6DdK5+WT5XKjVt4+04VYG/Opjn6BpS2iSl7C8y+qXTMdIfUDcGFC4TrX5l60wYe14KiXTGO07A27/zKcq38AvlsIkZkMeINyPMY54iVmqmd+zCz7APipVelgAi1G6b+m6Df9zxdeA0cMrGvm83zJxOM5ogAqTrqTV46H6BMcoO6B+vzXnUT8DDAoWXKafpAshjZRclWlPfs6MS34U43NvKqDa/EKbOVfEFd3yWos05xLB8NOfKEG9UuFGt7TWXgnCJCt6/BJe7OtIhF/JCvMeEEE6n3S7/Kf6xxgwQZ2oGAynivuN3Are23MyCmp2lbRSxebIfCQaZvZSCgcdbB/HhN28oduBSVaLc34hF2y3lBf7fTZVaKvHnRFOT16APr9UudD59iKbtfUdMT2DUr234Bg4J6uyjHjW1OI3z+lk1BAsj6MZedH0UnGFW0MI0P8tC17/8V+9QRQU+bOA789cmNsDMp6JlwPXeXu1zM5UBtUt8wYfUQwSiJ/1wA7FGOoN/bc8wYf2BcO/bCxQjneUzFOtboBrrnqDNro0lsHkkBSQQU8O1UTDDv7M8lMvKTZhG0Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Use N_MEMORY_COMMON for boot mempolicy calculations and their per-node
sysfs entries (weighted interleave weights).

Restrict the node set mpol_set_nodemask() applies to set_mempolicy()
and mbind() masks to N_MEMORY_COMMON nodes. Memory hot-remove can leave
a cpuset with no common node for a moment, and a relative mask cannot
be folded onto an empty set, so fail with -EINVAL when the set is
empty.

A tmpfs mpol= nodelist must name only N_MEMORY_COMMON nodes, and an
interleave policy without a nodelist defaults to them. A relative
nodelist names positions in the allowed set rather than nodes, so it is
not checked against them.

This excludes private nodes from ordinary policy nodemasks, just as
memoryless nodes are excluded today.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 41 +++++++++++++++++++++++++----------------
 1 file changed, 25 insertions(+), 16 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 03974f08d3ae..0bd4a02f4393 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -213,10 +213,10 @@ static void reduce_interleave_weights(unsigned int *bw, u8 *new_iw)
 	int nid;
 
 	/*
-	 * N_MEMORY can change while wi_state_lock is held. Remember the
-	 * nodes contributing to sum_bw so all passes use the same set.
+	 * N_MEMORY_COMMON can change while wi_state_lock is held. Remember
+	 * the nodes contributing to sum_bw so all passes use the same set.
 	 */
-	for_each_node_state(nid, N_MEMORY) {
+	for_each_node_state(nid, N_MEMORY_COMMON) {
 		node_set(nid, nodes);
 		sum_bw += bw[nid];
 	}
@@ -439,9 +439,15 @@ static int mpol_set_nodemask(struct mempolicy *pol,
 	if (!pol || pol->mode == MPOL_LOCAL)
 		return 0;
 
-	/* Check N_MEMORY */
+	/* Check N_MEMORY_COMMON */
 	nodes_and(nsc->mask1,
-		  cpuset_current_mems_allowed, node_states[N_MEMORY]);
+		  cpuset_current_mems_allowed, node_states[N_MEMORY_COMMON]);
+	/*
+	 * Memory hot-remove can leave the cpuset with no common node for a
+	 * moment. A relative mask cannot be folded onto an empty set.
+	 */
+	if (nodes_empty(nsc->mask1))
+		return -EINVAL;
 
 	VM_BUG_ON(!nodes);
 
@@ -2104,7 +2110,7 @@ bool apply_policy_zone(struct mempolicy *policy, enum zone_type zone)
 	 * if policy->nodes has movable memory only,
 	 * we apply policy when gfp_zone(gfp) = ZONE_MOVABLE only.
 	 *
-	 * policy->nodes is intersect with node_states[N_MEMORY].
+	 * policy->nodes is intersect with node_states[N_MEMORY_COMMON].
 	 * so if the following test fails, it implies
 	 * policy->nodes has movable memory only.
 	 */
@@ -3398,11 +3404,11 @@ void __init numa_policy_init(void)
 
 	/*
 	 * Set interleaving policy for system init. Interleaving is only
-	 * enabled across suitably sized nodes (default is >= 16MB), or
-	 * fall back to the largest node if they're all smaller.
+	 * enabled across suitably sized common memory nodes (default is
+	 * >= 16MB), or fall back to the largest node if they're all smaller.
 	 */
 	nodes_clear(interleave_nodes);
-	for_each_node_state(nid, N_MEMORY) {
+	for_each_node_state(nid, N_MEMORY_COMMON) {
 		unsigned long total_pages = node_present_pages(nid);
 
 		/* Preserve the largest node */
@@ -3474,8 +3480,6 @@ int mpol_parse_str(char *str, struct mempolicy **mpol)
 		*nodelist++ = '\0';
 		if (nodelist_parse(nodelist, nodes))
 			goto out;
-		if (!nodes_subset(nodes, node_states[N_MEMORY]))
-			goto out;
 	} else
 		nodes_clear(nodes);
 
@@ -3506,7 +3510,7 @@ int mpol_parse_str(char *str, struct mempolicy **mpol)
 		 * Default to online nodes with memory if no nodelist
 		 */
 		if (!nodelist)
-			nodes = node_states[N_MEMORY];
+			nodes = node_states[N_MEMORY_COMMON];
 		break;
 	case MPOL_LOCAL:
 		/*
@@ -3545,6 +3549,11 @@ int mpol_parse_str(char *str, struct mempolicy **mpol)
 			goto out;
 	}
 
+	/* A relative nodelist names positions in the allowed set, not nodes. */
+	if (nodelist && !(mode_flags & MPOL_F_RELATIVE_NODES) &&
+	    !nodes_subset(nodes, node_states[N_MEMORY_COMMON]))
+		goto out;
+
 	new = mpol_new(mode, mode_flags, &nodes);
 	if (IS_ERR(new))
 		goto out;
@@ -3901,6 +3910,9 @@ static int wi_node_notifier(struct notifier_block *nb,
 
 	switch (action) {
 	case NODE_ADDED_FIRST_MEMORY:
+		/* Weighted interleave spans only common memory. */
+		if (!node_state(nid, N_MEMORY_COMMON))
+			break;
 		err = sysfs_wi_node_add(nid);
 		if (err)
 			pr_err("failed to add sysfs for node%d during hotplug: %d\n",
@@ -3932,10 +3944,7 @@ static int __init add_weighted_interleave_group(struct kobject *mempolicy_kobj)
 	if (err)
 		goto err_put_kobj;
 
-	for_each_online_node(nid) {
-		if (!node_state(nid, N_MEMORY))
-			continue;
-
+	for_each_node_state(nid, N_MEMORY_COMMON) {
 		err = sysfs_wi_node_add(nid);
 		if (err) {
 			pr_err("failed to add sysfs for node%d during init: %d\n",

-- 
2.56.1



