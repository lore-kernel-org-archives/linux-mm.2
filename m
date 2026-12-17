Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEC8B606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSRcE0R9
Received: by kanga.kvack.org (Postfix)
	id A54396B05B8; Thu, 17 Dec 2026 07:17:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FFBC6B05B9; Thu, 17 Dec 2026 07:17:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EE406B05BA; Thu, 17 Dec 2026 07:17:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 69CCC6B05B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:17:45 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id ECBC0C0283
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:17:44 +0000 (UTC)
X-FDA: 85553376048.14.0C64989
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	by imf25.hostedemail.com (Postfix) with ESMTP id F1936A0012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:17:42 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eSRcE0R9;
	spf=pass (imf25.hostedemail.com: domain of zoucaox@gmail.com designates 209.85.215.175 as permitted sender) smtp.mailfrom=zoucaox@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797509863;
	b=U9S+exFrQfZTDP+CcryD428i7FyCPBJKXeK8xvMaQA/bz3gm/qCXBpFcqcV5RH8FfRvWC/
	pLADRokwf0qjLqlx5jV09gEjkt2FaQ+vf3e3uIznLZOdIghB7mZYUa6dZerntuSy0jhRgM
	YYO5E350nlQgUNQr/EFO0A5yTNvcSbs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797509863;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aURJUWcxBcYMgMqHiBjVoi1R6LuykJ7CqumR2qcVmoU=;
	b=N7/c4wfBMEe/+r2PjNa4Z2z0J1V3Z60CJNxHjYI5+Kf2u55Am5IdGD9CHjt7qC4jZkg7ib
	Ut18UMmq1cAzoT9djrkI+lJNva6etXBlMAEyD04PyEPCFG6yZb1GRhzh2DToaWchnbEvdu
	F6hS8owD+j6TGBgsBVT4022V63/fr80=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eSRcE0R9;
	spf=pass (imf25.hostedemail.com: domain of zoucaox@gmail.com designates 209.85.215.175 as permitted sender) smtp.mailfrom=zoucaox@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so519781a12.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509861; x=1798114661; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aURJUWcxBcYMgMqHiBjVoi1R6LuykJ7CqumR2qcVmoU=;
        b=eSRcE0R914pNM1eLwbVvk/4qHqrDDWSth2v71zzANajM+mhJteljxmZ38TDfztyMQC
         L91c3QtZlnKItOcfJXyZ0FZwuhBN+9Vtdg8JSnuNHh/wCk6sZQCd58hH8cKMUOEC3XU2
         WrPL5XwErHOUVuAAzM5XcaarTBuQWfL+L81N1k2t8PB6fFqcajnRnaIWCw2KhY4ozSZw
         KQkWtuX6eUfCoqAn5kOCGqDsUuYIeDqxi5qjyXIVTRoJjnQtS/oSCvYLKE9GntYAI9ig
         FevnV935w6TR7NosPTPW1zMwAxAfcsIGHrbPHWNah+gId0AbOzPrKem2qxfMAChpcwd/
         gy3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509861; x=1798114661;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aURJUWcxBcYMgMqHiBjVoi1R6LuykJ7CqumR2qcVmoU=;
        b=LDfTDAHmOCQRYwdiE1xcnwBQ+v0i4yqRPjMOnyyOl0wjKOik/VcBN5/XNz/RweY+CE
         kDu+dmMLl9ZEaBwxAOFjz+Wl3vpUnFYnv4TOE5xKlVYcsHb5knuxb1fhQu3dFCfW5T88
         Glh95zXez5EEK58W0H4N1C1Rkt6Ft43F4Ij1DHd/ZR0O7b3ms9SO6/3fPQu2XpS36xba
         t69ceyNIbMQcfREmQSNuCmpkYd70GdaYNLCWs2GYaBCoKrxmgqSVSCzS/6V2bd22e3Ue
         rhhCuoZBizdy0vT/EV1Bhi5eEm5Zhrsq6dpLlQbTg3JoDUenwZwzNJv4qmLeCENtCOMG
         I5Kw==
