Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD36C606A339
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sli6v/KN
Received: by kanga.kvack.org (Postfix)
	id 9C6BB6B0649; Fri, 11 Dec 2026 02:06:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B3DC6B064B; Fri, 11 Dec 2026 02:06:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DF336B064C; Fri, 11 Dec 2026 02:06:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3D0096B0649
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:37 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B1A66140914
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:36 +0000 (UTC)
X-FDA: 85530819192.10.A8F5F35
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 834A140008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:34 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Sli6v/KN";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972794;
	b=mOEOwoamWgCQsQlaBjbYt4UfJRFlbI+pIoL5/lz8uXLp6A9UMyU+R9vDZS6X0kIR+HvHvL
	BhqMTXxRNDlFS7Uxsv4L2fSBOsqP/pGdP6qzBTA0RN5ZpT1tz7/TqUuYFZdY1z9jurQ0tv
	/Mjny5AHgkeNSKZZqJsQgv2LmW37+YU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972794;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6O+La/05uKcLUeSwFgmF0efeNBlhbDs8a+8X9W0/+84=;
	b=Ew1o15zdKM5CxqiCK6V5F0FfWAowflyKFzgVZgZARW7waFvL/ejaK80hbSGlHICFLOv8q5
	JXxCsZatmtKM725qn2gDUXgCaOgdStgZj/tTwT30+47NCFL+l4vo1SKl7joslejSbWqVaC
	9GGP3AgSp8HKq0kZq+mMrz/9mDkJX8U=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Sli6v/KN";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1115745F87;
	Fri, 11 Dec 2026 07:06:24 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972783;
	b=rReukYVOxsArHm9Lz3lkZIduX4Je9XlwRbaWyX1jRqeP8vx5jV6zgB5Snl/6goC4Z4Wj
	 4rarcFo/HGrcF3gl52lXoAXhDRW2lEuvKkAd7gYPmKHXwOmS/ARcdZUT3QoGoIa86/Brt
	 HPcELWDFISlcDNB1znAdocC65TCNMBMoPdzlg0ioC8F/U5QZfa+++VdJQtDAuikD9spVT
	 5HChkqRrrXqZt96qBQPJ9Iv73ocdZ2WQHS/Xkwk1v8fuf1CvlQMmbWF4p39tTzrDdoT6+
	 1j/s6PJc1v4KxQqMpOAs3on+3rMBWlNPaZg1dkDiWoLrczZe48UJkNdd8sslNMNM5hQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972783;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6O+La/05uKcLUeSwFgmF0efeNBlhbDs8a+8X9W0/+84=;
	b=k1SF/fohD2f7gQ3WfVmd2MgacpQ89vyylrc2U4HG6o1tA1kMyEb9H3awrq3cNdwlh0xX
	 0z1xKcjrUV6LImupAWeIgfubQiZb5BPi4zH+w4BN0Ny9sv4FkRQKo3kR5bq9VgsjK987a
	 wzevF857JiUbkepDmsoUKACDKJfXsGDpTjWe3zGZ+AWR2wUw6kaEWVAcEhLAFgWx/52Ln
	 6ao9l/oifX7W5BuZSDD4858MSaj7GKdeqzwUj28mmPfAoNB+Bs72qqaeAsNEFTriyzrIE
	 LcLqm0u6LmpN47iHKGI+ODmVGPBdBNkSfzKSkGOIr/r8DyBx14Bw5G6mdroEAACkWlg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3216A1F00A2C;
	Fri, 11 Dec 2026 07:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972783;
	bh=6O+La/05uKcLUeSwFgmF0efeNBlhbDs8a+8X9W0/+84=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Sli6v/KNHlvF003yxYTjKQy3ESe2rp29VFsNyHe1rRF6lM8sR1UfO5fV/UFBNlm8h
	 F0/Vgw2yd5Mj7q6oJTjAg9Kcb58wn98eomQ0yYyYaA4P1mxKVmzB/HglmTAtgE+tbc
	 fvpdeVC2MKoncrkUHtPYg0Uz7BaeRTxFDXvaN4HtxjybU0eZgNH4uyPr+btMh9XU4m
	 6pm9P3MC/B+0n6jxLuYkwNFgKmtg1+8DvuyVB9plQCUjH9DRC9NVjCD9cMovA5SY1K
	 wyjeeuqZfP8aXXLbXj4APPRk9mZnixCMnUBjtGvMxgwPeykXSdavJ5+2F8x16eUCBr
	 1CuCgQz93L3pg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7B48C526BB;
	Fri, 11 Dec 2026 07:05:33 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:45 -0500
