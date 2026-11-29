Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DDED606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxWd8Yqc
Received: by kanga.kvack.org (Postfix)
	id 911466B05B2; Sun, 29 Nov 2026 05:13:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C1246B05B3; Sun, 29 Nov 2026 05:13:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7B0056B05D3; Sun, 29 Nov 2026 05:13:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EACCF6B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:13:56 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8B7D81C3D96
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:13:56 +0000 (UTC)
X-FDA: 85487745672.17.7A7226D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id B5B144000E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:13:54 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QxWd8Yqc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947234;
	b=0HuAgB5bhp+dREQMXw2fznoIq/PXsh6VlImVH63rhsPnQ6XlumPfRZxW44wMHayNTnbPth
	8xwGbQEbtkht9wU0YP9mxxOnJLUjN0ZBV9m49v3AQ+MXOcZvTxGxV4a4ZrRwiJklVQwbQ1
	5wqcY9s2dssovh+VT9QlFJxQYxEGsWg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947234;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ODk8dcXrxQGUan4M7eMjOUfEwlPPTn9p2h8blx9eHT4=;
	b=Vv2K1rymADkd2R+SWdLDmurP5LdXnHVH3tlCUHZrlQFkXT/SD0bJzgolln0BwbKBHYas0g
	ehsslDz6EOPGBT6hCzFQEhlvORwAFQzU57TkCT/mvMYs2CwhG1tx3TqvYNWDFshqCSJWae
	7KYnalfHwlj+nSGGbecaXTFJDAGcvWg=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QxWd8Yqc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0249442ABC;
	Sun, 29 Nov 2026 10:13:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A4161F000C1;
	Sun, 29 Nov 2026 10:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947233;
	bh=ODk8dcXrxQGUan4M7eMjOUfEwlPPTn9p2h8blx9eHT4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QxWd8Yqc3je0PzypGQNa0YBDiVMUtYNI2dGPQ9EEIFlIUW2fJzeXWHKFfyJpN1zbK
	 1S1QxKgjdxrEOiyDJXomhlP/cXt49gX5WmAc05i7NJIpk264kQyw3uGOfL3XwVeVfg
	 TYDTALC9XDrnWS73/9+1Rp5ROZGKq59ZciDLIrn+vA1rHRI6eWJtasynzWP1eu3JGY
	 HZNI5OCH3uPp2ejp41ZDGH9GbtDEWRwwX4saOrEn1v9/sXx2MGz/dUjATE5vlQ0sS/
	 XW7wDLpsjVbYRNte1dOZer5n1GmiRLK8LhzC1Muhun1w/tkHa57jgJQwfJTnINlBBQ
	 sugNc87LLMetA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:53 +0100
Subject: [PATCH 22/32] mm: taint device sections before setting subsections
 valid
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-22-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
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
 h=from:subject:message-id; bh=mRlZsNaB7GhNH3hmDRgaFMHfryjTJWgnRm9cfsPwrBQ=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+oW7xXbsOvSVK+6oHf7ePelX/6cLa8nzGRV9GJ3e
 GzGB45fHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEykU4+RYV3wCzuzzpNLpvjy
 f+xRfhC34sWJvWyck3IvnPNPvvdtLQsjw+oDfp7xOzqZPjI/SFJMSjfPM+Eo7L7xQM954cfetYa
 1vAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: B5B144000E
X-Stat-Signature: m5tg7dkdzzn74eyyhjyroifso8k59rga
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795947234-791585
X-HE-Meta: U2FsdGVkX18e7bCl+Ztyu+sOD1r70T5q2CfXrujhqt1LdsqnSDFzZ4+JuTwfW+Ml+TeVHLgo+ufwMBE+UlWRP8TlrAsV2YYL5C/cj54tk2S6BW1Q0TJB0Rtpk7gw5CTDDpuoD1cyVb8n/ne662JWw2bviNdLL7omM6cMbD42Fv9S0iYcxWH/cqYQ3SY5TCbpiyhVH/lyxLNwbAqLz6dbhWhzW4gP4XCDloUIw1prl7Q2yn97YIPumC+fAu8GpdutL51hEFshge2NL0db9lkpuNKoL3bdAnUhIL4LfR3UeBcTpMaHynmGR+D9yL+uPTV+djbRkCvYoKKeVeKYKiuPXcz2jBCs6IuBPL96DnP3NnrVd/iXBTydbZlSkVetQi4AXRTe3Q5JGt2+d0t76/CZj1GcjrZH3wszgakFsbJkAwhdRxzi8h4hpLqiYEGPyBJDzqAPL4MuD+Ul+l1niXhJ0qAMkZBXFjSfoZfBZqYVXpcq+bN6FyYBSgWL+qKpfG6wRuSUsoGnQ8DJBQ50OYp4HzvsTIe/jxVfJUN1vSUFi0lpSbZNSx1SPEe7wFRaesb9fenaFMOgd3OLwfmh+WdebqwwTD5FGc6/qpTfcz2eoocQQrjYwpUM3ss2Q3ZZ7wYJGekUxVlECnPCV9J+LZz5CM8AtzxVHkSgBPPf9LSq8cTpNf3qFr4dIzrMxaBMp9Ii8PaguBE/PBewK7V/q3NSKLwGHfDKSlmajlRoJp8NVr4ypWbG/+HAkZLVvpVRggen4ePGHEOgrUDzWXOu/AftTtcPouhccI7juzmrkOzfXkOqT0VDJ3qF+JJ28bLcALzU5qISlC7OGZXELMfQHJksZ5V6Ia9+aUW5YVtWpfR2f/SLssRbszZ1HO+2avQRXHnAtr2gtC49n0haj4ZO69L/30mca4NqoBUhQBTc9/7LoKsG8bpoUDYRt5LyoeNGP5rF0X81oWWhaFQ3d1Q4hl6
 FfO/0Ync
 uhiYrWCeFut2U6TQDTB672kxtZHIpfOcEerDri1xv2nwHxw758sVpz8ebIHZjdwJIdip+CLZ+ymb8r9zjKIKAE/QsNFRdCBXMSn+sFi8NIp8i26ZSvBJQt86wCZkYGT/vQSVtRCO3ccslMQCzh82Yeas81uy8Y4xgWWD7mTOThiZcsu/4zYfGr40+dVXjDHPt8QboSqwaZCRrt98RwWNgxPfo6uaM/8r9NGjnAK1pvE92CNa7devrbfT6teYm4T1hJcCiAYnEiT9iU0o88FgzNemxq+5nW7SKT1rChEVGynjZE1ESAk+SfUSmBPa74dmb+tim0MdmBskGQZdvJtyT1riT5rnnrwiBsQOqHLPhlkvr8YKr74hepSuybIL59ORQRnluJvIDDVDyHAMmiDxnImXec/pPHR/g+G9E0d9Zyeq8RQvQ6o3ykVCAyf4/TKpzmSqa9YNE/XhOhwgk2EUgXzKmxzAmJR5Ztioh94yt69zh2WZfb8fP4e4G9QePqo//dhbBf1puCq7OXkmkZwQNezeT7/F3zPwP7eNvUF3H3Jfd5ac=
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
index 41fcdc04e5404..21e241823e22d 100644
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


