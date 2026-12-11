Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ECE25606BB48
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvVDChcN
Received: by kanga.kvack.org (Postfix)
	id 1AF076B061F; Fri, 11 Dec 2026 02:06:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 160B06B0620; Fri, 11 Dec 2026 02:06:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 027536B0622; Fri, 11 Dec 2026 02:06:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CF6D56B061F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:11 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 39A541206A4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:11 +0000 (UTC)
X-FDA: 85530818142.17.21AA606
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 19846100012
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:09 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AvVDChcN;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972769;
	b=VV394RCYuvG6lf6iPY4p4MiSOJL7iNagr21A4QA3oxN0TacyyZQV6r4hgW8W7rA+9ui2UA
	RQGB2SZNUrrGf+MoFWRTG2E7OywlwgJLPxcddYxGN+hhXHC2xKcunmOCaxHAvHf+Yv3+Uf
	5INGMWy0f0CIv/WOzHkKbbaTRDyHMdI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972769;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YjgsR2zM/+co2s9L1zuCjEyfnSFxM6bKnzKEbiiR73c=;
	b=eU3PCeeLP49zn6b9+CIDTOutQmGy+VsuBtQRaBUl2nY3GhvAx7Xs+DZXYmXWMpq1LZPSpH
	9b1YL4bu7GBFRaKpBC58wlo6TT7LZmCD8kjieoZo5PFEG51GsMkUPuGNgA6GMY2pDLiLLC
	/WxMQzUCNDDYiwUhSnX1hzSPHdU+/EQ=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AvVDChcN;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7B53045F34;
	Fri, 11 Dec 2026 07:06:02 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972762;
	b=vFEZFbz/2Ks1AQ0cm2WPC+IrYvVDz2Yny7gcLUBk3tyAydo90aCwb2xk3XilJB9/NPF7
	 3qP6sG1VoElrWJ1SQUomZx8CNsS71/MqyZjxifcVJLvSgn3jypva53Hsr80Y1wjhY8+UE
	 R86zRdU2Sg4XRrhG/625Xonik5v/GaQgK9GGme5L/qqEeFhseu/EfnbkrHsYtGo5dH0J2
	 vSl7herGAWMLTbRFq3zgVFi/1g5/kvfHS8VqRnMstHDplWisR8gPji71BjL8QFV6v3Rd+
	 tjaFZY45BTPN6pgVObZjvs+uk522pzhQYAlLJQ4EgSUD9Z+H5b4f3YbWz3fcQaRKAfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972762;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YjgsR2zM/+co2s9L1zuCjEyfnSFxM6bKnzKEbiiR73c=;
	b=yd/LVriJWBWo6xBLpYJuOoiV+9pCNyCQXUcC17ZvW5X4PryYEhPllAvvMO/YPA6c5Gp5
	 GGif2zkmERsZum5Lovwk2XdYC/F77uJKU9r0WdFV04rnGwM746L0FuK3NPGxosyrPk9ZQ
	 ekwsi/rC8O88Lo2dmWPSVQcJ4UTS6ad2I0bGo5eE+BZzy5FaiGRCVbd9QSUrpi91UnScB
	 YZEiUgqIc05746M/asNqzMl5XajV9eEMZJxIcIQxtj00YIz13AVuwWan40rdBfIXSmKM9
	 eux1xF8FZKIoPxZo2j59zFuI5agRtoJYl4G9SvGFdHQyUz/Jc1pYDfanFIqZxGd7Xsg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1F3A11F01D41;
	Fri, 11 Dec 2026 07:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972762;
	bh=YjgsR2zM/+co2s9L1zuCjEyfnSFxM6bKnzKEbiiR73c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AvVDChcNLkwqeLfXtTuXolz111Cs/KZ7DkTzHdwOOwpPhh0Sn47wfnDEJXZOrfDD4
	 t6Knn9DUV97sS5NRlKfLruRjG+BBf4BVXD01XgnpoR/zqll84VwAv8RVPS4d1nMncd
	 BTP6L2k7qPQQwmR/utNRblUkbPb+98LD3DQemOfvitfnVarHErIcAVX7j36wtiuEhw
	 oZEbIs4VrkS6yF8Q/ebaWL455CTXnQCmrgb9+3ZR1ry9PrcofLiQ+100lImcje7TfM
	 SqSfnQdB0c4gLJZKnY2EcXU+ceKHSx/mDsHMV2V8jgN+93gyZN4AHqJecVNxBdCr7V
	 LNR+jNN1h+bNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 100115266A;
	Fri, 11 Dec 2026 07:05:29 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:24 -0500
