Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 026C0606A338
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8zbXpUB
Received: by kanga.kvack.org (Postfix)
	id 447EB6B0640; Fri, 11 Dec 2026 02:06:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D1A76B0642; Fri, 11 Dec 2026 02:06:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 272836B0643; Fri, 11 Dec 2026 02:06:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8F0696B0640
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:30 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1593BC094F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:30 +0000 (UTC)
X-FDA: 85530818940.11.E95E964
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id F422140003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:27 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I8zbXpUB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972788;
	b=iTYUwYyYilZBCyGsMv99kCotWoFpKxYuQ9/QruQ8XKdXb6IB586lPakWSfC16JG4IegD1V
	pkHtSh96ds3Hl4OuUNRCr1Pb14ngsmGVp/zB2HdVdh0YSp+nhy3yYxZuxF5nK+dfcq6gR1
	9BOlyn6JUdsnjIwWSMnzM/u9WAy4BuQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972788;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AoEzeuCktlAkNG75urhzmgGfWZpnsis3Ywi+TMeEWts=;
	b=tcwKkybNo6Nryb1V6IPMDkhgD9+QUrDxwDGyudeDJB6xaBVCN8RwP9DeLnl8wpv86TZ9nP
	nqHzeybAn10EIZlyulgcccMlxHmXWNOGlRSQSCogXOq1Y/38i79kIg1dlpQgsc9qkucB4Y
	ysthNRRneIOhe8lNErEAPqz3+l50I6w=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I8zbXpUB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 487B643950;
	Fri, 11 Dec 2026 07:06:18 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972778;
	b=12V8Bkh532J/m0prk5hVvYcgc+twvSu56PKcyKKITJFhI9DxVyfQAvf0xT74LuRbvEXV
	 YL+5O8pSj8BNEPjJRO2JQuVc/MIxaFH+asLPE2CiBHyLZzeCB19KO0Hhqckv/ZI6muwoD
	 WyginnN3B+R3PzokwVD31mvBHhbxjq4fFon/Cubnno17BvshdS8e7JVVmkvwVkV1UDvas
	 YpIT133rmgPVUFAlWD5Qw1QVFSoOA27F+6Yth4Ue5jRM7GX96o0CRfRoaSHu0zdVCmIEP
	 9q3PbA1ZG9Qnu8ttKEs69PJidMNmAWTuqwpQS6K8SgJtwTISv0Qy4H8HtqP+1PzezYg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972778;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AoEzeuCktlAkNG75urhzmgGfWZpnsis3Ywi+TMeEWts=;
	b=KjhmiWHHHwsaCmWKQqPFYYaQ8v4CVtM/id84isjeAZ2jEDVq6fmUHbzqpFnXZPZcJvoh
	 S9niUFHA+nV0L3UqUZzeCEPNHheQJgpbzZQ2GTJoCuefqUuhgEqGZ8anXYdU+3pohA/Ap
	 mSKLcvshNNnNAlELkDai/hxV9MsQarlMI9OR4aWAPmcL70Oi/fU6S8JdT44gQjGH5uGmb
	 1C+2y/X5ZzwZLz+UWYCrpFfZuMMFpSjBvYDtxOzNOZwaAvIp79NSofxzr/qBKEUqHsEVa
	 NgRKy0joEAsW5Bvmwwu1QelBatqp4uSHYYchdoW4x+GEtHsD+U5s8PT3buounYYnr+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7BF171F00A21;
	Fri, 11 Dec 2026 07:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972778;
	bh=AoEzeuCktlAkNG75urhzmgGfWZpnsis3Ywi+TMeEWts=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I8zbXpUBwuwDDNC/irPJS/0JFn5sL0bKHFdacOYuxJZ3UwfJKV7GdTYbzLnOxgVGd
	 ed9la3yYKcmQBeFw3sNq/66fv/CKVzD3Z84n3I5+ZdM9h6cdlRKj5k2analfWXDtxP
	 OTmwvN8x3syXXhugCFk5tjuEAxeZ7kZ14NuueKGTsTCigvhAMY0KcvEpRzuh6i93cV
	 6lFDaXI6dZ6BY9A80mwwmU+EvcV4+uudX9e6Srin8fuqKpaM2jPoLvObYn5zKo7YvA
	 v5NZ5oh5ZpQmT08V7DsCs7r3+gL/cx8Ku36PYY4jABsi49moIi3vSSWIVkCXUa5qcr
	 F7TdgH49+Un8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3622252690;
	Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:34 -0500