X-Forwarded-Encrypted: i=1; AL+hErEF/ybQIDcaqY+1fSRDsxhdhCqr0UL5Fuf74SfE53xIE+5vBjiDGOKN09SdTinsm2jQtGrj/gmouw==@kvack.org
X-Gm-Message-State: AB4q+uE8zSp1zWh/AHQNGYOHS/83M1g0o+HU1//CdigbmoxtpbaYKZ2s
	L75iZel0QvBash0sTb2jnlWQ+PsNtvQk1KzTBtkMvmU3f/PCvtDLXMXX
X-Gm-Gg: AZFdTZePFThZCsqC1QbooLxxhidr1Il5Ma9bNesgYnHNLpc0jXir9eZ69VuNUaWvvGL
	+60bwGlP/4Jp1U8tpQXkZG0EeFhO2wWPj8iltl64Vpj9HOWp/KFK/7uLTt1FRThtjoK+wBDoXLf
	sH782pWNUO5FkbLRJN5ZkyHawobuszHQwXm54yb82MSWtsGkhfpQ6aR9aHMYji+Hnh8KwjaSmn6
	pnZ1meZKhyGhzjLJe8qeo4jBoqzTSz5ZJePLOW7BZ0aVbaNI9gPopxUygU9iWpm9cdfhy3UXGR9
	3bmE/3vykdatCn2pALwNFvHY95ALoiWtrOeSxZTqYDJDrCR+0CCVcL8g0JtL/GLfEMufBMrL1e+
	s5LFwkyj/ADnmHajMt7rd0sd4yELlkfgbzWG2E5BYudweEHAd5qqBvBdlPqimZ6JzebrL9qWoDA
	pvjsHIlZvS3cYneRxzNqoQWgMgW4Zvd6gJz5ysWq+OtSckwJD9OUXUBJyIweGoUWuUbO4+4i7d8
	Vau3ZOYNT7GMc4FHDOYDaINBkozEqmOHDjJkn8BZho7dV5fIAYIQmytpjuFFdeB9ax0yDj8boKD
	3LxYDa151VmMIKPFkIdrJ2ftDPXtUI+Md2TF8PKBMHc=
X-Received: by 2002:a05:6a21:820b:b0:414:2a07:9549 with SMTP id adf61e73a8af0-429e8d98c32mr2005273637.28.1797509861375;
        Thu, 17 Dec 2026 04:17:41 -0800 (PST)
Received: from [30.26.58.38] ([119.147.10.200])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm6111913a12.1.2026.12.17.04.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:17:40 -0800 (PST)
From: Olice Zou <zoucaox@gmail.com>
X-Google-Original-From: Olice Zou <olicezou@tencent.com>
Date: Thu, 17 Dec 2026 20:17:02 +0800
Subject: [PATCH RFC 1/5] mm: thp: add PARTIAL_THP base operation and
 configuration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-partial-huge-v1-1-9a3fbb223444@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
