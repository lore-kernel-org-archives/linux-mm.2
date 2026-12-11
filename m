Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED5FF606A329
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wv1urPWf
Received: by kanga.kvack.org (Postfix)
	id 6BEA36B0615; Fri, 11 Dec 2026 02:06:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6411E6B0618; Fri, 11 Dec 2026 02:06:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F7AC6B0616; Fri, 11 Dec 2026 02:06:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 002FA6B0615
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:07 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 84993A09E7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:07 +0000 (UTC)
X-FDA: 85530817974.30.CA4E1C4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 867C1100009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:05 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wv1urPWf;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf05.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972765;
	b=Y6dcZKQA+1UMmrWyC0am2MjEy5c+HDdE9S6AqeB6M9CcxMtGhHlkYOLj5u+Ul0jGlGmo5+
	CTwQsptGecHftYIoQvxmsguWlw0zEeg7l59HWfqhUz7JkOLlaWJHIGDNJ10YzEgVHDSS8H
	SH1kIGxu80Taz+bdboNUciobPmVDLFs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972765;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jr415IqmMXg/nIIpzvAU/Cjm2vq2DU47y6/zN10vkI4=;
	b=uhAbYUiIFaTwSrm6R94pDozF0JyED0AgMcu/MBiKH1VTPytjXR3GTZluLtacOkXqdzC5KN
	iGZmENYUKYniVDK+lmIxS1w7z5TiibLlTxdXr/Kj8Q0s8kvk6HLEMjviEgYVOuClAwXDS7
	jfOOKXNkPAhJz7/peKbreKHGXktqlhk=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wv1urPWf;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf05.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 182A1621FF;
	Fri, 11 Dec 2026 07:06:05 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972764;
	b=vYzch2SrHBtTC7dQvo7oFD5WNu+g6k8wQYtNOfmLIuH3IyttWRcEZTr/9NpBHRduVFLA
	 Z0DDYfWbWZUrSRODyr1OTM83ZYLm1A1AiGspK6V9+mQPhY4Eam2Fp6w9LvK2wv26b3W37
	 uIT6X3Kk8sbGUJ3DT9Eo9opbMtxTHOrKUYLbqOOBH3ADj0bLGpKv2hdHiLeq1aDJjiFGo
	 9VEdvhbpPr6v/NecpGlNN6naPrP32F5W7e8Xri8iBy850Erg0ki7yl9m/gdG0eJVrUkLq
	 C2MNp8ez+i9UOqFIwo2ibGlVnSB9y337KLk1mV064iXNETVM3vrnqhnIMhuESYreB2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972764;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jr415IqmMXg/nIIpzvAU/Cjm2vq2DU47y6/zN10vkI4=;
	b=LuRVOH0COn0bxqK3sr9jd+4M1St1duN0f/X+MgyjiQWG+BIZNHbAdUqmzwLf3kZ4/pat
	 RJanY43rqGJpXoDUMN5qUkwb3R1XeP9t0dtLZQQxXTuUOgdqh8x7u0v8Om2OlVEM0V0vZ
	 mbB8ZkLusW7as/7TekRFtbmsm9HSHyvoeDh65I8AZ/mxJ6j8WxT5m1leXEEQ7VLdTuBvx
	 J38dxNSUPb4C0hC6cMY6h7Ca17sR408Bf279WBcPeoaljei4YayScgzgAPQl/hgfAvi3i
	 HB5NXrZvnp8NJay/pEq302Ou8M6X4EZgQnmCir4Hur5W1MUWrfdnkqwKkRgI+zm9GXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E7D6E1F031D1;
	Fri, 11 Dec 2026 07:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972764;
	bh=jr415IqmMXg/nIIpzvAU/Cjm2vq2DU47y6/zN10vkI4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Wv1urPWfWElacyDut1EvCGBLrUEbZTXiXSt18LOsZoPZzk5DqfRnNq7zp4UBNeqib
	 h4V5EvHdi8R+KdS9VJa00QQdzXE5vfpuxLnfpD56d0LDQ095hyIt60wEFje0y4H0Sc
	 S9aafm6PYp0hjNqm00zwTxAjUgtejKs2UjhQAFuWHmugr25/eDuP20QTCmGNQFqznc
	 sAm6OQWTPKvAZDmHi1I9UkbGUKq2fgNZv9T7pngtvkvT/cb7J0Bh0cfbV4GUxu8T0+
	 yIU1jXVxLiEOvtd1rJN+PNj0WeOKAKWPolsQmz8FM0vQFEtaVokndP00tUnzwoGTez
	 JZwrJC1Sboxag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 971635264F;
	Fri, 11 Dec 2026 07:05:27 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:17 -0500
