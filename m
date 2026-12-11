Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A202606A336
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVCR0vpT
Received: by kanga.kvack.org (Postfix)
	id 336F06B0657; Fri, 11 Dec 2026 02:06:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E7A26B0659; Fri, 11 Dec 2026 02:06:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1618E6B065A; Fri, 11 Dec 2026 02:06:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D69F36B0657
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:46 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5B7B4160923
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:46 +0000 (UTC)
X-FDA: 85530819612.20.4AB1000
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 65F96100011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:44 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bVCR0vpT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796972804;
	b=Rv6Hj9RF96F9Y4GpbjwgOXFQFOZnjLCnB1If3YmQTAkNTCH4V4RIUbBqK/wkOPCYPOUAmm
	1A3+EimEyyWs810YFIHQnTey1m3GPMRxIjHccWxokCzS1yEsEtUUAzIO1hftanbHPMVQxk
	jkJg7Si4X2TRZHImanT1FMdIUVh5DPI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972804;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2YBIDE1rHVSbtgmg32ERNgLtEQj+9vqayYE1m62mJ4Y=;
	b=gc0J93CA6E2Gq3fVwBl6D4o48blO28IuPGZ5j3atbKl34yNyNNaRfAOAp5TcfsSgbvd56d
	D8m36goJ54KeF3Mhk5JrPWKnISMO2yMT2IpxqqqtPkU1GCAz1NYu3ImXLZiHdhG4rFfYcC
	Gqj4Jc369djqYDurwnW4zqg469JZsLk=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bVCR0vpT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB17D45884;
	Fri, 11 Dec 2026 07:06:35 +0000 (UTC)
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D871B1F00A07;
	Fri, 11 Dec 2026 07:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972795;
	bh=2YBIDE1rHVSbtgmg32ERNgLtEQj+9vqayYE1m62mJ4Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bVCR0vpTF7RTZ40zVnUT/m7Ae/BIZN+uuqdXNEUUXJvg4f2kLYdbMUtv/uCtJ+lP5
	 Qy4U9p+1gx439sITE1GFE/XrUeIP6W00PwVrucg+POljkbG1wf8FGGjnI3FS+XNnh4
	 8AaSW4aTqby+UzJYg3DbEgDHlFcW+1Vj4E4/OpOD9+Hoh3NNVcjrYMbIf9REydbU7U
	 z5+OfpST5JFy0IKhUPKVHwzyKUaQQ86/sande0EH9NXmKDPT6Sq6O3XADTDp25l+ii
	 zqUfzGw7ON1gPYxfD4EOlrE2zfEcMfq1rV8m0wPkG0jLNBC0K6TQu1tDEvvewSKeOS
	 NG55QStP0neGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A98552684;
	Fri, 11 Dec 2026 07:05:30 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:31 -0500
