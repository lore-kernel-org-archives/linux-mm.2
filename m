Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16CB8606A686
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgLr+OGL
Received: by kanga.kvack.org (Postfix)
	id 6B8506B0618; Fri, 11 Dec 2026 02:06:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 669166B061B; Fri, 11 Dec 2026 02:06:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 531306B061A; Fri, 11 Dec 2026 02:06:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 16EBB6B0617
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:09 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9FDDD1C4376
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:08 +0000 (UTC)
X-FDA: 85530818016.20.EA70535
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 91DBD40014
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:06 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kgLr+OGL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972766;
	b=Yffvbee7r3CP//A0hID4sadHJj0zW3RySmOYVJYFOG8+D5EXjF3wR4xpwwPx7MiDTTSVhs
	xAe2vBknESTxOKkTONFcTD+JyobteEXYIYY28D6X5LLS2wte2/C90+NDbytepmJpjUZhS3
	PX2RYc92BNmt/grt0hy9nGdo/EAXNcw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972766;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GLh9GzdEC2h2Ow4K690CT0Y1Yf/Sc/skMcG3xDEh4kc=;
	b=Zo7P4LCvIZdon2aloFAZUFYdwLcDtenmV7RfjlMmGO5YCKnX53rsHjtlfNRvi/S36tu7CG
	OhQ5ggTf7ve9RY3BzWeHfzXuvJfdetyvhsEi3+PzElBWwVi25gp6J4x8G9lj8OSR+IwQO4
	G5lZm9S74ji0LTAGwAv80ix0/jkuICA=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kgLr+OGL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3898C6227D;
	Fri, 11 Dec 2026 07:06:06 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972765;
	b=f102GSBmkwHCDPrsdk0XR4cpSnYBhgCtg0/7oYRMQRajcI+h3QLp8rAZfuaosxETDdLP
	 5X5vgd/GZ/YX6mM91EVQlTOa/PCDY0x1DDVxwC2IGY2e1XxD2PhObenOY2+RHmhcdJl+e
	 8f0lRDoGi1E+d0GbvbMQT8B9CaDESDvBjxa8Qa/ITnC39k+Bhsxk9N4qHDDwGUnCORCPN
	 QoAIjTJiXR0toC0akBVO+VdJLkKTD1wnQ4Ov8gXxbagCebkkpqBU+fVHqkG5yEwi6fCcE
	 x0ApSMr3ivZLokO9e7lkKUwdjwyS6FbJjPeWOV+BsB0uYJoveApeRrtqvB2E7jw4LZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972765;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GLh9GzdEC2h2Ow4K690CT0Y1Yf/Sc/skMcG3xDEh4kc=;
	b=bnSyshWUNbNsBIxNs8JJiF2SjunX/6HNPP3H2iLBsq9yPWGkKa/hMfBmPzIPF6XRjZlJ
	 LRev6HKmn8Qr480BzS02f9R9TaMfyxtTHcyxdfEjR7hudVeeT5B80tLQovhIWQ3VQWFwF
	 mFlfnqYedHIR1WIkqTUSUODT5bZTu5O2WbAWSlULCusW1qoiTEEB9oO73DTbY+H2PjNJD
	 /xjqRVrIMsGX1mjjuohP+vvJUA19FglLL4ytsO77Q/q7miZoSGHEoPMgTn+BTL12YykIB
	 ouk8qc7f91HfNjDKpYmtzJAADHwDahqdnAz9KacjnEJz8O8LHbvDLEKTPrOrcXj+g2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1B3F61F00A1E;
	Fri, 11 Dec 2026 07:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972765;
	bh=GLh9GzdEC2h2Ow4K690CT0Y1Yf/Sc/skMcG3xDEh4kc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kgLr+OGLxgO31lp7DqQ/jeoDf0QMyVJtAlxV37MXTZwL2knVkUfoh9VBq8tjeoUVP
	 dEo8B62a9iuId+rjbt+p3c55R3ctPy9B3NYiR/AcvK7qu2lnroY4KbcAwsyTmojAUC
	 ModedmdN4rQ8DWt/EUGJ9fsM2YrN/daIAPHscIS9fRYwgdW3wnV6uGiAY+r7CxLfth
	 ijxpmx1zkfaD0tgiiAlyqScKGYyw0uSDLWXRrOk6B97dV/lxeZrTNi8d7cqT7StjnZ
	 1+1QDahHNlsuQ3+66tqrrfoj7Z4b59gKdlFK79ohoJkLM9BfffpvKuZcIJkuuuTTQE
	 kA1EalDlNe+vg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 795EB52672;
	Fri, 11 Dec 2026 07:05:29 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:26 -0500