Subject: [PATCH v7 31/65] mm/memory_hotplug: keep private memory out of the
 auto-movable ratio
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-31-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=3627;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=nBIG2xIy/gkdvh7ehrPm1ULRcmZpSUFymSKanSHPr6U=;
 b=7x17S9DEX3VGNW3eOzkQAN0wcaOUi4VZJ77aD0grJ672nqdkO9UP5jelJidTf+tiCna1d7Y6N
 Ixu2mrJxviKC/aHd1mugcMa4wvB2CiLJA9Vo3qzbRqYowZwrq9reSdV
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 867C1100009
X-Rspamd-Server: rspam03
X-Stat-Signature: 34mngzi7th9yudd6bj15bpc887dxb85a
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972765-60949
X-HE-Meta: U2FsdGVkX1+KJysGCZLujHBXbOsQtG8abE4JPxB5KLvRzSXw5QeC2Xfx40y9YyR6sCgQxSHprCIaV7EieytrrENq667f4jW9GiDi5XfZIObrRJ9lkeG1p4a6+eCKFhyo7VeWU49M1nzoKKyyDwAoq7CREJPopZkjJu0Hqo74M639pvdXoRkce2wWfzlxwqTZqKHZ6I7gmTKa9HxZnXb9JR6OuxZA2sELo1EDnT4ylPJ+uF7/Rwn0/Rw0WCvEmMBszAO5SrXygvg97W2rP7hboofltcpmZLMLb0NehDwQsBeB+HqcoT7BlG4qAakdJWcH5J59o9npK5jejwCrgCKKv409mSFTGNrjAMuG7oOl3SJxDxWdBYeZZd71KVQn9CVkahAl0BXgBH+bEp5nIBd39vRu82d53jB83xyCCsrtykrcqOYCqR+WAbp0G5HCGQUeFNDpIrpD5+JNirT9tN+LSNRrRqzV9gUuLu0SimadV7QH+HKjN9rRc4ZWROeWXVyHYsQJuBi9+d0rzGZXamURR715+1aDi+tZk/cWi+fPLcFxkxD14p6y5A25DHlKrCCjZf0aTq8mKBhdYeZYcId5Tdud9tUzcLacUZkRxKS3e+XNADoOdJwbFWoTkjyqnUXxlFaUHq/XVF8Kc8AISxKEv6+Avl8XB2fJ98GubUhvBKLDGyP6ErylQCr8ZwCBF5/Uw+/ijNr4zm9Ph/GxJ9c6aq+oht4DoGWuDH38ictlzwSOV4AncGuVp0fHQf7/4I1kKAEDhBgzYT3yjQ4nQGfntI79ooUjtQEzLvbAZbGIIVQP6T37gcbyMqqQQxUIOUcgmxwi/pLDOnGNei+MwtiJeCfF/BF8hMpFzLfLQ+dqbAtpua3kNYj4sjkFk6DgTCUqGSqDC7c8d/Wk/tdH58q3opd+No6J/vLjyyiIyRFRK2lRXt1HN4JJ3/w0FRiDTkf9Gvo48LiZOaZF8j2dvaS
 I1hwYXx0
 ngaCHJc+L79lWamrcE6R2JQA/SwbWo3fNnuiBUfxOmIeKwIeA+krw+YCv0hpst/Y5Ykvf9qJ0QUuqJRzm4aTZ/tlJtWEUOv4UJeNRhg7lfFbpCqri1X+bR6b7yJ7n3PzICLeuQ8VyYu81t88EZWLgy/Cr1hjRE4KwqrBFHMsGE5xoqHnAVijP9W0PPKOq/giSmPeQM3igKLL+IRsBnHPBermuhpwLyKOP0Jr1PoU7EJPlz44qDzMLsH9qDCNSbf5JZV3FRj1oETLNI/GFrlKvmo+xUnzwTPEMXmZKp8u3CgRQpxEiiV/Ts9T6HebpMDCo424ujY5Jr0SaEwaTDlYUbkLI+IjBYPUu0azlUUYZqq9Y2MrF/Krqea5OVF0JNbGWhCHAF1XW0MLIxwK88XwIl81Uf6SlplxGkXSOHu7Yf+miba80jf1RukY75pMv0QtZziIiQsMlP3A7KOfTVcMFdT0dvwj6Zi6I7+sFyOoVU70jp7j8Jb43vaDoiJl7jOoZ+7fbljBIlGDtu6YNn+A2feVi8jtmCgZDDGf7/416pDu6ny2hU0gsXJ/GYQ+touuJBVv5EoeITLLQZMP3uQ2+7Id63fnlaybdiBihm6OL7u6hL0szT2m9Xx3/WK9wMaoswfwtJ+QdRk/iFM+C7O9ILiSSBhVWqsTr7ZQEzhansz30qCOuvpfeDHvca7b/VCwPS+FnYHygtGGKEO8dWlD+EtmyavXcMawgTDGwPOCSXT884yYMfIAL+epkpY2SavfzuMqGLx9vjKJfmWvG6a5/txxqafRQKYVq2uDwn+BoxKvfwqcRrgoQADfDIS+ue78AJqS0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

