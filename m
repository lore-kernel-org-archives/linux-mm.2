Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A3BC606A33F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sf4EDunJ
Received: by kanga.kvack.org (Postfix)
	id 5A38F6B0810; Thu, 10 Dec 2026 12:52:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 57BB36B0813; Thu, 10 Dec 2026 12:52:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 490F06B0818; Thu, 10 Dec 2026 12:52:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0DA146B0810
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:52:28 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 94E071A0732
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:27 +0000 (UTC)
X-FDA: 85528817934.27.5E003EE
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	by imf15.hostedemail.com (Postfix) with ESMTP id DE117A001C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:25 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Sf4EDunJ;
	spf=pass (imf15.hostedemail.com: domain of 32OYaawoKCHEkSdccTUdgiVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--vdonnefort.bounces.google.com designates 209.85.221.70 as permitted sender) smtp.mailfrom=32OYaawoKCHEkSdccTUdgiVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--vdonnefort.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796925146;
	b=mgAZxthTH77tlAW1t7gds/zl14u9b4XG5zW+NplVdBs+iWcaLCWbU4sErl6+CSqFCqljqt
	JZp+O1ydPvSVokK9AhD3OanDe3TN3LJveI/aQ84LnposRsw9deCeVBGYwuqcNQIesylxf5
	BmHH7T7OfL0k++zGXXQAtBrFt4fhpv8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796925146;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p4amX43z1dUCQhLRnump1iWCsyDboL22zDEuyCV9XAE=;
	b=oowPSN940k0PqiTD/8yi/hMKyeeqJWzSOYPaQr56vTjJNvuZTRmA/XouWExxeq8xhyLwE0
	XoAIzWoNJraq+4IH7B9jy+MLK5JYXTqxgJlRak2mzkFbREDfSlSZtMFTd/t7xdguiy8qrt
	NexIDwC05rUHRL5vs2UORzG2FYAK9lI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Sf4EDunJ;
	spf=pass (imf15.hostedemail.com: domain of 32OYaawoKCHEkSdccTUdgiVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--vdonnefort.bounces.google.com designates 209.85.221.70 as permitted sender) smtp.mailfrom=32OYaawoKCHEkSdccTUdgiVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--vdonnefort.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e0af48c18so12492f8f.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925144; x=1797529944; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p4amX43z1dUCQhLRnump1iWCsyDboL22zDEuyCV9XAE=;
        b=Sf4EDunJocImkI7p2hEStpDoLZqy60kXGxRDpeWtRtclE1yCbZi8VGY4nGrBnlMHKV
         cNLOEwunPY6cCnXCcsMGGTt1tnpRNE97xH7RVIM2wqMlOYptMRBIrgEj6R6dIMgQiW1m
         TxzJX5+fX9nSDvI/9tMOr9pC6sX8KQAtIhH2wvNndYMBREkYC8A9pNQNtMEnBU+vZJbX
         zGsiI8thQ2hr8kkyVas8p0bOrjv+9DDAnP4jZ7+R0nY0OmVxkhfk8p5+jlly5JWXUlHQ
         hcopQCDhoFU8XdM3N53Xx/vdhAUyVJdQFqfxWmZfnk/WF6/B9MKk2e7AoAsdey4GEr1V
         ejBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925145; x=1797529945;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p4amX43z1dUCQhLRnump1iWCsyDboL22zDEuyCV9XAE=;
        b=fAYRHdUE0md3k6iL+Y7W3adFjP0xqKQXEEIek+fXaZlAGpPJevFa3sgdUDp1pOuQJG
         2gnp5GGPekPsPnfz3nMBi4DO/iAMg5UrWPOjkk4hDbnQmvamC1Vuo3IullDL+szpd3jO
         KpuwygADlU59BPG1HDo3HzeMOklGfXkmXBEKZBZNsfm6lSjM96JwXIKE7/Vz0Yq5iqt+
         amDwE6ZYzKSvLmq2qsOuNqyFtX94wluHhFE+4D+5r3Qg0s9x+63KnX79uF4N/g62KgXJ
         Ep56cQiy996dIddskOGt1oZ30RKDwCThbHaEwjXyn9fkR00lsAUvRz3hPZSbhR9ZvdNS
         m9RA==
