Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0C30606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2xOBGWc
Received: by kanga.kvack.org (Postfix)
	id E0CBA6B064F; Fri, 11 Dec 2026 02:06:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DBD546B0651; Fri, 11 Dec 2026 02:06:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C37266B0652; Fri, 11 Dec 2026 02:06:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DA46C6B064F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:41 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5CD86A8568
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:41 +0000 (UTC)
X-FDA: 85530819402.26.CD6E514
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 2A12520003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:39 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E2xOBGWc;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf03.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972799;
	b=HHpA7vl3RZ/I4Jdq1fQL+kjRs96I4XVBpLCQZtFPZSwkaO84sTdUftAj6yVcKz2WiGD3Zw
	XH1Vyt/FbkRqDigyHP5Iopx3TPaN6xY9XNRdIUOso3duImYBQn8T+vTWkjmbzwPpupfq0M
	Gj9oFJ+COsTQochnwSOyULmrSPQOwXM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972799;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PQB5MIjojh+n2CmOGW/lMs/VUaTWBOKAR2hr6kdJSPw=;
	b=QNJGcZPA3IbyVGZ8e+b1OJehLSy6dvwG7iheIB8Bg7icRS2ydUgrJnZ3dnoNrUAc5ZnMyi
	YoumGHA7+jx3wUNPggHyq/I7ZfXAZWKFZhfXs7rCK4jo/UDzspDlW/MzTbb6XopoxcadzT
	j0n0oDWCYCiNycML6xAcgRCciGdCOds=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E2xOBGWc;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf03.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8BB3F419C3;
	Fri, 11 Dec 2026 07:06:32 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972792;
	b=XpJEUYl8M9txxTyn8XIJO6nTiFvrzUMwgHEOrYdc+v9ZSARhMzOFCEGl/3HhBrawUY0d
	 4OEJTrHr7sgWn5AlUOyj/bjYI36bdaYs/YmoN+PjdX8sINFRCJ7jI6T7sfKHqe6j4y3fw
	 snIYA5Kgfk/IwaE4ariT7QqJ6FdOkDUMTSy6PXuMErn/NLHpmKobkTdlFaL/kTn7juQQh
	 Whuqesy9MQflBXDpTkpyOFFzT+qzn3ssxmc4BZAJoFrUoZVy8oGyz8hWHcEW6AYY4iuDG
	 MheLdP63kqGlRvURWHC5LLpz+l8VLoGb3gmDSRMmuVM20m1Yf1LnvLWabd2UnTabOgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972792;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PQB5MIjojh+n2CmOGW/lMs/VUaTWBOKAR2hr6kdJSPw=;
	b=r0ot2j5rb5xNkN7TfkytBfN5DhppOKwVh7YuLZBlRrNSm0tFSKgbanaKVUxQvN6++IQ2
	 j+57nQK8w0KPVXuRHUlzhIC6yfEzHJV5jvUgt6xT0d/ZPcbQ2ZHNF4xFZy2zUVdhX2G/W
	 BE1Pq30oTPnky40xYwcyIA9dnMAVxqYzDELNLqDyQyn207IshoRgk5P18KsgzxW0KckYi
	 6sG2kraay34aFEESB4p/9JjEVQXqLpmsOK1tGjTyxBa6WUgiK4BtksV/cWpedQ009ht4u
	 aEe1KSp1RtXKO6qXde2HNcQRZBqrIAg85V9qLXwoMhBG8Go+4m1nfoGeX3VWkAsCQ+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA5F01F0092B;
	Fri, 11 Dec 2026 07:06:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972792;
	bh=PQB5MIjojh+n2CmOGW/lMs/VUaTWBOKAR2hr6kdJSPw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E2xOBGWcb/AAllEYDPqiYtqrbGLiLK78jf1qw1DKGINOl1Aa8U4z+9Globpqe5cdj
	 EWx3hgq5xCqKTtxRiilk7SsZxEFqSNcl9g1cN77go9wrUw7FYdKpmK9VZR0CvPXh89
	 jh3qkv648/49lZZb/FRYyuJ19mzy4xPlB0A8nZee2NxP2Yta3p3oc/RKUly1IYlAsf
	 sVPOhbZ9UQ3wdpGxY/tItU6OdxZlrl6mTHkWEFyrM4lVZTuOr+TpSBH0YKVYiLKrGj
	 wPERpR5DMYstLibFCzGJOnp/Abeqh0ta0pfj1VnG1TE1Zf0aJR9oW0CZotWdamNBzk
	 U2K6V8rwBEiUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ACB88526BF;
	Fri, 11 Dec 2026 07:05:33 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:46 -0500
