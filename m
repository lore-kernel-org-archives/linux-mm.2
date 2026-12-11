Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2C24606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nh93cUa4
Received: by kanga.kvack.org (Postfix)
	id E662B6B05B4; Fri, 11 Dec 2026 12:42:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E3D236B05B5; Fri, 11 Dec 2026 12:42:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2C106B05B6; Fri, 11 Dec 2026 12:42:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A8DE86B05B4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:42:21 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 37FA814099B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:42:21 +0000 (UTC)
X-FDA: 85532421282.23.D7FB374
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 8835B20006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:42:19 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nh93cUa4;
	spf=pass (imf31.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797010939;
	b=MqTFdj3omSPoavWTLPm3XmnlhO3l2V8CEZDHg63CTkoHdF4vWvQ7Cloj/sOJ8t+awGt40d
	TntFu9eVkrz3aFcRwBoNeRDWa68JDytdcCXrBOKF+cYtZzenH0oGw3N4X4xts+7ZOKqnbw
	mCVp8C5Mt2NMFUwLHhV++8k8tS3TNVs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797010939;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LTih1C6Wv7YxoYQa2LvhC4pI2nGZLREK9fXoxpWTcSQ=;
	b=0MT6jGJALbHuH4Bz2QoyMaHDhKnRkB4fdo0aW94p5KYtYkjE+KZ/exlT3VJZqe7NjMykHC
	GunDRleMp6KN8thuHAkpL+jUJJF7AxF/pt4/GDtWSkkCFb5LXFjKhZuw3XCxjOpp/Ssz1Y
	r5eBYxgoVZHykKlrIY9aZzEpKZeNI7Q=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nh93cUa4;
	spf=pass (imf31.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 254E362395;
	Fri, 11 Dec 2026 17:42:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E11791F01565;
	Fri, 11 Dec 2026 17:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010938;
	bh=LTih1C6Wv7YxoYQa2LvhC4pI2nGZLREK9fXoxpWTcSQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Nh93cUa4rSklqGAsLi3cAjhQ8yvoDfSPJooWG7Eg4P2wSyp9+NOkxw7XnM0yqGhkc
	 xisI64w4pkJL+2tXNyre/oMeRqZEUyI6igUIgypI35gAiNPx2IFMqvXXoOi9HivYWn
	 cYAhDYAuj5+f4CBKADkUW+DHVpMFcsj2FWfOUIB28TQd6kv47704352cRO/Z/4IwJ/
	 wUXru8VVcdDshg3kTuzYrMKThkXZ9koaZkyM8knpWMbpHYoRNNiG9cFqUSrR+i4KGa
	 D8x6VmIW6X96LWtLTB6mCnIpSp2gafjg8qROmSrnM6T+trcpxFXli06bxIyhhzYN3a
	 wQL/wb1Fg8zSQ==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Fri, 11 Dec 2026 18:42:03 +0100
Subject: [PATCH 2/2] mm/page_alloc: handle zone pageset allocation failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-pgalloc-ai-hotfixes-pt2-v1-2-37c5a6be380c@kernel.org>
References: <20261211-pgalloc-ai-hotfixes-pt2-v1-0-37c5a6be380c@kernel.org>
In-Reply-To: <20261211-pgalloc-ai-hotfixes-pt2-v1-0-37c5a6be380c@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>, Harry Yoo <harry@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Wu Fengguang <fengguang.wu@intel.com>, 
 Haicheng Li <haicheng.li@linux.intel.com>, 
 Andi Kleen <andi.kleen@intel.com>, 
 Christoph Lameter <cl@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, linux-cxl@vger.kernel.org, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8835B20006
X-Rspam-User:
X-Stat-Signature: r5cu7cbsxsw8dyg9f8bxsq1aroik8s76
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797010939-829021
X-HE-Meta: U2FsdGVkX19c+/9yJPLhGPzcxOQRVA0r2wraJ76lwyFXaUiNF+jIERT5aH5SmccO15wMl+ahThcFse665yfqzQRYJX3wRQDRsgNVRslfJH/mRi4chOSe4WAUQlq0lV5TLNScnCZi2NhIkI7LBmQ+3+1bp4M0wCZt7HhmL4Ecrwl5ZMJun+WgP6Yl75Ov0LiI4L2alOvyiCWrquKjZc17HvbcCA+6I/ygiedjZX47Vscx3bS0H7TSfn0Lee5k/wXJFEEipcdADBBYl6xmfeXFeE5rHTFO/DKrm9i39CBwcjpMt67uvvYbBPsFZEUsa9++tfddHpQ8HPpWObJ62n/fXhU8oBQJ5il4hy1p+lYRPjqe/hQve20kgAOMObfKOW0rwH5q47EifNf91N31LmXnoKp1JCxfWqe5mg/Do3StgRU1eYq4YJNtuYwChYMME65x06m0Ea/in01de4L2MK2RWGIdccm6lAZpTqUN6SwfE886ZbO1jXZhK2302RBhWli6sVgBUcjU3U1kBG7sID54yKZXgumeLEqmmwrYd6HhEVFgbw7v52DY0mmnQOZeBSI+omgAEbFxeQWfmtpMJWqBnR6V/zAUW95oEcsrwHFenaeST9tYR+Q7BoQ6bp6TGfpGc6gUKwqKSW2G55DRNBe3bbhcTGJqEkuDBG/IxhRqaDloL69fU4BtL5rKWY+q2M7lfvshrcUarWEbvcvR+fGU2MaZjKFK2nHkTmnFyZfXyynnIFI0J87qiq09KjWJeAJuIKZBQlC4aQuVqWvlYXV/bUqrY3UEgezPlroh78VJPRuDUTLbIJG9U5EHbgZUZJKaEgZ13z9qYKK8yiTPNrXsCUQ+9GTwnoWn21k35kHPGVXNPaz2GSEoiiVH1SOM4sQm9qECitUdfYCwlqV5JlecgDmi0Ti/UNfQbdrrzhOTahT/hnvDHE8PFoNIN5ZKxFpmBmld6exWy6CBUkn/kFT
 DiMrbNO0
 VbbUULoLZ+GnmEEk0YkeW55QvJYo68OrduY3De4BgyzYy/Banxb7m4nSGyPW9Wsq+MAx1IER7BMJvphFYZZq72LmrbMLbPUDGjPC/sd7hyO2TiiGAewEAbW1dDHRj7HmA0ju4j7BzgrGI2Oy2c32bZgBvbBTqfSffk7WTQWlnS8LybGx3qhSU9/w9vjSecm76Rk4Pe3ibWqzu9SgiJ8QHDVkBOOBkdG0jT/HaGbpbkE5leePw3Mn486vp7/mUVMpU9Og5JMmRFAHRTMtQ3gqzH6BWKppfhfLLXPdvDprAbSB6l7ndlh+btwm97nc9hffG6UDlALrdMV0J/B6VTdLPPM7Nd+G0cOcgyZQ/Rmx55bWZSLWaHFW4qUuCHddn8yVCeXJOGwGELZt2OCgXPXNzIJ9Kmv+KBCvAye2krQU+x732oYX0lL5ZTjhcZ37rmotfDwGBW8aD1IjaiUAP0plKg/ndP3yM1KhrYXLDAyCfPrUv/Aq2vza2IyJCzga1y+ZAs53BWO+dx2V5CWs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

Onlining the first memory of a zone can dereference a NULL percpu
pointer if the onlining task gets a fatal signal.

setup_zone_pageset() stores the results of its two alloc_percpu() calls
in the zone and initializes both for each possible CPU without checking
either. They can be NULL: pcpu_alloc_noprof() gives up when a fatal
signal interrupts its wait for pcpu_alloc_mutex. And
setup_zone_pageset() returns void, so online_pages() has no way to fail
the online.

The fix used here is to fail the online if either allocation fails. The
zone stays on the boot pagesets, so a later online tries again. At boot
the failure is a panic.

Auto-onlining ignores the error, so the block stays offline.

Fixes: 1f522509c77a ("mem-hotplug: avoid multiple zones sharing same boot strapping boot_pageset")
Cc: <stable@vger.kernel.org>
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/internal.h       |  2 +-
 mm/memory_hotplug.c | 20 +++++++++++---------
 mm/page_alloc.c     | 32 +++++++++++++++++++++++++-------
 3 files changed, 37 insertions(+), 17 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index 85cf7becf858..a99a26cf0f69 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1262,7 +1262,7 @@ extern const struct trace_print_flags pageflag_names[];
 extern const struct trace_print_flags vmaflag_names[];
 extern const struct trace_print_flags gfpflag_names[];
 
-void setup_zone_pageset(struct zone *zone);
+int setup_zone_pageset(struct zone *zone);
 
 struct migration_target_control {
 	int nid;		/* preferred node id */
diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index b9f02bc6ed0d..53cc88ee9159 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1176,14 +1176,6 @@ int online_pages(unsigned long pfn, unsigned long nr_pages,
 	if (ret)
 		goto failed_addition;
 
-	/*
-	 * Fixup the number of isolated pageblocks before marking the sections
-	 * onlining, such that undo_isolate_page_range() works correctly.
-	 */
-	spin_lock_irqsave(&zone->lock, flags);
-	zone->nr_isolate_pageblock += nr_pages / pageblock_nr_pages;
-	spin_unlock_irqrestore(&zone->lock, flags);
-
 	/*
 	 * If this zone is not populated, then it is not in zonelist.
 	 * This means the page allocator ignores this zone.
@@ -1191,9 +1183,19 @@ int online_pages(unsigned long pfn, unsigned long nr_pages,
 	 */
 	if (!populated_zone(zone)) {
 		need_zonelists_rebuild = 1;
-		setup_zone_pageset(zone);
+		ret = setup_zone_pageset(zone);
+		if (ret)
+			goto failed_addition;
 	}
 
+	/*
+	 * Fixup the number of isolated pageblocks before marking the sections
+	 * onlining, such that undo_isolate_page_range() works correctly.
+	 */
+	spin_lock_irqsave(&zone->lock, flags);
+	zone->nr_isolate_pageblock += nr_pages / pageblock_nr_pages;
+	spin_unlock_irqrestore(&zone->lock, flags);
+
 	online_pages_range(pfn, nr_pages);
 	adjust_present_page_count(pfn_to_page(pfn), group, nr_pages);
 
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 01d3b0eb76b9..942362930f11 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -6373,19 +6373,33 @@ static void zone_set_pageset_high_and_batch(struct zone *zone, int cpu_online)
 					  new_batch);
 }
 
-void __meminit setup_zone_pageset(struct zone *zone)
+int __meminit setup_zone_pageset(struct zone *zone)
 {
+	struct per_cpu_zonestat __percpu *zonestats = NULL;
+	struct per_cpu_pages __percpu *pageset;
 	int cpu;
 
 	/* The zone has been populated before, see zone_pcp_reset(). */
 	if (zone->per_cpu_pageset != &boot_pageset)
-		return;
+		return 0;
 
 	/* Size may be 0 on !SMP && !NUMA */
-	if (sizeof(struct per_cpu_zonestat) > 0)
-		zone->per_cpu_zonestats = alloc_percpu(struct per_cpu_zonestat);
+	if (sizeof(struct per_cpu_zonestat) > 0) {
+		zonestats = alloc_percpu(struct per_cpu_zonestat);
+		if (!zonestats)
+			return -ENOMEM;
+	}
+
+	pageset = alloc_percpu(struct per_cpu_pages);
+	if (!pageset) {
+		free_percpu(zonestats);
+		return -ENOMEM;
+	}
+
+	if (zonestats)
+		zone->per_cpu_zonestats = zonestats;
+	zone->per_cpu_pageset = pageset;
 
-	zone->per_cpu_pageset = alloc_percpu(struct per_cpu_pages);
 	for_each_possible_cpu(cpu) {
 		struct per_cpu_pages *pcp;
 		struct per_cpu_zonestat *pzstats;
@@ -6396,6 +6410,7 @@ void __meminit setup_zone_pageset(struct zone *zone)
 	}
 
 	zone_set_pageset_high_and_batch(zone, 0);
+	return 0;
 }
 
 /*
@@ -6449,8 +6464,11 @@ void __init setup_per_cpu_pageset(void)
 	struct zone *zone;
 	int __maybe_unused cpu;
 
-	for_each_populated_zone(zone)
-		setup_zone_pageset(zone);
+	for_each_populated_zone(zone) {
+		if (setup_zone_pageset(zone))
+			panic("Failed to allocate pagesets for zone %s on node %d\n",
+			      zone->name, zone_to_nid(zone));
+	}
 
 #ifdef CONFIG_NUMA
 	/*

-- 
2.56.1