X-Forwarded-Encrypted: i=1; AL+hErFIkG9vX5zoIeVuLsYyY8dcvMcxlS2zGLv7mg9JS2kp9bUPjeHHRZBLN+Mnv0RTVoSXxcD/oxg9/Q==@kvack.org
X-Gm-Message-State: AB4q+uEJcNTvB+MXGc0/pbhd9ZqB0v8XwjLOqjAHxH82nb4ysSCgYf8g
	BV8+IkikwWFHPCMrksKQEiGS/CcftViqq3egjU62kitB5CZEzVMdtajmpGU+o/2JEaIOVqS4K1Y
	1CF4v+rgGIauLUxGpjHY2iQ==
X-Received: from wrmo17.prod.google.com ([2002:adf:e811:0:b0:4b7:c1c5:a935])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:420d:b0:4d1:6718:fe0 with SMTP id ffacd0b85a97d-4e048b6f5a1mr11716089f8f.12.1796925144381;
 Thu, 10 Dec 2026 09:52:24 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:01 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-2-vdonnefort@google.com>
Subject: [PATCH v4 1/9] memblock: Introduce MEMBLOCK_PTEMAP
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: DE117A001C
X-Rspamd-Server: rspam03
X-Stat-Signature: 5xqns3nupy5j945sqe9s9gzq6f7i3q9y
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796925145-482108
X-HE-Meta: U2FsdGVkX1+DgK1y1Vd0kfEzjppSK0VkliZvu9Txh1XmpPdivHOLahQ5+xEMJruXttr9bfKXZHFG73bAt4xURE/yGIgKTekYTWq66/jhZVD/zRl4GLtN7XjFE7TX3iqhW5pvrMnDdr7pvZH3NEHCqV5zCQTs3x0m7CPg+9T00zzx32Lb0g5YAGnmlsr2Uye5RB3JPLin6ZUMWTsp+7Z18h20uhTrnLn+3cjDheeH7xbsKAH3GUFvI9v7/OxpjQz7LbvPIZBDsJw3/wXPpPCKeadmGoxjy4z871/ApAGagF82PgBFtRnnA1Sn4COsTYoAzazpr1JX3PX8wpRFKJZ++RCoA1LEOgyY48ZULFezhP9af6DOL0WEvFh9Ni3Tpakl2XIBcPcomnoD+2bUinod3x6ps99ysQHCp9j77/cPZqTAI/8axBWRgrXnwQjVPdE5ZCagydFhY1ONYItTQ8WErAP4ZYQ28BcmDpZixgRTmo/EerN5QVLHrmeb3pyw482qUf6fKwpxpaG7hFVq3+fqBgsDPYo1/r/Qava5FFWSkeCnUHuQ/vGhYU43I2oyr6bbHvE6CkqojCFSst3k7wZ68V1S72NDY2XZNwMxBrM5b5IKdhVAuQtuT8mf5+ujTS6R+0X7fvmH3HeoHipTh9gmkWnoARZyJ9iLmuuvcFV8R/7iODEG8QLxcKlL40dCRbrKUdiAFKAXt4V2V0CkbiYhrSs56m1YGHT12QnEDimbiiMtTvhV8beiKwBtLe67J2+ve1EGqT9TTrax6LJjQyj1W+76vUZmyhlF2uLxoW4fGwvw5Za0KF2B3iQiRc821ZqhjUSzAnm8jhyaSxrsXDIEbHZltjxbiU8Op7/DYUWtXnTuvvDG7zYjb35M0uPeStGGEq/hvO91ixvBE83aTpTdML0y5bxULP4Q0fp+EryhYpikx3sf4x/HiD+vhQg1+8GmqaeVdJALwWsYyeGvzLC
 G1ihAcq7
 ZJ5/L3kxNkdMmOQtUqEQunmGcgUBx8LPLKolFdjsXXb+RtnpQ2mzePCJEW9CWtZvT6fjRGKTS8NZBoivU+9vhlt2JuzzMc8XRASNpNvTW+CM3uX0MH8JXac0bM8RLHNR5e7qXWgsutgO2WeJV4FVWLTaL9F75oky/7x+M8sLk40i4F09BWrd/CIpnt93QaALauv4zQDX0M+JPidZqnnXizGmvbK5+1gB66rCM6G8tE+sqWc7l10zDiIe4xPa+Qflqp/WC8tDMr8fntkSUUxarwTrdJ0om+4PIEaAvZmG9iKhjah+l5Wv7R/DVyWoPe+7+L8QcEY90I3Tt0wjt9DafBUUN9PF8NgpuxDDW8QRQI2gs1tINij0gdXAIRI0WeRgtcAIVr+rTT//EpxwChTLxdX4fFM2HaWJErifBUT0bboeZjmbhV+ecNCcyPivqeWpSOMA4/VGKOKxEzGtHm2oR5Rh41u7m8CN6NFmmJ5Dv98EqzjyI4EPixloja0oQ5o7Um7kbU20qPpiMxdDkpHRBLLODg9LJhsiXJlgqVIvDQYQtoMYvxrozurWteI3ek9MdoRanwVetT+lcOtG96YUXPKMYILeFzHj08kO11R7WGCYZqd5tVGYkoHJxQ8hG4p2Rx+bY3ea1MZhzXg0GbYFCF9N5BOJrIp/3ajN7nW8Nhs/w/tccX/CBRmQ3hItjd1cVwR+dkFH5+2WXXLLdqTuOvRFsT//0oCsYVUor5nsalNvGHeX6N3nUospWI60jyrzTIXjFkc5bdnBo/Q6gB1TSV9kGkMRXyv4QMoAx9X3uk6tqfVp4eDTdayKh1mU7d9xjKCqAfUJ61RplalkP7bD4IgVZO6lQ/ZbkH3k8mdFGRBwW6VNpfksG5y3499XtkAXjx67d0MGhF8cfnkXkqYsPMXzs6sIYzgmDuPKVyQvkwwTfGM4e67wlZmPwqy/9zF0secJ60mSrkPcsQh5JxtNUS6GSs8jL
 eKjvU95Q
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Keeping PTE-level mappings is interesting for arm64 as it allows
mapping/unmapping pages from the kernel direct map without the risk of
splitting blocks which, under the break-before-make rule, may trigger
page-faults the kernel can't handle.

