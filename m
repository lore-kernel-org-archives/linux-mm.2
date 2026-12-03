Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C2A3606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xHkUfKkj
Received: by kanga.kvack.org (Postfix)
	id E37E26B05B7; Wed,  2 Dec 2026 20:22:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DEA106B05B8; Wed,  2 Dec 2026 20:22:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD8A26B05B9; Wed,  2 Dec 2026 20:22:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A46116B05B7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:22:29 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 234031A00C5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:29 +0000 (UTC)
X-FDA: 85500921618.08.0ED2E34
Received: from mta1.migadu.com (out-220.mta1.migadu.com [95.215.58.220])
	by imf01.hostedemail.com (Postfix) with ESMTP id 187E040004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:26 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xHkUfKkj;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.220 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260947;
	b=KT0zBA0AxS3n7Y6oHkzCLnrOWHKnygECMX17KUbU8lEmkeCpS9NtwCb4bLbXTqjAQcHvOY
	yZjnJzZDncgegyVoSZsaB3R1WfYnAMogB4bbK/pg2pXw8DtbAWyh3uMvwTG1PErWDsU3vK
	X/87K7D0a2iOMDpoLVtgU0+SicIT3us=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260947;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rIVINq6yi3oCAwSslSBeQqMnhxnUkiS7l3kDFfFJapg=;
	b=ZF75mRV9ZkD7oszupqOhicN0nzP+LQDfeSyMNUUSV4OhqCZsdSIdOI0wQ9BvrkvJjfzsCl
	9pXV7CTzI2Vpn1PEdkkfkvm7ov+L7sbraO15zIVhjZK/ExB5YexrXiSYVJLnC+NCj2zffP
	OKQuzywLxEm7pZUgN5D5sDfdggVM5Pc=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=xHkUfKkj;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf01.hostedemail.com: domain of ye.liu@linux.dev designates 95.215.58.220 as permitted sender) smtp.mailfrom=ye.liu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=g3uEp8IVhdctgvkCcth4Cd3dtgkvjamxxtSHm1RUSGk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796260945; v=1; x=1796865745;
 b=xHkUfKkjWVf2MI32pK/Ut63Z8159Ik0lmednRzcn6zOStFilHDXfXWuSuA/f2AZp8jlH2OBA
 SElGpsAwjTD7ex2X+ETAwL5UIkf6XyPpAsk5T63x62M04vKjfZOHrN0c0f8RiljDfKGfoHunDEh
 31BzXPETyScZrb54GlVC7xlE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 04759c1d7d24ba42;
	Thu, 03 Dec 2026 01:22:25 +0000