Subject: [PATCH v7 48/65] mm: add N_MEMORY_RECLAIM node state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-48-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=4233;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=pw0upsOiZ4SaZBrgx1HNWlQ6iXkeRmxWkA8sOtOvsE8=;
 b=Vc7SmpMOZJRevLSd+XoDFe0u/TZkMDkhkvpJAyEE11w058xRGA/aYZooDCvgfrdkJaXbmKjUZ
 mHq/pCvQQEsBHkBGm2pPyHVZSE5tIxjzg0805oRcWW2fu0T5ZD9K4KF
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: iuzwpsgkpfhzkmab3ajwuxtz6earc1rn
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F422140003
X-HE-Tag: 1796972787-770361
X-HE-Meta: U2FsdGVkX18UMrg2UKJ7qRVTuFKLvtuk0R5M3FFHwSAO6qAPu8I9bP7suIJ+hda//gF8edoekSbX9xIH6jUNvkOvS/NsGjGZCAfnreVslC5MCQdB9TJyspWZIruEmirPIT3mHP1f+x4gwlAepcOSBh9RsKaVc+VnWdaEPGQdGwwz5pZ4UV45e2TvQIKsy/4gHz7Z6PPcmk7PUmGLU/nU+wi9D/uRv1ZxGglRZhjYfp5wTUHDFuA4Pzyn5OP6j2Scjosi3jM60lah27K+c5FdLYS26XUA1GsycAP2KuEfFFYzXi2xZz3uKI9DDMRQTg6ELWCZQhu3jIzCAN+RMEmCSVXT+S+H9Eb8g2if0ecB57HPyqlrfesaQHeQiaG0IAGZgb3PQvaU/eDPp93FBovkm4L0xGOjnpAgRIcV8jbEuCU83MTvGZ28k4neaGuBaAv7cRECZ51zk7hB8jpgV4LVEaraFyW8Z3PaIDNbmiONUHYpb+OH4F4xlplCQk1jLPZMlz9qb8rgDZW7HdcR+cTus/WRT3cEn9JGkBdLInlreIDOHU/NsB8SB7SgKjSw3/V8EyTp34jcZBrQaAL352kXyr1bM3gJ6LrSvsss7r0/qshI4BLbQTZI1k1shds2y39T9t57RAxHLbk9Tjl70xilLUVoyc4s6i9U3ImhzodYZTdmyoOEc/3NlkRe5oy5MeoA/jBrF1OfT57am9hfiqDrHizHC8jFZghxruBK2mMBSJY36N5eyaRh6667dXqPkuDGnHFK73APx75FaC7lwMmGAqMGeP5zPeOgSLhIHkAYMIVt24aOqx9LGE71iaLXXtiRj/yYWK7klSFONDQnDrdxNDUHQYixFBaLNGFr3nWQ2b6Xp1H5nuFvhaYe7ZypF4SMjuKXDZDRyy3HEaZ+dLOqHWRQIEEXibpT3Vw1JC9iWC+7FBnoPBiUHItbXQZfLNc8LIhcNgnNUK3Iz8wa/GO
 y49nh3Xi
 b9D0q078EnwD24o1Uv6d/MPMjwdkcJLeiX+gdBZo6Z22OyauN5CoVcaoFlqPEYL7hYqE8yyCtUKsPalRmmBAtCOQK8HFFPj7xx5GudP48uoXdf/JqLQHbBnAu3XMFJvWWg5whM6UYow1K293m8QAG/vCd/EBgQ0CCa/PqjYc5f0r2RhXyX09pd+f9iuJf7qEi9XDb38K9SB79futWGDuOCivM+A6gl3rEVcyw9Csctj0nE64eF1KoamQHXLntbUtLZEoLR31SoUTtEfgGDYt+5oNEPxY/iKvLk/e35m/MCgUIflTu5hn/RwgpokXv91FF3DX/9BsShrM9QuZ2IhzWZDbSF/Ord7bGzfrk3KymZ1kP1APrk5yJgNw0NWSlINrKnsQBkCMdbsgEMHvQjL8GsVzEJ6Jc+t1Ct6Ey5zS3E6OHRsLL2o3NhlWtbEwUcJ21AsNIhcUM4XlKqi/cDjQP2veQGGqdcvAyXBnNUx4Qvkkx62iyjhH3Hls/CZbcSMnBC61J0iEz+O5zy2L7KlThHSKfdKWddZptM+FsNYm4X4EB4UrsuBgSC5kUuz0lh+MPX2EfbOXolE0X99mUjGpWJRzaMBg/7t6VuW3DYY+TEC0JlzQEurdCJsLyILb8dIUJjbBJ6WiruwZdn74+UwFbNqG+MfxQH7jptr8elj8+/X6uaTe9HB86J2htN6qcV3yNU/g7zKKgqU4KpaMGLYm2DjKoO0I4qOibkFfshYRrZM3fh09jSOMupny13m9hRC19qIjm1iV6fYK/1hHycmAtm41lIzBPamL8Xa7U6rOhVHgOY80HCNR9iyBhz4RYhvrwdNGS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Add N_MEMORY_RECLAIM as an internal state for the nodes page reclaim
may operate on, and NODE_MEMORY_FEAT_RECLAIM for memory providers to
select it.

