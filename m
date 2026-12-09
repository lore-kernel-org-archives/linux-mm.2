Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5D84606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=s8WT6V80
Received: by kanga.kvack.org (Postfix)
	id BE60B6B05B2; Wed,  9 Dec 2026 09:06:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B962C6B05B5; Wed,  9 Dec 2026 09:06:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A85406B05B6; Wed,  9 Dec 2026 09:06:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 81D8D6B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:06:43 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 12DB01C3B7D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:06:43 +0000 (UTC)
X-FDA: 85524620286.20.CD3E31C
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	by imf18.hostedemail.com (Postfix) with ESMTP id A57051C000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:06:40 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=s8WT6V80;
	spf=pass (imf18.hostedemail.com: domain of "prvs=7966f4ee2=epetron@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=7966f4ee2=epetron@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796825201;
	b=qmjqKph29tqj+S1eEXTP09GNpHdntaXoH2gu75ib7+Jq/zEob+r9unv0bOWYIm9efXBaMy
	fCRNaDP6Xu1oB2kAorKNRq9XuycgrszHb1Yjdc+qKarpcWC1KLuKaMq4l2NASu0+DfgiXJ
	VCw+uz6IcF1q9IKsAW8bYcjkUJ5cks8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796825201;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=YQ1CdtgE6gL6XNaaI0l9JwYNfISySguYAbNnSowLl/E=;
	b=RNdt5AqIAbsMbCJ2rtWXR1oHMT7Hc8pQ3M4AiMACU2ut5K3ql4XLLte8c7s6h3iT9PDLct
	odMcaF80WNB079GWiI1mmJOYk0A3I1qrE5qc6zV1KuR2e0PgFlfre3yCIn/s8hAKfIRI8F
	Yc94JTqHsS/ytolJO2nZql8HjyVJlQw=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=s8WT6V80;
	spf=pass (imf18.hostedemail.com: domain of "prvs=7966f4ee2=epetron@amazon.de" designates 35.83.148.184 as permitted sender) smtp.mailfrom="prvs=7966f4ee2=epetron@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.de
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1796825200; x=1828361200;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=YQ1CdtgE6gL6XNaaI0l9JwYNfISySguYAbNnSowLl/E=;
  b=s8WT6V80M6xq6G3O+wy9p9BQJ+Szo6sVVxSKcYg0m8tsCUYnhGDCYUfV
   YFs1yAe4cNS602KY1fk+ckC5xZtAwe+P5bDeZw3zUk8oU3pzAwmw1PLtb
   X6REPopiqNqy+nAQmw+x/QdkaDTtDCtv1K88YMlOcdeY6U8jHWZjpPkkT
   IDS1pnZ8W5+oCDjB7ay8SAATi5H0dnUYlxwSFyya+eQrzL9Sc+JdTaoYL
   R204yiEeHbEnAEACqlmP98CNK614De21RyOvBEfWJGfF9oIlXTcEAdqzb
   oZQgJ2G5RqDTEa1+5kygv2fLQ7jLu6HDJPf/cpE/4rnCnAbzECbT7/KHz
   A==;
X-CSE-ConnectionGUID: zockwQDFQDmqVJR6z4Qm3A==
X-CSE-MsgGUID: IuUKZrXpS2Org/E8abEPMA==
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="36218609"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:06:31 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:19149]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.41.20:2525] with esmtp (Farcaster)
 id 17d41ae4-73c7-4638-803f-17598e71ddac; Wed, 9 Dec 2026 14:06:31 +0000 (UTC)
X-Farcaster-Flow-ID: 17d41ae4-73c7-4638-803f-17598e71ddac
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 9 Dec 2026 14:06:31 +0000
Received: from dev-dsk-epetron-1c-1d4d9719.eu-west-1.amazon.com
 (10.253.109.105) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 9 Dec 2026
 14:06:29 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>
CC: Evangelos Petrongonas <epetron@amazon.de>, Huang Ying
	<ying.huang@linux.alibaba.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, "Harry
 Yoo" <harry@kernel.org>, Shrikanth Hegde <sshegde@linux.ibm.com>,
	<nh-open-source@amazon.com>, Brendan Jackman <brendan.jackman@linux.dev>,
	Michal Hocko <mhocko@suse.com>, Suren Baghdasaryan <surenb@google.com>, "Zi
 Yan" <ziy@nvidia.com>, <linux-mm@kvack.org>
