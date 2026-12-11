Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E27D8606A338
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 07:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPra9K1f
Received: by kanga.kvack.org (Postfix)
	id AD8366B0647; Fri, 11 Dec 2026 02:06:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A61646B0649; Fri, 11 Dec 2026 02:06:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DB3D6B064A; Fri, 11 Dec 2026 02:06:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5E2E66B0647
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:06:36 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CB985A09DC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:34 +0000 (UTC)
X-FDA: 85530819108.22.5362A0F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id C0AE640013
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:06:32 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kPra9K1f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796972792;
	b=Up+qCHeec+TWxY/4gXlpxAo4I6fadtSJQH4YUFaXd6yBlGNgnJ6oNglCDu0gPXaAgU2d9q
	GpNDDsc5lEsii7XMMtmT51A6F213HqVipYuUXfU2dtbQgsnYbHAM0rVCVMKE1N5UmHqUlQ
	rPy/8Jd+OLBdW6GHqkEKk1WY5KX6qV4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796972792;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SSaCKLxjTISEXSIid4jd8Dau/u++6Hd93+JWdIxWk9Y=;
	b=buRXUILJ8tqOZY1igd6xRkLBY6vTnyRzhGSPzS1HjnHdhPC/GHtBoUAU2CSCwk+EGKsv7m
	rUwVXQVHu2VuaRNVbDZ19t0RpB7RXzv55iI7pT/Z99zyCPkA+swRkJAq9mz4pByEKFXvN9
	l0Ga5rsre2Z9lP2db61xoC6asMvoGWg=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kPra9K1f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of devnull+gourry.gourry.net@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+gourry.gourry.net@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 47688612A6;
	Fri, 11 Dec 2026 07:06:32 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972792;
	b=FsK3EfkRdp6dyxbmh1VgJdkCmtNCj5Cqz3+iHwh4Oxr3XL4PqeW5GV9gXNLVf7oV776s
	 2IC6vJKNrznqr69CoWa1iR7BegHHtLX5zUI+lpgtNe9zBWZ5QiE40or9fuaI56hENgsbM
	 DZRmhagiZnJoB8k3+9oc45QgXoKwJ0tq87pifGe4888k605Pd+A+LsICHsKoWuANKnejp
	 jVn+QYHtuamkXvIH5GcUC2Srz7UCL/+HrtvLo6GRsr+5Bz9uN80IfeHVE8Wm0gI4i5gO4
	 dd7wd0d4BKC42EphACgDizdd8ZAqxFAatUGM//fJ72nZOtbIr2K0L3Zq73p9ASITOKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972792;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SSaCKLxjTISEXSIid4jd8Dau/u++6Hd93+JWdIxWk9Y=;
	b=zaCejcu9N8GMOwSYhEf5lyw7BhjuFQm8I6MIKe0EICnkBe7PeVr9rlSxsrtZfAqbIeHj
	 JQAWPkJUJBu3kYPGu8qG4iK+LLF+DB2Aaz9NbQXYI6qHZa2kiorjbERYiYmOyuNa8O1P2
	 FyOnUjFmTJQNuy+cLEBgnKpitTbr1k3t9vNVQJ+fFoQOLf8erkAQRHYAilgCi/LiQUg7u
	 fO7RnH5davu6mgwbLaGLU0zqe4iK7MY7b2I2ktS+6lEp/tpp84aVc6XV5WLhxAyUNooEA
	 fbhNyb5tUxJD3rg0o95nfvnkXfDh8zw/CFH5yxYGSGtl1GueEbg/BvdcQ0F8b5kmQdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 56FDA1F0181B;
	Fri, 11 Dec 2026 07:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972791;
	bh=SSaCKLxjTISEXSIid4jd8Dau/u++6Hd93+JWdIxWk9Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kPra9K1fGjpkj1BoUKG2s7RYHQvo0fPiip6A4gNSLG0a9O3PWq1rTEXtBLipEXjwA
	 12sfRzTxL8094xmMILEqFZ6W6OCN7okjPth+ofb0iCH3F4V10F7j4Jp00rXxDiMBkK
	 0FGMV2f+vnbBMj31cMhekcpZEkjA5UWTdp4PmPv15dVDbxFj9Hcs4oUktidFodufWI
	 ZL5vkhXDxMn7pGDwg0WogOBjXXjzls2lphSPSP/4N43wh6fEPWNz5BRKQreOIi9HJf
	 pks8KcKUhQ+FKIQ/vnzDBEOTVbowxPTSOiJ1W94UFwI53Uwi1yfMcgxDkfewgeVZFx
	 btlVgJD8RxPAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0CDD15269F;
	Fri, 11 Dec 2026 07:05:32 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:38 -0500
