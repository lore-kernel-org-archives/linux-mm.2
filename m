Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB6AF607D554
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUuD9a+B
Received: by kanga.kvack.org (Postfix)
	id C0EE26B05CC; Fri, 11 Dec 2026 02:05:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBF216B05D0; Fri, 11 Dec 2026 02:05:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A60C16B05D3; Fri, 11 Dec 2026 02:05:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 001A26B05CC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:05:40 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 573401C4350
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:40 +0000 (UTC)
X-FDA: 85530816840.03.7BC041D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 344E040008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:38 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YUuD9a+B;
	spf=pass (imf04.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972738;
	b=AjnMyhO2rHNlwyWaZQMoUMbLaUKAUuZUehDalp41G1bq/GTRaw630MxD2V73dGmfQloEvP
	peMlPp87LSwq/JxlaL8+Ffbi8a7t+FE4iH1O9O4pSy+5xkoz/gGxsmuL28uKA5uSUmRWNl
	UNAGkrUJyF1H9DkCpyKkc2UYzUo3E8w=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972738;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=viHCEx84Kk76c0umGmj4eFC340kJyEsd5v6cdjPlHcY=;
	b=c7BLhcP9T1pLYaAqHPn1ECK4E1LRmOGDAfhWw36OETLjg248qr8IcNzZCY2EBjOQln5yYR
	4LvhYMVNQ+vQC/gSmYCCTeiC8u3TTwcYJFgQJt6jsJCWlD15OMt6xdAqS1B/nBr2gFXSZ+
	9IQGazt/gd2xnRDKzDPMoY1W6wqr3xY=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YUuD9a+B;
	spf=pass (imf04.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1BD5E4361C;
	Fri, 11 Dec 2026 07:05:37 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972737;
	b=3nEiBI2i6X5DDfIDWrUX6MQn0+opomlhZvyGVuzFaXJk9mOspFfwIxQ3NgAcqDpQfn4m
	 NvBLu5cMinyG5L1xfil4CHYvUxJHYUzxBr5Pbs8uyIMlJuOKfliXAyQgHy7Xc5Ij6OPqH
	 KRPOmakbJFzjCFeAzZaTEDqmVf9wcqjeFZTbq8B3pWScL8AgT6uco9UJLbm0VKiRqYwUB
	 kt9TuC1PlVDya5nONk4ZUAEImHVuJvLIbJUSRh+XId8Jh9Kbmwz344+T0ID41lkBDcWkV
	 fKcCre9tE4oINvuwesE0KZqvBFVuEp2xpUBAMtvn2jnmjmtpcvmrB/Nwe3VABEPpVKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972737;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=viHCEx84Kk76c0umGmj4eFC340kJyEsd5v6cdjPlHcY=;
	b=j6qN2FeYjFc5FTQ+A1LW4ThmPtm5tb0EUBRec6yTiCpx9iqeDWcPhmVDgqsiPIErH0Rt
	 eo4axL/LG0ERTJ/RWqqDmV/z6iQSJTTlDc3RB+Ci13Is+HL/s2jJ+J9M4nJhNW61iN+Vd
	 pWwTULreJU2vBRyD5/6krkzjQ37uSqZycXUcra/YGT5KWaZ8lms3BhNEJrTw0k9cISInF
	 WJlseKFcyrKPEKJb85nPtvqpCl+8l+Pg6k0858QTFylVOfThvUYtOmwET5IybUUMqH6+e
	 C4CZZrZfMdvFhsKJPSK8+9OYL19WDvy7qh9R5ETRfHkRAP0YpoZ3EhrGmeS6zF+sQxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE6881F01D42;
	Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972736;
	bh=viHCEx84Kk76c0umGmj4eFC340kJyEsd5v6cdjPlHcY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YUuD9a+BA1kUntqdU6lEx8CS52Mn5NQXGJa6qNROBOY6coY+TM8yOQocPlFQVTkkX
	 Q38D9nXN7w2ynmofwtN8yzSFIrqQ5x3JMzBiuKvSgcs7iVgWDYMR8j6hsMZv0RdHmC
	 KPY4Kp427kMly9+M6i+Jo0OyMt3ij+Yqy26B9zAuL3iEERf1KKRBA/91xciFyEK/iv
	 idH3WeG456MYYuNN3VWBlHBmNcb21bQ+3+XqysvTkKRJe7TXZkcG0QeHoTAbu8tv8x
	 tl2Fv5n6lm3ehHHH9Gbg1PNqB4SWCD5hVA7t0N+N3fKXujbsjUvjkLDrTDQMOTU/Gj
	 saaZaSbLEgxUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9950A5261A;
	Fri, 11 Dec 2026 07:05:24 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:03 -0500
Subject: [PATCH v7 17/65] PM: hibernate: size the image from common memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-17-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=2366;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=A3l/6pPMz9YPRB99YIwhmspv/HD0g4ri54lK4DwOHLU=;
 b=ZZgDjWVO0svGWSp33JVXU82l2lzwIAzFivnln+HuBj1b75qh7tBZoRzIdqUhcBWjgrLDmJLda
 FSm7Q8qLHm+BoHKLX0H56Zso7XZ+vaJ1ANDSjC8z8iJmnUo6tBcEj+4
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 344E040008
X-Rspam-User:
X-Stat-Signature: 5r5jinns7xnjbk5cm6o75c1r8nt5xogf
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972738-909270
X-HE-Meta: U2FsdGVkX18KMs0nGNTVZPt2sGlPFVUOaaoqc7FjA6g4QSL3jOsWu05jnii460M9eM1/mPh+UldmVvUFnxZlHyhoHUbiWpBEsM86urSE2vDHVKvVNpwTzWO3MmJPTDc+PsusthbVOsNpMzTq7q2Ea419ICBq+mc+A5bm5tyMplFBa4bzjyED/z+m10aiU6v6BYz0oQjUZDt7TBu62WuNRIbflVZLX8nfuHyTHpb95NgNMLC6XwdJSQsIadK68IPY7MbBNBZ1uGUUGuvavvxNGeBtYWANR6WJ52mh5wfCoLRwbSyyMf5XjuVFlyR6ZzxCC2DqKIqZ5PcGblRKmJdJ839mlKyVum3M3zRnA9BAncqNL3yB/0ND9PGU2E8/q3r0iRE/pvK0PNYSUocmKU56IGoHeIJH8BdIq1MV8fuJ5JOiG8Uq7CalKQIZmVFg+3z1MB9fSEKIqd77TEtDF90iE+KxOw2eTtrr1opZqRlRO0jPXX+R3M/o/1RjATiK0k6+lpTibdsskio2kP97tkW4Zw3SAzUsytgCAqVobUExCe8xlQuak0e8h+0xI1mNaPVHa4Y+eOpHhpH1xFXNMln0Q0Kusi4PJHKLH7VSUO1zatjzxFDO+D0rJ7nxdXPLxX0IyhqdCchrDJMn41THdRG3oeBCScW8455hHqBbRQP72kYeeIUHo9P95glqO/Ly6gnKo9Sdi9+AZumo3XyrmI4jINNHVfTApLZbOGE7zQoSpGjbZhb+CRqsG0td1cEfL2j2/MtJvtmenCEotYbQJF+YSgD7uEj7o2/Lau0dPIHQs84O1DCkA/UAkoEWB/bPX0unYIABHAkaR08zL27zP9r1KNazBegoyLiVPQkv83mRfijBhQipzTfSyHsL1+zrI1vXz9wNy5NfxZNMdfUJYogtlRHeKOQlx5oGOoLxI0FxoOYObhh+79QVEtoGOrZI87ssnSBJ2hki9GQiKmICyXU
 3IixPpd4
 KmOGmjBculp4Jdw46fEqD2rLVBAGClxpOKDkTZBTWxpcr0ax9tVOxFM1SV/1MgdMw4O3rK3oH2l1fxIM7px8y5AxyBwsH9KZsut47yiRvxk+7oeeSOlRIBCjRW5tMZhv7bTd3nDa92BHlqtkXPKM3/wPL603xmTgKHd7wVGSAnCk15NOBlKYu8JFsFuCk9WyahJOoRSAFBgEM9zWmSKYDappxMAlg+jpIYIkNvBUwbBtajVVkHVWtjx9DW3gOXKDhZFgtgINsF3uUqdE9S2/ofHLELqr01OR6rto0NP4yjM2iJwekjUDNdmrWbTuAmGc60IEQMs6iDMB6ZZnaZRHGTUbLJjUfVYc0SEe+QhjGVoAhQtK4BoizOBUAaDEMrkrMZuWllFPNSH2HRGh4OXeSVTLYliM3kEijuEBbkTm8xOTLZfjjXPWlRdGry/s0rLfCmEF3I81Xijmg38LUV9OQo0LuLURKohWDEyUGyOYZ+JSSiJi3VSU+czZ3tXfpa6aPQkb1OHH1Qs6ESPgInAPzGsnsGsBegE7QDeSgpTLRzkdtPjAWRfEctehhZyEtWD4tyQ6ppAg1kIF0YqZiUU0I4K6iwjz7nTQ5dMG2imPcU+xQJON6odgAH+amvZ/i8Rg4RRe41ue7ctkNidIiCBEhMZ4j4DY7BDk1XuqJ1P28+pmq2dVifpjsmbJA4ELXluDKSEX3gwmqTgirua3OEd5kMN587yW0N/RcC4uc07A19S+vSvZtNh2XPo2gGk1JJXDvdyKWlVChZLv6dbg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

hibernate_preallocate_memory(), enough_free_mem() and
count_free_highmem_pages() count the free pages of every populated zone
as room for the hibernation image, but the pages used to store the image
can only come from common memory.

Count free pages only in zones on N_MEMORY_COMMON nodes.

The image metadata estimate is a separate sum.  The bitmaps track the
page frames, and every zone's frames are tracked (regardless of node),
so that sum still needs to be calculated for all populated zones.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/power/snapshot.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e50b2e..912804bee361 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1291,16 +1291,19 @@ static void mark_free_pages(struct zone *zone)
 /**
  * count_free_highmem_pages - Compute the total number of free highmem pages.
  *
- * The returned number is system-wide.
+ * Only common memory counts, since image pages come from common memory.
  */
 static unsigned int count_free_highmem_pages(void)
 {
 	struct zone *zone;
 	unsigned int cnt = 0;
 
-	for_each_populated_zone(zone)
+	for_each_populated_zone(zone) {
+		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
+			continue;
 		if (is_highmem(zone))
 			cnt += zone_page_state(zone, NR_FREE_PAGES);
+	}
 
 	return cnt;
 }
@@ -1868,6 +1871,9 @@ int hibernate_preallocate_memory(void)
 	size = 0;
 	for_each_populated_zone(zone) {
 		size += snapshot_additional_pages(zone);
+		/* Image pages come from ordinary allocations. */
+		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
+			continue;
 		if (is_highmem(zone))
 			highmem += zone_page_state(zone, NR_FREE_PAGES);
 		else
@@ -2011,9 +2017,12 @@ static int enough_free_mem(unsigned int nr_pages, unsigned int nr_highmem)
 	struct zone *zone;
 	unsigned int free = alloc_normal;
 
-	for_each_populated_zone(zone)
+	for_each_populated_zone(zone) {
+		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
+			continue;
 		if (!is_highmem(zone))
 			free += zone_page_state(zone, NR_FREE_PAGES);
+	}
 
 	nr_pages += count_pages_for_highmem(nr_highmem);
 	pr_debug("Normal pages needed: %u + %u, available pages: %u\n",

-- 
2.56.1



