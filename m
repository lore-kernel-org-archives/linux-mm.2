Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD1DB606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=V+dWa81W
Received: by kanga.kvack.org (Postfix)
	id 8C8046B06FB; Thu, 10 Dec 2026 00:54:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 878C46B06FD; Thu, 10 Dec 2026 00:54:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 740246B06FE; Thu, 10 Dec 2026 00:54:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 46FCA6B06FB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:54:25 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D5FAA16064C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:54:24 +0000 (UTC)
X-FDA: 85527008448.02.4494E4C
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	by imf01.hostedemail.com (Postfix) with ESMTP id 153C440005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:54:21 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=V+dWa81W;
	spf=pass (imf01.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796882063;
	b=e9RxGcg4dKVjdx6wvf1R/k/xcV/tl0dDriyBdDdmt4QI9LS0sjc3KTx1BhZqyukIN2CMgs
	0AR86EGa9m3j2o/htD0/EPJ7Z/RdByCd4I114b9uOZYnpoVL8yfiqMK/ggyZRAEonqGt1d
	O6KfRbR8RztxOC4Pjoi2UShRfrb0mhg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796882063;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k7YgV4Fd3Jw1uh4B2uBBTQulVryupWXIEkfnLkVbyVQ=;
	b=XArgNfqrmSdxIY2BjmFndRo8IgmSEIw5lBmBUAfhsXmlwvQh5AqIzZ9vm+tUK1+V/iH8CN
	puJzPdWNSj1NQ2K6NWRFfxmh7XRVPihxjeQrj46qdlG/JEV7FjWwc3jErMTBkLqzqe+whf
	T0UzVykysj4sWPmxm2hoSqF1FQbElUQ=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=V+dWa81W;
	spf=pass (imf01.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so674958eec.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 21:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796882061; x=1797486861; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7YgV4Fd3Jw1uh4B2uBBTQulVryupWXIEkfnLkVbyVQ=;
        b=V+dWa81WZFvd1+XZGp7Zgbj/cozz+njr6bfakpSSPVYX8r2cN07SAs89SMpA5HWs9c
         hhEebHGQEsZMpcPIQkbakvHOWxEGeyV6lMxdhInUciAILKCw5IOMHyjrSewZiLcRbGwG
         5yEejV6mbrH5QTPczdoOJIBEtBGigZDBl5pdmSt8hxGz1fyxzUarQFvrHI0hqhAY2ItJ
         SAufv8vZaaz4JjMRFCJP9tjwGwiEGJqWsuh4cZwSOixmwhjqX429Jrg2iw3IfDvtGl3m
         tWLyS2qL+mSYhkiFALssMa0ENS8Z243XedRdYGbz6Riv2npnJjUMVrDi7KwF5pQlKG/3
         NRCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882061; x=1797486861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k7YgV4Fd3Jw1uh4B2uBBTQulVryupWXIEkfnLkVbyVQ=;
        b=dNhyyAq2b/lLrIw8UQoxTDxK8NYIz7JcFTI8gmKlO2L713fyFybgKHnhPAKKWlm9iY
         PTWbMJ8MKjmEkIF/QXsEoV3jmo0qUjUWaJDhipdqRFTnf6lGcjEQFoXYdyyFszrOEnlJ
         VvRFNgIU9weRT2t4KJeZQGxNCYhCORgbDB5hhN5L3jfULCp4q6yRTOCaw6+BvJlNl8rn
         ollGEURw9il8mpA0iT/ZcyuKgLWv9HT8avhXShicZrKgaYRzlZSkH44cABdmxpixKq1O
         Yq/6l7iOhqn4JlnBO74cZhTu4chBPO3mWyCRO9OVpK7VgIZL1mVGyWTn/iMy/2jPsAus
         Ft2A==
X-Forwarded-Encrypted: i=1; AL+hErG1fPpC1UeOBe2DQaWlCtwGRx/BmTQ4uxJm0akDk0hBGNtvvLdepC0S+38uD465p8lNJFQy2uJK/A==@kvack.org
X-Gm-Message-State: AB4q+uHq7qq5ic9QoZ1om4M9GrfeKiVNafRp5xGqqwbs6YkAOFC2z6Hh
	4ckgBpBhaqnZiXuK1ZXl1FpojTX9c5yA32KFSzNkFk9A4nUrISo5fDgMDKaUuDidtpA=
X-Gm-Gg: AZFdTZc3ti0E3CNIfC3eWGzs1PMfMgUja3VS0UnF+fJP+xT5+huKiREgeKztePmOlPJ
	vw0C8usLdYMWd7nXgRxj88RCT4u4Tc+sVG6z7eulLFwnzBtosuhwU74c+1Cc4iQbMyOMmIdKXpl
	Y7bQPlB+6iKil8MYD5Bvb27Oq1VNMnHV0LfkKzhO7JDXk77pn3FlBhCkQb/WQj/iw4MGo81TiLE
	CRUYMg5rheFnGgDCQL2uZ6u73+kEKlAZbOQ5KSKSRJAeefP7wWI/akW8rjxny3mOKwKQHTmBdtf
	WJfFnPm36eKUsavhb32UqADPeqSpoNpi7WyiUy5T/iB5mq2vAoYNKFS+jcxVTqnz2oxF8mNfUTv
	+yqBJkQ9q2PuZ4B5GSMvn2z5E4ApgxPaFyie+ocJy8v6V7hSklLGxlhs0surOY5AAFAYAwU/qW6
	SZi5VUwm9S+bfUfPDTXNJ00tUaUbQC7CB4VxEdUOfdlSQvi0ooqQAQ+icXcEIEpvxw2D2L5cDvk
	5iAJPy3JEiOtWq3QOt1PFYqnxJCccFiONuW2piKK+0Hx6dFfgFKCoi39cwI5ib0gqP4APgX0vkA
	cwfG2QiqxBwvc+/vOxI1NJuCQ18Vg+Ro0AnnLI0A+PMybzm1VyiriKu0T3HIcye49Sc=
X-Received: by 2002:a05:693c:42c1:b0:387:2030:3894 with SMTP id 5a478bee46e88-389bc3aaba2mr5296220eec.35.1796882060695;
        Wed, 09 Dec 2026 21:54:20 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm13965136eec.23.2026.12.09.21.54.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:54:20 -0800 (PST)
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
Subject: [PATCH 1/4] mm: make page-table allocation orders generally available
Date: Thu, 10 Dec 2026 13:54:06 +0800
Message-ID: <20261210055409.21985-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210055409.21985-1-songmuchun@bytedance.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 153C440005
X-Stat-Signature: nrbna97jmh61irycjtch39xhjdg41mmr
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796882061-183701
X-HE-Meta: U2FsdGVkX1+2rauxqfm3mECtLrOQJPcawt/f8HOwOBNcqE8O6oFnr3CPat0WV0gSvH/o1SNqNSgT5B82tx1GK2f3+zvGZ00ip7fHc0Sdc/wu+DslVPESe6Tse7Torkw3KPEi7LXsWl9UPtmhpl13hFzM44P4YLqCA50Gzc31dnbj6/jbnX9gifVRyTtPNZ4+cr6wCZZP2CH2wU5n3P70RXWZIgYtCt2Pi/M67vDBRF7ePJsGyUOEWz+Dm7iP9EyST0HNQZ8he8zdV2ep7HlE2+T1fG7CIZoCcPURs33a0CwEBFgrGjcPqrDfs82FyMaAspJ1nlq27z4TP3cP9r+bzzYXY/ZRVaxbVPmsGpjMi4jBlR3bI4IxofKDBSBrndHa7pWr+qhWxwxQgYPznTcGM0LZyh5dAeNL0lldKdZSQ/Oj897ZKGKvmXlwE41DaM8bwc6c7zfp9k3JknAmDkeLKcuiN3vTZXmqM36eTEIbuvdfc6DtTeaEXYMf9xD6+ItycYW+R1SMKxznCTRW1NMOjhIA9avGzS7lxlXpHqaKRsEgr9aGfnvxLrfv1WXEGucKqHtn6rE0r5MhITmyB1FMAvP5B1eYlBSW8Z2iHNNY8fTzEEiMLTdq+EpcDeJvip9U/zBvZXWnwPuvVmi1Z7PA0XgPVATCvZCEu0zPJpGoO9awm44WIdguI92ujWg7HwpnrOnTDRWbhy1ao9av1y6/GdDlspPmUr5ulW5dLBJ7ppOa1iXz49yiZzl5T9wVKYMFpoVY8exW88/j5nHSNkaeJ+vebJCeRdW0YzLJ37X29j1ZOEpwWJPvwHwmk++qf5DhX8a2vCejoNIIElB3bnYWh278a/XvuYWHn8T8n94Y+ffHn/pcAXU2K2VBQG2TQjVaatR81tXS8++YKCKr1e9DHNNESFw3QK196NGm9ApzUF+2acX9cDduQOrX4AX+UJ45r2WIx+Sz1Kus+dHaDRZ
 YKrxxdvV
 XhJxQT9Sdm09EyHHumBiKT9RD7RpSFRjh9P9DLKQsG4YeiN+BKNtxAsThTsvXYJS0ELUJQtMd+I5UwllV9KiBxg38aoEAw5YDSsSYfTxOYomGHLaEmj35j3NUZEaPPD2XM8jHEBKcfcE2yNKfsDPgIRwhQpD6BP5uT+U2+fX3PIPzRugyxqltoSqTcg76oZKwOIOZNAhdbu/rqRk381hVx1G1XJZ8yl9vO0LYXll4AC4c5o4moe3ug3SaFLyK8XL7iVLHGB+to5up1SKcScM99Kp2HWe9noe/3Hf3M1QLYLulj39eLA8Q6ZO/N7Mg1UzV+hop+4scGyrS++ImD154kf8t6mDZL6rpU+gkXQqbIIMyJGOw1WX9PXCLa39dc0GfWQEbrOlXNJVU54hGDUVtGGq+v46sevYX8HokgvROXUaicOxHHRngaRfIGuedAB69vqZ2FBtfsFneCRCtY0ugcV0qarh8Jenck/gxdFsO8TmpAXC8eH0FGInV9AdSBM4eGtkkS+t0hsm/akm8CmpdLrV5uA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PMD_TABLE_ORDER and PUD_TABLE_ORDER describe the allocation that
backs a page-table level, but their defaults live in
asm-generic/pgalloc.h. Generic page-table users outside that header
therefore cannot rely on them.

Move the defaults to linux/pgtable.h, add the corresponding P4D order
and initialization hook, and make the generic P4D allocator honor both.
Architectures that need multi-page tables can now override the orders
and initialize the complete allocation, while the default remains
order zero.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 include/asm-generic/pgalloc.h | 11 ++---------
 include/linux/pgtable.h       | 24 ++++++++++++++++++++++++
 2 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/include/asm-generic/pgalloc.h b/include/asm-generic/pgalloc.h
index 58847ebcb9dc..69d34f26dbb5 100644
--- a/include/asm-generic/pgalloc.h
+++ b/include/asm-generic/pgalloc.h
@@ -125,10 +125,6 @@ static inline void pte_free(struct mm_struct *mm, struct page *pte_page)
 
 #if CONFIG_PGTABLE_LEVELS > 2
 
-#ifndef PMD_TABLE_ORDER
-#define PMD_TABLE_ORDER	0
-#endif
-
 #ifndef __HAVE_ARCH_PMD_ALLOC_ONE
 /**
  * pmd_alloc_one - allocate memory for a PMD-level page table
@@ -182,10 +178,6 @@ static inline void pmd_free(struct mm_struct *mm, pmd_t *pmd)
 
 #if CONFIG_PGTABLE_LEVELS > 3
 
-#ifndef PUD_TABLE_ORDER
-#define PUD_TABLE_ORDER	0
-#endif
-
 static inline pud_t *__pud_alloc_one_noprof(struct mm_struct *mm, unsigned long addr)
 {
 	gfp_t gfp = GFP_PGTABLE_USER;
@@ -254,11 +246,12 @@ static inline p4d_t *__p4d_alloc_one_noprof(struct mm_struct *mm, unsigned long
 	if (mm == &init_mm)
 		gfp = GFP_PGTABLE_KERNEL;
 
-	ptdesc = pagetable_alloc_noprof(gfp, 0);
+	ptdesc = pagetable_alloc_noprof(gfp, P4D_TABLE_ORDER);
 	if (!ptdesc)
 		return NULL;
 
 	pagetable_p4d_ctor(ptdesc);
+	p4d_init(ptdesc_address(ptdesc));
 
 	if (mm == &init_mm)
 		ptdesc_set_kernel(ptdesc);
diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index bc1353f03b08..c3d17046c51f 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -72,6 +72,23 @@ static inline unsigned long pud_index(unsigned long address)
 #define pgd_index(a)  (((a) >> PGDIR_SHIFT) & (PTRS_PER_PGD - 1))
 #endif
 
+/*
+ * Order of the allocation that holds a page table of the given level.
+ * Architectures whose page tables need more than one page must override
+ * these and fill the whole allocation in their pXd_init().
+ */
+#ifndef PMD_TABLE_ORDER
+#define PMD_TABLE_ORDER	0
+#endif
+
+#ifndef PUD_TABLE_ORDER
+#define PUD_TABLE_ORDER	0
+#endif
+
+#ifndef P4D_TABLE_ORDER
+#define P4D_TABLE_ORDER	0
+#endif
+
 #ifndef kernel_pte_init
 static inline void kernel_pte_init(void *addr)
 {
@@ -93,6 +110,13 @@ static inline void pud_init(void *addr)
 #define pud_init pud_init
 #endif
 
+#ifndef p4d_init
+static inline void p4d_init(void *addr)
+{
+}
+#define p4d_init p4d_init
+#endif
+
 #ifndef pte_offset_kernel
 static inline pte_t *pte_offset_kernel(pmd_t *pmd, unsigned long address)
 {
-- 
2.54.0