Subject: [PATCH v7 52/65] mm/page_alloc: give reclaim-capable private nodes
 watermarks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-52-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=3143;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=JTClHhcZ8IitUMCjD2WFS3/y1Y9NxWOOOpXifzfdnWg=;
 b=R79biW9Km3E/f5/4H70yns8myxtoVrD3UxXnm9FkzYXN43BOYlSA1KpqDXERWrgqwQ2WeE9F8
 3nymr5I17UiAUfGN2y3hTM+/2bkzikaWqeX3bFFW2h/FA0+Ics0rTme
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit
X-Stat-Signature: uux35izuypjif4uqgjzsfc99xfpezgwn
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C0AE640013
X-HE-Tag: 1796972792-448549
X-HE-Meta: U2FsdGVkX19a9AKAvZJnyZ/kZd2IGNI2cdWd1QzRoeHwJkvPcWBv2u/3XZfQKYqT3iIc09sRXvNv0CtZj9/WRa3yxcPOjx1CSwKA9xqftWMVCrGHQP7zHX3zBb2LYbH8HoP+Gfi3K6fx1o0IlwXOhxnmyTD7DoTG2OD+06xFCuTb52MIXaBSR0dmKOPE2qcA4ybESbBcqragZ0u6pJGA+W32+f+mRluFDyKldcoHPyJmEtDuy8AO/qtWvK8dyQ3Y2QD7t1YUhyRiy0FySyRf0xW81GRC9Mcb5GbCXHY3tr8mNG14/P0YJHWkjf58ada3yKXZ4kvXqHG5+GMAw6qy4EkTdd41T4y3cJXPcA+EN1uYQQcgIgxmCIKtbtBKFqbmBkxg/ceShc6bs2q+na2my9Q/qbKjkA0Jm3cnlb5bIRRkNp8CGict64NLrYrVvHui3Jua5GVM4ufQUpmhYN70tX3VLLzGPruovtpox5KfNpF4aDwlspXhM10Yvva+rGMFdB8RG5839G7ChYM95wI5z+SYmLte2ABkmynTSSxn7Pfd7Rds8ONM8Yl75jkxYu7SfBVC+qL02XFN+YLf9wyGsBVLzeFtGhX94tGAN6sjFehssekafPpSSErLhxlw872jYcunXGVT9ivfL4Y2zKe37D4r6ypORDSlsC6NRprYhiGvafgoT0R8dWBFjr2IYINbM3J9OvBjAO9P8A23LDkoNX3IoWHrAFRWxAgZfWVlFhzyHqZaqQqdiqe0wqkxQjCritzbxpbzjmR9LQzLzTK2fDKuQZlY5hS9U57J85DADS/o1bVBl0iPVuBwLFwrgvdWwJ89Fv5MFx3ZY+sZdOzXDEtiUu2qnqAU55bC79tn8cbeea5l4WF2sDOf8neKd51OgrVGhC7FhlFSOdVI95ykOvg6DUbxkWkReqGy8LadudxkFfXhoASoDajP01iPUadK9OnC8SRcb0b9T/pA9R/
 nRFLV8Q/
 kZAYKZaiH4JFJFGygLVmndjEqe5Sgo8QnpOZG8TSLLN/qxTCYE9PYfP08c0GBqjJ7jblgpBOAjNvtdXtMevKoPnj9BQFtWkbhHBBBb2C8RbZBU8+U9MFsHT/Z8BuMQjyISniMDx7CjRLOP+uGj729ZcNfJbWswt5UNFPDpJ7B3vIKL3Qu6JA8HqdORgxY77mDrT4FK5l0LvI01UFAUCBS4Co5Tnzq7lFiOjy+zXAyewz2fw6Gr/6QOdTTlFNVG28Rk+QjeLk/4YWsfNtCqJYQSit1ZifbUNJgEE5lXvD3NqoplKm/CQy3gYGPi7PYTZQnDUKEXwSvIzbBI/cQCyLY0XFbIPYV+8k+Jlfjzb/Kh9IO8Fn3qmk/LPwJM1Z0bcFGIDOOQ+y3dhHm29Lfs4o1mbCfqWnJ6S6tv//u/97Ze4Jjt7VyJb29T/baHzQwp9O0DZA0IEurSwP3e9lDaXn9es+WgBgpVhRjxVQgqvHYmzEx+yv2lKRD/pWBAQUrtQmmCBaW14vh3VyAOVpP9z92E53c3+pFeeM7nppnjRg6l494d5YCQFo/2fW2vchIcwBuyb6ynQMc3Y3UyxV402DS5J64KbDYbGb43eHj0qLoUpbokiMpdlKo5DZvT1wV0h0puHJhthy0WghyZOnEx7KJJLbl7WArhazhFOiZ2pjcPMqX96PzYavkhL2Ie+7kxSaiRiVOJQWcGwRl78KFZoMxTHBIK1IzsJISeBDrWceTaYZ3qtr/9RMqf8zTHcyRdsMOiXyqnZ6KtQqeNnyvZuV1E/Eqxq1LsDeNHy91+t5o3MogenOGU3iMaFtAOebJqgqCg64N
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Gregory Price (Meta)" <gourry@gourry.net>