Subject: [PATCH] mm/page_alloc: only take the pcp lock when PCPF_FREE_HIGH_BATCH changes
Date: Wed, 9 Dec 2026 14:06:00 +0000
Message-ID: <20261209140603.75745-1-epetron@amazon.de>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A57051C000E
X-Stat-Signature: z13i31ppmmuji8csyzpbbq89d9j6r1op
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796825200-399325
X-HE-Meta: U2FsdGVkX1+jA5TxYPSC9Impka+hm5c9jVJdhLbJU/xvYU/7IKs3CMQ7lYBOGsSJF/+89L2o4sRgpkqDC+zzM4890tkAAdJCZeZRtGLh1OIvfwWgSdYZ58UBcEn/hCDqOg6dEj1oVNd6I/GiyURsSe1zXav14VhPZHm8x1lA65IUYD4wu8n6z/Ogc9blHxUGE1QvuDAVUpdiCn6jUZBWNQI4lwWR2mS1RuN42GOtAArJmahbRWposZemOzySnRWR2itu9vOHOGtjW7/uPtygOtReQ3c62sHurzLUo9nOvjOnzXxEQm7WCsUF2w4te3ouZ5t2qSlSPQjxLxyYQZxzIC7NUC/pa3gOuvPCehXQpOe0WdtNNzJKz9hA1MfgSC82wH/8Uca0vBktuGghLZrhoMPHx9V0I8TM05ind4GbmCCCqgN/xF+6271zZoHNnfFBB6bJEFEgTPXxndrzsgwmPyYA6iVoTdj86Neb2i2C2fip9WsGTo1SIY7zewJ3Tp1PSTQpxHfBaSpvmXbasMjPp2OxXVHda1WGgDGBNt/OwYLbruuqJNcxRaSVSiA71I4YOA+JwOFq0EFo5X2aYIy2TeB7bU9E8/mPmAwkPzukeeK5J83H+4yyojYAceF1uyKF6VveKu49WOlSj2fLkuGtoBEGrZywMjL4lqVFHGfbxfX9goOhSlN/35Lu1F9HSX7ZbzuTSqET4naAXhIkj8suyFbfG4uj2NnACcadx7K5q2HHakHsJd0k1pavjIb5roSgHYA5WcXzhJAT8hpp8J5c/UlgVIFQPTEPHd83MPGZjYdfHKm/9wWdavI9kPcC5XYGllaOK1M5a1V+uIRWlXow60FemXGmh7RtorzShkzQzVz1t5kg97jBi7W5INdNafmcStPEgT6AbOXOVgG1GABp1zxWtcZRwBd8PBa2XDlXspCpK/OFd+yWdfTaZL2a8jOBSxgpRozndpOE1hrcwFS
 rdXv6K1G
 NlFq8KW0hAUtPuyChbg60k3ZrjjFFDdniYhaOkKeKjWhLQNlPjeGhQ/GdvvDEnwxWJpHaacTMeihSziTBbw+a1DfYIL4IfQJfCmBdzuVcNplSHHKmVEdveyNDMvXdPN7MO6mx0rjEsZqWsxs9u2Ieoku5YF+JlSFqLU32X37tO/V3827SWgBjOLK/hG02hvoqVmaaJlk//3x3ZJgOYBtAS551ZcwAr7eY2jR1sESs8XIFimU8W1hS/Mu2j5cLecY5NetwXRWtkiXuEFHIEY9SWXX57fxDPQ98CB0WpqmuyoGs41FMRoBqUphHMN9n8/d3t7FrV+XVysX7gBt5tyGeQYCKRzt+ubNdF1IWn3jXEndaW0SkG6/n/hdwOgEtg7LaaMsHJjXeKu70Maz2GidZj4FuTGYThOaMMbGrft2nJfwFZTwsRpww/OMPjBfCMG79m/CJ+vLmIZGEqg1UNK4rQGXgPghg/YIL7+WfDvVs8KINy6cBD5LhbHLFbPqIWKbFvZ42iFxRmw8kFD+lw6ixrRf2G8QNbcl1P0HTwJCT+5f+fKe1Uq7o3rsgzGjoajATeFMS1T3sQKWCb81vUlQy+Sxy6gSANBuntNesLG69UTVGZmKj+EOV/gZiHlZW488a56BowSX48MSVWx4OZD6cggpvNDQsBUGRGchWAuidhGWVMf4Rqyxdbu+NxLhvjhOxVMrYm58z8msE0y82zt43tH1LBZJsDAlJwb01YLN2zjZBLsSB4TnTD8WPD9bGb2GpjVmWqURlNOEsInopyy6NBRYuUuClUd/lt9GLJoELnDl8mrzXiSUnYH0M8SqLimhJnCO9l4CYCNgg5M9zFSaxS3wBRtahN+vJyEjYI+dR/mZWk4KattWEpWc0P5byO5rSy53Hkr4gSCXTOnv7N296dXVnoM7E7ym6B283o1EQmyu1DEU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a CPU comes online, cacheinfo recomputes the data cache slice of
