Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D7B6606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IxUE507s
Received: by kanga.kvack.org (Postfix)
	id 6BD976B05B3; Wed,  2 Dec 2026 20:22:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66E846B05B8; Wed,  2 Dec 2026 20:22:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 583F26B05B9; Wed,  2 Dec 2026 20:22:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DC4966B05B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:22:34 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4DC02C0562
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:34 +0000 (UTC)
X-FDA: 85500921828.10.9B50625
Received: from mta0.migadu.com (out-35.mta0.migadu.com [91.218.175.35])
	by imf31.hostedemail.com (Postfix) with ESMTP id 36F5220005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:31 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IxUE507s;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.35 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260952;
	b=cNns7m/H5/W4Qrk13wqF9xvjQUC705KB+BFJViNdXkpMRE/SM8xMLMLev9ZLzhQJUGGD01
	eWupRwc787I4y05zReoG8OJNCJ8WTgBT2bZgID33oDb6g0gYKmlAizdzFMjtlUwzezd7pg
	XTDuBg/73WzxSbOcdsBQL7SzeF+lpso=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260952;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=te3MqM94a48ToRFq8uEPtPUSnIeoZdls0eNni3GdKcI=;
	b=JVPIseC+J4u6Rn5m64bFvWuCHBpS6bBa8L6A6Iqj4+T33GlDGGwq2j14+MzD0bxsguK3Y8
	qrAhOoyGe/ovj/YefOg39/Zgd5HdcNCD6bW2tblRajTkJRX9ZJ25lfwUn3ab8MNvhFVoXu
	81h1zGya1PmogAV3VBiyCG3FqiqkD78=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IxUE507s;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.35 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=mefNhuXIKMkefcmrG5n/cGGXwTmdocUL29Ocu+GUD/A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796260950; v=1; x=1796865750;
 b=IxUE507sgqy1rM6cvg8kmB0WdYRMb/xjsI6E4zZm1beH+AoU2R/SXV5p4LtaGUxMBdlzX6v3
 uPlnPCoqgpzpwE6ktqGZ0agiWVsplgUKeU0HSaVHTZ3r2IFLIR1WXDS0cBVXcHrwvg9NKX+VLoo
 nxn+Fwv8SOkvr/ARRuzvNB3Y=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4e8cd89ea699da73;
	Thu, 03 Dec 2026 01:22:30 +0000
X-Mizu-Trace-ID: 4e8cd89ea699da73
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Thu, 03 Dec 2026 09:22:13 +0800
Subject: [PATCH 2/8] mm/vmalloc: extract pcpu_release_va helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vmalloc_cleanup_1-v1-2-6ebde19040f4@linux.dev>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Rspam-User:
X-Rspamd-Queue-Id: 36F5220005
X-Stat-Signature: 3o6xwsinf5rhtwhycm45p1gjjm4uq7g6
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796260951-30138
X-HE-Meta: U2FsdGVkX19riegQuHjdl5SV8adfl9BXeeJA/slHfJ6p6zTsQZeX4YOpCWUbzG+ojmq7A+kQn/D1rsLg23FlMaOHTJ42wCc9wF8lqPmNOiAzQIxmxNJKv8kmLQaQQRW7K/URFvl/07x1FWKwXpU6m87dR1hPAtBRnmSGsY3D6iYLzAKVWdZ6b+eL7Ik6E+BCSnTjEjK8RDjOjqxYH+qiOoj2GTABadKb4wx1t/Uu3lxF1hQYSuX3g5lI51u60N9UKkn4JJk36cmTnSrtzxfNd8oC7RewJG7++J00Jc87Fd2c47cL9wxfFKzE1PDaMQDHb2IxvV5k740JKlf4V07wW8Dx1JIavKOGmXMHXJn4JuybqeqZR95c0tVmQb1datFTlZFas5AkUqylbsvwGMqlyAduI3L2zSd/kDNBhgtWohr2DxWPgKPOT1yNdMGU6N6g3UAgwsMZBgLlRee92MZlcRQFHnEdQDBirdoALMHWyLb1h9aMLcwiuMnDK/GUo4BbBaLYNZ1ywrs6KWGApFipt5qnR4/vc3DH+6tZwTq1PbaZfLitoPyIE6LpJwP2RGMfrVPsr8j6vWVpdNf6AaMkpMjiz+jQOUC2n9jFhbB2a8WyghZyaohsgKPhlP1/kVy0TsT58TvYvY1OfH6hDziftxAEakz1o3d2nF5FRUuOCadsorlM1CGrxGupj0qONV0cwlwPvFbVga10Qbbv5iC3avEoDN71F4Fn53spXLb4R1xJ8HLyhRr3XzfqK7IpT2i3Iw9wFNytbxx+1wA39swkoNZ6JCO4kbFjosUAWBwUz86pgtfo5417c1kp8q/ghcdyuHdzGaoXr25NuJSHLuoQkduFdVU/OMJo0KYVRQLIEGzqEdB0PvXrkcyo61uArRWENFSx02B/bbCx1whaqsmoMno+bnKHL+f8ZoEP5meo8PcWCk6/0DRQNZFtvCLLRPxLYMGBaK97ShHCTi5G/va
 MkoDKLM1
 OpDo2CVw+QHNNHqv0FB3UmEDcT/BmutR7z5BJQQ8OolGiKib152EZWSTZUUhU9NmhLX5pobToSkC1dydHERR/z4QXpV23fSkyZ/4dkY0zn0YLZBWi5z0i8UXC9c9YqpcSyeKkaKGuCudx96yevZv5k5eW3yuAMhG8bKo9CA9xleO8iQ+wuIfaU8eeQkXq3EsKxkWZJg36fy/2d1PCHEwpV+VuRvQD6WCvdtEE7ASwb5T0FaAMM6B0AMxVchrZEMnBmsIDBxf1GrIgbyeux/EgKT8cb8iSE4ounY7AjWn4bHXH3ucZ0iqA1CL0yYBqMHwLclo0r8q80DEvNAYYTTSjLF8l7YmruayEMhQ3/2BbHLyll5m3ZlIKd9v+annDX+bLFOW62mDeTTs56DCplclUm1glnJ+SIqZx/wHhiC3/cvj4z1alB0+vFNZHPQPO1FxIU5Cc1zWxjBN9sA4G7T90enC37jnjwJfALOr8Zyyv3PDoNYZb3tLdumlksg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Liu <liuye@kylinos.cn>