Subject: [PATCH v7 40/65] mm/page_alloc: add a private-node zonelist
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-40-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=4407;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=HZ6JnYPpuFak/aEyzJ7V5OzgbYmC2eY8zgufRfTy+ek=;
 b=tMdZR77v1lRxZnvmbOPkwDMVIdcy6KsvwvsQj0d10ezH1Jfn1AVX5NTBQ2/n44eslc+EyKPsY
 yDvSREdFfUJATke0o/4ua08C6Agn0J4kMi3QYI4wNILMeXcIaY7QpHF
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: mj94xusrcou7dqa6jh5osqbk8kzcmibf
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 91DBD40014
X-HE-Tag: 1796972766-351989
X-HE-Meta: U2FsdGVkX18SkyCJrFia5UDnOGb7yLVxchhdOzEXJa/Fvugzyl9pcjHPjdTGDRELVHOyD6qzgD2+BuptrKmRxgbydLKndeXJT+HCe9QZvqmoOoH03ZJhmWj5NX4KCG/nG2OGH4eKY/DWCKz2su8QDLWPNeQJ/6W+VPk6s1xu8zbEC3mwsHxfNtYLR7uJt+XAwOCmUXfskGkU4KFr10E5rRr/1KxqanvdoIAJROOCzsKSMyuLgBYvJQL05JXXSossWb+yNScBRPfUV7RZpjejbZTFqFw2+7diA58W7nRWJw+qk2axQ/LrN0LwE7474uKJMPuuGDHj56jQGeFYyElyn1GqgRRu9DONV+3ZcLvV3hi1We8rdhUquEaQAf7lbymdcLtkCtPFdGhU+5mv9RoR8cme7x5zxMycdAwohjttHEbP434fwBgunmIty9jgmaaFmuoM2ID3vziVpMyL8EYV9ymaszBksSLxNdoODP4tVqbNEPzRzLP7oJ2BMDKyS6T/rXuhlHt/sNobIVcwZJAdtyPGvJ/KSLVr7cmpvO4vhEfN0/imQrf2FPeYK2LluIVyi3qEgiQ815vzgxDzGNzpwRurBXPJdbJyrNfTKg7qPypMyDE8sYJI8mmaA2+MkyzgKAQgnca9Z7Ck+du0y8Qm0w/ccz9itlMkzf6/Z2hergWMMp67wbEHkifo7dn8myf3e7D9Q4dLylUiwLtW5LeEZSAgw2G19WjHm1MXm1STmPV3itKu7gPwy9Y4UECqJP3Let5VSJTZNlq3iF1QVjdi6AtVrEWbAryBrEqnI2Z50Y/iETdPj2Kt0ufiBdWFnCyuffXdJfWkKlZhT2S5wLD+4lE1U3C+B3UJeShia2if+lbZtPrhc8juSjt2UpEmudIEnVqsPwe+ubAau1MIqW+soObHdLrs2V0vlk2wTarv3HegarvjYVeU8LZkPFDe0W5ztPZ1Lkwh5POjwHJKGJV
 GSFRqyJm
 YkAibnnWxPa+MjkPTDoZ8rqmVZHlerr4D+M2Bwh0JbE2IlAI4bDJGwvAmY0AB/wIQ48Qu1mXjjPyF97CcOyGQ+5yE/H117+DfIImlHv7on/1pkZZaPD2fpZMYUiCCOZz9kZrC7pm1+KOmXknyTr27cI22LMrlAGwUdXuL962bGNzG3OweiNxFV+q2lZ/Em8k7DFLXgDNfHjEWzN2UsQL0J4IZFXU8BBHy657/fVU0KsQkfO1WhvzFWDJnEdb72gZ4YfwjheuARs2qx5dixNXjzPT7UhnNusm/h4PBwQLD12mEwTL6YrdyUJLJ2s4/gJbTdcQzfvAIg52XOHQaFIZJmoBxkPLgbxlyEpaMigVnI5xwxXBsCJ4yWEyUuuw3ySdyQ8eq2JwYlgOuS7ntXrVdUj3HX0o0ErOVViX54Q1ejLmmCcjv4tZqr3PquGiwxfFJETSiJ2MpLoeg28ZTQ/hpU0n0/4urU72XAzmbBLaeJjQmCva65kFpOCYirxHFjUnXepBJEsSPNvyLeHwSRw/UQf1TKutljzJkF0mh1/zxzAlTU4na0qWiU4IC5wOiUChMd2GJtfF+qkq1/04VN1ISeLa8fEAXvKk8hka1ZPFKEOCGU62bj39WjtkSe4Tsvb64zyhPXwCqjmgJBucnoiwYmf4Fs6wCEQToQrBYSSFDO8O4Hf/MRTA4SEe3GGYXZy4wRzjfiFakO4TdhEkMS047OO22E1SGxMWMag7I4/O+IjKDumAWDIcXvbrr5NOLkV5HUcoTZIOgw3r7VE7zGs0Y7BT2Zly9QYNMITrhmrJZ9ytxFvxAIa0DI8IjLCp4MV3bCj/0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

A private node carries N_MEMORY without N_MEMORY_COMMON, so the FALLBACK
and NOFALLBACK zonelists already exclude it. That leaves no zonelist
that can reach it.

