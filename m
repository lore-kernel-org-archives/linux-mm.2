Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2F1A606A338
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOWmINvz
Received: by kanga.kvack.org (Postfix)
	id EA8C46B063D; Fri, 11 Dec 2026 02:06:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E58B26B063F; Fri, 11 Dec 2026 02:06:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFAC06B0642; Fri, 11 Dec 2026 02:06:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 893D26B063F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:30 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D3254A83E8
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:29 +0000 (UTC)
X-FDA: 85530818898.28.88D4266
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id C006CC0007
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:27 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SOWmINvz;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf22.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972787;
	b=FNqQVda25OLNME4V3H30CZWAdIrW6hFkptv9QL4BEx3meDc+W32qSWkpisKtg+2SxXRwxn
	7xDnWNq27UKY0Zv7VjG8afLkHKiPa/VSGzSaxSRT0gRNaGxnkdjsnXA9CSyGQBqyxsj7gL
	Kmr1qeZV0MMnwe2TmaSfTbwO786lC20=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972787;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bx3/KuISTxYrCDeH3w6N/B/X4B3R6Pqa6UwC+kgOT7c=;
	b=QbjbzXVMmmGV/6HWx13OUum5u0DlQMlsuNF9+KFfI8h0fb2mtmPdSYM5k+A/EisXq6I8ia
	4YNWxu5dsWDao/caMUmzQ9uq1NcOI8cKEaH/0DWcNHHZ0aFEFS3DVHnq6KUWJDd3cXU6Qb
	9KaNKeC6Wm2ObyVoBr2ni8OzxzxwXXU=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SOWmINvz;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf22.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 733E045F10;
	Fri, 11 Dec 2026 07:06:17 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972777;
	b=Azmh4JGuAOCtYnHJuRe3brp3uGyfMNs+Eatfr89fuZ7CDMFvcXfJQVLx48oJcs8F3AXP
	 I4/h33xXpKoiwwi8XK8lx0iH1W02e64GTO+ip13K1vh83gkbmrioTc3j5X8uyGts+m84J
	 cgbB5yTZWiofqhf8JpkwT8ojHMrk7uaNaeOXZg3TrGny7Kw0SFkvSGHstGHiu1TlGs72x
	 Z1EvKKOPeN5wFsuHK0SK9Y0pnQM/w8Qgowg9Lo1TXy89qB2HpBUrnjWsfXNu7f4H6dB3p
	 Q73cm37Mo7DpbAZGwnSl9BXuNtCU7RrQ7xuA2jzdKNLaGjiiNWqlm31vb6P2Jue5qHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972777;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bx3/KuISTxYrCDeH3w6N/B/X4B3R6Pqa6UwC+kgOT7c=;
	b=HoZ+DIy9u/WUDANCEBmrQpfxhZn6CwC2538y76+zsgb32WcNLR2bVR0ceWm1NWzZt6qW
	 Spjy07KW5FoEvw3IHuatFPZhZR00yrpaaKvdQNZ5J4le+99gbZAOmUZHoskJ+gWWzbjQ4
	 x+ZcBWP9lNfiLZNJsW/0AiscgQ8Zek9L6G0pH88R/TlQem3j5C8WlRLQ1yPDqbuFeHBEJ
	 3x/4ZisNwF3M8LSRZimj+F/uQLePxC2gyvLQP7v7lSs6z3362C1ej5B+9MC/WxuoOyxcR
	 t/dzltX1K95Qky6h/Sj3eWxryqJWyz9bE2i2/Wwb0y/vNP80UV3hD9nJFoy3FQScE3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8B471F00A12;
	Fri, 11 Dec 2026 07:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972777;
	bh=bx3/KuISTxYrCDeH3w6N/B/X4B3R6Pqa6UwC+kgOT7c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SOWmINvzZ6vFnXcOjnWsE7zU8+E/izSRrxsYK5nZucyCTV/laM3i1rcfAl8zl0Hiw
	 nyqPgjs++Tm0w2n3Pp0AVFyaWBR95CIL8KVJI6cxLA7uwirEv0yRRz8x8oMj+OOoDK
	 IMSkj5Iwsnd07e9Z6vAqRq+wpowj9jGV7C9Oarrx5WEUGvaXptnam6XXPxqVwxam0E
	 S0Gx0ZJBX0CxPxdIfEJarY5A/WJdzBLVcHRA4j4vUq50wnzTClfF87EBzMOPT7w0nr
	 ZCRg1Z3KI9qZmRxfbi//l9iIIeILQgRLKW0SlK/WtDW9DSclfL6IU2O4wPBI/2N471
	 WUEUgCVItqXew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9B52552697;
	Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:36 -0500
