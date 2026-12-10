Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D11E606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MPVK0WLz
Received: by kanga.kvack.org (Postfix)
	id C4B576B0701; Thu, 10 Dec 2026 00:54:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B60166B0703; Thu, 10 Dec 2026 00:54:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A00FA6B0704; Thu, 10 Dec 2026 00:54:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 69E2B6B0701
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:54:37 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 00D5F1C3E47
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:54:36 +0000 (UTC)
X-FDA: 85527008994.01.8D799A3
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	by imf29.hostedemail.com (Postfix) with ESMTP id BDB92120006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:54:34 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=MPVK0WLz;
	spf=pass (imf29.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796882075;
	b=pEojxr1veiBeYK4s7dtU/EvCnB7i5N0KugeuZ9w6HdsSRnq2pib8JIcSV4aaIEuIQC6L4T
	HVlBzu+oQA04XHzqE0VWKO4S7g2GNgLOXDeGlTlkjNYRbN3KX4n++tsJojWix94cNcT/Y5
	x588K5UpZIfY/V4K7/mmkyf7RLJs6po=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796882075;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J10mSk6wOxQt/RLPQGGt4ombEuCOhYQfVO/79zhNSHk=;
	b=69mcAwVbiMCJ4aOXJ0O/uozlgTXCd7lHhZq90RTdzMiuzuMWqFikLyBAFM0Yh6sa1L5YEy
	AYcGRu9CDF6urn1AYGyQJDXudZcRWXqfqsEh6gZCAGIlCseEPDAso7Hx5K300TnBvcttlt
	2suo0SrYjMyMue3G1K20MMbxzAZ8mEc=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=MPVK0WLz;
	spf=pass (imf29.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so675299eec.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 21:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796882073; x=1797486873; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J10mSk6wOxQt/RLPQGGt4ombEuCOhYQfVO/79zhNSHk=;
        b=MPVK0WLzHOMUzrXy2lOgUqUNvfl/7yg3Os/M6C6s5UdAmMqaIcdHSZhvaLymj0NnRe
         446QKlEHrY9hDSEvmB7Azkpuwab+ojxCJYRkyq/oeIbldYiZ0KIUw8wllRRjDhSzF4xt
         BBH+P1Hh5T9QxN/PXLSA8le6DPKxP+3ehUL6g5nXzS4IgfFpf+bz4+KmQJw+pLwHZYJj
         yJDHK2h0SGim3RX8R27XAEmv+l6+7u1KvlWPwng+7JOvSpyiYYTFm/HLeYNyRxv3kSzH
         3FKY1BJ6Ft8ktDZyhgISuIb2ymF2r5onxoytyNxyjKAmbO9q5Q8NCAXgHYne8QNeQ1UB
         Poaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882073; x=1797486873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J10mSk6wOxQt/RLPQGGt4ombEuCOhYQfVO/79zhNSHk=;
        b=lWNQauMcYjtIce0gbp2I1iNj9DAYLm6/v9ltbFBJ7r0wFfnLGf6x36FIu88nvkxwnR
         24YLyAOMgiaiKhXPQQOkax1faChBC9y+bRSsBNGPA8aD+5iMd1p2sCyUz7orGpZnq+Lh
         5EQ61ODiyOkoqXEpRK4v60nZFoRkm3zioH1FWX450gfJPUUS+UxwMJHrriJyQ4xl72ie
         3mNqSNQNw24b/HaX50Vf9jXhW1NYgFPTcWEgMCOyOnsb5tKeV9QB2OAKz/uLBQDwSDfU
         hG0B0E2gtPx2aO9DO+U6zl/XPjfyPGUgBvuciJ3Xa31gceUJUvR7RC2Q/xa37ot9eYLd
         6wzg==
X-Forwarded-Encrypted: i=1; AL+hErHRKXtaXQgoUPuMLrPHwrfaFbDtyT9UZZFD1oeUppPcyBZlAALJFkCmkyQHJ23HEaJheIIm9rbcCQ==@kvack.org
X-Gm-Message-State: AB4q+uF+oTKjc9gd+fzmpAXtcobKsk9nkxuO0BpihQjc5mhf3XMoo4vR
	W/ntASrsuN1kHz25Nw4BQuU+k3VMkHicIX1mLccNYjOmhfrAaOEX8b7BEC1BVYxhPCs=
X-Gm-Gg: AZFdTZcx+LgJrtVpD37QzDn74lUJIZxv3tk+z/sLyE3+KTvF95mYsRZ1Nzw2wiV1GrO
	0ON6TjNQSP04ou3/ECbm3k/6lpeLcjP9qc/DEnL2F82lz1bCu3KJOS0AzzZOliTZqUUwaQ5JL2n
	y8zSIIy+UhfSkJbVuZxVXPRIhFgEWBYNxDtcGQ5hBVT8NOyAhZm2eNDq73CLKsmdmKKoW0mjqeU
	0mObY3ESxi2t87Kj+Y5VTSlrDIynCNe6/BBQYvMm+5ZdoEBGAoyhjB6aof2VpnwLVNZIcZS2igy
	A7eQ7F/mNDoJpDYRo8g0OYPYfWiimSPGPDCCZDZZkYGUE+ZYHGYphQ8Yn7AKV08ZIEzqXmRMweC
	xA+655QUZkMduHaLO8V7pk+HKXJMSKwuNENo7Wez0tMb556xhMRoQOYSf59/HqxDg0Yx1Icg9PH
	tsks/FoLppxOKB1jt07tcwgZc2AJfVjzxAaMrqxlMBL7I0wiXqXYx2Ywg9t+AfNmfvps5NZgBFA
	p6DKtk1/exFyKkxO4tHdtG3VtdyHGRADrNQgncENbfFCyHrErLy2tlmOzVD1Hp+OP7bZ0dOLmZn
	jAXHhFbmP6ij/9cFuhD2ejWg/fvAQJIAC4pmiK3Jvq9Z0hSPGU3Z/74tSHH0pr1iMUU=
X-Received: by 2002:a05:693c:8951:10b0:386:cf0c:8482 with SMTP id 5a478bee46e88-389bc36b2cdmr4768973eec.24.1796882073390;
        Wed, 09 Dec 2026 21:54:33 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm13965136eec.23.2026.12.09.21.54.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:54:33 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] s390/vmemmap: use the generic vmemmap population
Date: Thu, 10 Dec 2026 13:54:09 +0800
Message-ID: <20261210055409.21985-5-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210055409.21985-1-songmuchun@bytedance.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: BDB92120006
X-Rspamd-Server: rspam03
X-Stat-Signature: 1n6ripbwk4rgg8rq1c68xbzar3rogwwt
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796882074-266395
X-HE-Meta: U2FsdGVkX197JHN00XFsQ/gXzrJ9ysAGtQsE65xWEXUfBbUoZvCn7NddffJUyKhKBdv5j+K4hZlY5EXpGVAMClJxKp4GdvGpm7O9Z/OONzm74dOKISwip1apYccTnFpyS1sFcE7d8jnAlH9VonfszoKb9ilaMY1MrJXnW7AIrLu7KA8kPih/xb8wQqv9ZmIvULMu2xWEQsQ/U06Y7iPzP1niucrq+oBjpMU0gK45orAr2Ohhpar0QuCGK9VBWo7KfN93weltKhvusTz6xXZyb3gNUzFLfe/fGQqZSsU2XQGvIhH8zPD7lq4KLlZp/Bes7PWzZ7SIJKc19vVBYxbxJb1Xq8sQ2aV+faVadukw2DJCu8zwQ15PjB/IhvEz/4HXALxOA1FgS2ehbu8MlKj1JlI7MV/7aZhy8RMY1rYWi3sZvzm00Dec8P8KnDU0RAN02rpmCKHP1Zdii5L+7XY+UpR3gaK99wD8O4CkcxUjZmdaUD2r9pgBWQAfu4s+FQUYVBxdoxOSDaJFsq/fJWIj1QI6SfWbXg1EgC7Ex189X3yLfhQUanSIb/GbtHbFi8Fcv08ORmJwPMAV2yYWQzszJ6aTxpuqmktGvW7Lk1dHt6Q8V3lJaUunNcMDxmPYMPSl7KiZw58Z+XWE3xsg0S7oeCTe//uYu4ugQXDeXA4H1uLRI7HxUG5+EdE94fwE1dcfXa5UVvieqC/gnAK7J/v+bI8k3hH0VfBoruMBS0mqsGkbYs3tX7wc9/8wvdcnfxKquHI1PE9dwxB92MFZUekSSZjc/mKWitj1nIC9P8IsK2O0+iigpEiYr3SI8u8Q9uNRISHsY++VzBJAgzCa2QXwcKgefYJCD9qRrS9u/YzN+hbcb7DpKaI0N+wGFTTMFmc67VLdLDTValYS4n/gVp9LYIdLjsVHjK1tpEbd17Hiq34/92lpDct40TxD9E2EBP44Xm1AfNc/qHYmh8Qf6GD
 TO71xLGX
 7pS5lIoPzizH7vsr93gEnsZfzHeOYxRDdMSUrRLxu3i1wUYnLqs8JRD3Ki7AVPD6J27i7bjN2oNdKg7WI4rEM4Lxpt01Ag1MtsCXYhedRMR18pqT99oHtgvmPchYBScPWc0AAli9eHjfl4zBzoCZqdKpFOZaM7yqyu0V0H4VdQf0bCQ/r7KGjpPcYiQw/DY47MG5fBc37csR7YoUS3mcSuyF4KUzUMVUHLzCz7bXQaKLzkGHMwey6/7Jo9AIcT4Bd9gWkdJr3Qqu8+i5sbQrRWhKTaflMQkWRofGi5TAey4GEYU3hvISjdcflTkOrDRUWRKx+fMme5ynBtfTAQ6JbmT5Lqb7ioVZ3sELFCQn0nSp4m56aPgvd+3ikpbbac3AfPh6H2489XISC4Q9er+jhGRpdbljt/vLLmk961xRaD5sWlsZIXt7J4eNLQMPE26v0H3Bul/aEWXs9GmCIma5S8GvHRKl8c3xv/He3T7oZ0GxVd+W62LIa2W8nMu3YV6DxuqQmUZyqnlN8Vg+HkH0fhxCClw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The s390 vmemmap population has a private implementation because its
region and segment tables are 16K and their empty entries are not zero.
The generic early path can now honor architecture page-table orders and
initialization hooks.

Define the s390 orders and initialization hooks, then use the generic
hugepage or base-page population path. The PMD callbacks preserve the
tracking of partially used 1M frames, and the private non-direct
population branches are no longer needed.

Runtime vmemmap tables allocated after slab is available now carry
page-table constructors. Release those tables through pagetable_free(),
while retaining the existing raw-page path for early and direct-map
CRST tables.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 arch/s390/include/asm/pgalloc.h |   7 --
 arch/s390/include/asm/pgtable.h |  40 +++++++++++
 arch/s390/mm/vmem.c             | 113 ++++++++++++++------------------
 3 files changed, 90 insertions(+), 70 deletions(-)

diff --git a/arch/s390/include/asm/pgalloc.h b/arch/s390/include/asm/pgalloc.h
index d554c475c61f..a6436c0bc5db 100644
--- a/arch/s390/include/asm/pgalloc.h
+++ b/arch/s390/include/asm/pgalloc.h
@@ -17,8 +17,6 @@
 #include <linux/gfp.h>
 #include <linux/mm.h>
 
-#define CRST_ALLOC_ORDER 2
-
 unsigned long *crst_table_alloc_noprof(struct mm_struct *);
 #define crst_table_alloc(...)	alloc_hooks(crst_table_alloc_noprof(__VA_ARGS__))
 void crst_table_free(struct mm_struct *, unsigned long *);
@@ -27,11 +25,6 @@ unsigned long *page_table_alloc_noprof(struct mm_struct *);
 #define page_table_alloc(...)	alloc_hooks(page_table_alloc_noprof(__VA_ARGS__))
 void page_table_free(struct mm_struct *, unsigned long *);
 
-static inline void crst_table_init(unsigned long *crst, unsigned long entry)
-{
-	memset64((u64 *)crst, entry, _CRST_ENTRIES);
-}
-
 int crst_table_upgrade(struct mm_struct *mm, unsigned long limit);
 
 static inline unsigned long check_asce_limit(struct mm_struct *mm, unsigned long addr,
diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/pgtable.h
index 2d5c2ab06de9..7b309c21f946 100644
--- a/arch/s390/include/asm/pgtable.h
+++ b/arch/s390/include/asm/pgtable.h
@@ -20,9 +20,11 @@
 #include <linux/radix-tree.h>
 #include <linux/atomic.h>
 #include <linux/mmap_lock.h>
+#include <linux/string.h>
 #include <asm/ctlreg.h>
 #include <asm/bug.h>
 #include <asm/page.h>
+#include <asm/page-states.h>
 #include <asm/uv.h>
 
 extern pgd_t swapper_pg_dir[];
@@ -340,6 +342,11 @@ void setup_protection_map(void);
 #define _CRST_TABLE_SIZE (_CRST_ENTRIES * 8)
 #define _PAGE_TABLE_SIZE (_PAGE_ENTRIES * 8)
 
+#define CRST_ALLOC_ORDER 2
+#define PMD_TABLE_ORDER	CRST_ALLOC_ORDER
+#define PUD_TABLE_ORDER	CRST_ALLOC_ORDER
+#define P4D_TABLE_ORDER	CRST_ALLOC_ORDER
+
 #define _REGION1_SHIFT	53
 #define _REGION2_SHIFT	42
 #define _REGION3_SHIFT	31
@@ -382,6 +389,39 @@ void setup_protection_map(void);
 #define PTRS_PER_P4D	_CRST_ENTRIES
 #define PTRS_PER_PGD	_CRST_ENTRIES
 
+static inline void crst_table_init(unsigned long *crst, unsigned long entry)
+{
+	memset64((u64 *)crst, entry, _CRST_ENTRIES);
+}
+
+#define kernel_pte_init kernel_pte_init
+static inline void kernel_pte_init(void *addr)
+{
+	memset64((u64 *)addr, _PAGE_INVALID, PTRS_PER_PTE);
+	__arch_set_page_dat(addr, 1);
+}
+
+#define pmd_init pmd_init
+static inline void pmd_init(void *addr)
+{
+	crst_table_init(addr, _SEGMENT_ENTRY_EMPTY);
+	__arch_set_page_dat(addr, 1UL << PMD_TABLE_ORDER);
+}
+
+#define pud_init pud_init
+static inline void pud_init(void *addr)
+{
+	crst_table_init(addr, _REGION3_ENTRY_EMPTY);
+	__arch_set_page_dat(addr, 1UL << PUD_TABLE_ORDER);
+}
+
+#define p4d_init p4d_init
+static inline void p4d_init(void *addr)
+{
+	crst_table_init(addr, _REGION2_ENTRY_EMPTY);
+	__arch_set_page_dat(addr, 1UL << P4D_TABLE_ORDER);
+}
+
 /*
  * Segment table and region3 table entry encoding
  * (R = read-only, I = invalid, y = young bit):
diff --git a/arch/s390/mm/vmem.c b/arch/s390/mm/vmem.c
index d2879ce860a1..c53bbc3409e7 100644
--- a/arch/s390/mm/vmem.c
+++ b/arch/s390/mm/vmem.c
@@ -54,6 +54,20 @@ static void vmem_free_pages(unsigned long addr, int order, struct vmem_altmap *a
 	}
 }
 
+static void vmem_free_pgtable(struct page *page, unsigned int order)
+{
+	/*
+	 * Tables allocated by the page table allocators carry a constructor
+	 * and must be released through the matching destructor.
+	 */
+	if (PageTable(page))
+		pagetable_free(page_ptdesc(page));
+	else if (PageReserved(page))
+		free_reserved_pages(page, order);
+	else
+		__free_pages(page, order);
+}
+
 void *vmem_crst_alloc(unsigned long val)
 {
 	unsigned long *table;
@@ -81,11 +95,6 @@ pte_t __ref *vmem_pte_alloc(void)
 	return pte;
 }
 
-static void vmem_pte_free(unsigned long *table)
-{
-	page_table_free(&init_mm, table);
-}
-
 #define PAGE_UNUSED 0xFD
 
 /*
@@ -161,13 +170,11 @@ static bool vmemmap_unuse_sub_pmd(unsigned long start, unsigned long end)
 	return !memchr_inv((void *)page, PAGE_UNUSED, PMD_SIZE);
 }
 
-/* __ref: we'll only call vmemmap_alloc_block() via vmemmap_populate() */
-static int __ref modify_pte_table(pmd_t *pmd, unsigned long addr,
-				  unsigned long end, bool add, bool direct,
-				  struct vmem_altmap *altmap)
+static int modify_pte_table(pmd_t *pmd, unsigned long addr,
+			    unsigned long end, bool add, bool direct,
+			    struct vmem_altmap *altmap)
 {
 	unsigned long prot, pages = 0;
-	int ret = -ENOMEM;
 	pte_t *pte, entry;
 
 	prot = pgprot_val(PAGE_KERNEL);
@@ -181,25 +188,16 @@ static int __ref modify_pte_table(pmd_t *pmd, unsigned long addr,
 				vmem_free_pages((unsigned long)pfn_to_virt(pte_pfn(entry)), get_order(PAGE_SIZE), altmap);
 			pte_clear(&init_mm, addr, pte);
 		} else if (pte_none(entry)) {
-			if (!direct) {
-				void *new_page = vmemmap_alloc_block_buf(PAGE_SIZE, NUMA_NO_NODE, altmap);
-
-				if (!new_page)
-					goto out;
-				set_pte(pte, __pte(__pa(new_page) | prot));
-			} else {
-				set_pte(pte, __pte(__pa(addr) | prot));
-			}
+			set_pte(pte, __pte(__pa(addr) | prot));
 		} else {
 			continue;
 		}
 		pages++;
 	}
-	ret = 0;
-out:
 	if (direct)
 		update_page_count(PG_DIRECT_MAP_4K, add ? pages : -pages);
-	return ret;
+
+	return 0;
 }
 
 static void try_free_pte_table(pmd_t *pmd, unsigned long start)
