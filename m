Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94D04606A338
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 06:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=u/CfvAuU
Received: by kanga.kvack.org (Postfix)
	id AB6BF6B05B2; Tue, 22 Dec 2026 01:29:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A8D806B05B3; Tue, 22 Dec 2026 01:29:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CA2A6B05B4; Tue, 22 Dec 2026 01:29:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 794996B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:29:04 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F3D0C1C27B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:29:03 +0000 (UTC)
X-FDA: 85570641366.11.03C01B4
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	by imf17.hostedemail.com (Postfix) with ESMTP id 39ED740003
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:28:59 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b="u/CfvAuU";
	spf=pass (imf17.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.104 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr;
	dmarc=pass (policy=none) header.from=inria.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797920942;
	b=W5CM01c5XvV68UNbA1ud5RdSb1WnaUZiXrzsNaUU1WfJ3bmzumRKjeQLmKB2j7ahxNQfda
	4v75f72dOyVmXXxPrCJoWVadGOvPYM7Fhtv+Kq7ebaZ0JifPCmQaE1i2w8TuIkEvfDk+8c
	GvkSXzEH5Gnl82i9burs++UdbU70UsM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797920942;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=PrJJW2h6RtGy9Sg+tH+XFp2kExPl3xced6PoO+7KevM=;
	b=rqC7sdUPjLbXimgw9WQ4xd4cemdxu/t45gJCxZeDZWPSxt3Yv8++4C9Cr+0R91ySeRr9mh
	ui7ICj1V4xU0eHDkwG+imykNw++afwUkMu7qDJHN7gJelxwyLcw9w/vaGEUJyRV/211wlA
	R79oSOA1MBa8e06ZDumOnod0Gb9VR3Y=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b="u/CfvAuU";
	spf=pass (imf17.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.104 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr;
	dmarc=pass (policy=none) header.from=inria.fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=PrJJW2h6RtGy9Sg+tH+XFp2kExPl3xced6PoO+7KevM=;
  b=u/CfvAuU4kQ8160coMlwf9C29EQI+mWG0lkniy2mLbF7pniqpOnbVmoh
   w/MQN/y9oBotBVuYx91mBI9zu0i8bbKn3Q78yMX2CtOVz7Iid/H358IHc
   r8/QrwOb9rtSedV9YsoGmbKpnV4oxhrHFXKQhlbIh1ReYN5Kg5+0NFiSb
   s=;
X-CSE-ConnectionGUID: C76JXCdzSwOXkI+GakRIcg==
X-CSE-MsgGUID: 8g0a1YeNTtSMFdmL38+psQ==
X-IronPort-AV: E=Sophos;i="6.29,119,1794870000"; 
   d="scan'208";a="166291768"
Received: from nr-lil-536.grid5000.fr (HELO grappe-3.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:28:55 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mel Gorman <mgorman@techsingularity.net>,
	Dave Hansen <dave.hansen@intel.com>
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	linux-mm@kvack.org
Subject: [PATCH] mm/page_alloc: Fix PCP high calculation when a CPU goes online
Date: Tue, 22 Dec 2026 07:28:24 +0100
Message-Id: <20261222062823.338501-1-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 39ED740003
X-Rspam-User:
X-Stat-Signature: c7qbekjdimpdqwqu8ynee6z5z673c4zg
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797920939-26696
X-HE-Meta: U2FsdGVkX1+VIDli7rmJuJzJc1VSOIlqbBINLhHp4amg97tzhA8eschXisqQ5Im9nGq6fegp9ldKwxIzbL4BG7cSauj9PAHAruQqiFZ4wI43QRWgoQd+hfLhYXEbAGbIQ2Tgfy/ySrcsL4CUBqMxCb2nm4i3ZHwWjNJIKwHCnRucgxypD+Tfaq790+HA0eLvXeIJUxYxAKrTmSrz1bfn6B9RP6x+jB58ZatwOgkK7QWEiEoYAmJGLfvDpErUnxcGa/WLKHYnDiwJ+InHHXGHNElcXoQzZZ1+FyX7Q9WYqqQtXEaqT7hlWXeKJykixnD5S99fS3zgN8UsA9X/d1nxXA3Z3ZUc2V+pJvROBGyPB2i7zaJ130EFm+qOKGtPy/lJdogwVRCgcHnMKaQ8qLo4akd5Dh3JtM/hpjgEtbHlsVsMwM77iSfACryztDzTbIOnXjqEgzrN+cXWSvkWwdeXfmYgudr+IHxSpYLq7OGZyECX9IeqLKS/tp1oRdxZagsEWr+JKU01wTKuUDqsPLLyXfK3d1RVshjcwd8vyMgB+9rXP8OXdieKm3jWx6yJPv0xQ+csQAI+Uu7USw3KDQDr/oHTp84on/8KFU/g2a9BlifqlN6jvu6wNs7ogEZJLPQ3oS7MSZwGHDKw+r8tFevADSsAoVZlc7Ni+dcbPMZBpTILVXpTJ7aa5SbRd11iYJcWs3Ks97SdDiRAAPlAXZ9XQ5ru576DHxYieTWmwYsvCUaJEBBwD3NXu+9wUxz0wZLX1P0xII9Ay0DSfqDQYRSbOV6tyFkvfvKsmkeBUNxMJogRB2Vhi/G2SBAHsz8jZLMlPFWIkCHAJwS2+bG5zjUZo8KyoHLkk0iQPDbRd8PUIMkmUyisCMYQnol7swtbppEhU6IWDShg92EvSQM0Y4Uc5u7fNtGDN8Y8YmIZ+SEpHGwlsCDCd/abPwvM1QLl0rmNQ1DVmxk6/ao+tQHq4v/
 fheyjGG4
 i4Roweh66qjyybtbZbz/ql1Le93qG969aYyAZlCBP32JGIyzQxxT7odoEEwgYcWoJzBZMKwHKkHdfFbmC2gQ8BDa4vP46nAdxXwous+2+YmGBcRYguugmeco8lIqJjo5muNxhc/RKoz/68BpHAsRBZQxuBI3/43yAwXNui+MGB2Noks0GUS/v06KjuNn3rBTaZM4k6bMHOzByA1FeGtEnMgAeVtxUqsXY6w7tSxC4w9gJ9URnFGpqCym2o5grwV6U8CkV9mcSUSPifmEU159hVQ+uB2tgbc4jbGOmOV+v1BpHn4NJECMrn33qZMQ0bQEwYPdYVXkG8LHEzV1ayTEqNgU0rw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a CPU goes online, zone_highsize() incorrectly adds one to the
local CPU count for every zone, even for zones on other NUMA nodes.
This can lead to an incorrect PCP high value.

For example, consider two zones on different nodes:

                    Zone 1                  Zone 2
             CPUs   nr_split_cpus    CPUs   nr_split_cpus
             ----   -------------    ----   -------------
Initial        2          2            2          2

           <After bringing one CPU online on Zone 1's node>

Before fix     3          3            2          3
After fix      3          3            2          2

For zones on nodes that have no CPUs, this also skips the fallback to
num_online_cpus(), as nr_split_cpus becomes 1 instead of 0.

Fix the calculation; pass the ID of the CPU going online to
zone_highsize() because the current implementation only receives a flag
that indicates that a new CPU is added.

This issue was found through random testing. I used coding agents to
help write this patch.

Fixes: 04f8cfeaed08 ("mm/page_alloc: adjust pcp->high after CPU hotplug events")
Fixes: 203c06eef579 ("mm/page_alloc: split pcp->high across all online CPUs for cpuless nodes")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
 mm/page_alloc.c | 36 +++++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6..e7f65f39e399 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -6224,7 +6224,7 @@ static int zone_batchsize(struct zone *zone)
 }
 
 static int percpu_pagelist_high_fraction;
-static int zone_highsize(struct zone *zone, int batch, int cpu_online,
+static int zone_highsize(struct zone *zone, int batch, int new_cpu,
 			 int high_fraction)
 {
 #ifdef CONFIG_MMU
@@ -6252,13 +6252,15 @@ static int zone_highsize(struct zone *zone, int batch, int cpu_online,
 	 * Split the high value across all online CPUs local to the zone. Note
 	 * that early in boot that CPUs may not be online yet and that during
 	 * CPU hotplug that the cpumask is not yet updated when a CPU is being
-	 * onlined. For memory nodes that have no CPUs, split the high value
-	 * across all online CPUs to mitigate the risk that reclaim is triggered
-	 * prematurely due to pages stored on pcp lists.
+	 * onlined: new_cpu is that CPU, or -1. For memory nodes that have no
+	 * CPUs, split the high value across all online CPUs to mitigate the risk
+	 * that reclaim is triggered prematurely due to pages stored on pcp lists.
 	 */
-	nr_split_cpus = cpumask_weight(cpumask_of_node(zone_to_nid(zone))) + cpu_online;
+	nr_split_cpus = cpumask_weight(cpumask_of_node(zone_to_nid(zone)));
+	if (new_cpu >= 0 && cpu_to_node(new_cpu) == zone_to_nid(zone))
+		nr_split_cpus++;
 	if (!nr_split_cpus)
-		nr_split_cpus = num_online_cpus();
+		nr_split_cpus = num_online_cpus() + (new_cpu >= 0);
 	high = total_pages / nr_split_cpus;
 
 	/*
@@ -6336,13 +6338,13 @@ static void __zone_set_pageset_high_and_batch(struct zone *zone, unsigned long h
  * Calculate and set new high and batch values for all per-cpu pagesets of a
  * zone based on the zone's size.
  */
-static void zone_set_pageset_high_and_batch(struct zone *zone, int cpu_online)
+static void zone_set_pageset_high_and_batch(struct zone *zone, int new_cpu)
 {
 	int new_high_min, new_high_max, new_batch;
 
 	new_batch = zone_batchsize(zone);
 	if (percpu_pagelist_high_fraction) {
-		new_high_min = zone_highsize(zone, new_batch, cpu_online,
+		new_high_min = zone_highsize(zone, new_batch, new_cpu,
 					     percpu_pagelist_high_fraction);
 		/*
 		 * PCP high is tuned manually, disable auto-tuning via
@@ -6350,8 +6352,8 @@ static void zone_set_pageset_high_and_batch(struct zone *zone, int cpu_online)
 		 */
 		new_high_max = new_high_min;
 	} else {
-		new_high_min = zone_highsize(zone, new_batch, cpu_online, 0);
-		new_high_max = zone_highsize(zone, new_batch, cpu_online,
+		new_high_min = zone_highsize(zone, new_batch, new_cpu, 0);
+		new_high_max = zone_highsize(zone, new_batch, new_cpu,
 					     MIN_PERCPU_PAGELIST_HIGH_FRACTION);
 	}
 
@@ -6390,17 +6392,17 @@ void __meminit setup_zone_pageset(struct zone *zone)
 		per_cpu_pages_init(pcp, pzstats);
 	}
 
-	zone_set_pageset_high_and_batch(zone, 0);
+	zone_set_pageset_high_and_batch(zone, -1);
 }
 
 /*
  * The zone indicated has a new number of managed_pages; batch sizes and percpu
  * page high values need to be recalculated.
  */
-static void zone_pcp_update(struct zone *zone, int cpu_online)
+static void zone_pcp_update(struct zone *zone, int new_cpu)
 {
 	mutex_lock(&pcp_batch_high_lock);
-	zone_set_pageset_high_and_batch(zone, cpu_online);
+	zone_set_pageset_high_and_batch(zone, new_cpu);
 	mutex_unlock(&pcp_batch_high_lock);
 }
 
@@ -6553,7 +6555,7 @@ static int page_alloc_cpu_dead(unsigned int cpu)
 	cpu_vm_stats_fold(cpu);
 
 	for_each_populated_zone(zone)
-		zone_pcp_update(zone, 0);
+		zone_pcp_update(zone, -1);
 
 	return 0;
 }
@@ -6563,7 +6565,7 @@ static int page_alloc_cpu_online(unsigned int cpu)
 	struct zone *zone;
 
 	for_each_populated_zone(zone)
-		zone_pcp_update(zone, 1);
+		zone_pcp_update(zone, cpu);
 	return 0;
 }
 
@@ -6762,7 +6764,7 @@ void setup_per_zone_wmarks(void)
 	 * and high limits or the limits may be inappropriate.
 	 */
 	for_each_zone(zone)
-		zone_pcp_update(zone, 0);
+		zone_pcp_update(zone, -1);
 }
 
 /*
@@ -6990,7 +6992,7 @@ static int percpu_pagelist_high_fraction_sysctl_handler(const struct ctl_table *
 		goto out;
 
 	for_each_populated_zone(zone)
-		zone_set_pageset_high_and_batch(zone, 0);
+		zone_set_pageset_high_and_batch(zone, -1);
 out:
 	mutex_unlock(&pcp_batch_high_lock);
 	return ret;
-- 
2.34.1