Subject: [PATCH v7 59/65] mm/migrate: route explicit NUMA migration to
 private nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-59-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=4872;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=u9kdMnGfemJzFwBxR2gthO2/K2RiE3FuZesQY/dEevo=;
 b=W1PR7uGId8pB+BkQe4cDk8Wp5F3jQyckS4VJEUTIJJm0IrCNwsPz64pWRmxVJL8fwgtcXf9nO
 16EdXf0qqstDKYKfiL52OeYV6KZuQTlqxK0yrym+NLhhlFPpSebXCES
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: pkk4ybrf6ktdz5n3damfhrsjgyogjbwb
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 834A140008
X-HE-Tag: 1796972794-328332
X-HE-Meta: U2FsdGVkX19FuPe2JCvrSqG+JyYJFGjY40lrcutLP1S7p6Vn3FiLsU2+6yLH88VKYe+pf2Y8t/RjhDlyPkNlJSiz4ueblmAp+W3AWbrCpVq+ozQWaaepGOqRa8KklCNCsrjgmVO2oY8VkQP2oo/7adgsa6A6Erzi9AWzN4jYSbKfWGZ+yX107pzkOjBmrglIdS7Ot54eH8bR86QsYtKK2bwH44yfl+L/N+sSBZu/R/F+oEU4JU/jNGDe8zKF+7gjpVJEFGv/RxlhJMLVhznbK4xIj9wYm6YTDqzL3bqsd08dGa0fXdKc5KTCX1QugKtZ8TupiXrvwgDnUe/xq02Tc6zS3/pf2n6jUMmTvAISHHBJEwGIdUUj6mrWEdT7ng0xGTmefJNL+6isxqQlUSm+201j2f+IUbOZ8fKGONfyTmJghWO33xi6H6UdrubiXHPjg3GsN1qYwxzG3yzl87Pl88s4u9toYeajVY/RVytgwRSPAiteilDs3G464DPY21nDZvY/T8/cxczzUEt41FibFm0PDir1THpnng2QdKJZWHNB7e9Cmey5VPcKF2PW9z05gwgBQIPQMTNZ/v5uDpdoH+S930Kt1X5FO1y9BTejcHrOkk0eqIu7Ccqjnom/rX7kCwLCk21ZJWfETufgEbt6DfuBUPVLKVFnKngoL8gpTAMZkBxgayD5SwAJaIiVAnFEaIGk8g744ffWefwG4ZoPHUYdc4qEpk2dExTH6WRCyv/X1l0KcmylZUWrY95Zn1lOjc+JOxnLjvkWYkfFBcwvHnf3ONOJQ5c6E40ucSrt+YU/sL98PfIjZkTJf5BnfsqgoxHJbFoI09mXs5qtg/IW4L39g9lCnqU2bAvP5hPUqc4xxFcF+QgCT4404ePiKf/xVXDM1UQkM1TknsJqsyVE+wKqm+m0fqtE90eGGMaxJYMd77NglMZKtItSBTo+7L8EMrwmOteW0CAl552BNt7
 1Ul4yz/N
 rrP6j8pqXJAAtJhsDXhcIQL9l5DXWLew/eIAzxEM5B/k0ugZfSmfabxunxCDmmKvwwQweCwYQqvYsqfZOWViBSEfzx0YkLLcfKTNumcZApUlSnT+0MvUnb7shiHv3EU2aeL6Kk/mdz+J6T7BPwKBzJs88fc1+qRmKoP75zu19uVK/JOHs2PmxJBSIgJnpGkIkUN/ErEzjgquTmLe5toR5pENX+7ddQUsFheHvz8K6tWOpbVOlj2MZKn+MZlKE18qCJY6BZtFLoselwGgbDeoVj62f27L0SbgMWXEaGFGz9vSVgEu4q7qJ/mPCC7XUaqW+A9tmD9qxBchrZynYJhhwxftSISXjc6092SutxImDVRK2/L26/MS/kyv+Qaz5CJErdzSua+yTRQyf5XNNMJ5K+wyZJB3bBor5VE+woouh56pTPj+SvweOjNgC9YE8kw4OQEl0sGhvyJqCG9fWvdV8QNV6kRTeFy8OwEg/Lr3vAwPcAaQBaA1P6L/p5e+z5jRehnNPF9YyNkcETPK+rqkI6cXl7F5jXdu+dzVUps0IJF5RApCt54Yx3EqhxmTbuw4ma0W4hJBxUxcE/REOKpUPDOMe2b8Ed5w3MnrIr6E1DvsM0JOkdcoJ5KnYsgXXwvq0C5UFCM3Prxc214bXqZw3yGN/uEFct8MqSqQVZWyJflpMhx8/ouIHTixo6AEc+BqD+oYWK46ZFkAv0C1tkH1wSz2rwnoR+2EwToHh5H/jZMwf18XEjS1Isl1QcD+6FlaZTLkjHeyLq7Ei+Bc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

move_pages(2) and migrate_pages(2) allocate the destination folio by
node id with __GFP_THISNODE. A private node is not on its own
__GFP_THISNODE (ZONELIST_NOFALLBACK) zonelist, so the allocation never
lands on it.

When the destination is a private node in N_MEMORY_MEMPOLICY, select the
node's private zonelist and a single-node mask in the syscall path, and
pass them to alloc_migration_target() via migration_target_control.

move_pages(2) now accepts such a destination rather than only common
memory, and still refuses other private nodes with -ENODEV, so
do_move_pages_to_node() only needs to check N_MEMORY_PRIVATE.
migrate_pages(2) keeps such nodes in its destination mask, and drops
other private nodes as it drops nodes outside the caller's cpuset.