In-Reply-To: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-trace-kernel@vger.kernel.org, Olice Zou <olicezou@tencent.com>
X-Mailer: b4 0.15.2
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: F1936A0012
X-Rspam-User:
X-Stat-Signature: dj9755ssiaug8zh69rgic7ahmcyue3me
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797509862-801349
X-HE-Meta: U2FsdGVkX19XnGu0cwDxTpzdon0bIEmQeCwa3+M/rugpVF9JivABUmU7A38VUtQDRSkl4/ASJT1nX1LuXZKguo/867AW+fit/PDSgBA+lj1W4WEMhYCQCuswf4OFlYDyk4By20jkV2URLAtKf9/f1TArMwC3/iOogiXPOtMHTPuMSufXO26OghE5Hek/MC9E8AtUmIjIgY62UmWvGS9HPBwFqfZmEK8UN+OwM90Oewvr0PSkev4NMa7d+KW6PsKkTo8xsZE8xpdFM0oyy5lIzSmime0kyxXKuDZu9IEFTwG1aIUJhYmiVLgCPkQgcx+OlGq3ahocehwOWgdkWGjkb+Za5AVHlHDC7nN52w6KdSXtGmKTghPTSRO18kM4w+eOaW5nBi7AdCuy3fZY18/QGOCYmREKF1iEfzjciyOUAB7VD3cb+rOXapRTzwa+j7ONCFvPbtOe01YXqUga6xw1+uSMblRHkIwS9r9BduaGPGE36q6eKUxyl78YlAKMOKj6QeduiJsOlfUTyU/a48052g1vzt3Bq2SQR1jRPAGK3FTQ+44xKX2A8RpCvDOyRZZfqztRThoSIqdl/MqIqa6NyoaBjXOrgV30G6B0NH1Lb9umWwYKDPp04oXtWL4NS5o+m6ilBm2nnJwekn9wDCVFD0t82eT0xXZFAfCzh2b05a05CNvBupgMoXhnWxAk+2b91Y3EzmvCnF0hLLd9Isrd19VEd/4+OIfUbqt10T3TXPiZ9IcnbQk9EMFSbNMA00qXjxLGmrnxQ5wDnDlkUKbNlRpW1SVXSJtYZ5Y7jLNEZbUsx7fmBQSN3luOhZtr2R4D/aEHWzJxxiyWt8x8fbWhB12ltIRGRwBIAqf02YARsglaH4lWuPoEyYEGOiYkhlLaO67aoKGsFFvy9GAYigw0lXX+aGk9vxw+aqwbb0t7e0ZSwo+JFPbZse0LT80J9wy0UM1W9QArmrLFkwKMidY
 j57sFFcH
 bMdHXRugktjo2ikkGVoZ2fpmyO4XtrWBMlmNHcM0zc5H3TKjn6c0LPa9E2tAshYoInSbrDRJgTLEoQxxdPp5lnO604ZqAYCET7OPAO66zJWz0tx2AGl/SIGPxC5CylxgMcnYNZY6PEu0NKI/rZOtqtmXijJU2lDty8V0zxXsgkwPHctG9UEMSJwdM46UFTCvHkZc3c74MLsKyIgwIOH6aw9hiUTw5GkE/tYtqEFiNfH5T0BubUJCUuam9RBUDXt0FQKLM473H5UZ9YRzI0llvoo4LoAhyv/N6ISdBMOa8FJ/UP5O5lhRi12rFuZ/K29Fjbu3XObcwQgnl4G5QOIieLv54WL87FhPDb8RHD//y9BbtMNUpfLLpRbzwRH1RQWOe60ArZNQzCQ25yf6Rpupb7SAzcuUDXwTH4ROcLa63axvQ1Itse02Bbb7cAK3blUMaFd60rKCIcnKSTnAmqpHdWwT+FY0k2GzBB6ShpImJUZGZVruGSnBZU6qitmGzaNMh8sRZnGXPyY4pPcdLTvasbrqHGsHELL2wNY0thmzBNHnQoFOitettSo/6DTT86QBopNELUtyz4LaNA0fMIH/ECBn0VoENOe8Q23hBkXhNcmBy67pgzBtQ/DP0H3I+GMZYzZtfjrqHD+SU4ix+ah78bsnpqQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Partial THP prepares to allocate a 2M folio for anonymous page
mappings. It waits for all 512 pages to be ready, then transfers them
into a huge pmd with a lazy TLB flush; the lazy TLB flush reduces the
IPI interrupt storm.

On the first anonymous page fault in a PMD range where the VMA is
2M-aligned, a single PMD-sized (2M) compound page is allocated and
split into 512 individual 4K pages. Once all 512 pages are mapped, it
is transferred into a huge pmd. A large folio can also be split and
reclaimed by deferred shrink.

This improves physical memory contiguity for anonymous mappings while
retaining normal 4K PTE granularity, which is compatible with swap,
migration, mprotect, and other per-page operations. The pmd SOFTW4 bit
is used to mark a partial pmd.

This patch only adds the configuration items and the MMU page table
flags for PMD/SWAP_PTE; these page table flags are used to mask the
partial state for allocate, free, split and merge of the huge pmd.

Add a "partial" switch into the THP operation modes.

Signed-off-by: Olice Zou <olicezou@tencent.com>
---
 arch/x86/include/asm/pgalloc.h       | 18 +++++++++++++++
 arch/x86/include/asm/pgtable.h       | 21 ++++++++++++++++++
 arch/x86/include/asm/pgtable_types.h |  5 +++++
 include/linux/huge_mm.h              |  6 +++++
 include/linux/page-flags.h           |  3 +++
 include/linux/swap.h                 | 10 +++++++--
 include/linux/swapops.h              | 20 +++++++++++++++++
 include/trace/events/mmflags.h       |  9 +++++++-
 mm/Kconfig                           | 16 ++++++++++++++
 mm/huge_memory.c                     | 43 ++++++++++++++++++++++++++++++++++++
 10 files changed, 148 insertions(+), 3 deletions(-)