However, mapping the entire direct map at PTE-level is costly. So
instead, create a new memblock flag MEMBLOCK_PTEMAP to selectively apply
a PTE-level mapping.

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 include/linux/memblock.h |  9 +++++++++
 mm/memblock.c            | 39 +++++++++++++++++++++++++++++++++++++--
 2 files changed, 46 insertions(+), 2 deletions(-)

diff --git a/include/linux/memblock.h b/include/linux/memblock.h
index 40e6e0aa2f8d..67ef20a1c5e2 100644
--- a/include/linux/memblock.h
+++ b/include/linux/memblock.h
@@ -52,6 +52,7 @@ extern unsigned long long max_possible_pfn;
  * know is good to use. It is the only memory that allocations may happen from
  * in this phase.
  * @MEMBLOCK_RSRV_HUGETLB: memory is reserved for hugetlb pages
+ * @MEMBLOCK_PTEMAP: memory region to be mapped using PTE-level mapping
  */
 enum memblock_flags {
 	MEMBLOCK_NONE		= 0x0,	/* No special request */
@@ -63,6 +64,7 @@ enum memblock_flags {
 	MEMBLOCK_RSRV_KERN	= 0x20,	/* memory reserved for kernel use */
 	MEMBLOCK_KHO_NOPRSRV	= 0x40,	/* memory with no KHO preservations */
 	MEMBLOCK_RSRV_HUGETLB	= 0x80, /* memory reserved for hugetlb pages */
+	MEMBLOCK_PTEMAP		= 0x100,/* PTE-level mapping */
 };
 
 /**
@@ -160,6 +162,8 @@ int memblock_reserved_mark_noinit(phys_addr_t base, phys_addr_t size);
 int memblock_reserved_mark_kern(phys_addr_t base, phys_addr_t size);
 int memblock_mark_kho_noprsrv(phys_addr_t base, phys_addr_t size);
 int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size);
+int memblock_mark_ptemap(phys_addr_t base, phys_addr_t size);
+int memblock_clear_ptemap(phys_addr_t base, phys_addr_t size);
 
 void memblock_free(void *ptr, size_t size);
 
@@ -305,6 +309,11 @@ static inline bool memblock_is_kho_noprsrv(struct memblock_region *m)
 	return m->flags & MEMBLOCK_KHO_NOPRSRV;
 }
 
+static inline bool memblock_is_ptemap(struct memblock_region *m)
+{
+	return m->flags & MEMBLOCK_PTEMAP;
+}
+
 int memblock_search_pfn_nid(unsigned long pfn, unsigned long *start_pfn,
 			    unsigned long  *end_pfn);
 void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
diff --git a/mm/memblock.c b/mm/memblock.c
index a450092a80fb..b8b6e762917a 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -1068,10 +1068,15 @@ static int __init_memblock memblock_setclr_flag(struct memblock_type *type,
 	for (i = start_rgn; i < end_rgn; i++) {
 		struct memblock_region *r = &type->regions[i];
 
-		if (set)
+		if (set) {
+			enum memblock_flags map_flags =
+				MEMBLOCK_NOMAP | MEMBLOCK_PTEMAP;
+
 			r->flags |= flag;
-		else
+			WARN_ON_ONCE((r->flags & map_flags) == map_flags);
+		} else {
 			r->flags &= ~flag;
+		}
 	}
 
 	memblock_merge_regions(type, start_rgn, end_rgn);
@@ -1221,6 +1226,35 @@ __init int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size)
 				    MEMBLOCK_KHO_NOPRSRV);
 }
 
+/**
+ * memblock_mark_ptemap - Mark a memory region with flag MEMBLOCK_PTEMAP.
+ * @base: the base phys addr of the region
+ * @size: the size of the region
+ *
+ * If supported by the architecture, such region is mapped using PTE-level
+ * mappings in the kernel direct map.
+ *
+ * Return: 0 on success, -errno on failure.
+ */
+int __init_memblock memblock_mark_ptemap(phys_addr_t base, phys_addr_t size)
+{
+	return memblock_setclr_flag(&memblock.memory, base, size, 1,
+				    MEMBLOCK_PTEMAP);
+}
+
+/**
+ * memblock_clear_ptemap - Clear flag MEMBLOCK_PTEMAP for a specified region.
+ * @base: the base phys addr of the region
+ * @size: the size of the region
+ *
+ * Return: 0 on success, -errno on failure.
+ */
+int __init_memblock memblock_clear_ptemap(phys_addr_t base, phys_addr_t size)
+{
+	return memblock_setclr_flag(&memblock.memory, base, size, 0,
+				    MEMBLOCK_PTEMAP);
+}
+
 static bool should_skip_region(struct memblock_type *type,
 			       struct memblock_region *m,
 			       int nid, int flags)
@@ -2854,6 +2888,7 @@ static const char * const flagname[] = {
 	[ilog2(MEMBLOCK_RSRV_KERN)] = "RSV_KERN",
 	[ilog2(MEMBLOCK_KHO_NOPRSRV)] = "KHO_NOPRSRV",
 	[ilog2(MEMBLOCK_RSRV_HUGETLB)] = "RSV_HUGETLB",
+	[ilog2(MEMBLOCK_PTEMAP)] = "PTEMAP",
 };
 
 static int memblock_debug_show(struct seq_file *m, void *private)
-- 
2.56.1.987.g2ec0ab4260-goog


