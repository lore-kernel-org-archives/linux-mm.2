Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75737606A338
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=REtrSQ26
Received: by kanga.kvack.org (Postfix)
	id BE9116B0638; Fri, 11 Dec 2026 02:06:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B72C76B063B; Fri, 11 Dec 2026 02:06:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A144F6B063C; Fri, 11 Dec 2026 02:06:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1DACB6B0638
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:28 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8DA0E1205F6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:27 +0000 (UTC)
X-FDA: 85530818814.19.9413AAC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5B7BC40003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:25 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=REtrSQ26;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972785;
	b=7y1KeTT5oAbwN7TDnnNmkDQvG6qrtuQCK8rdwydMc+El7UeRzAadBKnKsn7JF0PT2WnMKl
	0HhgQdrNPvB5PhFvIxm501gqGruJDWhB3d3sXNaf5kAQXHprFYzjXxacXFCpfAa6D59Bj4
	T4d947RvDLa57arpDYYCNjDhA8s19yk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972785;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MtdTn78rt4U810vvKNSQjw9aP/eKwvycLhVjLCLN3yE=;
	b=1FB+2lV6Rybfg9XHDZ1/97EaUpUe+Rb/c8pW2HaiP6ediDWd/+/kYaWuxmkgY7+zg/0cfq
	8tlird3Z8mkfEOx2mq9rMPnGGV6Kb13/+wfX3ZSivLdlkUHbbCYk1D2laruKrJGGhiTwpN
	vQ0tf3at5z6FrJOjYozNfBa6sndMH10=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=REtrSQ26;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 69F3D43633;
	Fri, 11 Dec 2026 07:06:15 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972775;
	b=wzcXEZTbtfMEVCC3+JgOGMw6K8dG3gLu/COYGakvLTI25AvMeobHHEIdPF+9CrQDujc3
	 /vIccphNHcU1pncmyycDBM5FPWhljCWan7BmslO6MEtaOGZg8uqyCaLi5m37hPmApRRgm
	 wkBMD2baWaYC5QTG1KRrSWN+F6oGGrP43fucKP8kOtqvaxjFVlsl3ZLlOcpn8s/B97yeX
	 zT/i/FcTcAdBSMv9R8VUqjDoPtjUPjQsA9TDVDc7+k6a8hdmpoadCIUi3I1WKYx6waYmK
	 C+ah3Fg++B8ypui/68yVMU03rZQq2OhymQhtaEXlmMmJNvZp7UQwBNkLY2pBhWJmEEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972775;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MtdTn78rt4U810vvKNSQjw9aP/eKwvycLhVjLCLN3yE=;
	b=vVi21AenseUo/Ycgc0G4q7DyHYSBGmAmPU2VotLJBnGjjTelsgRrrknIdXy8fjFjaq+i
	 Fc7vnMEdF9ZCthW9tDdJHG8GEeaBqkTlI/Y8GfCZ6+JnH2ACTESckB7Dxd4VXttfKAYI3
	 twSvObtMvVfkkNPyqpw1r6q1L+Om1tO+JK/3kI8samA5UXqFJOVgrJ2/dTfZnZl7UCoOO
	 gBUCOo2h+yxRdTTakAYQ3Cjd17t52pOq/f1rwNSqtOidwNCtBUXu15+USy3+oyk+7WOUQ
	 UgM59jLPDhkZuGQaNhm3rXfNpzqPj5k2dWnkrYPNnOR8xpQhRrOCDK4fcPDXurDl2qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6054B1F0181F;
	Fri, 11 Dec 2026 07:06:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972775;
	bh=MtdTn78rt4U810vvKNSQjw9aP/eKwvycLhVjLCLN3yE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=REtrSQ26NdOG3ihBn9kR75aAcYEMfYwBmRfnuGvkeafdPMhmO+Lb186KZRfFAEiV/
	 x7xKUXnbb91si3Rv5cTxIcaqmPxRRVPiZuLcMgElPj70C9iTJgEn8C7nb+zwfVkHXG
	 uJw6utvPtCaaGGk+edn6olEqPr8hFwDT9m0qJJAm+WIDU6/tQzw7LCs2Jb1jrk802S
	 ue8bG6GPiCJDSEFbrk2fsnstk8kMJ4ETc5oBPfIB8H/2mx08KKQaYTFmjmwxO7pfof
	 J92dpC5Q8DvUvKl0XL6L2MSzR6fkuxEHfEDyspOZuDXPKcw9dNQ7efLdOiR/cIjbj7
	 RuB2kcoBgReoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A33A6526AB;
	Fri, 11 Dec 2026 07:05:32 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:41 -0500