Reclaim frees order-0 pages and leaves high-order requests to
compaction, so a private node that permits reclaim must permit
compaction too.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 Documentation/mm/physical_memory.rst |  4 ++++
 include/linux/nodemask.h             | 11 +++++++++--
 mm/page_alloc.c                      |  4 ++++
 3 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/Documentation/mm/physical_memory.rst b/Documentation/mm/physical_memory.rst
index 5d0a69f6c23c..1bafe8c085a3 100644
--- a/Documentation/mm/physical_memory.rst
+++ b/Documentation/mm/physical_memory.rst
@@ -187,6 +187,9 @@ The following states are internal and not exported through sysfs:
 ``N_MEMORY_COMPACTION``
   The kernel compacts the node on its own initiative (kcompactd, proactive
   and explicit compaction).
+``N_MEMORY_RECLAIM``
+  The kernel reclaims the node on its own initiative (kswapd, memcg and
+  explicit reclaim).
 
 For each node that has a property described above, the bit corresponding to the
 node ID in the ``node_states[<property>]`` bitmask is set.
@@ -201,6 +204,7 @@ For example, for node 2 with normal memory and CPUs, bit 2 will be set in ::
   node_states[N_MEMORY_COMMON]
   node_states[N_CPU]
   node_states[N_MEMORY_COMPACTION]
+  node_states[N_MEMORY_RECLAIM]
 
 For various operations possible with nodemasks please refer to
 ``include/linux/nodemask.h``.
diff --git a/include/linux/nodemask.h b/include/linux/nodemask.h
index 2757acffff2b..be5edbee2b22 100644
--- a/include/linux/nodemask.h
+++ b/include/linux/nodemask.h
@@ -413,6 +413,7 @@ enum node_states {
 	N_GENERIC_INITIATOR,	/* The node has one or more Generic Initiators */
 	/* Internal states, not exported through sysfs */
 	N_MEMORY_COMPACTION,	/* mm compaction may operate on the node */
+	N_MEMORY_RECLAIM,	/* mm reclaim may operate on the node */
 	NR_NODE_STATES
 };
 
@@ -550,12 +551,15 @@ static __always_inline int node_random(const nodemask_t *maskp)
  */
 #define NODE_MEMORY_FEAT_COMMON		BIT(0) /* add to fallback zonelist */
 #define NODE_MEMORY_FEAT_COMPACTION	BIT(1) /* mm compaction */
+#define NODE_MEMORY_FEAT_RECLAIM	BIT(2) /* mm reclaim */
 #define NODE_MEMORY_FEAT_ALL		(NODE_MEMORY_FEAT_COMMON | \
-					 NODE_MEMORY_FEAT_COMPACTION)
+					 NODE_MEMORY_FEAT_COMPACTION | \
+					 NODE_MEMORY_FEAT_RECLAIM)
 
 /*
  * Common memory carries every feature. Private memory needs NUMA: node 0
- * holds all memory without it.
+ * holds all memory without it. Reclaim leaves high-order requests to
+ * compaction, so it requires compaction.
  */
 static inline bool node_memory_features_valid(unsigned long features)
 {
@@ -563,6 +567,9 @@ static inline bool node_memory_features_valid(unsigned long features)
 		return false;
 	if (features & NODE_MEMORY_FEAT_COMMON)
 		return features == NODE_MEMORY_FEAT_ALL;
+	if ((features & NODE_MEMORY_FEAT_RECLAIM) &&
+	    !(features & NODE_MEMORY_FEAT_COMPACTION))
+		return false;
 	return IS_ENABLED(CONFIG_NUMA);
 }
 
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 42059a257fef..a70fe2961d21 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -205,6 +205,7 @@ nodemask_t node_states[NR_NODE_STATES] __read_mostly = {
 	[N_MEMORY] = { { [0] = 1UL } },
 	[N_MEMORY_COMMON] = { { [0] = 1UL } },
 	[N_MEMORY_COMPACTION] = { { [0] = 1UL } },
+	[N_MEMORY_RECLAIM] = { { [0] = 1UL } },
 	[N_CPU] = { { [0] = 1UL } },
 #endif	/* NUMA */
 };
@@ -221,10 +222,13 @@ void __meminit node_set_memory_state(int nid, unsigned long features)
 		node_set_state(nid, N_MEMORY_PRIVATE);
 	if (features & NODE_MEMORY_FEAT_COMPACTION)
 		node_set_state(nid, N_MEMORY_COMPACTION);
+	if (features & NODE_MEMORY_FEAT_RECLAIM)
+		node_set_state(nid, N_MEMORY_RECLAIM);
 }
 
 void __meminit node_clear_memory_state(int nid)
 {
+	node_clear_state(nid, N_MEMORY_RECLAIM);
 	node_clear_state(nid, N_MEMORY_COMPACTION);
 	node_clear_state(nid, N_MEMORY_PRIVATE);
 	node_clear_state(nid, N_MEMORY_COMMON);

-- 
2.56.1