Extract the repeated pattern of returning a vmap_area to the free
tree with KASAN shadow release into a pcpu_release_va() helper,
used by both the recovery and err_free_shadow error paths in
pcpu_get_vm_areas(). No functional change.

Signed-off-by: Ye Liu <liuye@kylinos.cn>
---
 mm/vmalloc.c | 38 +++++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 56f0bfc3147c..1f6ef2530e9e 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -5181,6 +5181,24 @@ pvm_determine_end_from_reverse(struct vmap_area **va, unsigned long align)
 	return 0;
 }
 
+/*
+ * Return a vmap_area to the free tree and release its KASAN shadow.
+ * Must be called with free_vmap_area_lock held.
+ */
+static void pcpu_release_va(struct vmap_area *va)
+{
+	unsigned long orig_start = va->va_start;
+	unsigned long orig_end = va->va_end;
+	struct vmap_area *merged;
+
+	merged = merge_or_add_vmap_area_augment(va, &free_vmap_area_root,
+			&free_vmap_area_list);
+	if (merged)
+		kasan_release_vmalloc(orig_start, orig_end,
+				merged->va_start, merged->va_end,
+				KASAN_VMALLOC_PAGE_RANGE | KASAN_VMALLOC_TLB_FLUSH);
+}
+
 /**
  * pcpu_get_vm_areas - allocate vmalloc areas for percpu allocator
  * @offsets: array containing offset of each area
@@ -5215,7 +5233,7 @@ struct vm_struct **pcpu_get_vm_areas(const unsigned long *offsets,
 	struct vmap_area **vas, *va;
 	struct vm_struct **vms;
 	int area, area2, last_area, term_area;
-	unsigned long base, start, size, end, last_end, orig_start, orig_end;
+	unsigned long base, start, size, end, last_end;
 	bool purged = false;
 
 	/* verify parameters and allocate data structures */
@@ -5382,14 +5400,7 @@ struct vm_struct **pcpu_get_vm_areas(const unsigned long *offsets,
 	 * and when pcpu_get_vm_areas() is success.
 	 */
 	while (area--) {
-		orig_start = vas[area]->va_start;
-		orig_end = vas[area]->va_end;
-		va = merge_or_add_vmap_area_augment(vas[area], &free_vmap_area_root,
-				&free_vmap_area_list);
-		if (va)
-			kasan_release_vmalloc(orig_start, orig_end,
-				va->va_start, va->va_end,
-				KASAN_VMALLOC_PAGE_RANGE | KASAN_VMALLOC_TLB_FLUSH);
+		pcpu_release_va(vas[area]);
 		vas[area] = NULL;
 	}
 
@@ -5433,14 +5444,7 @@ struct vm_struct **pcpu_get_vm_areas(const unsigned long *offsets,
 	 * being able to tolerate this case.
 	 */
 	for (area = 0; area < nr_vms; area++) {
-		orig_start = vas[area]->va_start;
-		orig_end = vas[area]->va_end;
-		va = merge_or_add_vmap_area_augment(vas[area], &free_vmap_area_root,
-				&free_vmap_area_list);
-		if (va)
-			kasan_release_vmalloc(orig_start, orig_end,
-				va->va_start, va->va_end,
-				KASAN_VMALLOC_PAGE_RANGE | KASAN_VMALLOC_TLB_FLUSH);
+		pcpu_release_va(vas[area]);
 		vas[area] = NULL;
 		kfree(vms[area]);
 	}

-- 
2.25.1