Subject: [PATCH v7 55/65] mm/vmscan: reclaim private nodes for memcg
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-55-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=5796;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=P78KawiT+lQUWm8Dekm+ZyYc3zHOkd3cSZiVh1rXANQ=;
 b=OD1TnyI/Li6LfDfEWG1jgjfrmEBnBDE+xA2vhBYmm/b5dyauSj14Y7YFLbjS6cD1kNcOSCEhU
 JVMKLFa+wWMBA6s5Lia6QI9iF0zzSY6TJkAiQsJhoCxbCwmSsnHicsM
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 4n18gbwb3qetjozak5njoadfuzixdcqu
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5B7BC40003
X-HE-Tag: 1796972785-636175
X-HE-Meta: U2FsdGVkX19ByhMlzKC4wyNNtru5tfNQe4q1bG8aPhVtizhvd1LyUOmmmsorderzsNk7SV9VYbUaFbsWw22yZqCvkFRpGfqOZXew/7mSPpJOyNXguuHJRZSwjE4gfa5FmPv63LSJ8Sj4Ffh9Ac6hXiQtOAeccExcral+tDCQMeQViyxVNDJPR5DP8tYB9pW2GALZr1yo/haLVvxA6NUsvGqwz4C8riZg4KuKETuNhEDDFBXj84TYAqlDpnVjWmonaW2aiQ02U+yTi2UESwE8l/xtKGg5OGFBbZQSwj9lZRvkmALrEPqthZoqL92yzem0pPn+Z4fryA9nADfdb/3qeNd6GyJYBH5OdJ6zFs5OJ+BTXHqSfjdfBVsDV3Ja4dA60bMxWMRAi3u0frxWSM6qqFWTBXOSMjzzXf3Lx40ArDy4IPJbwZ0SLZSVuGL742J7xo4QGjHlJXGbHiQjoeBBbWvOFO69EnIooX1jzWuXA64RgB52gYYIpHYnHzFpULPiLrgnQKqlWKajCjZbgu2eqbiGMDaRrjNhWh7Gt+2OnuZEN5H8dgBdmDl3Qypz/dnTc8IMsXv3Sa2wN6oHRaYtPxCoZschOl+exCfLYGkvTiciru1E6BMHkOnfLhr4WgFLolmDqjHpW+27r1ocf3rZQF0YJxPG0/H+kerPegRMCrHvzs+xSbO32dTgPyXmhy7zA+ncsj4D6jNAlI20KcLtEUTWqOv1zyuGNThKtowoj8YN4pIOmd8X61peSV4erKrC3AjRY64upPwDvxTDp1DLscduM90uCTZeXeKTeoeoDKTS4fg+QMtv5xtXt7KJM1dr7nSIwlCl/7QRVR11WMh5ku872E+f9ZovAkD3DOCO05ttR2lgcumOtHVvZP2KTNZ7RaU0NWb5LguBSmfSnasms9KIUW4MAz15HIoccOEB+qj0VYShPFKzVWpXymlDvUw64n4OrdNTIrZxxS5PRJW
 /QuEZvjV
 0577LMD5K4CdR1wFmX0cxU4lNWD2TxsNcwiHkkyb+chSYHNRF3Q+0WPheNc7qYr9KoemAfQvsYvbmLhauAbhJkzIz4WDBVdQgpxTegm/Icg/AFcrMxASQok3nSbYyiN6pqcxY1QuGrUDeLRIzSEEzskfMu84FjmLii0rwuIapdNpZZisaVNzgJ0/hL3egfgi4jyNV+i0eeF6nMm3ssHG2qzPOMJOB7ipwgogkDnKRb62UAal3K0dKtKL+SgjVRBtq86oTGkwpUEULay07IFU/3MGoIGKnPlXwEUBiJ2BarwTwKozb7aUP9qJJm/5a8Jv22N/a8357mZO59WS1gS0SCgwTQ1qqNVXS7YLrmI05FRyHwiCbgdaUyeB1VWPF7gP4TKrRNQ+p7Hxk1nSfy1X5rXcQ18QYlGEeZvfQqcMiivQ36j0j6Oca4mKbhevCq0VWCcSv0O0hlPS6w6MHpbs+RCF/DOCkl1vfr0sE4RrGh5o/skf9xbxN3NWB90+TbPKa72Aw4tKP7ks+gqquJhqLyCaU5oSffosPodi38ioritxYni99UoUrguhbYFaZf6DKVKYhj3dZsGtZcczmlvMtlE3fvSXgWUIzId0TLJo/pL+bhbYkPzi2+r3txTdEZ45SjvgxW8+L8vyXyP0YGfdkx6zn3+F1rEJ9ENX6PaMKjc2EGY6LERFnssEHqY1ukvbJkjDfE/MCtKmslbiSLFZUwyEvMQUMpUDciYegy7QoX66Q9+naUG6+rEvg5ZvHPN25K1N4fT2PoAzVrL8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Memcg reclaim walks the fallback zonelist, which omits private nodes
