Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88A8760748D2
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5nBgJky
Received: by kanga.kvack.org (Postfix)
	id 1FC8B6B05C3; Fri, 11 Dec 2026 02:05:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 185DA6B05C5; Fri, 11 Dec 2026 02:05:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF4086B05C8; Fri, 11 Dec 2026 02:05:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B87A16B05C3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:35 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1289A1C4350
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:30 +0000 (UTC)
X-FDA: 85530816420.01.E9CCF3D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id EC601180012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:27 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b5nBgJky;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf24.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972728;
	b=vb547quvsY1a4povx9u6+wFojsXpIF2aWLdcf/R+Lt0qW5aI0wThwBKhL8/A6xnPDLCeW8
	aLFen3aY6zgKw78bpLHmoLATE07jYtTBFKxVEfQzhmZMIgYf4wtDArC2LS3GCIvxz99M8J
	+5/8FksuI7TyNcedg9sPq6k4Tp2EFPM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972728;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1fr3kKexKN6/LyygAXFTIEKl3iK6RW/c/i9QMIazwjQ=;
	b=myHXQCUi/AOHEinZE6J4n2OXq+twem6HBpxTsl9nlh84bdhyrUQHnplSWmFA8dGm645Fmv
	RxrVzE+N9oa3PBRgn5NPstSsDrXg4p+BFirChVqkVP6YhdJEuv4/8p6cnWfx/aVh5UmV1z
	nNxAbOFrO4eicMgLA0U1NBuZt92n8IQ=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b5nBgJky;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf24.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4279444156;
	Fri, 11 Dec 2026 07:05:27 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972727;
	b=LNC+MUOT0e0E8W0odbRdeTfx/DGVvgDhPffsTEaZ95m2lLEVgklmtT1tXE87/RL4ySL5
	 LggSIceoasQq0M8BYlz8Hv4TlkVVWyDYOLiuNIwK/3K0F2WxxsEFjIisBtNBC3lanalXz
	 nG4+JJtd3DrQi3zq3Xl7KEnAN1G+8SHfrqXOBISsf0kHk+LHB03tJ1jsgsBE7003NdZoD
	 s42ShMylTaGiBeawthiqHhhgLgbi06BbRojAyA+56eZx/bZDXy2sLmvKV1xBF5HCmHCT0
	 Cak3i3jBPCHOowstP5lfI0EVi99tuSDkkq0rFdjHYGDlM1LuNJxNiScWsv58ysymm4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972727;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1fr3kKexKN6/LyygAXFTIEKl3iK6RW/c/i9QMIazwjQ=;
	b=hy288WunFWLWarZjlLvAqEfGYTu+JvTFtMpPo7ACwqMhZBvbdOD67JeKMA7eAKVId/ss
	 e3Rt1bB+xzpBPR09UszzRBqmq3salMr+JIIqWt4zJQjEhRPKBVx/MtHRU9AkrcIVpcPdp
	 Ive8yAOF7UEfLaMA9TJZH1MbK36ZW5qAEI/ROmQgcBP8hWc55vTd/GYIsVe15GSO6i5Hz
	 qo5IXcocYqb8bj6dOnC+IQX6uZm5lDzhaWONoZHgPfSDkXrsh5Sx9ZnrjCJg4ZEahR84A
	 QVrMvk1J+fCMnYZaKC09AzVQseEMxjjQ2HTEMTd4vta3enGoIVuNXzGDYT7gl8eNbbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C7D21F00A18;
	Fri, 11 Dec 2026 07:05:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972727;
	bh=1fr3kKexKN6/LyygAXFTIEKl3iK6RW/c/i9QMIazwjQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=b5nBgJkyLmfJctnSJVnhjeipTbqttpCQzqnuHNEzoD7hIT4MSWZjBZlxjr2KLsJNu
	 udTzfR6vaFmMV92rdHZ+Wm0Y8Ei8J/2GeaQwXr0J7zzzCepaG8peufYsL0PEZKSGQs
	 OY0cWwCikHplfZeivgABDgx77gu2oNvDcdcrlxMkhsGDByDOJoDUWYMLne6/Dqfzs8
	 dGknKTP1cqqtbghxpDgN1u6W93zCIFL1mwB7ipD6ZMq+mJ86J5dBs1fhTZQaH+ab+y
	 Ad0vEmyLGjmDdbUCubbyFeGh9grTqnkq8tj6c+YcmZRnOiUYYAxq3LtnBlA0m110+s
	 hIiW3s4UzSGVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5C9D525E7;
	Fri, 11 Dec 2026 07:05:21 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:50 -0500