diff --git a/arch/x86/include/asm/pgalloc.h b/arch/x86/include/asm/pgalloc.h
index c88691b15f3c..01bcd04b2882 100644
--- a/arch/x86/include/asm/pgalloc.h
+++ b/arch/x86/include/asm/pgalloc.h
@@ -82,6 +82,24 @@ static inline void pmd_populate(struct mm_struct *mm, pmd_t *pmd,
 	set_pmd(pmd, __pmd(((pteval_t)pfn << PAGE_SHIFT) | _PAGE_TABLE));
 }
 
+#ifdef CONFIG_PARTIAL_THP
+/**
+ * pmd_populate_partialthp - Install PTE table with _PAGE_PARTIAL_THP in
+ * single store, Like pmd_populate(), but sets _PAGE_PARTIAL_THP along
+ * with _PAGE_TABLE in a single set_pmd() store.  This ensures lockless
+ * page table walkers never see a non-none PMD without _PAGE_PARTIAL_THP.
+ */
+static inline void pmd_populate_partialthp(struct mm_struct *mm, pmd_t *pmd,
+					struct page *pte)
+{
+	unsigned long pfn = page_to_pfn(pte);
+
+	paravirt_alloc_pte(mm, pfn);
+	set_pmd(pmd, __pmd(((pteval_t)pfn << PAGE_SHIFT) |
+			  _PAGE_TABLE | _PAGE_PARTIAL_THP));
+}
+#endif /* CONFIG_PARTIAL_THP */
+
 #if CONFIG_PGTABLE_LEVELS > 2
 extern void ___pmd_free_tlb(struct mmu_gather *tlb, pmd_t *pmd);
 
diff --git a/arch/x86/include/asm/pgtable.h b/arch/x86/include/asm/pgtable.h
index 000fc6c1ca37..9fb07cfd174c 100644
--- a/arch/x86/include/asm/pgtable.h
+++ b/arch/x86/include/asm/pgtable.h
@@ -588,6 +588,23 @@ static inline pmd_t pmd_mkwrite_novma(pmd_t pmd)
 pmd_t pmd_mkwrite(pmd_t pmd, struct vm_area_struct *vma);
 #define pmd_mkwrite pmd_mkwrite
 