Subject: [PATCH v7 60/65] mm/memory_hotplug: online and offline private
 memory nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-60-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=8795;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=0dLim2hpjTo7Y29XO7jXHCgJ3ub637mszxOl3pT/f1o=;
 b=s9En8TG1HMHxWTYEz2o37rYJ3v3Duv7KXzZY3XLDpjLTTMMSqTayJ3LwTh+UppHyul2yLnFQ1
 fviK7HprQLzD2JwNN0kabZvksJJ8N1ewkfKhj2KdNthtcprbqrPynuG
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 64n6y7hd6w6htwyqhhzso6fp3w4k15do
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2A12520003
X-Rspamd-Server: rspam01
X-HE-Tag: 1796972799-666268
X-HE-Meta: U2FsdGVkX1+Xdp9YR9ue11RAA8lzovLj39vckc4R1HqcLjH6TbqnXuHnY3mVCDf3rZGj7bfOamp2y6ZqGb7ZH3VhM9WCtjoouhA9E42yM+0P4u6vUhW4Mpjw6nWPVvjNAi67n6/6j2+diqS59b3XHv8Zf1pGsjA9OeXNJFHW/ttqP0WpcmlckTQWOuFgQbIRCkts+fJZNq7ou5RRhHyHu/d5m1mxy3S6KMp1KJ7GhRTfkXd4gk+xaeCsO4h+NnYJQlnF86G8vfn2kJWZUowDJSWax79fNedxV1zbJmLvhrwwTzldtiynp05bkqCldEhHeacMm/seAd2x12K2zgchH28dTImPRIkGcsUp+Q8HxNdbX5+CTNVqEBnJQGkMBEKWF+ja4G1vWll5XRpAj7BxY9fz/zapwaRvl8gV4kabEyAbHB59DqFJfy+soPKxF5cX6wMT8ViCPhOkH17QVgO4gUOF93dCHV0ZTntPt81S3Teo8ciMZbjuEA3Ri8H9/nTw+Vqi1fOk2IGRVFDAgkGOqvbJo7BVq3BQm683mV2hcjiK7IwzaWTUl/4U2P35ViOcCSY2Ioz7g4GcOQaioU+RUnDjttwKU0NAcIob/FueS9/5js3/WDNHou2rUtWzSSQSlGMRoDvq6x1buOkxumJwoZd3Uo/pmAEzfKUX21PrXKmU9GhGZO0E4H6kZiKgS1MCf3YGd1ODlXk4x+Bk6ZRFOm1BxI4vD9dqwd8XA4ojqnRWuT+Htp90zWWXrDHV+09B1lCRz0ZJDB+XySkJ4Iy7b37X8Kk7RNYkCmsDG6vEMShjlkkvGJAPc6P2GecHIQ/k8qaBmrbPi51sgukuzTtOAIX3mDdSAX9gnyDui1YNgiC6ttrnNS8exWyNs7qS7vCDDf+o3UG1xu6JbxpAHvpN3l0yS5ou2Ww2Y2eVz0WFVKKVngEispK+jpgCtfx0ML70Dc1SeilInNXIY5cyS/Z
 G5NROU9k
 qWmFzNireNFERHdBrQlARsNdgOM3D6P0MsSu5Nj/iN2wbFw7i9t5d1fyF6qmZg3/fTH0qMtZ/rqanV7/xbENljEStix07N5o0Wt6jy4LOcogb1KK26aWfVzDwojWcMboNrcqGN43hDFJp65IhYzzkTYDSI/wQwoSqzdvWrFeMXQrdqQV+axzMOPPoBpc5XWDMnAPar9vVwHAD/fZKsoOlArAZLMZNaw/G0Il+b1Hecv6HXA7HhhzBIdiBEF0ambzhjANTYZ+Cdn6UQLBZnwVZhCey/1Ujncku8vtDp3+CG76oIF4h2nGD4OcfF8dU1d2fSzTCx7klJYBllplSAmSkAt5WhNdUfBoVDEzfjCgZfEW8J4wZC1Cb17bpVs8SkOoqBgKoj1YSg4u01llWCXJ4MRs7y6zVCo0S51YMRBsvVqIveWtpbRSSKW10OCqPS47ZABa+1SrFaHE9lbGIAMa3qT4FTcBy5Fp3QvF24Iavo3v85zcjUEIa9qOrfR/Isr5LCS64S8/ki7f+L2kto5nVI1EBxHL04mUZUubn/cfBRO1v8XbmVoSQc41bMXwzlVH4kr6dnxJyydM7myILQxqg5eTX1/caMX3n92e24YbXBq2PJkygqD3Tccd22dKCg/B7zKk4aweTXv8VEL6ydnDenGdcPuRdE6osW+J8bIxsx1M+hwbhcuNnG1ZNpBD3urTyv/8OxWQiTgxIU3/EK+4OzHO1kvOzRLvT45MzGSTKzdobYujQXXxKFyX+NYLNj5j7dXZKLiisLGNiov2fnvwQKPgwoNfJBnVspbPsT0iataqB+ZfitmMs/C5cUkw1Z48pkuGf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Allow a driver to hotplug memory onto a private node at runtime.