Subject: [PATCH v7 38/65] mm/page_alloc: keep private memory out of reclaim
 reserves
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-38-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=2669;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=Qvx67GKMK7/KaW2BN5pjqhObixpmQTgziuGKlR48vHA=;
 b=JI5ytXgXWIQFpz55mJbC9dN0kh/GFNM8SH5MfhRrq9rB8EO9i8/lvMQHeYuhgyun/wmSq4nno
 9B5ejlwmcReDs4hTSQsCAUskD0dY/lL+3F1RLlaG+mD9aU28/+YHN4O
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 19846100012
X-Rspamd-Server: rspam03
X-Stat-Signature: ihj186gc3xs7ejqcjcafda6cfuag4a71
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796972769-275786
X-HE-Meta: U2FsdGVkX1+etkXdIqkEaPpu8mxw06rhuuhWzKYzmkVaJX3bozStVfwYlOfc02w4eo/W6QY0LwW4FJ/S0ad7ImmKdJ9eRoKSgaVIin4/fCCc8RMb1tohRh/wqLDfP8UNbWcIwPiRJjgrntZUq2vv1sgNDa03ARo+ixbY3Z3/sHhOrCGOiBfrf0au2RjPSBTv7+dmaRG1P+BqjHlmssSxIXkdHfjoRmU+RnpYQFie6RRZ8TcdCNlQOTJFDj5/KvwLZU4nJ7sdh7xQ8obuL4+xwjleGS2UHLelBtLi7IxzoWOUpg02EIR4kqxIPvLNIbLM53MFZ6uCMLLOywIj0n/fGZBcVpsaMC+a/3MegIlAm01Wro7q2in/+PguzMSGs4VTebffr2NHB6+HNJnSLPpI8uZ6Qvhi974CEUvB54jLgR8l75rr8GIsqE0ZlnL0QE55i/N0nIQ/ZavYxoQTrY8zuhlglusZfUXmND1i8sH4//Cx8BD1NeGbDCmYyJ4TwXSHBFkMKtuEPgsM06HrbErvykreyw8bCxsyaqOni/QY3Atbo3lLQDZRobGD74jEi7uhYTMWIFG//H+V+xR8CNKIH4s5iaS+7sbq9RpiopQwElu4kl6Di4J/6v9F/2XXdyo1GdcqE5ARyICqa/N5LsVggB1DNYuQdHRfb0otE0oxTPgeK7XHUFVDfxv6qG6y+LLHsTfbQjgxUL0KN85ZRogKYC/3RQpHZegmlbcEUMiTKxgFssEnsj7Lsok7PeCBFF/zZOGTi90KwvWU4zdgV7SFoHnn5UwvU6oklzEqY4LPekAkg5lvGF68PpdeqKaJesWwVPuhaEZMxlrWGBORD1u2P12KoJ/An1DUdxzdN8eVL+F8Cfs0lk+RWOGGuVgHJjtMtMfF6F7zP/ByGEa3U3KvIO3wgLShpTCNC8u1mQ9VZvg9tKf1YPGy6FjFDd+GUO2wYlJkiAIY35s5KU+28te
 vVg185+W
 WdcpzhHllcFHKch29cX4Zp3R8kgqAify/TIYr7Jxjq+0zC0fWydf2iJpn687LbuDrLMcKkLs7jK4wQenMPtIrM48d2RA5+adcBjdx+yE3oTyHJpmw8xzMwoKlLupx7Eh1YaGUjNI5aejsypwj6sLaYLVT26gZ4UqPLLLCxzOTLjoP8xipYnZ7DeN5NRjyLCjRe4mMW3fJMLY5c5kA4SLCq1y8SQXf21HE4QhKjJtXxSKGMe/s5jnL2m7DelanWtp9e4LmZ7+ASctbWLd+fmMeRk4TW/2lTbUmKrxA3x2CDoZPH5fkdKAOrCJZIS915Hds7WLhBe3dCmPv8sPRKmVelakx4PXSvNByJ/piBEk0cy6ruNnQ6K9sHhYuhCHg3gKhwzpCLJQWcRUaOjLNdvoCrBjcylZ6dVNdt//j6udLyG2X3Bh0fhj/2Z2L32qjjbt8NkZzpTmf4JUvMlufCk4J/g1q6cn4I04XZz573dJ6vxj4PP4n34hzu3f6CpSLpdrQ8o0ep6fL32ROBy79AigEYnSzbJNBJmAOPFGDwqDwNqu0VGdgforWKP1vFvjFzHMwKK4yZeV6ia7FfPUihZiG9t49tAAdOt3xMJgZTSj32YB/c+2aa+cz2Skplhqi9aPts8iESoGvl6WcI5ZhXpmQKnlGOnoshlzV60+EqMZAPPmsDOxcO4M/cYGJPs9MGKTMYycqBaG6VxDHKU4wjWQ1PB2ZDNq+vMcPLOkwqJdKxP5lxcBLVMDG0P8CFvzb49tHc8OGdVa0yKsbm05iZruBEa6FyGxBn9CttS5Q2qcBIhpXEUGPi/gaVpOzp8vidKq7exEM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Private memory cannot serve general system allocations, so it should not