+#ifdef CONFIG_PARTIAL_THP
+static inline unsigned long pmd_partial_thp(pmd_t pmd)
+{
+	return pmd_flags(pmd) & _PAGE_PARTIAL_THP;
+}
+
+static inline pmd_t pmd_mk_partthp(pmd_t pmd)
+{
+	return pmd_set_flags(pmd, _PAGE_PARTIAL_THP);
+}
+
+static inline pmd_t pmd_clear_partial(pmd_t pmd)
+{
+	return pmd_clear_flags(pmd, _PAGE_PARTIAL_THP);
+}
+#endif /* CONFIG_PARTIAL_THP */
+
 /* See comments above mksaveddirty_shift() */
 static inline pud_t pud_mksaveddirty(pud_t pud)
 {
@@ -1024,7 +1041,11 @@ static inline unsigned long pmd_page_vaddr(pmd_t pmd)
 
 static inline int pmd_bad(pmd_t pmd)
 {
+#ifdef CONFIG_PARTIAL_THP
+	return (pmd_flags(pmd) & ~(_PAGE_USER | _PAGE_ACCESSED |  _PAGE_PARTIAL_THP)) !=
+#else
 	return (pmd_flags(pmd) & ~(_PAGE_USER | _PAGE_ACCESSED)) !=
+#endif
 	       (_KERNPG_TABLE & ~_PAGE_ACCESSED);
 }
 
diff --git a/arch/x86/include/asm/pgtable_types.h b/arch/x86/include/asm/pgtable_types.h
index b1a669e775f4..d37c2770eb3a 100644
--- a/arch/x86/include/asm/pgtable_types.h
+++ b/arch/x86/include/asm/pgtable_types.h
@@ -126,6 +126,11 @@
 #define _PAGE_SOFTW4	(_AT(pteval_t, 0))
 #endif
 
+#ifdef CONFIG_PARTIAL_THP
+#define _PAGE_PARTIAL_THP	(_AT(pteval_t, 1) << _PAGE_BIT_SOFTW4)
+#else
+#define _PAGE_PARTIAL_THP	(_AT(pteval_t, 0))
+#endif
 /*
  * The hardware requires shadow stack to be Write=0,Dirty=1. However,
  * there are valid cases where the kernel might create read-only PTEs that
diff --git a/include/linux/huge_mm.h b/include/linux/huge_mm.h
index fac05120ab77..f24a8bf8ceb3 100644
--- a/include/linux/huge_mm.h
+++ b/include/linux/huge_mm.h
@@ -55,6 +55,9 @@ enum transparent_hugepage_flag {
 	TRANSPARENT_HUGEPAGE_DEFRAG_REQ_MADV_FLAG,
 	TRANSPARENT_HUGEPAGE_DEFRAG_KHUGEPAGED_FLAG,
 	TRANSPARENT_HUGEPAGE_USE_ZERO_PAGE_FLAG,
+#ifdef CONFIG_PARTIAL_THP
+	TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG,
+#endif
 };
 
 struct kobject;
@@ -185,6 +188,9 @@ extern unsigned long transparent_hugepage_flags;
 extern unsigned long huge_anon_orders_always;
 extern unsigned long huge_anon_orders_madvise;
 extern unsigned long huge_anon_orders_inherit;
+#ifdef CONFIG_PARTIAL_THP
+extern unsigned long huge_anon_orders_partial;
+#endif
 
 static inline bool hugepage_global_enabled(void)
 {
diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index b0ddc652e76c..a1580df86e00 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -122,6 +122,9 @@ enum pageflags {
 #endif
 #ifdef CONFIG_ARCH_USES_PG_ARCH_3
 	PG_arch_3,
+#endif
+#ifdef CONFIG_PARTIAL_THP
+	PG_partial_thp,
 #endif
 	__NR_PAGEFLAGS,
 
diff --git a/include/linux/swap.h b/include/linux/swap.h
index a3a98dc474c3..65d57ea9417b 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -48,7 +48,7 @@
  */
 #define SWP_PTE_MARKER_NUM 1
 #define SWP_PTE_MARKER     (MAX_SWAPFILES + SWP_HWPOISON_NUM + \
-			    SWP_MIGRATION_NUM + SWP_DEVICE_NUM)
+			    SWP_MIGRATION_NUM + SWP_DEVICE_NUM + SWP_THP_PARTIAL_NUM)
 
 /*
  * Unaddressable device memory support. See include/linux/hmm.h and
@@ -69,6 +69,12 @@
 #define SWP_DEVICE_EXCLUSIVE (MAX_SWAPFILES+SWP_HWPOISON_NUM+SWP_MIGRATION_NUM+2)
 #else
 #define SWP_DEVICE_NUM 0
+#ifdef CONFIG_PARTIAL_THP
+#define SWP_THP_PARTIAL_NUM 1
+#define SWP_THP_PARTIAL_FLAG (MAX_SWAPFILES+SWP_HWPOISON_NUM+SWP_MIGRATION_NUM)
+#else
+#define SWP_THP_PARTIAL_NUM 0
+#endif
 #endif
 
 /*
@@ -102,7 +108,7 @@
 #define MAX_SWAPFILES \
 	((1 << MAX_SWAPFILES_SHIFT) - SWP_DEVICE_NUM - \
 	SWP_MIGRATION_NUM - SWP_HWPOISON_NUM - \
-	SWP_PTE_MARKER_NUM)
+	SWP_THP_PARTIAL_NUM - SWP_PTE_MARKER_NUM)
 
 /*
  * Magic header for a swap area. The first part of the union is
diff --git a/include/linux/swapops.h b/include/linux/swapops.h
index 603f9e3f909c..8b301dad21d3 100644
--- a/include/linux/swapops.h
+++ b/include/linux/swapops.h
@@ -167,6 +167,13 @@ static inline swp_entry_t make_device_exclusive_entry(pgoff_t offset)
 
 #endif /* CONFIG_DEVICE_PRIVATE */
 