Subject: [PATCH v7 45/65] mm/page_alloc: fall back when a bind policy's
 nodes become private
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-45-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=2717;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=mEITiHLB+F83aE6zb2Ns2lz8BAAOkekiS7FLB5xAH8E=;
 b=KacfUxTS/3+Gb45taM6UEeD+Y5TDH9gdd3Y56qec8pgss2Qho73LD8ltEX7NtQDueq4L23Fjm
 dl+R7N7UJRNAYJRWqydGklGHMgotHl0CBntQrcXN8Y+OHaSTWq/Y3De
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 65F96100011
X-Stat-Signature: z4rw1f7ah3fz647n9rpcr71nnkineucr
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796972804-562432
X-HE-Meta: U2FsdGVkX1+2XabWtQBVTUS8F+b5c9jJL+WSb3Nf+FKEHrIvB5j00dhCljOYMNQsqlbHzpIlGKh6ix2ZvpwDXMx4251dRfj4yA3uiTza7Ppour1q9fuURTrq24SiprntpYGz8XIHRElGwPkTEKQLFho+0acMiE32dX9W1ULmA76w8u+mnOhhqGw/UzVaBlHFa4cuoyx3Ty5Ymvhugo/l4btTuBHM2I/wZZWoNDfpKB56l60OienGutWM62Jizb365AVxTVysl4vyH5Z/ycT4KLZETQKumJruAuSholcc2IELDYhZluAKK1tRcelrOlEd/JpV0sKkWgGk+wz+90CY9OtmIl7u2JhU6GihnKyVVrscqWOE4qctAqwmFd+BOiJuxyWthy3i2TsWa4WNCNGWMnKTpdiXrUu2fkIhCBVRUgC1Hfkk4sXUqa8dnxElQS+2439mcgmKVQuzpz0AGw8kahheJ7n02kb30BNQmSsmiRsvfYV1V0Ztp/q+LWG9I0ymd5KEfzRiuAoN0cbnxvGn3GwnUHJbrEKed8R/iV/h5mPawNSNUg2QrVNbLaUYYwIya3kJtQdo4G+ZfMvr9nHQBEqZA/zvBG+hRcXQjvhOCjH31Jr35falN4mdxmdOgMUA4aIYT/ijbVddkySmV3BaKkTOO2EZD5AVsHahtT86oeeEyHD1Q5JqJ0lm+VHm6BoOuwp39YitPzskDP4OxaQMo9GEJ8oEjHLzn+LSBGa7d3ivgSGAblsQ5rTHKvIOLbobsNpz4YCY+uTv1nYzKFOqnmMAmBlM98FDEjQBAkCn02sKNkyNDLVE7rmiJ7QOp8IjR7q4H5nlP3EzH9OoI0OOn4f5u2bdvLqF5kes17FCbycDzTRbPxQxd6oe/6JrX5Ldqk5GfTO8hH5pYsFzX8HX+WfDvHv8zYj9gnC54lOLF0pN1zHjShcHgqbsO48WG08IUSfRkG5vDS0SJUkniR3
 E/Q4Q/Cz
 GQOuqgBAEuV0F313vKhQh6MwJKsYVIxtAOS74BQwERWqAUqhRWhWwlqfRNwqhJjxOWDzH2GKjySTH2bDmhk+OZVZq0ZPezVBUZd9CmkmunuPm7aNNqRakh+TtFRH6qV2UACK4mCNRI8osuei19F35Sya8aZaHVjqMLdAgfawoFAn6PQfxYtmg9dakD0j5L8gap85elfl5n/kxIM0WoCtSgPU9igBS5yLRVJ1q3OOf/S5VYRYNEbxt5OZPkogXawDxBZRyA5NI6fHsFcMK2E3A+/idB028MD8XahHWrnl/5zjZ22LJY/M3GXzIgry8p+w4H4dsKChMxa1z7CKbxCuA2WtLjR48Np4WKQt/mk9//0wmMrCziy1UMviHs+N6+97yI5liy++cLtzJ9zDP2UoM72/BbUjVTUF3za5ZHakrmKk4oZ4hLOUAS48v/V0WxiEOHY9SVYSq0/jaIlOUQM+6JYqY+0YcFjP0/fnDbvjrm1IGPbPUXrqwUdu+t0sJHQWD4gA4pAscvExE9E9UmKbk2B/ZsgvlmtsWRS/SzQTLimG0cdYregPdXStsiRWO2ua99kpAEbBLVxzCFDlaWswkfZsEVuARTM+uRWo73NTOQ98vkTNrTiqacO3X9UHWk4tGHq6JK5SdnQ+lfiZVxdQ7OvOgkaxQB4hobjpWvX2fKcmT13NrGau5+JuUXcJ0eeguFxqFUgTASFX/WOWikwTxGgWRAkT1B0hlQtidOXsOG+ptPgIQDQ0eEhPEVNERK8D86ZBkmBIeypjvtrynoMAUgk1s2g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Memory hotplug can make a node private after a bind policy naming it
was created. A static bind policy, a shared memory policy, or any bind
policy without cpusets is not rebound when the node's memory is
removed, so it still names the node when the node returns as private
memory.

The common zonelists hold no private node, so a policy naming only such
nodes leaves the allocation no zone to use. The nodemask still
intersects the cpuset, so the ordinary cpuset retry check keeps it.

Result: The fault is retried infinitely without a usable zone.

Let alloc_constraints_unreachable() treat a nodemask that names a private
node like a private request: once no node in the zonelist is in the
nodemask and allowed by the cpuset, drop the nodemask and allocate from
common memory.

(side note: this is a sashiko bug fix, if we decide that this
 kind of common<->private transition should WARN instead, then
 some of these corner conditions can be removed).

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/page_alloc.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 7d8ece0132ed..41d89028826d 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -4746,17 +4746,20 @@ should_reclaim_retry(gfp_t gfp_mask, unsigned order,
 
 /*
  * Whether the slowpath must drop its placement constraints to make progress.
- * A private request is unreachable once no node in its zonelist is in its
- * nodemask and allowed by the cpuset.
+ * For a private zonelist or a nodemask that includes a private node, check
+ * for a zone that the nodemask and cpuset both allow.
  */
 static bool alloc_constraints_unreachable(gfp_t gfp,
 					  const struct alloc_context *ac)
 {
-	bool private_zlist;
+	bool private_zlist, private_node;
 	struct zoneref *z;
 	struct zone *zone;
 
 	private_zlist = ac->alloc_flags & ALLOC_ZONELIST_PRIVATE;
+	private_node = ac->nodemask &&
+		       nodes_intersects(*ac->nodemask,
+					node_states[N_MEMORY_PRIVATE]);
 
 	/*
 	 * It's possible that cpuset's mems_allowed and the nodemask from
@@ -4769,12 +4772,12 @@ static bool alloc_constraints_unreachable(gfp_t gfp,
 	 * when it does not intersect with the cpuset restrictions) or the
 	 * caller can deal with a violated nodemask.
 	 */
-	if (!private_zlist)
+	if (!private_zlist && !private_node)
 		return cpusets_enabled() && ac->nodemask &&
 		       !cpuset_nodemask_valid_mems_allowed(ac->nodemask);
 
 	/* A strict local private request keeps its allocation domain. */
-	if (gfp & __GFP_THISNODE)
+	if (private_zlist && (gfp & __GFP_THISNODE))
 		return false;
 
 	/*

-- 
2.56.1



