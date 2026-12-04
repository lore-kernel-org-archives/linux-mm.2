Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0C77606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JnlEGH4D
Received: by kanga.kvack.org (Postfix)
	id B0A8E6B05D6; Fri,  4 Dec 2026 07:57:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC26B6B05D7; Fri,  4 Dec 2026 07:57:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D0896B05D8; Fri,  4 Dec 2026 07:57:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1C5B56B05D6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:57:13 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8CF3B140385
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:57:12 +0000 (UTC)
X-FDA: 85506301104.29.B8B97F2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id A395E140009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:57:10 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JnlEGH4D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796389030;
	b=ocOczlr6ecC/flyFEPqEp6VQckP4MpZuS2XvznQ3Fax/OKRRDiDG2VQB6DvMQqeY2TQw8L
	+Gpayfg/qf4lVMuplghQ1wOXqkVyDrjue4eg8vhIXbCIf4Rg+dUP6R0uv0vHfTZ66B7Pqg
	EStssBewW1Wi1j5NtGeFM3jOl1AIxhk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796389030;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=plrzyaNpd7VDWFjwNZ95M4BziCNJT9rP9TZJSx3y7Gg=;
	b=RzQ+ePZBRXF18uU5ffRp9H01RJAebVVlweRS/EdZprwCvvZwjpGN5sDhE2jap0Jtv8yZwE
	6bcs0T0KnrfYDAq6gkkofEw55x3E6Zw+7N0xqatHyn33O2RRtYcoCaFVaEkzsVHUAbf46r
	p09HuCqiee4FuXPU6OoFpaHEuU6CsmA=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JnlEGH4D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D38FE4442A;
	Fri,  4 Dec 2026 12:57:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24D5B1F00A0C;
	Fri,  4 Dec 2026 12:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389029;
	bh=plrzyaNpd7VDWFjwNZ95M4BziCNJT9rP9TZJSx3y7Gg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JnlEGH4DQyeYYlAzT2w+DpxlPpT9aR2R0yXkue278ot4ql23rm/6xXn64QXWgYsAW
	 J2g747ZvXRDoxluh3h/gX/AN0sFjwmemT9oaEaW/4uOeSTejcekHg1HeTt98/fvD1y
	 He26G4VOzT2qIYvetEQSgXaikqVl1o7J5+BuSFdy9tj5vscofuMdaR7RCv0tA48sYO
	 O3LgDoacqMZDjS0Xqd4ZfecXNKnK3wGkYS6CyH3IqmU09XF3Af1iKLUO4OdmmejbtB
	 R2arnt2S29NZK/Z6Zlt6YECf1ByLc3Wsq8YLFDG2sb2z9Oq5W79XQ7dI8AhGaWfVeC
	 T93KxbgXuRYfQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:13 +0100