every CPU sharing its last level cache and calls setup_pcp_cacheinfo()
for each of them. That takes the pcp lock of every populated zone of
every sibling, mostly to set PCPF_FREE_HIGH_BATCH to the value it
already has. With Z populated zones, onlining the W CPUs of one last
level cache one by one takes these locks Z * W * (W + 1) / 2 times.

Commit 5cec4eb7fad6 ("mm and cache_info: remove unnecessary CPU cache
info update") limited the walk to the siblings. To avoid the locks as
well, compute the flag first and take the lock only when the flag has
to change.

zone_pcp_update_cacheinfo() is the only writer of the flag after
pageset setup. Its callers never run concurrently: CPU up and down hold
the CPU hotplug lock for write, and the state setup holds it for read
plus cpuhp_state_mutex. The free path changes only
PCPF_PREV_FREE_HIGH_ORDER, under the pcp lock, so the flag can be
tested without it. pcp->batch is not written under that lock, so
reading it first changes nothing.

Also add a lockdep assertion for the CPU hotplug lock.

Signed-off-by: Evangelos Petrongonas <epetron@amazon.de>
---
On two 193-CPU arm64 hosts, each onlining 192 CPUs one by one after
boot, cacheinfo_cpu_online() goes from 36 us to 31 us per CPU (median).
That is 6.9 ms to 5.9 ms per pass of 192 CPUs, based on the cpuhp
tracepoint times.

On page_alloc/for-next I ran it in QEMU only, with lockdep: arm64 virt
with 16 and 64 vCPUs, and x86_64 with 64 vCPUs sharing one L3. Both did
offline/online rounds, x86_64 also a suspend test (pm_test=processors).
The x86_64 kernel had counters added. In its first bring-up of 63 CPUs,
zone_pcp_update_cacheinfo() took the lock in 145 of 6237 calls (103 to
set the flag, 42 to clear it). After the rounds and the suspend test,
with all 64 CPUs online, each flag matched a fresh computation.

An LLM coding assistant helped with the analysis, the code and the
prose, and ran the tests described above under my direction. I reviewed
the result.

Joshua Hahn's "mm/page_alloc: keep IRQs disabled across pcp refills
and flushes" (20261209121436.2496758-1-joshua.hahnjy@gmail.com) does
not touch zone_pcp_update_cacheinfo(); the two patches apply in
either order.
Shrikanth Hegde's cacheinfo series
(20261127152242.306333-4-sshegde@linux.ibm.com) adds callers of
setup_pcp_cacheinfo(); they are documented to hold the CPU hotplug
write lock.

Left alone: PCPF_FREE_HIGH_BATCH is still not refreshed when pcp->batch
changes outside CPU hotplug, and the walks over the siblings in
cacheinfo_cpu_online() stay quadratic.
---
 mm/page_alloc.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 9fcba78650c7..98c1ded4db40 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -6483,6 +6483,7 @@ static void zone_pcp_update_cacheinfo(struct zone *zone, unsigned int cpu)
 {
 	struct per_cpu_pages *pcp;
 	struct cpu_cacheinfo *cci;
+	bool free_high_batch;
 
 	pcp = per_cpu_ptr(zone->per_cpu_pageset, cpu);
 	cci = get_cpu_cacheinfo(cpu);
@@ -6493,8 +6494,19 @@ static void zone_pcp_update_cacheinfo(struct zone *zone, unsigned int cpu)
 	 * This can reduce zone lock contention without hurting
 	 * cache-hot pages sharing.
 	 */
+	free_high_batch = (cci->per_cpu_data_slice_size >> PAGE_SHIFT) >
+			  3 * READ_ONCE(pcp->batch);
+
+	/*
+	 * After pageset setup only this function changes PCPF_FREE_HIGH_BATCH,
+	 * and CPU hotplug serialises its callers. The free path keeps this bit
+	 * when it rewrites pcp->flags, so test it without pcp->lock.
+	 */
+	if (!!(READ_ONCE(pcp->flags) & PCPF_FREE_HIGH_BATCH) == free_high_batch)
+		return;
+
 	pcp_spin_lock_nopin(pcp);
-	if ((cci->per_cpu_data_slice_size >> PAGE_SHIFT) > 3 * pcp->batch)
+	if (free_high_batch)
 		pcp->flags |= PCPF_FREE_HIGH_BATCH;
 	else
 		pcp->flags &= ~PCPF_FREE_HIGH_BATCH;
@@ -6505,6 +6517,8 @@ void setup_pcp_cacheinfo(unsigned int cpu)
 {
 	struct zone *zone;
 
+	lockdep_assert_cpus_held();
+
 	for_each_populated_zone(zone)
 		zone_pcp_update_cacheinfo(zone, cpu);
 }
-- 
2.53.0