The auto-movable online policy keeps ZONE_MOVABLE within
auto_movable_ratio of the early kernel memory, since kernel memory
holds the metadata movable memory needs. It counts all populated zones.

Private memory in ZONE_NORMAL is counted as kernel memory, but ordinary
kernel allocations cannot use it. The policy can then online more
ZONE_MOVABLE than kernel memory can support.

Leave zones and dynamic memory groups on private nodes out of the
statistics the ratio is computed from, the same as ZONE_DEVICE.

We have to decide based on the node's memory features because the
first onlined block does this accounting prior to publishing the
memory node states.

With this change, prefer to online private memory MOVABLE under the
auto-movable policy, unless the ratio is 0 or a kernel zone takes
precedence for the group (or for the current unit of a dynamic group).

A user can still request pinnable memory by explicitly asking for
online_kernel.

Document this under auto_movable_ratio in memory-hotplug.rst.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 Documentation/admin-guide/mm/memory-hotplug.rst | 11 +++++++++++
 mm/memory_hotplug.c                             | 13 +++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/Documentation/admin-guide/mm/memory-hotplug.rst b/Documentation/admin-guide/mm/memory-hotplug.rst
index 0207f8725142..e63bf67be93c 100644
--- a/Documentation/admin-guide/mm/memory-hotplug.rst
+++ b/Documentation/admin-guide/mm/memory-hotplug.rst
@@ -523,6 +523,17 @@ The following module parameters are currently defined:
 				 present, for example, because of some firmware
 				 allocations.
 
+				 Memory on private memory nodes is not
+				 accounted, like ZONE_DEVICE memory: ordinary
+				 kernel allocations cannot use it, even in a
+				 kernel zone.
+				 The ``auto-movable`` policy onlines it to
+				 ZONE_MOVABLE, which keeps it offlinable, unless
+				 the ratio is 0 or its memory group already has
+				 memory in a kernel zone. Explicit
+				 ``online_kernel`` and ``online_movable`` are not
+				 affected.
+
 				 Note that ZONE_NORMAL memory provided by one
 				 memory device does not allow for more
 				 ZONE_MOVABLE memory for a different memory
diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b4d94021d46e..9c442ac0f457 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -782,6 +782,9 @@ struct auto_movable_stats {
 static void auto_movable_stats_account_zone(struct auto_movable_stats *stats,
 					    struct zone *zone)
 {
+	if (node_memory_is_private(zone_to_nid(zone)))
+		return;
+
 	if (zone_idx(zone) == ZONE_MOVABLE) {
 		stats->movable_pages += zone->present_pages;
 	} else {
@@ -808,6 +811,9 @@ static int auto_movable_stats_account_group(struct memory_group *group,
 	struct auto_movable_group_stats *stats = arg;
 	long pages;
 
+	if (node_memory_is_private(group->nid))
+		return 0;
+
 	/*
 	 * We don't support modifying the config while the auto-movable online
 	 * policy is already enabled. Just avoid the division by zero below.
@@ -990,6 +996,13 @@ static struct zone *auto_movable_zone_for_pfn(int nid,
 		}
 	}
 
+	/*
+	 * Private memory is outside the ratio, and a kernel zone on a private
+	 * node supplies no kernel memory. Online it MOVABLE.
+	 */
+	if (node_memory_is_private(nid))
+		return &NODE_DATA(nid)->node_zones[ZONE_MOVABLE];
+
 	/*
 	 * Online MOVABLE if we could *currently* online all remaining parts
 	 * MOVABLE. We expect to (add+) online them immediately next, so if

-- 
2.56.1