contribute to reserves.

Exclude private capacity from the lowmem denominator and the global
reserve total, so the pages_min budget and the system reserve stay on
common memory. A private node still records its own reserve, which
its per-node dirty limit subtracts.

Zero private zones' watermarks. No kswapd runs for a private node to
restore them, and the pages below the minimum would be unreachable.
With no high watermark, a migratetype fallback never boosts them
either.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/page_alloc.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index a94a619a237e..b7ab5bb7591d 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -6610,6 +6610,8 @@ static void calculate_totalreserve_pages(void)
 	enum zone_type i, j;
 
 	for_each_online_pgdat(pgdat) {
+		/* Only common memory holds the system reserve. */
+		bool common = node_state(pgdat->node_id, N_MEMORY_COMMON);
 
 		pgdat->totalreserve_pages = 0;
 
@@ -6640,7 +6642,8 @@ static void calculate_totalreserve_pages(void)
 
 			pgdat->totalreserve_pages += max;
 
-			reserve_pages += max;
+			if (common)
+				reserve_pages += max;
 		}
 	}
 	totalreserve_pages = reserve_pages;
@@ -6705,9 +6708,13 @@ static void __setup_per_zone_wmarks(void)
 	struct zone *zone;
 	unsigned long flags;
 
-	/* Calculate total number of !ZONE_HIGHMEM and !ZONE_MOVABLE pages */
+	/*
+	 * Calculate total number of !ZONE_HIGHMEM and !ZONE_MOVABLE pages.
+	 * Distribute the global pages_min budget only over common memory.
+	 */
 	for_each_zone(zone) {
-		if (!is_highmem(zone) && zone_idx(zone) != ZONE_MOVABLE)
+		if (!is_highmem(zone) && zone_idx(zone) != ZONE_MOVABLE &&
+		    !node_state(zone_to_nid(zone), N_MEMORY_PRIVATE))
 			lowmem_pages += zone_managed_pages(zone);
 	}
 
@@ -6715,6 +6722,16 @@ static void __setup_per_zone_wmarks(void)
 		u64 tmp;
 
 		spin_lock_irqsave(&zone->lock, flags);
+		/* No kswapd runs for a private node to restore watermarks. */
+		if (node_state(zone_to_nid(zone), N_MEMORY_PRIVATE)) {
+			zone->_watermark[WMARK_MIN] = 0;
+			zone->_watermark[WMARK_LOW] = 0;
+			zone->_watermark[WMARK_HIGH] = 0;
+			zone->_watermark[WMARK_PROMO] = 0;
+			zone->watermark_boost = 0;
+			spin_unlock_irqrestore(&zone->lock, flags);
+			continue;
+		}
 		tmp = (u64)pages_min * zone_managed_pages(zone);
 		tmp = div64_ul(tmp, lowmem_pages);
 		if (is_highmem(zone) || zone_idx(zone) == ZONE_MOVABLE) {

-- 
2.56.1