Subject: [PATCH v7 50/65] mm/shrinker: skip global non-NUMA-aware shrinkers
 on private nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-50-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=1297;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=zPngn6OZBniOPmcVGJQcXmruvQPBF9JxXzpnpdb28PQ=;
 b=sWEuvo2Q2fFWZMW5R5JzIZVyiCYBeCsE5SWXcjTdDtSR52wmfLqj5ggRK80/0enaFZ6UBS/of
 oou01hg2TUzD4bo53+AogrNirxrD3rcTiVrLDJrb+KFhR0Icqt1ZTth
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ia8fmkzpyt4igmi48qut1ihnpqtu6scw
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C006CC0007
X-Rspamd-Server: rspam01
X-HE-Tag: 1796972787-860591
X-HE-Meta: U2FsdGVkX19m4QulUUQTLKc4i2B6gwg7OoReqAaLWP2TxxNtOxoU46XQsQB2XGCVDXEaKxmD4uv0bmXge/0uUztuR3z+tlXOCPfH3A4kR1Hv/du4ajfwABM7sFiLp3EasYeJ7Ur8tupzo0KN2fp8SbNSF72SnVXEojPkVh0PfhDF/QSAKcgdMNNaWj4N4g+g2chQH5JMA9uoJTIDFPAMMF4aLXsJlfvWEMXlXWWbvvWTgtz/ZOY3SQDtqujQcetG7lXoeMFNpiq1MxkatXe+8OjBFcfkrd2EWJLZKt+zOZJY60qNpLa/DdTlptNJVZWrgYK6TN6Rw8RQcpFroYJCkKPHzTOhf0Idk385gGvZGFjIA9fTIsPtdal/zaMs8mzW1xXx4addMKmnUWyE2y7Ys/6c/YHSCKDDryw46UsEMDu6NCPJ64JjGrEYK/VaVhZXukGoSQJbhYeT/4IMXMC5iHRYFozXbh5cpEy/8cWnHKp+kJonRp0t8Ubjeh6hUbLTANTqFgIh5g75WEokwFEXbh+kdxY/w4YnMU12f+3QmFwBfdWeJAY7YkTCwQJ6GiOxRfnANEILbvS+RE2JFC4W1jzGKgVtAmKucGNTX3Whm+8o9Fv37NEmBcM6YxHmRwtpYrZmotRYdJ2bxZPnCWZeHEZrh+G4wq9WDZHnX9++xrDxaTXPH90BTjgvejnRz0eRDFfik6xbBVpRo67Ha9k5LAXDQgSSbDrRmwvuSgNhtVH5O3UyplbnEB4NVADptqOiaPyZ3ioUg7FI6qEYcLZ1ZcMl+S2DvtMIxNnKeoamBWibhY+pQkIoxAP6aUHmjz3m9HwydSpY9eRsh6NjkF9G+se+XvrE4qAzeWZbit383nH5DY0pWLDyYgZBTVyYVwylz3NdBbApgd8ZDKN8raoq1rL29ZtDN6l0bzRL5MJnQwzLamy9Ay/cvR8UvLhlCnVBtx1uL5myBKcyHu4T4Kx
 N4i3ToOq
 bJVaRfXD5C4qT58trgjSvp1Hrei1g+QhL44jH9WPjfMZlsM+UO0YS4G3ZraU0HQmRsI4WEFSKRlVm5Q2WjNHT9y3LT4QTQ23Ry3pmbGC1ro7SLWnYn11kNjp4ZnlLSh9637ZrWHv7o8ZUe6XoeqfCSFl45gVrFbYjZm7ci86Qp2HOPL42GaA4CqKDNYqSD8KN4h8ry4GOoCtQLDA58VD3hMujMkaiY4Th4r9cZW8Pyo4HSDFnP0+aELqEgFEK7NgZFavqFLhiJGFGy4bPbPCeMhw3MizYhu2X+e2kz0cS6QoIoTJPK0yvGphMPvO9G6BEd+iKOIo+iuRoHlMg4BAZ3JXg9ar9nSVcmnCuOwItFVXyR8rvwXrI54PyW0c1R5axcBb7mN8V12AmsDZbirbxcisNPUZxgsANiQaG8ji63llD0+6NmgbteOkJdp1V3+EPY3bHcDxOWMVqGMMMaLo/9iePDQwqPkgcD1z7qpmhKr4YeJ6K61NA4UHuinmWRONRMG9LuF7cX+zWP9zF8F0Va+/bU5tn4r+sotU7cT/FSE9N5n8GsL7ViVxVJEUq9MRfXRC5r+syDjfY2yNvJY4ZiApUbGWLT9mgpvgGtzoCw/vOpZc3/Nc7fNt/H65FX6h009Tq3NykDR2skB07ZRkOMgpRbdleC4zeXYu2TY0QtUWBGnYqb/TczHtRCoADwe82Klq37nQNZdzGpPWLOP5qvPWkqj1Jx49e/xh68OMT2dBKEZe7mtU8CZ1x1nUFGvOniWkCXQTP3kpoV3I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Reclaim on a private node can call non-NUMA-aware shrinkers. They scan
global caches and can credit pages freed on common nodes to reclaim on
the private node, where those pages cannot satisfy an allocation.

Skip non-NUMA-aware shrinkers in the global walk on non-common nodes.

Keep NUMA-aware shrinkers available to reclaim local objects, including
the deferred split queue for private THPs (relevant when someone calls
MADVISE syscalls).

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/shrinker.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/shrinker.c b/mm/shrinker.c
index 4fbdade6d2f6..aa1377be999e 100644
--- a/mm/shrinker.c
+++ b/mm/shrinker.c
@@ -633,6 +633,7 @@ static unsigned long shrink_slab_memcg(gfp_t gfp_mask, int nid,
 unsigned long shrink_slab(gfp_t gfp_mask, int nid, struct mem_cgroup *memcg,
 			  int priority)
 {
+	bool common_node = node_state(nid, N_MEMORY_COMMON);
 	unsigned long ret, freed = 0;
 	struct shrinker *shrinker;
 
@@ -675,6 +676,9 @@ unsigned long shrink_slab(gfp_t gfp_mask, int nid, struct mem_cgroup *memcg,
 			.memcg = memcg,
 		};
 
+		if (!common_node && !(shrinker->flags & SHRINKER_NUMA_AWARE))
+			continue;
+
 		if (!shrinker_try_get(shrinker))
 			continue;
 

-- 
2.56.1