Subject: [PATCH v2 22/31] mm: taint device sections before setting
 subsections valid
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-22-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5995; i=david@kernel.org;
 h=from:subject:message-id; bh=GjCfl5kU3nOmEMC/i2VWb84HxnTPAhE3Wa1J3LpVxmU=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtjPE8yq9W53zZ/3CdbfX5KV2CJ6c/e+SDFtnTOOES
 /lGml4FHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEzkDicjw4d7jJe+zDh0a9K1
 MHYZO+dTPatuTTU47CotcD/1Kuv+tzMZ/gqw/VnhXVlk2SKa0xp1RfX9gy7G7m+z3Wakv1zuJ1O
 6hBsA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 5q8fdyxd1x1s5akfetgyew7yyxnk3mra
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A395E140009
X-HE-Tag: 1796389030-17837
X-HE-Meta: U2FsdGVkX19wDgbdXu3OfhcyJZXMp5d+MldJ0AGqUJYJzCNFmhyFTqCJhTYiNVjXRDiMonNoTHmgr4c/Gyb7AT0dVZtp10xfMd+f5D9ZVuJ0SBNw1p/+dWXxSN6L5ske95ix6f4JykXkxmntI1uidbrbs1jxGpjY8dx31bTYtwDcyb4R1QgJVTrrqmFUbngRp/TOGNINQ3KU3ey3t1If1r4ZmkeqO0BAIE8CtqdVmjMCbXoPwwiLpOkyjr/je3aHuqAel+Pq4dYUpPwfMVs2qqccQmcaSH7NU2R9uk8mh6J1cEKA/inBlKyVBwcc69nQJE/Cr7fl0otfA/w0Gimjh0nHFA8mTCLlSfoJ95WNWY2eVLTI9pTCAfgAZn/v2R6aYFeV6SlrP/3HvYqUVytbIrYsnekKNT2awRvRsocQNmsAqWNhiB3Z4la2dtgGAu+9ILMMWeICfUvSftKsix7/aMzc/Xg+1riekc5Yw226S5hoqw/mAoacttHPay9+Bl0zOya6Cw90/L1ugO+auhTsidtmYtQ9wmTHq0DgRm5NM/4PJwd8xNRHwWkWrc4Ppi/6wlj/dp/8lufkyJqRqu0atHZucA8qmGNrkaH5ZbXAGveEmHa0zYIimlONDn/ohI+Eaez2xdSEWMzaXcTvOn0aHhI2mpJ2jHfX0QxNdKWFboXbRdQAYHG6QqpkEY3kxBkwUmWL3b3GJJiz0d2/4UOUmWEY6gIzFBFcS2igESC8j2RcqOtCROPGOgq4QbDFiWxJVOUvALJCMYcVdQFn8umafhpq6AoII2J2BvbpYjs84+b4GYIFAqfN51mJxIyhU8x4LddvntI3DtjTIncYKh1LdAjdOCrIeVpnm6yzHfz6SxjiEe5CHbJnFSRM47ZS3OVmJiaTH+Ln0zH1+RSVzTdvqHpYjtMgTVGDGES1xZBJ6zL6F+FxRt594ECwD7xV+LuAtYvCu04Vx6ETyvd7iO0
 ADi0xC5l
 I6IBanWSoEQa62fUhPLzgyJz2Eo8ca3mEaZSmpemH7olbACYIJAgUvX+YOy1iR84B0dk4OdIoHJr6wNY69/RUsdj+9ZF/XNM9G7CNn0kgfNxz4lYI9ijamK44ARH+WYy7Q1EQKjRGJm+ROkh2pIZsedHqkdyRhOfopkNmCPr/J9da0e8bm9Xw1qLngaLyPzHjgN0hGanG5t51g/4QvtEVLngeGssfQ1mNPCq2bGdnFhDBoeqwDTgthZj3ZXBn5Nh+cDa/DqpJEFbF5PNe2ey5z9IRuYM2xw/OGJb0bioXhV25Xrc83KfSMeeqMGvmuwfHm5dyUVaxIn4Tz+6WXKIdDKUt52+sEBQucRFNh5DHnfjqEDG1KQOiHjUfGJ12fa8TsxQnNGfXxQTsyaEEmDH7zywPIiozRmLj20y332iqXrWxXHhBr04DsSSJfZRdcGQ1y+AaAmbIvOzevgIadnH4vUz+5qt38Swc/L56xLB8QBlHx6bCzDjjgCZf47Gw/Ad9GiPwtWihCFZKI8acaBoW8oW9dUZEo3Wmlk/fcwFzBzxQ2bY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adding ZONE_DEVICE memory to an online section can make the new
subsections valid before the section is tainted.

Consequently, a concurrent pfn_to_online_page() can return an
uninitialized device page, triggering a BUG with CONFIG_DEBUG_VM.

Let's fix it by tainting the section in fill_subsection_map() before
setting the validity bits. Pair the write barrier with test_bit_acquire()
in pfn_to_online_page() by introducing a new pfn_section_valid_acquire().

This has low urgency, as it requires racing with hotplug of ZONE_DEVICE
memory, which is privileged.

Fixes: 1f90a3477df3 ("mm: teach pfn_to_online_page() about ZONE_DEVICE section collisions")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/linux/mmzone.h |  9 +++++++++
 mm/memory_hotplug.c    | 34 +++++++---------------------------
 mm/sparse-vmemmap.c    | 39 +++++++++++++++++++++++++++++----------
 3 files changed, 45 insertions(+), 37 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 6442e662aa4f4..8cbe7e28040a5 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -2235,6 +2235,15 @@ static inline int pfn_section_valid(struct mem_section *ms, unsigned long pfn)
 	return usage ? test_bit(idx, usage->subsection_map) : 0;
 }
 