@@ -213,14 +211,13 @@ static void try_free_pte_table(pmd_t *pmd, unsigned long start)
 		if (!pte_none(ptep_get(pte)))
 			return;
 	}
-	vmem_pte_free((unsigned long *)pmd_deref(pmdp_get(pmd)));
+	vmem_free_pgtable(pmd_page(pmdp_get(pmd)), 0);
 	pmd_clear(pmd);
 }
 
-/* __ref: we'll only call vmemmap_alloc_block() via vmemmap_populate() */
-static int __ref modify_pmd_table(pud_t *pud, unsigned long addr,
-				  unsigned long end, bool add, bool direct,
-				  struct vmem_altmap *altmap)
+static int modify_pmd_table(pud_t *pud, unsigned long addr,
+			    unsigned long end, bool add, bool direct,
+			    struct vmem_altmap *altmap)
 {
 	unsigned long next, prot, pages = 0;
 	int ret = -ENOMEM;
@@ -252,38 +249,16 @@ static int __ref modify_pmd_table(pud_t *pud, unsigned long addr,
 		} else if (pmd_none(entry)) {
 			if (IS_ALIGNED(addr, PMD_SIZE) &&
 			    IS_ALIGNED(next, PMD_SIZE) &&
-			    cpu_has_edat1() && direct &&
-			    !debug_pagealloc_enabled()) {
+			    cpu_has_edat1() && !debug_pagealloc_enabled()) {
 				set_pmd(pmd, __pmd(__pa(addr) | prot));
 				pages++;
 				continue;
-			} else if (!direct && cpu_has_edat1()) {
-				void *new_page;
-
-				/*
-				 * Use 1MB frames for vmemmap if available. We
-				 * always use large frames even if they are only
-				 * partially used. Otherwise we would have also
-				 * page tables since vmemmap_populate gets
-				 * called for each section separately.
-				 */
-				new_page = vmemmap_alloc_block_buf(PMD_SIZE, NUMA_NO_NODE, altmap);
-				if (new_page) {
-					set_pmd(pmd, __pmd(__pa(new_page) | prot));
-					if (!IS_ALIGNED(addr, PMD_SIZE) ||
-					    !IS_ALIGNED(next, PMD_SIZE)) {
-						vmemmap_use_new_sub_pmd(addr, next);
-					}
-					continue;
-				}
 			}
 			pte = vmem_pte_alloc();
 			if (!pte)
 				goto out;
 			pmd_populate(&init_mm, pmd, pte);
 		} else if (pmd_leaf(entry)) {
-			if (!direct)
-				vmemmap_use_sub_pmd(addr, next);
 			continue;
 		}
 		ret = modify_pte_table(pmd, addr, next, add, direct, altmap);
@@ -308,7 +283,7 @@ static void try_free_pmd_table(pud_t *pud, unsigned long start)
 	for (i = 0; i < PTRS_PER_PMD; i++, pmd++)
 		if (!pmd_none(pmdp_get(pmd)))
 			return;
-	vmem_free_pages(pud_deref(pudp_get(pud)), CRST_ALLOC_ORDER, NULL);
+	vmem_free_pgtable(pud_page(pudp_get(pud)), CRST_ALLOC_ORDER);
 	pud_clear(pud);
 }
 