+#ifdef CONFIG_PARTIAL_THP
+static inline swp_entry_t make_thp_partial_private_entry(pgoff_t offset)
+{
+	return swp_entry(SWP_THP_PARTIAL_FLAG, offset);
+}
+#endif
+
 #ifdef CONFIG_MIGRATION
 
 static inline swp_entry_t make_readable_migration_entry(pgoff_t offset)
@@ -250,6 +257,19 @@ static inline swp_entry_t make_migration_entry_dirty(swp_entry_t entry)
 
 #endif	/* CONFIG_MIGRATION */
 
+#ifdef CONFIG_PARTIAL_THP
+/**
+ * softleaf_is_thp_partial() - Is this leaf entry a partial THP placeholder?
+ * @entry: Leaf entry.
+ *
+ * Returns: true if the leaf entry is a partial THP entry, otherwise false.
+ */
+static inline bool softleaf_is_thp_partial(swp_entry_t entry)
+{
+	return swp_type(entry) == SWP_THP_PARTIAL_FLAG;
+}
+#endif
+
 #ifdef CONFIG_MEMORY_FAILURE
 
 /*
diff --git a/include/trace/events/mmflags.h b/include/trace/events/mmflags.h
index 3c153b3ad845..4cd422c7b937 100644
--- a/include/trace/events/mmflags.h
+++ b/include/trace/events/mmflags.h
@@ -105,6 +105,12 @@ TRACE_DEFINE_ENUM(___GFP_LAST_BIT);
 #define IF_HAVE_PG_MLOCK(_name)
 #endif
 
+#ifdef CONFIG_PARTIAL_THP
+#define IF_HAVE_PARTIAL_THP(_name) ,{1UL << PG_##_name, __stringify(_name)}
+#else
+#define IF_HAVE_PARTIAL_THP(_name)
+#endif
+
 #ifdef CONFIG_MEMORY_FAILURE
 #define IF_HAVE_PG_HWPOISON(_name) ,{1UL << PG_##_name, __stringify(_name)}
 #else
@@ -157,7 +163,8 @@ IF_HAVE_PG_HWPOISON(hwpoison)						\
 IF_HAVE_PG_IDLE(idle)							\
 IF_HAVE_PG_IDLE(young)							\
 IF_HAVE_PG_ARCH_2(arch_2)						\
-IF_HAVE_PG_ARCH_3(arch_3)
+IF_HAVE_PG_ARCH_3(arch_3)						\
+IF_HAVE_PARTIAL_THP(partial_thp)
 
 #define show_page_flags(flags)						\
 	(flags) ? __print_flags(flags, "|",				\
diff --git a/mm/Kconfig b/mm/Kconfig
index afff1b25b543..05500b95a43c 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -867,11 +867,27 @@ choice
 	  memory footprint of applications without a guaranteed
 	  benefit.
 
+	config PARTIAL_THP
+		bool "partial"
+	help
+	  When enabled, on the first anonymous page fault in a PMD range
+	  where the VMA is 2M-aligned, the kernel will allocate a single
+	  PMD-sized (2M) compound page, split it into 512 individual 4K
+	  pages, wait for all 512 pages to be mapped, then transfer them
+	  into a huge pmd; pages can also be reclaimed by deferred shrink.
+
+	  This improves physical memory contiguity for anonymous mappings
+	  while retaining normal 4K PTE granularity, which is compatible
+	  with swap, migration, mprotect, and other per-page operations.
+
+	  If unsure, say N.
+
 	config TRANSPARENT_HUGEPAGE_NEVER
 		bool "never"
 	help
 	  Disable Transparent Hugepage by default. It can still be
 	  enabled at runtime via sysfs.
+
 endchoice
 
 choice
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index d065b26a94df..bac80f0efdcc 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -90,6 +90,7 @@ static struct shrinker *huge_zero_folio_shrinker;
 unsigned long huge_anon_orders_always __read_mostly;
 unsigned long huge_anon_orders_madvise __read_mostly;
 unsigned long huge_anon_orders_inherit __read_mostly;
+unsigned long huge_anon_orders_partial __read_mostly;
 static bool anon_orders_configured __initdata;
 
 static inline bool file_thp_enabled(const struct vm_area_struct *vma)
@@ -421,12 +422,29 @@ static ssize_t enabled_show(struct kobject *kobj,
 	const char *output;
 
 	if (test_bit(TRANSPARENT_HUGEPAGE_FLAG, &transparent_hugepage_flags))
+#ifdef CONFIG_PARTIAL_THP
+		output = "partial [always] madvise never";
+#else
 		output = "[always] madvise never";
+#endif
 	else if (test_bit(TRANSPARENT_HUGEPAGE_REQ_MADV_FLAG,
 			  &transparent_hugepage_flags))
+#ifdef CONFIG_PARTIAL_THP
+		output = "partial always [madvise] never";
+#else
 		output = "always [madvise] never";
+#endif
+#ifdef CONFIG_PARTIAL_THP
+	else if (test_bit(TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG,
+			  &transparent_hugepage_flags))
+		output = "[partial] always madvise never";
+#endif
 	else
+#ifdef CONFIG_PARTIAL_THP
+		output = "partial always madvise [never]";
+#else
 		output = "always madvise [never]";
+#endif
 
 	return sysfs_emit(buf, "%s\n", output);
 }
@@ -448,13 +466,22 @@ static const char * const anon_enabled_mode_strings[] = {
 enum global_enabled_mode {
 	GLOBAL_ENABLED_ALWAYS	= 0,
 	GLOBAL_ENABLED_MADVISE	= 1,
+#ifdef CONFIG_PARTIAL_THP
+	/* PARTIAL must match its slot in thp_flags[] below. */
+	GLOBAL_ENABLED_PARTIAL	= 2,
+	GLOBAL_ENABLED_NEVER	= 3,
+#else
 	GLOBAL_ENABLED_NEVER	= 2,