Subject: [PATCH v7 04/65] mm/page_alloc: build zonelists from common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-4-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972715; l=2108;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=hYnZoxMJ3yP49nfY0PYkTWJ6krAi0Bs8xOcweeGlZSI=;
 b=86DD7MK6ormNhf9dVwQd6ycoNDnc7njLT8736sK/54FsY+I2YQlVpM5Sj/6pEqpBCTV1Dm+6K
 XCml0dbjF1ZAZ+6tta7t4r7k1wnCQuyMhjypHavm4okUovG9oPHib26
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: gqcyy9ynujhhmazsxgmmezw76jpiyrsk
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: EC601180012
X-Rspamd-Server: rspam01
X-HE-Tag: 1796972727-464077
X-HE-Meta: U2FsdGVkX19qFZ5Mg2S71ZlpLIFDZEqLckQ03NzuSHCD9cAwxMm9Kc9HvgAzui69IFqudxSroWRrmYkfKkpfKSsL5SXCSPFyk2pLDbegAHTdSF8G2V/c8iwsqJaV3i2N8jIbnQdJZkJXgdogrPEvH6Cg+ycAnXxtgMU7BNHAolKQmlDs+BmqxQdtYA5J5Pd0EqjlUe6sIGDbR96ab4a/4HuaDryXvaoT+eIBk6d6ENACybH9RUJb0haWyWAyOuHxHypjQFZCmqfPNfbjzqdhTMPFcTwOg+Ml7KP2YVHz3GlOt8StT7lFWCCZ3ROBm1eTiezrbBC9OG4KBmgNKanMy8nRYl0UxNlzPc+Y/XBytFiJAYgEL1kopyvZXws9mtQKvg0aF+lA2JAqISXyWJu+KC56V1+tidZj1V4qI72Rbxrm/v0hx2sshRI3suRPW0Hv1C3CoRtY4iQwHJKZO5ch3C3ADi0NpPkkWkw1acmQXcej5hYzYR/QM2/X+4U6B9xRsKp/rqJ4ss6m/PfadzEw2YbfsMVUjbwM2nnHQP/uwHucsC8kuLt4wB1pP8nxZKBcpzLOXFGFl8rveyYXFr0nJZFLZvNUNMlukymNGAEInoVb8ifce4/kXwGMD0M6Elg5LhnUfctrQk/a+ZgIY9nqjxnGbir/MuB3cf437kjARDLHtfjdbcZVBp88AQd+CCqwz6qD+UP+1yPr48Yt2VqTzpJjml6EMQipI4IIGbFsIQ1IJes0PErynGrmHV3KXrqvrvNpJMkliAu5A3tiu3ZNB7xHlpniydRpDBsuIHEPAdm/f8HzLn8Ew/briCVvzYrrh4DfSV6XoQKcPhOcQGLqkpoYKEcFpDEqkc3q1oINpQQDp3mo2SBJwhf92v0AvixaDnXGfORawHVASj+PqFzqQdDbJM2WU0U1IJe3DT0jCWFF6XJPOp0CcZIlcXvz77Dv0G7YH1jSLBPPYHI7w37
 iMYtZdZk
 HgH8kzWdHf7LqKf7n3bIErG0T7+C9xtG4PV6ZNr7AqJaDfeP/QBk7LV3oDbI8MbVjJaMPKd7Vjb1NM/0b+4VgRrhvgfi4Gv0rz713xWzBEhjCysrXa11lY1SfLtgnd2Pa9ciKZDtIAe3XA+T2jBKgg+HgjHAdTmcWz+II4DBCV4UjwsY80XS3d26PR5lwHs0ofJS2qKzIQt3zSrGZaNKVm51AiOSgz9bwgYK/83rVKqxoVUhHjZaOogZvGKcC2kT3Lg0eMuTnkrm3CILZNxO8ImNESkvmoGcZjshQ997FGUGwSttPV3Ejc4ZYyIEn4qAsS2O2lnBJY1FjAcGZHga4iZ1ndOgoV7Xk0ZrzXL6EGa1cmkwkiY1IyNtTbTuGGjmKQ7OsUP0hqMbYdbn60NrP3rZvBjsh9i/XN5RCk/FZ2yc2EwB0sB9gQKHOF4pYVvDWBZWk8LXqLOk0HZoVm+L9XA4O8wqZeXM/1jnSk3Lznh6rjJHz1gJ9LqJ5EroYR1zvwAc+Rfn4eszgpzxvuwSg493MVjvnEj7MMSvITTiPLMShgF67xxTAJuqBz9Rc4Lkamo6iqwICGXp/LTDfGdRP3uz3FFdMvppzjE4HR9HBzv4eacSsIfAGxWHy+zP50ry65RpwGhsWzpm+JEf8x3vVYxMY2OysmOA0lN1WsounFNSXgDFkjkUqBf65XEjIY5WRSylDASW+QXIEIAo08vmEgLKDU4FfcNjL6v9ZTTpCbwh+sza9R8ob+7XEsiKIMy/Abn2+feFstP//22BuC+nhaW6vymSOn+DVyY6Gqx1YgUx8rq6MKCsWzXmXdhB3Y/7pDKqn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Zonelists decide which nodes an allocation can reach.