@@ -343,8 +318,7 @@ static int modify_pud_table(p4d_t *p4d, unsigned long addr, unsigned long end,
 		} else if (pud_none(entry)) {
 			if (IS_ALIGNED(addr, PUD_SIZE) &&
 			    IS_ALIGNED(next, PUD_SIZE) &&
-			    cpu_has_edat2() && direct &&
-			    !debug_pagealloc_enabled()) {
+			    cpu_has_edat2() && !debug_pagealloc_enabled()) {
 				set_pud(pud, __pud(__pa(addr) | prot));
 				pages++;
 				continue;
@@ -379,7 +353,7 @@ static void try_free_pud_table(p4d_t *p4d, unsigned long start)
 		if (!pud_none(pudp_get(pud)))
 			return;
 	}
-	vmem_free_pages(p4d_deref(p4dp_get(p4d)), CRST_ALLOC_ORDER, NULL);
+	vmem_free_pgtable(p4d_page(p4dp_get(p4d)), CRST_ALLOC_ORDER);
 	p4d_clear(p4d);
 }
 
@@ -425,7 +399,7 @@ static void try_free_p4d_table(pgd_t *pgd, unsigned long start)
 		if (!p4d_none(p4dp_get(p4d)))
 			return;
 	}
-	vmem_free_pages(pgd_deref(pgdp_get(pgd)), CRST_ALLOC_ORDER, NULL);
+	vmem_free_pgtable(pgd_page(pgdp_get(pgd)), CRST_ALLOC_ORDER);
 	pgd_clear(pgd);
 }
 