+#endif
 };
 
 static const char * const global_enabled_mode_strings[] = {
 	[GLOBAL_ENABLED_ALWAYS]		= "always",
 	[GLOBAL_ENABLED_MADVISE]	= "madvise",
 	[GLOBAL_ENABLED_NEVER]		= "never",
+#ifdef CONFIG_PARTIAL_THP
+	[GLOBAL_ENABLED_PARTIAL]	= "partial",
+#endif
 };
 
 static bool set_global_enabled_mode(enum global_enabled_mode mode)
@@ -462,6 +489,9 @@ static bool set_global_enabled_mode(enum global_enabled_mode mode)
 	static const unsigned long thp_flags[] = {
 		TRANSPARENT_HUGEPAGE_FLAG,
 		TRANSPARENT_HUGEPAGE_REQ_MADV_FLAG,
+#ifdef CONFIG_PARTIAL_THP
+		TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG,
+#endif
 	};
 	enum global_enabled_mode m;
 	bool changed = false;
@@ -1155,11 +1185,24 @@ static int __init setup_transparent_hugepage(char *str)
 		set_bit(TRANSPARENT_HUGEPAGE_REQ_MADV_FLAG,
 			&transparent_hugepage_flags);
 		ret = 1;
+#ifdef CONFIG_PARTIAL_THP
+	} else if (!strcmp(str, "partial")) {
+		clear_bit(TRANSPARENT_HUGEPAGE_FLAG,
+			  &transparent_hugepage_flags);
+		clear_bit(TRANSPARENT_HUGEPAGE_REQ_MADV_FLAG,
+			&transparent_hugepage_flags);
+		set_bit(TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG, &transparent_hugepage_flags);
+		ret = 1;
+#endif
 	} else if (!strcmp(str, "never")) {
 		clear_bit(TRANSPARENT_HUGEPAGE_FLAG,
 			  &transparent_hugepage_flags);
 		clear_bit(TRANSPARENT_HUGEPAGE_REQ_MADV_FLAG,
 			  &transparent_hugepage_flags);
+#ifdef CONFIG_PARTIAL_THP
+		clear_bit(TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG,
+			&transparent_hugepage_flags);
+#endif
 		ret = 1;
 	}
 out:

-- 
2.34.1