The fallback lists hold every node in N_MEMORY, and a node's
__GFP_THISNODE list holds its own zones whatever the node's state.

Ordinary allocations should reach only common (general purpose) memory.

Build the fallback zonelists from N_MEMORY_COMMON, and __GFP_THISNODE
zonelists only for a common node.

The build_local_zonelist() refactor lets us reuse the code to build
a local-only zonelist for nodes outside the N_MEMORY_COMMON set later.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/page_alloc.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index ddb04b72a160..0448d04e048a 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5947,17 +5947,14 @@ int find_next_best_node_in(int node, nodemask_t *used_node_mask,
 }
 
 
-/*
- * Build __GFP_THISNODE zonelists
- */
-static void build_thisnode_zonelists(pg_data_t *pgdat)
+/* Build a local-only zonelist when this node is eligible. */
+static void build_local_zonelist(pg_data_t *pgdat, int zlidx, bool eligible)
 {
-	struct zoneref *zonerefs;
-	int nr_zones;
+	struct zoneref *zonerefs =
+		pgdat->node_zonelists[zlidx]._zonerefs;
 
-	zonerefs = pgdat->node_zonelists[ZONELIST_NOFALLBACK]._zonerefs;
-	nr_zones = build_zonerefs_node(pgdat, zonerefs);
-	zonerefs += nr_zones;
+	if (eligible)
+		zonerefs += build_zonerefs_node(pgdat, zonerefs);
 	zonerefs->zone = NULL;
 	zonerefs->zone_idx = 0;
 }
@@ -6001,8 +5998,12 @@ static void build_node_zonelist(pg_data_t *pgdat, const nodemask_t *candidates,
 
 static void build_zonelists(pg_data_t *pgdat)
 {
-	build_node_zonelist(pgdat, &node_states[N_MEMORY], ZONELIST_FALLBACK);
-	build_thisnode_zonelists(pgdat);
+	int nid = pgdat->node_id;
+
+	build_node_zonelist(pgdat, &node_states[N_MEMORY_COMMON],
+			    ZONELIST_FALLBACK);
+	build_local_zonelist(pgdat, ZONELIST_NOFALLBACK,
+			     node_state(nid, N_MEMORY_COMMON));
 }
 
 #ifdef CONFIG_HAVE_MEMORYLESS_NODES

-- 
2.56.1