even when those nodes permit reclaim. A cgroup under pressure can
therefore leave reclaimable pages untouched.

Build a reclaim zonelist from N_MEMORY_RECLAIM and use it for memcg
reclaim. When both lists cover the same nodes, copy the fallback list
rather than rebuilding it.

Without NUMA, ZONELIST_RECLAIM names the fallback zonelist.

This costs one additional zonelist per pgdat. In exchange, memcg
reclaim and its refault/congestion cleanup can keep a single walk,
and direct reclaim still uses the requesting allocation's zonelist.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mmzone.h |  6 ++++++
 mm/mm_init.c           |  1 +
 mm/page_alloc.c        | 32 ++++++++++++++++++++++++++++----
 mm/vmscan.c            | 13 +++++++++----
 4 files changed, 44 insertions(+), 8 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 3b89227cb821..9f1bd38da2ad 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -1467,10 +1467,16 @@ enum {
 	 */
 	ZONELIST_NOFALLBACK,	/* zonelist without fallback (__GFP_THISNODE) */
 	ZONELIST_PRIVATE,	/* local private-node access, no fallback */
+	ZONELIST_RECLAIM,	/* all reclaim-capable nodes */
 #endif
 	MAX_ZONELISTS
 };
 
+#ifndef CONFIG_NUMA
+/* Without NUMA, the fallback zonelist covers all reclaim-capable memory. */
+#define ZONELIST_RECLAIM	ZONELIST_FALLBACK
+#endif
+
 /*
  * This struct contains information about a zone in a zonelist. It is stored
  * here to avoid dereferences into large structures and lookups of tables
diff --git a/mm/mm_init.c b/mm/mm_init.c
index 27e8251de95d..df9fcc214a80 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -77,6 +77,7 @@ static const char * const zonelist_names[] __initconst = {
 #ifdef CONFIG_NUMA
 	[ZONELIST_NOFALLBACK] = "thisnode",
 	[ZONELIST_PRIVATE] = "private",
+	[ZONELIST_RECLAIM] = "reclaim",
 #endif
 };
 static_assert(ARRAY_SIZE(zonelist_names) == MAX_ZONELISTS);
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index a092b719bb70..1db222367a41 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -6058,9 +6058,11 @@ static void build_node_zonelist(pg_data_t *pgdat, const nodemask_t *candidates,
 	nodemask_t used_mask = NODE_MASK_NONE;
 	int local_node = pgdat->node_id;
 	int prev_node = local_node;
+	bool fallback = zlidx == ZONELIST_FALLBACK;
 	int node;
 
-	pr_info("Fallback order for Node %d: ", local_node);
+	if (fallback)
+		pr_info("Fallback order for Node %d: ", local_node);
 
 	while ((node = find_next_best_node_in(local_node, &used_mask,
 					      candidates)) >= 0) {
@@ -6069,18 +6071,20 @@ static void build_node_zonelist(pg_data_t *pgdat, const nodemask_t *candidates,
 		 * So adding penalty to the first node in same
 		 * distance group to make it round-robin.
 		 */