+static inline int pfn_section_valid_acquire(struct mem_section *ms,
+		unsigned long pfn)
+{
+	const int idx = subsection_map_index(pfn);
+	struct mem_section_usage *usage = READ_ONCE(ms->usage);
+
+	return usage ? test_bit_acquire(idx, usage->subsection_map) : 0;
+}
+
 static inline bool pfn_section_first_valid(struct mem_section *ms, unsigned long *pfn)
 {
 	struct mem_section_usage *usage = READ_ONCE(ms->usage);
diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index a156de90236c1..2db2df0e70fe0 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -353,7 +353,13 @@ struct page *pfn_to_online_page(unsigned long pfn)
 	if (!online_section(ms))
 		return NULL;
 
-	if (!pfn_section_valid(ms, pfn))
+	/*
+	 * ZONE_DEVICE subsections in an online section can only become valid
+	 * after the corresponding pgmap was registered and the sections were
+	 * tainted. Look at the subsection first. The acquire pairs with
+	 * smp_wmb() in section_taint_zone_device().
+	 */
+	if (!pfn_section_valid_acquire(ms, pfn))
 		return NULL;
 
 	if (!online_device_section(ms))
@@ -713,19 +719,6 @@ static void __meminit resize_pgdat_range(struct pglist_data *pgdat, unsigned lon
 
 }
 
-#ifdef CONFIG_ZONE_DEVICE
-static void section_taint_zone_device(unsigned long pfn)
-{
-	struct mem_section *ms = __pfn_to_section(pfn);
-
-	ms->section_mem_map |= SECTION_TAINT_ZONE_DEVICE;
-}
-#else
-static inline void section_taint_zone_device(unsigned long pfn)
-{
-}
-#endif
-
 /*
  * Associate the pfn range with the given zone, initializing the memmaps
  * and resizing the pgdat/zone data to span the added pages. After this
@@ -748,19 +741,6 @@ void move_pfn_range_to_zone(struct zone *zone, unsigned long start_pfn,
 	resize_zone_range(zone, start_pfn, nr_pages);
 	resize_pgdat_range(pgdat, start_pfn, nr_pages);
 
-	/*
-	 * Subsection population requires care in pfn_to_online_page().
-	 * Set the taint to enable the slow path detection of
-	 * ZONE_DEVICE pages in an otherwise  ZONE_{NORMAL,MOVABLE}
-	 * section.
-	 */
-	if (zone_is_zone_device(zone)) {
-		if (!IS_ALIGNED(start_pfn, PAGES_PER_SECTION))
-			section_taint_zone_device(start_pfn);
-		if (!IS_ALIGNED(start_pfn + nr_pages, PAGES_PER_SECTION))
-			section_taint_zone_device(start_pfn + nr_pages);
-	}
-
 	/*
 	 * TODO now we have a visible range of pages which are not associated
 	 * with their zone properly. Not nice but set_pfnblock_migratetype()
diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 5d7e982f94d0a..643d9d1bfa39f 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -629,26 +629,45 @@ static bool is_subsection_map_empty(struct mem_section *ms)
 			    SUBSECTIONS_PER_SECTION);
 }
 
-static int fill_subsection_map(unsigned long pfn, unsigned long nr_pages)
+#ifdef CONFIG_ZONE_DEVICE
+static void section_taint_zone_device(struct mem_section *ms,
+		struct dev_pagemap *pgmap, unsigned long nr_pages)
+{
+	if (!pgmap || nr_pages == PAGES_PER_SECTION)
+		return;
+
+	ms->section_mem_map |= SECTION_TAINT_ZONE_DEVICE;
+	/* Pairs with pfn_section_valid_acquire() in pfn_to_online_page(). */
+	smp_wmb();
+}
+#else
+static void section_taint_zone_device(struct mem_section *ms,
+		struct dev_pagemap *pgmap, unsigned long nr_pages)
+{
+}
+#endif
+
+static int fill_subsection_map(unsigned long pfn, unsigned long nr_pages,
+		struct dev_pagemap *pgmap)
 {
 	struct mem_section *ms = __pfn_to_section(pfn);
 	DECLARE_BITMAP(map, SUBSECTIONS_PER_SECTION) = { 0 };
 	unsigned long *subsection_map;
-	int rc = 0;
 
 	subsection_mask_set(map, pfn, nr_pages);
 
 	subsection_map = &ms->usage->subsection_map[0];
 
 	if (bitmap_empty(map, SUBSECTIONS_PER_SECTION))
-		rc = -EINVAL;
-	else if (bitmap_intersects(map, subsection_map, SUBSECTIONS_PER_SECTION))
-		rc = -EEXIST;
-	else
-		bitmap_or(subsection_map, map, subsection_map,
-				SUBSECTIONS_PER_SECTION);
+		return -EINVAL;
+	if (bitmap_intersects(map, subsection_map, SUBSECTIONS_PER_SECTION))
+		return -EEXIST;
+
+	/* Taint the sections before marking the subsection map valid. */
+	section_taint_zone_device(ms, pgmap, nr_pages);
+	bitmap_or(subsection_map, map, subsection_map, SUBSECTIONS_PER_SECTION);
 
-	return rc;
+	return 0;
 }
 
 /*
@@ -733,7 +752,7 @@ static struct page * __meminit section_activate(int nid, unsigned long pfn,
 		ms->usage = usage;
 	}
 
-	rc = fill_subsection_map(pfn, nr_pages);
+	rc = fill_subsection_map(pfn, nr_pages, pgmap);
 	if (rc) {
 		if (usage)
 			ms->usage = NULL;

-- 
2.56.1