@@ -511,15 +485,28 @@ static void vmem_remove_range(unsigned long start, unsigned long size)
 int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
 			       struct vmem_altmap *altmap)
 {
-	int ret;
+	if (cpu_has_edat1())
+		return vmemmap_populate_hugepages(start, end, node, altmap);
 
-	mutex_lock(&vmem_mutex);
-	/* We don't care about the node, just use NUMA_NO_NODE on allocations */
-	ret = add_pagetable(start, end, false, altmap);
-	if (ret)
-		remove_pagetable(start, end, false, altmap);
-	mutex_unlock(&vmem_mutex);
-	return ret;
+	return vmemmap_populate_basepages(start, end, node, altmap);
+}
+
+void __meminit vmemmap_set_pmd(pmd_t *pmd, void *p, int node,
+			       unsigned long addr, unsigned long next)
+{
+	set_pmd(pmd, __pmd(__pa(p) | pgprot_val(SEGMENT_KERNEL)));
+	if (!IS_ALIGNED(addr, PMD_SIZE) || !IS_ALIGNED(next, PMD_SIZE))
+		vmemmap_use_new_sub_pmd(addr, next);
+}
+
+int __meminit vmemmap_check_pmd(pmd_t *pmd, int node,
+				unsigned long addr, unsigned long next)
+{
+	if (!pmd_leaf(pmdp_get(pmd)))
+		return 0;
+	vmemmap_use_sub_pmd(addr, next);
+
+	return 1;
 }
 
 #ifdef CONFIG_MEMORY_HOTPLUG
-- 
2.54.0