-		if (node_distance(local_node, node) !=
+		if (fallback && node_distance(local_node, node) !=
 		    node_distance(local_node, prev_node))
 			node_load[node] += 1;
 
 		zonerefs += build_zonerefs_node(NODE_DATA(node), zonerefs);
-		pr_cont("%d ", node);
+		if (fallback)
+			pr_cont("%d ", node);
 		prev_node = node;
 	}
 
 	zonerefs->zone = NULL;
 	zonerefs->zone_idx = 0;
-	pr_cont("\n");
+	if (fallback)
+		pr_cont("\n");
 }
 
 static void update_policy_zone(pg_data_t *pgdat)
@@ -6093,6 +6097,24 @@ static void update_policy_zone(pg_data_t *pgdat)
 	}
 }
 
+static void build_reclaim_zonelist(pg_data_t *pgdat)
+{
+	struct zonelist *lists = pgdat->node_zonelists;
+
+	/*
+	 * Preserve the exact fallback order when the candidates match: a second
+	 * build reads the node_load penalties the fallback build just added.
+	 */
+	if (nodes_equal(node_states[N_MEMORY_RECLAIM],
+			node_states[N_MEMORY_COMMON])) {
+		lists[ZONELIST_RECLAIM] = lists[ZONELIST_FALLBACK];
+		return;
+	}
+
+	build_node_zonelist(pgdat, &node_states[N_MEMORY_RECLAIM],
+			    ZONELIST_RECLAIM);
+}
+
 static void build_zonelists(pg_data_t *pgdat)
 {
 	int nid = pgdat->node_id;
@@ -6103,6 +6125,8 @@ static void build_zonelists(pg_data_t *pgdat)
 			     node_state(nid, N_MEMORY_COMMON));
 	build_local_zonelist(pgdat, ZONELIST_PRIVATE,
 			     node_state(nid, N_MEMORY_PRIVATE));
+	build_reclaim_zonelist(pgdat);
+
 	if (node_state(nid, N_MEMORY_COMMON))
 		update_policy_zone(pgdat);
 }
diff --git a/mm/vmscan.c b/mm/vmscan.c
index d244e51e4fdd..5b2aa45d00e3 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -7389,6 +7389,11 @@ unsigned long try_to_free_pages(struct zonelist *zonelist, int order,
 
 #ifdef CONFIG_MEMCG
 
+static struct zonelist *node_reclaim_zonelist(int nid)
+{
+	return &NODE_DATA(nid)->node_zonelists[ZONELIST_RECLAIM];
+}
+
 unsigned long try_to_free_mem_cgroup_pages(struct mem_cgroup *memcg,
 					   unsigned long nr_pages,
 					   gfp_t gfp_mask,
@@ -7411,11 +7416,11 @@ unsigned long try_to_free_mem_cgroup_pages(struct mem_cgroup *memcg,
 		.proactive = !!(reclaim_options & MEMCG_RECLAIM_PROACTIVE),
 	};
 	/*
-	 * Traverse the ZONELIST_FALLBACK zonelist of the current node to put
-	 * equal pressure on all the nodes. This is based on the assumption that
-	 * the reclaim does not bail out early.
+	 * Traverse the ZONELIST_RECLAIM zonelist of the current node to put
+	 * equal pressure on all the reclaim-capable nodes. This is based on
+	 * the assumption that the reclaim does not bail out early.
 	 */
-	struct zonelist *zonelist = node_zonelist(numa_node_id(), sc.gfp_mask);
+	struct zonelist *zonelist = node_reclaim_zonelist(numa_node_id());
 
 	set_task_reclaim_state(current, &sc.reclaim_state);
 	trace_mm_vmscan_memcg_reclaim_begin(&sc, memcg);

-- 
2.56.1