Private zones have zero watermarks, because no kswapd ran to restore
them. Private nodes that permit reclaim now run kswapd, so give their
zones low and high watermarks again, as kswapd thresholds.

Their minimum watermark stays 0, because private memory holds no
emergency reserve.

A non-zero minimum would only be a band that private __GFP_HIGH or
realtime requests could dip into, and it would throttle direct reclaim
on a private ZONE_NORMAL node to protect a reserve that no one can use.

Private nodes without N_MEMORY_RECLAIM keep zero watermarks.

Leave private zones out of si_mem_available()'s low watermark sum,
which bounds the common page cache and slab that must stay.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/page_alloc.c | 15 +++++++++++----
 mm/show_mem.c   |  7 +++++--
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index a70fe2961d21..a092b719bb70 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -6809,7 +6809,7 @@ static void __setup_per_zone_wmarks(void)
 	 */
 	for_each_zone(zone) {
 		if (!is_highmem(zone) && zone_idx(zone) != ZONE_MOVABLE &&
-		    !node_state(zone_to_nid(zone), N_MEMORY_PRIVATE))
+		    node_state(zone_to_nid(zone), N_MEMORY_COMMON))
 			lowmem_pages += zone_managed_pages(zone);
 	}
 
@@ -6817,8 +6817,8 @@ static void __setup_per_zone_wmarks(void)
 		u64 tmp;
 
 		spin_lock_irqsave(&zone->lock, flags);
-		/* No kswapd runs for a private node to restore watermarks. */
-		if (node_state(zone_to_nid(zone), N_MEMORY_PRIVATE)) {
+		/* Nodes that reclaim does not serve carry no watermarks. */
+		if (!node_state(zone_to_nid(zone), N_MEMORY_RECLAIM)) {
 			zone->_watermark[WMARK_MIN] = 0;
 			zone->_watermark[WMARK_LOW] = 0;
 			zone->_watermark[WMARK_HIGH] = 0;
@@ -6829,7 +6829,14 @@ static void __setup_per_zone_wmarks(void)
 		}
 		tmp = (u64)pages_min * zone_managed_pages(zone);
 		tmp = div64_ul(tmp, lowmem_pages);
-		if (is_highmem(zone) || zone_idx(zone) == ZONE_MOVABLE) {
+		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON)) {
+			/*
+			 * Private memory holds no emergency reserve: only
+			 * private requests reach it, and they are denied
+			 * reserves. LOW and HIGH remain as kswapd thresholds.
+			 */
+			zone->_watermark[WMARK_MIN] = 0;
+		} else if (is_highmem(zone) || zone_idx(zone) == ZONE_MOVABLE) {
 			/*
 			 * __GFP_HIGH and PF_MEMALLOC allocations usually don't
 			 * need highmem and movable zones pages, so cap pages_min
diff --git a/mm/show_mem.c b/mm/show_mem.c
index 1ff750df3df3..218877a0dbf1 100644
--- a/mm/show_mem.c
+++ b/mm/show_mem.c
@@ -56,8 +56,11 @@ long si_mem_available(void)
 	unsigned long reclaimable;
 	struct zone *zone;
 
-	for_each_zone(zone)
-		wmark_low += low_wmark_pages(zone);
+	/* Only common zones bound the page cache and slab that must stay. */
+	for_each_zone(zone) {
+		if (node_state(zone_to_nid(zone), N_MEMORY_COMMON))
+			wmark_low += low_wmark_pages(zone);
+	}
 
 	/*
 	 * Estimate the amount of memory available for userspace allocations,

-- 
2.56.1