Add ZONELIST_PRIVATE, which holds a node's local zones only if the node
is private. Common nodes have an empty private zonelist.

Building it does not raise policy_zone: that describes the zones
ordinary memory policies can use, and they cannot use private zones.

Like the existing zonelists, it is sized for every zone of every node.
That adds a zoneref (16 bytes on 64-bit) per possible zone, MAX_NUMNODES
* MAX_NR_ZONES, to each pgdat. A smaller local-only zonelist type can be
a follow-up if this matters.

The list is local-only so explicit private allocations can target
that pool without falling back to common memory on exhaustion.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mmzone.h |  5 +++--
 mm/mm_init.c           | 13 ++++++++++---
 mm/page_alloc.c        | 18 +++++++++++++++---
 3 files changed, 28 insertions(+), 8 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 2246fcb63f03..3b89227cb821 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -1462,10 +1462,11 @@ enum {
 	ZONELIST_FALLBACK,	/* zonelist with fallback */
 #ifdef CONFIG_NUMA
 	/*
-	 * The NUMA zonelists are doubled because we need zonelists that
-	 * restrict the allocations to a single node for __GFP_THISNODE.
+	 * NUMA nodes also have local-only zonelists that restrict allocations
+	 * to a single node, for __GFP_THISNODE and for private-node access.
 	 */
 	ZONELIST_NOFALLBACK,	/* zonelist without fallback (__GFP_THISNODE) */
+	ZONELIST_PRIVATE,	/* local private-node access, no fallback */
 #endif
 	MAX_ZONELISTS
 };
diff --git a/mm/mm_init.c b/mm/mm_init.c
index c253d1675f65..27e8251de95d 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -72,6 +72,15 @@ EXPORT_SYMBOL(__zero_page);
 #ifdef CONFIG_DEBUG_MEMORY_INIT
 int __meminitdata mminit_loglevel;
 
+static const char * const zonelist_names[] __initconst = {
+	[ZONELIST_FALLBACK] = "general",
+#ifdef CONFIG_NUMA
+	[ZONELIST_NOFALLBACK] = "thisnode",
+	[ZONELIST_PRIVATE] = "private",
+#endif
+};
+static_assert(ARRAY_SIZE(zonelist_names) == MAX_ZONELISTS);
+
 /* The zonelists are simply reported, validation is manual. */
 void __init mminit_verify_zonelist(void)
 {
@@ -99,8 +108,7 @@ void __init mminit_verify_zonelist(void)
 
 			/* Print information about the zonelist */
 			printk(KERN_DEBUG "mminit::zonelist %s %d:%s = ",
-				listid > 0 ? "thisnode" : "general", nid,
-				zone->name);
+				zonelist_names[listid], nid, zone->name);
 
 			/* Iterate the zonelist */
 			for_each_zone_zonelist(zone, z, zonelist, zoneid)
@@ -2645,7 +2653,6 @@ void __init mm_core_init(void)
 	init_zero_page_pfn();
 
 	/* Initializations relying on SMP setup */
-	BUILD_BUG_ON(MAX_ZONELISTS > 2);
 	build_all_zonelists(NULL);
 	page_alloc_init_cpuhp();
 	alloc_tag_sec_init();
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index c6dea4756ac6..dc9a7e8866b2 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5847,10 +5847,8 @@ static int build_zonerefs_node(pg_data_t *pgdat, struct zoneref *zonerefs)
 	do {
 		zone_type--;
 		zone = pgdat->node_zones + zone_type;
-		if (populated_zone(zone)) {
+		if (populated_zone(zone))
 			zoneref_set_zone(zone, &zonerefs[nr_zones++]);
-			check_highest_zone(zone_type);
-		}
 	} while (zone_type);
 
 	return nr_zones;
@@ -6002,6 +6000,16 @@ static void build_node_zonelist(pg_data_t *pgdat, const nodemask_t *candidates,
 	pr_cont("\n");
 }
 
+static void update_policy_zone(pg_data_t *pgdat)
+{
+	enum zone_type type;
+
+	for (type = 0; type < MAX_NR_ZONES; type++) {
+		if (populated_zone(&pgdat->node_zones[type]))
+			check_highest_zone(type);
+	}
+}
+
 static void build_zonelists(pg_data_t *pgdat)
 {
 	int nid = pgdat->node_id;
@@ -6010,6 +6018,10 @@ static void build_zonelists(pg_data_t *pgdat)
 			    ZONELIST_FALLBACK);
 	build_local_zonelist(pgdat, ZONELIST_NOFALLBACK,
 			     node_state(nid, N_MEMORY_COMMON));
+	build_local_zonelist(pgdat, ZONELIST_PRIVATE,
+			     node_state(nid, N_MEMORY_PRIVATE));
+	if (node_state(nid, N_MEMORY_COMMON))
+		update_policy_zone(pgdat);
 }
 
 #ifdef CONFIG_HAVE_MEMORYLESS_NODES

-- 
2.56.1