X-Mizu-Trace-ID: 04759c1d7d24ba42
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Thu, 03 Dec 2026 09:22:12 +0800
Subject: [PATCH 1/8] mm/vmalloc: use ALIGN_DOWN for vmalloc end alignment
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vmalloc_cleanup_1-v1-1-6ebde19040f4@linux.dev>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Stat-Signature: uawnqhehbcy1tudfkb9p3xaiwxnp4igm
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 187E040004
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796260946-489554
X-HE-Meta: U2FsdGVkX18IkpkulyNwcruARQXvMD5Q4rdC8zcUEJb4yWzlpiyzANng/3LWuORA2Ua3TOnnbBESWVKusx7zqDC+K1cpV4MxyXxSdFCvmcQotD6YGvSbCZs0hdIqHMCGef2XuwP8csg/H+fA/vsCXqzLFUYZgpvEDpw+fppCTn49mm9pa9rNWFe5K3VPg1rDXHrsZrdnp9u/corIrFlFUzqJUyyF0w1X4Beu6a5nP7CWXjYSRI+s3lWSm2QrcowKA2twQOow6T9zOfPDogo+zG7VTT9S5BdSBe+9xdlb62WDj78Q6mVi4QxlKBq0m3aeicMtVfQ1HE9ygV3GIXSo2zIYqTgtzxoVKi0PvMnqImgT/KgfOqJ5RCAAMxv6wFFIId0w1Bj2fGaCuuYePursrvy4stxTl30SLf1bBQjbirXWQOw1jo0O0lio/1yQIuUJK0pOHv3oCQ/+vSdjCMDoFsb37VkUCRiCeluPyrg/vJdKqUzlsySddvVwJ0bDMypqgTeppZX7+o4KVNbBMPJBpcdp10BHfD7R5/2Zme+Rm8gfyCfm3et821ChtQFvVqcFT85k/uA/Q8Db/bb3X/Ch7vgTaNKjy/0FDX/YPk55+/Fcpa60h5nCv6/gi2qWPGXWWTD+st2uuJIfNh6j97+GPj9OxZRUMObn/VvqWuq6jWMjOrNhiLrugcGF8GpdOzjQm6yLjD0R9w8gPkDYiMg9aqCfbT/iKDtdq2cP6xwIr6PpmWCfd/ul90R2HYjZUu5t7XjP61gwOcsSOOZgVpx0+6Zclbi41+9rlFJzW4trEoxhcZ1PhuVLGskhHTVBv15mt+u7RI9bf5fwQB4BujB0BWaSjw81D4X3EPpm93U7XZmG16p/By0atSGtVNPoFqIMce2GMSxD+8INcB7XnbhyrDdcJukIgHDaBG6fgYCGcHZXsQAEV0BiCWI1ThnbwW8Q3Pmeqxd26eyRn540va4
 khOMNXeR
 5rpq/bTpQdFV0n7NnZAjWyN++sc7uXf7mKFMQnvSBo9OgJ5+AoZfqtBz0Bow2mP3DVXwk+bhfr9DXAyJcqNwRglqG0UfZDOr3xGOwmTaDJA07R6giHerJzjrFK2WkfO0xMM8PP4rrcgrYPICfr3ZcTyXB8PE+JQZSzdWe0Txa2KD0bsK85Hu7Fub1yZgbxZWD60S630wGDCjBI+YCftS+P5csC8RxEThJGcX1J5vEcfqoFZJLkMUJobfYARWCYkSAknU36Z3h6YNj3ya/Zufi/YyDwR5wJTY0N/0HUm+RTgXg7vP8zEjpCTKqmFBqPs9uAlXG4cRzGBxH7a0fkxN3KJhVcKVtGKAJ6KOVohICFBjUZePcqjUKO5vs71ro7Tbjfrnt7lIdHVORYthAJF7ME3VgvvGuQZpimIvglSyQXaZx3129mLB+yEsXnNDZa7tWUFDTrh8q2mn/fYw70Bj8D+LElbniX5BLJX6uoTnFTZObsRmrqi5BW+OaFg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Liu <liuye@kylinos.cn>

Replace open-coded & ~(align - 1) with the standard ALIGN_DOWN()
macro, matching the existing ALIGN() usage on the adjacent
vmalloc_start line. No functional change.

Signed-off-by: Ye Liu <liuye@kylinos.cn>
---
 mm/vmalloc.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index ee722162da7c..56f0bfc3147c 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -5166,13 +5166,13 @@ pvm_find_va_enclose_addr(unsigned long addr)
 static unsigned long
 pvm_determine_end_from_reverse(struct vmap_area **va, unsigned long align)
 {
-	unsigned long vmalloc_end = VMALLOC_END & ~(align - 1);
+	unsigned long vmalloc_end = ALIGN_DOWN(VMALLOC_END, align);
 	unsigned long addr;
 
 	if (likely(*va)) {
 		list_for_each_entry_from_reverse((*va),
 				&free_vmap_area_list, list) {
-			addr = min((*va)->va_end & ~(align - 1), vmalloc_end);
+			addr = min(ALIGN_DOWN((*va)->va_end, align), vmalloc_end);
 			if ((*va)->va_start < addr)
 				return addr;
 		}
@@ -5211,7 +5211,7 @@ struct vm_struct **pcpu_get_vm_areas(const unsigned long *offsets,
 				     size_t align, gfp_t gfp)
 {
 	const unsigned long vmalloc_start = ALIGN(VMALLOC_START, align);
-	const unsigned long vmalloc_end = VMALLOC_END & ~(align - 1);
+	const unsigned long vmalloc_end = ALIGN_DOWN(VMALLOC_END, align);
 	struct vmap_area **vas, *va;
 	struct vm_struct **vms;
 	int area, area2, last_area, term_area;

-- 
2.25.1