Pass a feature mask through driver-managed hotplug, and reject masks
that node_memory_features_valid() refuses.

Memory joins a node only with the same feature mask. The node's features
hold while any System RAM block remains (including offline blocks), and
are reset after the last one is removed, even when ZONE_DEVICE memory
keeps the node alive.

dax/kmem and the other hotplug callers pass NODE_MEMORY_FEAT_ALL, which
registers the node as N_MEMORY_COMMON.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 drivers/dax/kmem.c             |  2 +-
 include/linux/memory_hotplug.h |  2 +-
 mm/memory_hotplug.c            | 94 +++++++++++++++++++++++++++++++-----------
 3 files changed, 71 insertions(+), 27 deletions(-)

diff --git a/drivers/dax/kmem.c b/drivers/dax/kmem.c
index a48d699cf344..5ec653bc88f0 100644
--- a/drivers/dax/kmem.c
+++ b/drivers/dax/kmem.c
@@ -126,7 +126,7 @@ static int dax_kmem_do_hotplug(struct dev_dax *dev_dax,
 		 */
 		rc = __add_memory_driver_managed(data->mgid, range.start,
 				range_len(&range), kmem_name, mhp_flags,
-				online_type);
+				online_type, NODE_MEMORY_FEAT_ALL);
 
 		if (rc) {
 			dev_warn(dev, "mapping%d: %#llx-%#llx memory add failed\n",
diff --git a/include/linux/memory_hotplug.h b/include/linux/memory_hotplug.h
index ec71debc0673..ae6046510958 100644
--- a/include/linux/memory_hotplug.h
+++ b/include/linux/memory_hotplug.h
@@ -304,7 +304,7 @@ extern int add_memory_resource(int nid, struct resource *resource,
 			       mhp_t mhp_flags);
 int __add_memory_driver_managed(int nid, u64 start, u64 size,
 				const char *resource_name, mhp_t mhp_flags,
-				enum mmop online_type);
+				enum mmop online_type, unsigned long features);
 extern int add_memory_driver_managed(int nid, u64 start, u64 size,
 				     const char *resource_name,
 				     mhp_t mhp_flags);
diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index 3bed04b5f1de..ba6ad6ff3d92 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1499,6 +1499,43 @@ static int create_altmaps_and_memory_blocks(int nid, struct memory_group *group,
 	return ret;
 }
 
+static int check_no_memblock_for_node_cb(struct memory_block *mem, void *arg)
+{
+	int nid = *(int *)arg;
+
+	/*
+	 * If a memory block belongs to multiple nodes, the stored nid is not
+	 * reliable. However, such blocks are always online (e.g., cannot get
+	 * offlined) and, therefore, are still spanned by the node.
+	 */
+	return mem->nid == nid ? -EEXIST : 0;
+}
+
+/* Caller must hold the memory hotplug lock for these checks. */
+static bool node_has_memory_blocks(int nid)
+{
+	return for_each_memory_block(&nid, check_no_memblock_for_node_cb);
+}
+
+static bool node_has_system_ram(int nid)
+{
+	/* Mixed-node memory blocks are always online and covered by N_MEMORY. */
+	return node_state(nid, N_MEMORY) || node_has_memory_blocks(nid);
+}
+
+/*
+ * Whether memory with @features may join @nid. Offline System RAM blocks keep
+ * the node's features until the last block is removed.
+ */
+static bool can_claim_node_memory(int nid, unsigned long features)
+{
+	pg_data_t *pgdat = NODE_DATA(nid);
+
+	if (pgdat->memory_features == features)
+		return true;
+	return !node_has_system_ram(nid);
+}
+
 /*
  * NOTE: The caller must call lock_device_hotplug() to serialize hotplug
  * and online/offline operations (triggered e.g. by sysfs).
@@ -1506,11 +1543,12 @@ static int create_altmaps_and_memory_blocks(int nid, struct memory_group *group,
  * we are OK calling __meminit stuff here - we have CONFIG_MEMORY_HOTPLUG
  */
 static int __add_memory_resource(int nid, struct resource *res, mhp_t mhp_flags,
-				 enum mmop online_type)
+				 enum mmop online_type, unsigned long features)
 {
 	struct mhp_params params = { .pgprot = pgprot_mhp(PAGE_KERNEL) };
 	enum memblock_flags memblock_flags = MEMBLOCK_NONE;
 	struct memory_group *group = NULL;
+	unsigned long old_features;
 	u64 start, size;
 	bool new_node = false;
 	int ret;
@@ -1533,6 +1571,8 @@ static int __add_memory_resource(int nid, struct resource *res, mhp_t mhp_flags,
 		WARN(1, "node %d was absent from the node_possible_map\n", nid);
 		return -EINVAL;
 	}
+	if (!node_memory_features_valid(features))
+		return -EINVAL;
 
 	mem_hotplug_begin();
 
@@ -1557,6 +1597,14 @@ static int __add_memory_resource(int nid, struct resource *res, mhp_t mhp_flags,
 		new_node = true;
 	}
 
+	old_features = NODE_DATA(nid)->memory_features;
+	if (!can_claim_node_memory(nid, features)) {
+		ret = -EBUSY;
+		goto error;
+	}
+	/* Set the node's features before onlining its memory. */
+	WRITE_ONCE(NODE_DATA(nid)->memory_features, features);
+
 	/*
 	 * Self hosted memmap array
 	 */
@@ -1602,6 +1650,8 @@ static int __add_memory_resource(int nid, struct resource *res, mhp_t mhp_flags,
 
 	return ret;
 error:
+	/* Restore the previous features while holding the lock. */
+	WRITE_ONCE(NODE_DATA(nid)->memory_features, old_features);
 	if (new_node) {
 		node_set_offline(nid);
 		unregister_node(nid);
@@ -1617,7 +1667,8 @@ static int __add_memory_resource(int nid, struct resource *res, mhp_t mhp_flags,
 int add_memory_resource(int nid, struct resource *res, mhp_t mhp_flags)
 {
 	return __add_memory_resource(nid, res, mhp_flags,
-				     mhp_get_default_online_type());
+				     mhp_get_default_online_type(),
+				     NODE_MEMORY_FEAT_ALL);
 }
 
 /* requires device_hotplug_lock, see __add_memory_resource() */
@@ -1656,6 +1707,9 @@ EXPORT_SYMBOL_GPL(add_memory);
  * @resource_name: Resource name in format "System RAM ($DRIVER)"
  * @mhp_flags: Memory hotplug flags
  * @online_type: Auto-Online behavior (offline, online, kernel, movable)
+ * @features: NODE_MEMORY_FEAT_* services the memory opts into;
+ *            %NODE_MEMORY_FEAT_ALL adds it as ordinary common system RAM,
+ *            and a mask without %NODE_MEMORY_FEAT_COMMON as private memory.
  *
  * Add special, driver-managed memory to the system as system RAM. Such
  * memory is not exposed via the raw firmware-provided memmap as system
@@ -1682,7 +1736,7 @@ EXPORT_SYMBOL_GPL(add_memory);
  */
 int __add_memory_driver_managed(int nid, u64 start, u64 size,
 		const char *resource_name, mhp_t mhp_flags,
-		enum mmop online_type)
+		enum mmop online_type, unsigned long features)
 {
 	struct resource *res;
 	int rc;
@@ -1703,7 +1757,7 @@ int __add_memory_driver_managed(int nid, u64 start, u64 size,
 		goto out_unlock;
 	}
 
-	rc = __add_memory_resource(nid, res, mhp_flags, online_type);
+	rc = __add_memory_resource(nid, res, mhp_flags, online_type, features);
 	if (rc < 0)
 		release_memory_resource(res);
 
@@ -1732,8 +1786,8 @@ int add_memory_driver_managed(int nid, u64 start, u64 size,
 			      const char *resource_name, mhp_t mhp_flags)
 {
 	return __add_memory_driver_managed(nid, start, size, resource_name,
-			mhp_flags,
-			mhp_get_default_online_type());
+			mhp_flags, mhp_get_default_online_type(),
+			NODE_MEMORY_FEAT_ALL);
 }
 EXPORT_SYMBOL_GPL(add_memory_driver_managed);
 
@@ -1794,18 +1848,6 @@ bool mhp_range_allowed(u64 start, u64 size, bool need_mapping)
 
 #ifdef CONFIG_MEMORY_HOTREMOVE
 
-static int check_no_memblock_for_node_cb(struct memory_block *mem, void *arg)
-{
-	int nid = *(int *)arg;
-
-	/*
-	 * If a memory block belongs to multiple nodes, the stored nid is not
-	 * reliable. However, such blocks are always online (e.g., cannot get
-	 * offlined) and, therefore, are still spanned by the node.
-	 */
-	return mem->nid == nid ? -EEXIST : 0;
-}
-
 /* Caller must hold the memory hotplug lock for this check. */
 static bool node_is_memoryless(int nid)
 {
@@ -1816,12 +1858,9 @@ static bool node_is_memoryless(int nid)
 	 */
 	if (node_spanned_pages(nid))
 		return false;
-	/*
-	 * Offline memory blocks may not be spanned by the node yet, but they
-	 * link to it in sysfs and can be onlined later, so the node is not
-	 * memoryless while any remain.
-	 */
-	return !for_each_memory_block(&nid, check_no_memblock_for_node_cb);
+
+	/* Offline memory blocks keep the node alive so they can be onlined. */
+	return !node_has_memory_blocks(nid);
 }
 
 /*
@@ -2352,8 +2391,13 @@ static int try_remove_memory(u64 start, u64 size)
 
 	release_mem_region_adjustable(start, size);
 
-	if (nid != NUMA_NO_NODE)
+	if (nid != NUMA_NO_NODE) {
+		/* No System RAM left: reset the node's features. */
+		if (!node_has_system_ram(nid))
+			WRITE_ONCE(NODE_DATA(nid)->memory_features,
+				   NODE_MEMORY_FEAT_ALL);
 		try_offline_node(nid);
+	}
 
 	mem_hotplug_done();
 	return 0;

-- 
2.56.1