The other users of alloc_migration_target() are unchanged.

HugeTLB folios still cannot move to a private node, since private nodes
hold no HugeTLB pages.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/internal.h  |  1 +
 mm/mempolicy.c | 19 +++++++++++++++----
 mm/migrate.c   | 13 ++++++++++++-
 3 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index 1d346dac7853..3f7ccc9712c7 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1305,6 +1305,7 @@ struct migration_target_control {
 	int nid;		/* preferred node id */
 	nodemask_t *nmask;
 	gfp_t gfp_mask;
+	unsigned int alloc_flags;	/* ALLOC_ZONELIST_PRIVATE or 0 */
 	enum migrate_reason reason;
 };
 
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 36a86404c319..63f464618393 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1344,7 +1344,7 @@ static bool migrate_folio_add(struct folio *folio, struct list_head *foliolist,
 static long migrate_to_node(struct mm_struct *mm, int source, int dest,
 			    int flags)
 {
-	nodemask_t nmask;
+	nodemask_t nmask, dest_mask;
 	struct vm_area_struct *vma;
 	LIST_HEAD(pagelist);
 	long nr_failed;
@@ -1355,6 +1355,14 @@ static long migrate_to_node(struct mm_struct *mm, int source, int dest,
 		.reason = MR_SYSCALL,
 	};
 
+	/* Private placement is reachable only through the private zonelist. */
+	if (node_state(dest, N_MEMORY_MEMPOLICY) &&
+	    node_state(dest, N_MEMORY_PRIVATE)) {
+		init_nodemask_of_node(&dest_mask, dest);
+		mtc.nmask = &dest_mask;
+		mtc.alloc_flags = ALLOC_ZONELIST_PRIVATE;
+	}
+
 	nodes_clear(nmask);
 	node_set(source, nmask);
 
@@ -1955,7 +1963,7 @@ static int kernel_migrate_pages(pid_t pid, unsigned long maxnode,
 	struct mm_struct *mm = NULL;
 	struct task_struct *task;
 	nodemask_t task_nodes;
-	int err;
+	int err, nid;
 	nodemask_t *old;
 	nodemask_t *new;
 	NODEMASK_SCRATCH(scratch);
@@ -2005,8 +2013,11 @@ static int kernel_migrate_pages(pid_t pid, unsigned long maxnode,
 	}
 
 	task_nodes = cpuset_mems_allowed(current);
-	/* Private memory is not a migration destination. */
-	nodes_andnot(task_nodes, task_nodes, node_states[N_MEMORY_PRIVATE]);
+	/* Private nodes are destinations only if they permit userspace placement. */
+	for_each_node_state(nid, N_MEMORY_PRIVATE) {
+		if (!node_state(nid, N_MEMORY_MEMPOLICY))
+			node_clear(nid, task_nodes);
+	}
 	if (!nodes_and(*new, *new, task_nodes))
 		goto out_put;
 
diff --git a/mm/migrate.c b/mm/migrate.c
index 64c8245dbb3d..1d3fd1bbbee4 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2309,6 +2309,9 @@ struct folio *alloc_migration_target(struct folio *src, unsigned long private)
 	if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
 		gfp_mask |= __GFP_HIGHMEM;
 
+	if (mtc->alloc_flags)
+		return __folio_alloc_flags(gfp_mask, order, nid, mtc->nmask,
+					   mtc->alloc_flags);
 	return __folio_alloc(gfp_mask, order, nid, mtc->nmask);
 }
 
@@ -2326,6 +2329,7 @@ static int store_status(int __user *status, int start, int value, int nr)
 
 static int do_move_pages_to_node(struct list_head *pagelist, int node)
 {
+	nodemask_t nmask;
 	int err;
 	struct migration_target_control mtc = {
 		.nid = node,
@@ -2333,6 +2337,13 @@ static int do_move_pages_to_node(struct list_head *pagelist, int node)
 		.reason = MR_SYSCALL,
 	};
 
+	/* A private node is reachable only through its private zonelist. */
+	if (node_state(node, N_MEMORY_PRIVATE)) {
+		init_nodemask_of_node(&nmask, node);
+		mtc.nmask = &nmask;
+		mtc.alloc_flags = ALLOC_ZONELIST_PRIVATE;
+	}
+
 	err = migrate_pages(pagelist, alloc_migration_target, NULL,
 		(unsigned long)&mtc, MIGRATE_SYNC, MR_SYSCALL, NULL);
 	if (err)
@@ -2477,7 +2488,7 @@ static int do_pages_move(struct mm_struct *mm, nodemask_t task_nodes,
 		err = -ENODEV;
 		if (node < 0 || node >= MAX_NUMNODES)
 			goto out_flush;
-		if (!node_state(node, N_MEMORY_COMMON))
+		if (!node_state(node, N_MEMORY_MEMPOLICY))
 			goto out_flush;
 
 		err = -EACCES;

-- 
2.56.1



