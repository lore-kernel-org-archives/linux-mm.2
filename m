Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBA4D606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLwpSX0b
Received: by kanga.kvack.org (Postfix)
	id AEAC26B05B9; Thu, 17 Dec 2026 07:17:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC16B6B05BA; Thu, 17 Dec 2026 07:17:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 989ED6B05BB; Thu, 17 Dec 2026 07:17:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6F6256B05B9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:17:56 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EFD0AC0220
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:17:55 +0000 (UTC)
X-FDA: 85553376510.04.FBEC317
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	by imf06.hostedemail.com (Postfix) with ESMTP id E5FC0180011
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:17:53 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nLwpSX0b;
	spf=pass (imf06.hostedemail.com: domain of zoucaox@gmail.com designates 209.85.215.172 as permitted sender) smtp.mailfrom=zoucaox@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797509874;
	b=Muwq5N3bp8nH9K6mbM3pFQTmTMPJLP7JOkm3DidhgnkbiRZERtlOihm6oR1wFAY75fYii2
	E7neiHf68oOqkZVqPyGsmtXrgk3cIxqMwTQNSya0HXR/ZW9RVVhVQkMH3/auem5IJ7ugat
	wFmlmVsnhF3OJcawrImQ4QqgUWpNMpA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797509874;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Cnek9SQZSD/KHOQqZiBeBhRByDDmcsEZZwyUkX0D6ZM=;
	b=qzasDUNFhZZPQMRBuw5eOTKPzb/bl96lJ5ZWLktMd0zUjKeS05vQMZliMApaHLQDbDwYrP
	WMU0S+4cgFyE6o8GilBELeM3W5eZSzP99LyaYUWMswJPvYL6jKzAcw2YG5rL85oc+C82BO
	MHotm4kXgAdBRWDyNM/WTQrQxvBkVKM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nLwpSX0b;
	spf=pass (imf06.hostedemail.com: domain of zoucaox@gmail.com designates 209.85.215.172 as permitted sender) smtp.mailfrom=zoucaox@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so485088a12.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509873; x=1798114673; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cnek9SQZSD/KHOQqZiBeBhRByDDmcsEZZwyUkX0D6ZM=;
        b=nLwpSX0bWk6Ps/egavaWV8p7Izw+5vpdj8dsaSNKpCRbA3se97BGTYFQBKYP8DhLTh
         N5DAFihfr73qkkcVnMHsVNUBprBTfj0qWBBLEVEyfFCBDCw2z1M/z3rB62PFDwOA+rPy
         KRCUm3hzynHEfCKvyiUZ5nV+9MpiiZtaGY/2Z0bKC7Ryt/DezX8jK6TBGLLbaa9GT5d4
         Q5Vm+vmH1HN870b+wLMYWMToOabe21QzhWdzvxGbv8mBe2UKVzDMBj7hA4VjAxD6/JBn
         aXP3m+4U69aT2eVm/Hn5ST8J9782zUZbBsPbkPyggXtuYsj2kEYTw0AicSlR3SUJJH1u
         rPVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509873; x=1798114673;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cnek9SQZSD/KHOQqZiBeBhRByDDmcsEZZwyUkX0D6ZM=;
        b=gU52fRdS98gdLOyXhx+WUXgA25cYgUxCRJrxVZ/irg8r7lyHDO/fC8V9ZwK3cjzUC7
         AHEJJCyT8WQCIjudC8eUxHdF1sUQth7Q4rVdHsIWx4Td4iSfZBx9a/yJ5uoU7yL8GNqF
         AgW8BtPJi7d0rLjVIymNm8Rfx4Gqq+02Yn6KGnW/qVOWBlpUH9W0it7A0CEtocHwrNSw
         iOJHQd/J9BY41oHLZTIlecoLgFCTzonLf0v397d2UdGURl0j7AcuB1hxfA7nj1mIA60u
         mYZaXBFPsyg2z2UH0EFGZzmudmC9E41vyGCfQISKTOp9mFLMsuTPwhrZDjslQNj4lyHS
         VVrg==
X-Forwarded-Encrypted: i=1; AL+hErEgZUqwk7RRddP7ef7zB+E0bZzLPWl4Hn4vuvOl1ro3BVfDzOfKqJDX9tPz78vX6T2Yc/4B/P5T4g==@kvack.org
X-Gm-Message-State: AB4q+uFsUpoyBBauyAUR0Tpc0kwZHoAEfqrVtlhbz+UNoURVVdKayEiQ
	a0K8h2FNuIyJ6bBAUWfPtdfl2rZdelogpLBklZCfMmhSJNDJMzB/BOTL
X-Gm-Gg: AZFdTZd527XhGUj5eaEeZ5l7gR/qdq3CWESz3vGTme5K6WZsntznQjUgC+oww3niTkF
	OhJYMFuZstXDgO1qIdDeSvUQU9LkDA4HAZFdpivDAQsKUg2Ku5CiZkZkN1spqVM5RWED706fC2n
	ad+qZxQf0HmV9Mu3x8xK6pDcDGhe9D/b8hdzpl7/iaMRPgOmXk8Fg0H6vKA7rD7iydSb5PImlyt
	yz8Vdj6AIvoLBnBHqihB2nMG/xcUb7cK2d1+cGkQpDw7UfTqNY07775+Dy0EmBqgwbtLJpzVVZl
	uJ2weya5UJPG7fCHdZgy25ASGRjL3KN/8BJ0779vNFMlTh03dRif0PMHk1NFLwFXFzlLXt/MEcQ
	yXOjiRclTVtCW7K7N442gODioC7beQVKwyvrYvXgyUgzg8lMDGDps34vCB0ZX7DdU71/1Ptuwmq
	2tpNUGBsbY8BmrQ06Jkq4pB3GLDDIkx06B554zgm5XVsISgP+8ryq1ZfzuJV/x9bJWKXmVlJGtZ
	PLsli6mW2FGabrmyp1/UN9TQTnV9LrAtD02XVFDUgNPrgZeRd5UlRHLo7sUjW+ix0iwBEuV5wl6
	oCwkgwu9Q3V6AgSN8okjNT/KrgITkwVYMrvoPqoV/g==
X-Received: by 2002:a05:6a20:2d2c:b0:3f8:565b:b608 with SMTP id adf61e73a8af0-429e98a94e2mr1981658637.40.1797509872585;
        Thu, 17 Dec 2026 04:17:52 -0800 (PST)
Received: from [30.26.58.38] ([119.147.10.200])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm6111913a12.1.2026.12.17.04.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:17:52 -0800 (PST)
From: Olice Zou <zoucaox@gmail.com>
X-Google-Original-From: Olice Zou <olicezou@tencent.com>
Date: Thu, 17 Dec 2026 20:17:03 +0800
Subject: [PATCH RFC 2/5] mm: thp: partial: add partial large folio fault
 and huge pmd transfer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-partial-huge-v1-2-9a3fbb223444@tencent.com>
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
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E5FC0180011
X-Stat-Signature: 6m6tq7kyhzhn6ejtdedx36ryp8cok6nu
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797509873-806655
X-HE-Meta: U2FsdGVkX182ZidjHD82z83312LPPDnwtve9RtFhOEYdUiplK06uu9oMx/rQMSVAYCFAdElhUpfO6BrbjGuEQap5/HLEA0nsh89gogLcS0nU08ehzuqVSzvNEWhxJztwst1CoYLnyosYKywKJXyF07+FJSKMdhia70E+n05JsJHZYzAGTX94lTz6csxJOvEs666sbWqhxaDzdeelb8Pm+OcafFD7g+IOXJKnCcoEjgBAV7OdPp82nAQcgQ25EWNmjbqU8BwpF2qtJj18TZo8IHilgbyzPTCb/xRAcYP0yzqcRQikufzjVP/nGy4rP7eKTHsKzSQo57cDwtLYbJI0s0FrbsBbFgvc9NNO/JIzkyC+guCf+LbmFZ7WKv+o619dOzrIOHfp4o/TO32Dqu2BK29b7kA5pwpRlF6E1sfI9dXAaNRW0c75xOF/LQPVDu2fQ0kLuN7rfxPcWqWTnFT7XVcYn6vTYmc4lqnA0X7GFTB9kyru2f3/EabSy1S79iYbSPRZk1tBls235v2Uv99QNggHrS6PROl0RjA9W50c6rUnJlkMGwfpz6dzQQwk8EjA4Wz9sUBn4wEROoTJtyER4kGtc/KxqxJn4K2oznvFB8EVjT3kKSBieqAZPGQuIy/LduyhhFT/pTvopa6U7tP48bidHf3SKEA1HeubLBEzIuXFEQwFdUiphv0lv+qnm9gubdFUqNqOO0wcaMHlIL4/DwSwdper7FTyrqBjAk/kmKIuZjBklu75eQtbopAzykR+HFr5cZKcILIFyPhN2jzb9oPPkxsk/JFWN2nuZ0+OPcXbSdGjaZfFIozxvTifduO0FJAMk2U4tfQprTx0kNDQJ+wry835pOKVt8aQegDmLJvnbaKkFNJ0zfBqOtLYjo68Q5iuNSxR4fu+AxcOv67axKQ9Agu7eZ9N9dR9i2C9mUffGuJC2KRqsGiB4DanjHW6rpLMznWBVJg4wCEVE0U
 3yKJoa9o
 SKoKlQgP7Qb+25OOHErS1zYpgFeIih5L+Vidg/fkShNIpZpm2+aUe0m4SKFJ8VmCnWBXAIWxrM4OAUNmppzDr3jfrpyXHDwLsgaRgpjtdu/S/gSDNBzOtVxobZBnYrCTW/F/f/sEvDXFaD+cBCrzjnCQgHpA5GuBuwfm2k9LvaQqm+uK+0HIn6ufMmMtNvQhD4/T6pCLOFHIIrAm7VuKQ520EBDE85VKy/COzZ01QZlH2ABS+oF7jIG3VSS5CL2imv46raS3j5faNvd3w0OImJlJ3U6wRH5LS3vUs0i5JQf2R9joekm50mlpKLxoWZDMJi2xJBiPMzcsnxxEXNvevh1/8Qa5sxC/G37f/KEe0BzRMGF4aHgugSyw1tlkmmnyUoRHlwgjsC+N5dxEKQlo7IaPrPiXEP6eLmZu2VRJnjmMDJlS1jFWBd0m0COjyqcTmqI9ig3Z0xdDfNCjwcY/DoF+CbEabm7C49zSU+mzBMiBgNsDXeYIe4L64shFWB7WOJNzfNt5F73r+cjb2johqbhVsGMQQthD5k72zE8HCzhAx7z/veuWYrAK3WOFIsvo0sQrQjUMHEwoILzmb5gFdJHU6BtD/PGwh7mJhPo/+SZNyeVS8tUv4ybuSC9W4jlidglgsCK9b6MRQ0zZw2H+elFbffev+JnPjLEX4rQDbclebtZU36nKWEJMoiA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

partial huge transfer is preallocating a huge folio in page fault, it uses
pmd SOFTW4 bit to set as partial pmd, it is designed as follows:

1. preallocate a huge folio and set pte0 with partial swap flags
2. all the 512 ptes fault is the partial mapped of huge folio

first page fault:

    write(0x200000, 0, 14)
	     |
	     V
	------------
	| pmd none | ---> partial fault -> 1. allocate pmd with partial flag
	------------                       2. allocate huge folio
	     |                             3. set pte0 with swap partial and
	     V				      map folio index 0 page
	other fault
    -------------------------------------
    |pte0 swap| null | null | ... | null| <=  512 ptes
    -------------------------------------
		    |   page fault in index 2
		    V   folio_page()
    ------------------------------------
    |pte0 swap| null | pte | ... | null|  <=  partial folio fault map
    ------------------------------------
		    |   page fault in index 2
		    V   map the offset page by folio_page(folio, index);
    ------------------------------------
    |pte0|pte1|pte2||pte3| ... | pte511| <=  512 pages of huge folio mapped
    ------------------------------------
		    |
		    V  later it will be transferred into a huge pmd
                ----------
                |huge pmd|
                ----------

there are a lot of race conditions in zap pte or pte cow, so there are
some place to clear_partial_huge_pmd_lock for clean partial pmd.

Signed-off-by: Olice Zou <olicezou@tencent.com>
---
 include/linux/huge_mm.h    |  21 ++
 include/linux/page-flags.h |  13 ++
 include/linux/rmap.h       |   5 +
 mm/huge_memory.c           | 536 +++++++++++++++++++++++++++++++++++++++++++++
 mm/madvise.c               |  14 ++
 mm/memory.c                |  89 ++++++++
 mm/rmap.c                  |  54 +++++
 7 files changed, 732 insertions(+)

diff --git a/include/linux/huge_mm.h b/include/linux/huge_mm.h
index f24a8bf8ceb3..eac7e1f7ee25 100644
--- a/include/linux/huge_mm.h
+++ b/include/linux/huge_mm.h
@@ -348,6 +348,27 @@ unsigned long thp_vma_allowable_orders(struct vm_area_struct *vma,
 	return __thp_vma_allowable_orders(vma, vm_flags, type, orders);
 }
 
+#ifdef CONFIG_PARTIAL_THP
+extern int zap_partial_thp_pmd(struct mm_struct *mm, struct vm_area_struct *vma,
+			pmd_t *pmd, unsigned long addr);
+extern vm_fault_t create_partial_huge_pmd(struct vm_fault *vmf);
+extern vm_fault_t partial_meta_fault(struct vm_fault *vmf, bool is_swap);
+extern void split_partial_thp_pmd(struct mm_struct *mm, struct vm_area_struct *vma,
+			   pmd_t *pmd, unsigned long addr);
+extern int clear_partial_huge_pmd_lock(struct mm_struct *mm, struct vm_area_struct *vma,
+		 pmd_t *pmd, unsigned long addr, bool locked);
+static inline bool thp_partial_vma_allowable(struct vm_area_struct *vma,
+				       vm_flags_t vm_flags,
+				       unsigned long tva_flags,
+				       unsigned long orders)
+{
+	if (!vma_is_anonymous(vma))
+		return 0;
+
+	return test_bit(TRANSPARENT_HUGEPAGE_PARTIAL_MAPPED_FLAG, &transparent_hugepage_flags);
+}
+#endif
+
 struct thpsize {
 	struct kobject kobj;
 	struct list_head node;
diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index a1580df86e00..04ab1f56800b 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -695,6 +695,14 @@ PAGEFLAG(VmemmapSelfHosted, vmemmap_self_hosted, PF_ANY)
 PAGEFLAG_FALSE(VmemmapSelfHosted, vmemmap_self_hosted)
 #endif
 
+#ifdef CONFIG_PARTIAL_THP
+FOLIO_FLAG(partial_thp, FOLIO_HEAD_PAGE)
+__FOLIO_SET_FLAG(partial_thp, FOLIO_HEAD_PAGE)
+__FOLIO_CLEAR_FLAG(partial_thp, FOLIO_HEAD_PAGE)
+#else
+FOLIO_FLAG_FALSE(partial_thp)
+#endif
+
 /*
  * On an anonymous folio mapped into a user virtual memory area,
  * folio->mapping points to its anon_vma, not to a struct address_space;
@@ -1172,6 +1180,11 @@ static __always_inline void __ClearPageAnonExclusive(struct page *page)
 #define __PG_MLOCKED		0
 #endif
 
+#ifdef CONFIG_PARTIAL_THP
+#define __PG_PARTIAL_THP	(1UL << PG_partial_thp)
+#else
+#define __PG_PARTIAL_THP 0
+#endif
 /*
  * Flags checked when a page is freed.  Pages being freed should not have
  * these flags set.  If they are, there is a problem.
diff --git a/include/linux/rmap.h b/include/linux/rmap.h
index 74cca0e3c726..c4a307ee0b9d 100644
--- a/include/linux/rmap.h
+++ b/include/linux/rmap.h
@@ -431,6 +431,11 @@ void hugetlb_add_anon_rmap(struct folio *, struct vm_area_struct *,
 void hugetlb_add_new_anon_rmap(struct folio *, struct vm_area_struct *,
 		unsigned long address);
 
+#ifdef CONFIG_PARTIAL_THP
+void folio_add_new_anon_rmap_pte_partial(struct folio *folio,
+	struct page *page, struct vm_area_struct *vma,
+	unsigned long address, unsigned long page_address);
+#endif
 /* See folio_try_dup_anon_rmap_*() */
 static inline int hugetlb_try_dup_anon_rmap(struct folio *folio,
 		struct vm_area_struct *vma)
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index bac80f0efdcc..dcc5c5df69cf 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -5394,4 +5394,540 @@ void remove_migration_pmd(struct page_vma_mapped_walk *pvmw, struct folio *folio
 	update_mmu_cache_pmd(vma, address, pvmw->pmd);
 	trace_remove_migration_pmd(address, pmd_val(pmde));
 }
+#ifdef CONFIG_PARTIAL_THP
+#define PARTIAL_THP_PGTABLE_PAGE_IDX	5
+
+static inline void partial_thp_set_pgtable(struct folio *folio, pgtable_t pgtable)
+{
+	folio_page(folio, PARTIAL_THP_PGTABLE_PAGE_IDX)->private = (unsigned long)pgtable;
+}
+
+static inline pgtable_t partial_thp_get_pgtable(struct folio *folio)
+{
+	return (pgtable_t)(folio_page(folio, PARTIAL_THP_PGTABLE_PAGE_IDX)->private);
+}
+
+/*
+ * PTE-fault counter for partial THP folios.
+ *
+ * We store the count of PTE-faulted pages in folio_page(folio, 4)->private.
+ * This tail page field is initialized to 0 by prep_compound_tail() and not
+ * checked on free, making it safe for reuse as metadata.
+ */
+#define PARTIAL_THP_META_PAGE_IDX	4
+
+static inline atomic_long_t *partial_thp_faulted_ptr(struct folio *folio)
+{
+	return (atomic_long_t *)&folio_page(folio, PARTIAL_THP_META_PAGE_IDX)->private;
+}
+
+static inline void partial_thp_init_faulted(struct folio *folio)
+{
+	atomic_long_set(partial_thp_faulted_ptr(folio), 0);
+}
+
+static inline long partial_thp_inc_faulted(struct folio *folio)
+{
+	return atomic_long_inc_return(partial_thp_faulted_ptr(folio));
+}
+
+void partial_thp_dec_faulted(struct folio *folio)
+{
+	atomic_long_dec(partial_thp_faulted_ptr(folio));
+}
+
+long partial_thp_faulted_count(struct folio *folio)
+{
+	return atomic_long_read(partial_thp_faulted_ptr(folio));
+}
+
+void partial_thp_faulted_sub(long val, struct folio *folio)
+{
+	return atomic_long_sub(val, partial_thp_faulted_ptr(folio));
+}
+
+/**
+ * split_partial_thp_pmd - Split a partial THP folio in-place into order-0 pages.
+ *
+ * @mm:   The mm_struct
+ * @vma:  The VMA
+ * @pmd:  Pointer to the PMD entry (carries _PAGE_PARTIAL_THP)
+ * @addr: Any address within the PMD range
+ *
+ * This is the partial THP equivalent of __split_huge_pmd().  It:
+ *  1. Clears _PAGE_PARTIAL_THP from the PMD.
+ *  2. Clears pte0's thp_partial swap entry placeholder and drops its ref.
+ *  3. Splits the underlying compound folio in-place via
+ *     split_huge_page_to_list_to_order() — no page copying needed, the
+ *     physical pages stay where they are; only the compound metadata is
+ *     dissolved so each sub-page becomes an independent order-0 folio.
+ *
+ * After this function returns, each PTE points to an independent order-0
+ * page.  CoW, swap, migrate etc. all work via standard paths.
+ *
+ * Caller MUST hold mmap_lock for write (fork holds it for write).
+ * This excludes concurrent page faults (partial_meta_fault) which need
+ * mmap_lock for read, preventing races on pte0 and the PMD partial flag.
+ */
+void split_partial_thp_pmd(struct mm_struct *mm, struct vm_area_struct *vma,
+			   pmd_t *pmd, unsigned long addr)
+{
+	unsigned long pmd_start = addr & HPAGE_PMD_MASK;
+	struct folio *folio = NULL;
+	spinlock_t *ptl;
+	pte_t *pte_base;
+	pte_t pte0_val;
+
+	/* Step 1: Clear _PAGE_PARTIAL_THP from PMD */
+	clear_partial_huge_pmd_lock(mm, vma, pmd, addr, false);
+
+	/* Step 2: Clear pte0's swap entry placeholder and find the folio */
+	pte_base = pte_offset_map_lock(mm, pmd, pmd_start, &ptl);
+	if (!pte_base)
+		return;
+
+	pte0_val = ptep_get(pte_base);
+	if (!pte_none(pte0_val) && !pte_present(pte0_val)) {
+		swp_entry_t entry = softleaf_from_pte(pte0_val);
+
+		if (softleaf_is_thp_partial(entry)) {
+			struct page *page = pfn_to_page(swp_offset(entry));
+
+			folio = page_folio(page);
+			/*
+			 * Pin folio BEFORE dropping the alloc ref, to prevent
+			 * the folio from being freed if this was the last ref.
+			 */
+			folio_get(folio);
+			/*
+			 * Remove rmap for page 0 that was set up by
+			 * folio_add_new_anon_rmap_pte_partial() at creation
+			 * time.  The page was never mapped present but rmap
+			 * and mapcount were initialized.
+			 */
+			folio_remove_rmap_pte(folio, page, vma);
+			pte_clear(mm, pmd_start, pte_base);
+			/* Drop the alloc ref held by the swap entry */
+			folio_put(folio);
+		}
+	}
+
+	/* If pte0 was already present, find folio from it */
+	if (!folio && pte_present(pte0_val)) {
+		folio = page_folio(pfn_to_page(pte_pfn(pte0_val)));
+		folio_get(folio);
+	}
+
+	/* Try to find folio from any present PTE if still not found */
+	if (!folio) {
+		int i;
+
+		for (i = 1; i < HPAGE_PMD_NR; i++) {
+			pte_t val = ptep_get(pte_base + i);
+
+			if (pte_present(val)) {
+				folio = page_folio(pfn_to_page(pte_pfn(val)));
+				folio_get(folio);
+				break;
+			}
+		}
+	}
+
+	if (!folio) {
+		pte_unmap_unlock(pte_base, ptl);
+		return;
+	}
+
+	/* folio is already pinned (folio_get above), safe to drop pte lock */
+	pte_unmap_unlock(pte_base, ptl);
+
+	if (!folio_test_large(folio)) {
+		folio_put(folio);
+		return;
+	}
+
+	/* Step 3: Split the compound folio in-place into order-0 pages.
+	 *
+	 * split_huge_page_to_list_to_order() requires the folio to be locked.
+	 * It dissolves the compound structure: each sub-page becomes an
+	 * independent order-0 folio with its own refcount and mapcount.
+	 * The physical pages and existing PTEs remain unchanged.
+	 */
+	folio_lock(folio);
+	if (folio_test_large(folio))
+		split_huge_page_to_list_to_order(&folio->page, NULL, 0);
+	folio_unlock(folio);
+	folio_put(folio);
+}
+
+
+/**
+ * zap_partial_thp_pmd - Fully tear down a partial THP PMD.
+ *
+ * @mm:   The mm_struct
+ * @vma:  The VMA
+ * @pmd:  Pointer to the PMD entry
+ * @addr: Any address within the PMD range
+ *
+ * Completely removes a partial THP mapping:
+ *  1. Detaches the PTE page table from PMD (PMD becomes none)
+ *  2. Walks all PTEs: unmaps present pages (rmap + folio_put),
+ *     clears pte0 swap entry (rmap + folio_put)
+ *  3. Flushes TLB for the 2M range
+ *  4. Frees the PTE page table
+ *
+ * After return, the PMD is none — as if the mapping never existed.
+ * Use this instead of clear_partial_huge_pmd_lock when you want to
+ * fully release all resources rather than falling through to zap_pte_range.
+ */
+int zap_partial_thp_pmd(struct mm_struct *mm, struct vm_area_struct *vma,
+			pmd_t *pmd, unsigned long addr)
+{
+	spinlock_t *ptl;
+	unsigned long pmd_start;
+	pte_t *pte_base;
+	pgtable_t pgtable;
+	int i;
+
+	pmd_start = addr & HPAGE_PMD_MASK;
+
+	ptl = pmd_lock(mm, pmd);
+	if (pmd_none(*pmd)) {
+		spin_unlock(ptl);
+		return addr;
+	}
+	if (!pmd_partial_thp(*pmd)) {
+		/* Not partial — leave it for normal zap path */
+		spin_unlock(ptl);
+		return addr;
+	}
+
+	/* Detach PTE table from PMD: set PMD to none */
+	pgtable = pmd_pgtable(*pmd);
+	pmd_clear(pmd);
+	mm_dec_nr_ptes(mm);
+	spin_unlock(ptl);
+
+	/* Walk the detached PTE table and unmap everything */
+	pte_base = (pte_t *)page_address(pgtable);
+
+	for (i = 0; i < HPAGE_PMD_NR; i++) {
+		pte_t pte_val = pte_base[i];
+
+		if (pte_none(pte_val))
+			continue;
+
+		if (pte_present(pte_val)) {
+			struct page *page = pfn_to_page(pte_pfn(pte_val));
+			struct folio *folio = page_folio(page);
+
+			folio_remove_rmap_pte(folio, page, vma);
+			add_mm_counter(mm, MM_ANONPAGES, -1);
+			folio_put(folio);
+		} else {
+			/* Non-present: handle thp_partial swap entry (pte0) */
+			swp_entry_t entry = softleaf_from_pte(pte_val);
+
+			if (softleaf_is_thp_partial(entry)) {
+				struct page *page = pfn_to_page(swp_offset(entry));
+				struct folio *folio = page_folio(page);
+
+				folio_remove_rmap_pte(folio, page, vma);
+				folio_put(folio);
+			}
+		}
+	}
+
+	/* Flush TLB for the entire 2M range */
+	flush_tlb_range(vma, pmd_start, pmd_start + HPAGE_PMD_SIZE);
+
+	/* Free the PTE page table */
+	pte_free(mm, pgtable);
+
+	return addr;
+}
+
+
+int clear_partial_huge_pmd_lock(struct mm_struct *mm, struct vm_area_struct *vma,
+		 pmd_t *pmd, unsigned long addr, bool locked)
+{
+	spinlock_t *ptl;
+	unsigned long pmd_start;
+
+	pmd_start = addr & HPAGE_PMD_MASK;
+
+	/*
+	 * Clear the _PAGE_PARTIAL_THP flag from the PMD so that subsequent
+	 * zap_pte_range() sees a normal (non-partial) page table and can
+	 * properly zap all PTEs including pte0's swap entry.
+	 */
+	if (!locked)
+		ptl = pmd_lock(mm, pmd);
+
+	if (pmd_partial_thp(*pmd)) {
+		struct folio *folio;
+		struct page *pte_page = pmd_page(*pmd);
+		pmd_t entry = pmd_clear_partial(*pmd);
+
+		folio = (struct folio *)(pte_page->__folio_index);
+		folio_clear_partial_thp(folio);
+		set_pmd_at(mm, pmd_start, pmd, entry);
+	}
+
+	if (!locked)
+		spin_unlock(ptl);
+
+	return addr;
+}
+
+vm_fault_t partial_meta_fault(struct vm_fault *vmf, bool is_swap)
+{
+	struct vm_area_struct *vma = vmf->vma;
+	struct mm_struct *mm = vma->vm_mm;
+	unsigned long pmd_start;
+	struct folio *folio;
+	struct page *page;
+	pte_t entry;
+	pte_t *pte_base, *index_pte;
+	pte_t pte0;
+	spinlock_t *ptl;
+	swp_entry_t swp_entry;
+	int index;
+
+	pmd_start = vmf->address & HPAGE_PMD_MASK;
+	index = (vmf->address - pmd_start) >> PAGE_SHIFT;
+
+	pte_base = pte_offset_map_lock(mm, vmf->pmd, pmd_start, &ptl);
+	if (!pte_base) {
+		clear_partial_huge_pmd_lock(mm, vma, vmf->pmd, pmd_start, false);
+
+		return is_swap ? 0 : VM_FAULT_FALLBACK;
+	}
+
+	/*
+	 * Re-check under pte_lock: PMD must still be partial_thp, and
+	 * target PTE must still need faulting. This catches races with
+	 * concurrent faults on the same page.
+	 */
+	if (!pmd_partial_thp(*vmf->pmd)) {
+		if (is_swap) {
+			swp_entry_t entry;
+			pte_t old_pte = ptep_get(pte_base);
+
+			if (!pte_same(old_pte, vmf->orig_pte))
+				goto swap_clear;
+
+			if (pte_none(old_pte) || pte_present(old_pte))
+				goto swap_clear;
+
+			if (!softleaf_is_thp_partial(softleaf_from_pte(old_pte)))
+				goto swap_clear;
+
+			entry = softleaf_from_pte(old_pte);
+			page = softleaf_to_page(entry);
+			folio = page_folio(page);
+
+			folio_remove_rmap_pte(folio, page, vma);
+			pte_clear(mm, vmf->address, pte_base);
+			folio_put(folio);
+		}
+swap_clear:
+		pte_unmap_unlock(pte_base, ptl);
+		return is_swap ? 0 : VM_FAULT_FALLBACK;
+	}
+
+	/* Target PTE already present — nothing to do */
+	if (pte_present(ptep_get(pte_base + index))) {
+		pte_unmap_unlock(pte_base, ptl);
+		return 0;
+	}
+
+	pte0 = ptep_get(pte_base);
+
+	/* pte0 gone means folio was zapped — bail out */
+	if (pte_none(pte0)) {
+		pte_unmap_unlock(pte_base, ptl);
+		clear_partial_huge_pmd_lock(mm, vma, vmf->pmd, pmd_start, false);
+		return VM_FAULT_FALLBACK;
+	}
+
+	if (pte_present(pte0)) {
+		page = pfn_to_page(pte_pfn(pte0));
+	} else {
+		swp_entry = softleaf_from_pte(pte0);
+		if (softleaf_is_thp_partial(swp_entry)) {
+			page = pfn_to_page(swp_offset(swp_entry));
+		} else {
+			pte_unmap_unlock(pte_base, ptl);
+			clear_partial_huge_pmd_lock(mm, vma, vmf->pmd, pmd_start, false);
+			return VM_FAULT_FALLBACK;
+		}
+	}
+
+	folio = page_folio(page);
+	if (folio_nr_pages(folio) != HPAGE_PMD_NR) {
+		pte_unmap_unlock(pte_base, ptl);
+		clear_partial_huge_pmd_lock(mm, vma, vmf->pmd, pmd_start, false);
+		return VM_FAULT_FALLBACK;
+	}
+
+	/*
+	 * For index == 0: pte0 swap entry → present PTE (reuse alloc ref).
+	 * For index != 0: target PTE already verified none above.
+	 */
+	if (index == 0)
+		goto map_page;
+
+	/* Take a mapping ref for the new PTE */
+	folio_get(folio);
+
+map_page:
+	page = folio_page(folio, index);
+	index_pte = pte_base + index;
+	entry = mk_pte(page, vma->vm_page_prot);
+	entry = pte_sw_mkyoung(entry);
+	if (vma->vm_flags & VM_WRITE)
+		entry = pte_mkwrite(pte_mkdirty(entry), vma);
+
+	/*
+	 * For index == 0: rmap was already added in create_partial_huge_pmd
+	 * via folio_add_new_anon_rmap_pte_partial(). Skip to avoid double rmap.
+	 */
+	if (index != 0)
+		folio_add_anon_rmap_pte(folio, page, vma, vmf->address,
+					RMAP_EXCLUSIVE);
+	set_pte_at(vma->vm_mm, vmf->address, index_pte, entry);
+	add_mm_counter(mm, MM_ANONPAGES, 1);
+	update_mmu_cache_range(vmf, vma, vmf->address, index_pte, 1);
+
+	pte_unmap_unlock(pte_base, ptl);
+
+	return 0;
+}
+
+/**
+ * partial_alloc_folio - Allocate a 2M compound folio for SKHUGE
+ * @vma: The VMA
+ * @address: The faulting address (used for NUMA policy)
+ *
+ * Also allocates and attaches the per-folio partial_meta bitmap used to
+ * track which of the 512 sub-pages have been mapped.  The meta is
+ * attached before the folio becomes visible to any other CPU.
+ *
+ * Return: the allocated folio, or NULL on failure
+ */
+static struct folio *partial_alloc_folio(struct vm_area_struct *vma,
+					unsigned long address)
+{
+	gfp_t gfp;
+	struct folio *folio;
+
+	gfp = vma_thp_gfp_mask(vma) | __GFP_NORETRY | __GFP_NOWARN \
+				| __GFP_ZERO;
+	folio = vma_alloc_folio(gfp, HPAGE_PMD_ORDER, vma,
+				address & HPAGE_PMD_MASK);
+	if (!folio)
+		return NULL;
+
+	if (mem_cgroup_charge(folio, vma->vm_mm, gfp)) {
+		folio_put(folio);
+		return NULL;
+	}
+
+	__folio_mark_uptodate(folio);
+	folio_throttle_swaprate(folio, gfp);
+
+	return folio;
+}
+
+vm_fault_t create_partial_huge_pmd(struct vm_fault *vmf)
+{
+	struct vm_area_struct *vma = vmf->vma;
+	struct mm_struct *mm = vma->vm_mm;
+	struct folio *folio = NULL;
+	struct page *page;
+	pgtable_t new_pte;
+	vm_fault_t ret;
+	unsigned long pmd_start = vmf->address & HPAGE_PMD_MASK;
+	pte_t entry0;
+	swp_entry_t swp_entry;
+	pte_t *pte0;
+
+	if (!thp_vma_suitable_order(vma, pmd_start, PMD_ORDER))
+		return VM_FAULT_FALLBACK;
+
+	ret = vmf_anon_prepare(vmf);
+	if (ret)
+		return ret;
+
+	//don't support zeropage'
+	if (!(vmf->flags & FAULT_FLAG_WRITE))
+		return VM_FAULT_FALLBACK;
+
+	new_pte = pte_alloc_one(mm);
+	if (!new_pte)
+		return VM_FAULT_OOM;
+
+	/* Allocate the 2M compound folio */
+	folio = partial_alloc_folio(vma, vmf->address);
+	if (!folio)
+		goto out_free2;
+
+	vmf->ptl = pmd_lock(mm, vmf->pmd);
+
+	if (unlikely(!pmd_none(*vmf->pmd))) {
+		/* Another thread already populated this PMD */
+		spin_unlock(vmf->ptl);
+		goto out_free1;
+	}
+
+	partial_thp_init_faulted(folio);
+	__folio_set_partial_thp(folio);
+
+	/*
+	 * PMD is still none and we hold pmd_lock. Other threads' pte_alloc()
+	 * will block on pmd_lock since they see pmd_none first.
+	 *
+	 * Write pte0 directly into the PTE table page (not yet visible to
+	 * hardware or other CPUs since PMD is none). Then pmd_populate makes
+	 * everything visible atomically. No race window.
+	 */
+	page = folio_page(folio, 0);
+
+	folio_add_new_anon_rmap_pte_partial(folio, page, vma,
+						pmd_start, pmd_start);
+	folio_add_lru_vma(folio, vma);
+
+
+	swp_entry = make_thp_partial_private_entry(page_to_pfn(page));
+	entry0 = swp_entry_to_pte(swp_entry);
+
+	/* Write pte0 directly into the PTE page (PMD still none,
+	 * so this page is invisible to anyone else)
+	 */
+	pte0 = page_address(new_pte);
+	set_pte(pte0, entry0);
+
+	/* Now make it all visible: populate PMD with partial flag + PTE table.
+	 * pte0 already has the partial swap entry installed.
+	 * The partial flag on PMD lets do_anonymous_page's mTHP path
+	 * detect this is a partial THP and bail out (goto release).
+	 */
+	new_pte->__folio_index = (void *)folio;
+	mm_inc_nr_ptes(mm);
+	smp_wmb(); /* make pte0 write visible before PMD */
+	pmd_populate_partialthp(mm, vmf->pmd, new_pte);
+
+	spin_unlock(vmf->ptl);
+
+	return 0;
+
+out_free1:
+	folio_put(folio);
+out_free2:
+	pte_free(mm, new_pte);
+	return VM_FAULT_FALLBACK;
+}
+#endif
+
 #endif
diff --git a/mm/madvise.c b/mm/madvise.c
index ebb4ce7daf6c..622b77df2690 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -713,6 +713,11 @@ static int madvise_free_pte_range(pmd_t *pmd, unsigned long addr,
 		if (madvise_free_huge_pmd(tlb, vma, pmd, addr, next))
 			return 0;
 
+#ifdef CONFIG_PARTIAL_THP
+	if (pmd_partial_thp(*pmd))
+		clear_partial_huge_pmd_lock(mm, vma, pmd, addr, true);
+#endif
+
 	tlb_change_page_size(tlb, PAGE_SIZE);
 	start_pte = pte = pte_offset_map_lock(mm, pmd, addr, &ptl);
 	if (!start_pte)
@@ -739,6 +744,15 @@ static int madvise_free_pte_range(pmd_t *pmd, unsigned long addr,
 				nr_swap -= nr;
 				swap_put_entries_direct(entry, nr);
 				clear_nonpresent_ptes(mm, addr, pte, nr);
+#ifdef CONFIG_PARTIAL_THP
+			} else if (softleaf_is_thp_partial(entry)) {
+				struct page *page = pfn_to_page(swp_offset(entry));
+				struct folio *f = page_folio(page);
+
+				folio_remove_rmap_pte(f, page, vma);
+				folio_put(f);
+				pte_clear(mm, addr, pte);
+#endif
 			} else if (softleaf_is_hwpoison(entry) ||
 				   softleaf_is_poison_marker(entry)) {
 				pte_clear(mm, addr, pte);
diff --git a/mm/memory.c b/mm/memory.c
index 7d09749c2676..2237462f2c9b 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1062,6 +1062,16 @@ copy_nonpresent_pte(struct mm_struct *dst_mm, struct mm_struct *src_mm,
 			set_pte_at(dst_mm, addr, dst_pte,
 				   make_pte_marker(marker));
 		return 0;
+#ifdef CONFIG_PARTIAL_THP
+	} else if (softleaf_is_thp_partial(entry)) {
+		/*
+		 * thp_partial_private swap entry is a per-mm placeholder
+		 * tied to the parent's partial THP folio. Do not copy it
+		 * to the child — the child will fault in its own pages.
+		 * Skipping the copy avoids a double folio_put on zap.
+		 */
+		return 0;
+#endif
 	}
 	if (!userfaultfd_protected(dst_vma))
 		pte = pte_swp_clear_uffd(pte);
@@ -1189,6 +1199,10 @@ copy_present_ptes(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma
 
 	folio = page_folio(page);
 
+#ifdef CONFIG_PARTIAL_THP
+	WARN_ON_ONCE(folio_test_partial_thp(folio));
+#endif
+
 	if (!folio_test_anon(folio) && unlikely(folio_ref_count_over_limit(folio))) {
 		/*
 		 * VM_MIXEDMAP may contain pages inserted by a driver at mmap
@@ -1339,6 +1353,10 @@ copy_pte_range(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma,
 	do {
 		nr = 1;
 
+#ifdef CONFIG_PARTIAL_THP
+		WARN_ON_ONCE(pmd_partial_thp(*src_pmd));
+#endif
+
 		/*
 		 * We are holding two locks at this point - either of them
 		 * could generate latencies in another task on another CPU.
@@ -1465,6 +1483,12 @@ copy_pmd_range(struct vm_area_struct *dst_vma, struct vm_area_struct *src_vma,
 				continue;
 			/* fall through */
 		}
+
+#ifdef CONFIG_PARTIAL_THP
+		if (pmd_partial_thp(*src_pmd))
+			split_partial_thp_pmd(src_mm, src_vma, src_pmd, addr);
+#endif
+
 		if (pmd_none_or_clear_bad(src_pmd))
 			continue;
 		if (copy_pte_range(dst_vma, src_vma, dst_pmd, src_pmd,
@@ -1901,6 +1925,24 @@ static inline int zap_nonpresent_ptes(struct mmu_gather *tlb,
 		   softleaf_is_poison_marker(entry)) {
 		if (!should_zap_cows(details))
 			return 1;
+#ifdef CONFIG_PARTIAL_THP
+	} else if (softleaf_is_thp_partial(entry)) {
+		/*
+		 * pte0 placeholder of a partial THP. The PMD partial flag
+		 * was already cleared by clear_partial_huge_pmd_lock() in
+		 * zap_pmd_range(), so the swap entry now reaches the generic
+		 * zap path. Drop the rmap and the allocation reference that
+		 * create_partial_huge_pmd() took for page 0. No rss update:
+		 * pte0 is never accounted in MM_ANONPAGES.
+		 */
+		struct page *page = softleaf_to_page(entry);
+		struct folio *folio = page_folio(page);
+
+		if (!should_zap_folio(details, folio))
+			return 1;
+		folio_remove_rmap_pte(folio, page, vma);
+		folio_put(folio);
+#endif
 	} else {
 		/* We should have covered all the swap entry types */
 		pr_alert("unrecognized swap entry 0x%lx\n", entry.val);
@@ -2125,6 +2167,11 @@ static inline unsigned long zap_pmd_range(struct mmu_gather *tlb,
 				continue;
 			}
 			/* fall through */
+#ifdef CONFIG_PARTIAL_THP
+		} else if (pmd_partial_thp(*pmd)) {
+			// clear partial thp and go to zap pte
+			zap_partial_thp_pmd(tlb->mm, vma, pmd, addr);
+#endif
 		} else if (pmd_none(*pmd)) {
 			if (details && details->single_folio)
 				sync_with_folio_pmd_zap(tlb->mm, pmd);
@@ -4200,6 +4247,9 @@ static vm_fault_t wp_page_copy(struct vm_fault *vmf)
 			 * old page will be flushed before it can be reused.
 			 */
 			folio_remove_rmap_pte(old_folio, vmf->page, vma);
+#ifdef CONFIG_PARTIAL_THP
+			WARN_ON_ONCE(folio_test_partial_thp(old_folio));
+#endif
 		}
 
 		/* Free the old page.. */
@@ -5070,6 +5120,14 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
 			}
 		} else if (softleaf_is_hwpoison(entry)) {
 			ret = VM_FAULT_HWPOISON;
+#ifdef CONFIG_PARTIAL_THP
+		} else if (softleaf_is_thp_partial(entry)) {
+			ret = partial_meta_fault(vmf, true);
+			if (ret) {
+				WARN_ON_ONCE(ret);
+				ret = 0;
+			}
+#endif
 		} else if (softleaf_is_marker(entry)) {
 			ret = handle_pte_marker(vmf);
 		} else {
@@ -5621,6 +5679,17 @@ static vm_fault_t do_anonymous_page(struct vm_fault *vmf)
 	vmf->pte = pte_offset_map_lock(vma->vm_mm, vmf->pmd, addr, &vmf->ptl);
 	if (!vmf->pte)
 		goto release;
+
+#ifdef CONFIG_PARTIAL_THP
+	/*
+	 * Re-check PMD partial flag under pte_lock. create_partial_huge_pmd
+	 * sets pmd_partial_thp atomically (under pmd_lock) together with pte0.
+	 * If we see the flag, this PTE table belongs to a partial THP — bail out.
+	 */
+	if (pmd_partial_thp(*vmf->pmd))
+		goto release;
+#endif
+
 	if (nr_pages == 1 && vmf_pte_changed(vmf)) {
 		update_mmu_tlb(vma, addr, vmf->pte);
 		goto release;
@@ -6459,6 +6528,10 @@ static vm_fault_t do_numa_page(struct vm_fault *vmf)
 	if (!folio || folio_is_zone_device(folio))
 		goto out_map;
 
+	/* Do not migrate pages belonging to a partial THP folio */
+	if (folio_nr_pages(folio) == HPAGE_PMD_NR)
+		goto out_map;
+
 	nid = folio_nid(folio);
 	nr_pages = folio_nr_pages(folio);
 
@@ -6658,6 +6731,11 @@ static vm_fault_t handle_pte_fault(struct vm_fault *vmf)
 		 */
 		vmf->pte = NULL;
 		vmf->flags &= ~FAULT_FLAG_ORIG_PTE_VALID;
+#ifdef CONFIG_PARTIAL_THP
+	} else if (pmd_partial_thp(*vmf->pmd)) {
+		if (!partial_meta_fault(vmf, false))
+			return 0;
+#endif
 	} else {
 		pmd_t dummy_pmdval;
 
@@ -6807,6 +6885,17 @@ static vm_fault_t __handle_mm_fault(struct vm_area_struct *vma,
 			return ret;
 	}
 
+#ifdef CONFIG_PARTIAL_THP
+	if (pmd_none(*vmf.pmd) &&
+	    thp_partial_vma_allowable(vma, vm_flags, TVA_PAGEFAULT, PMD_ORDER)) {
+		ret = create_partial_huge_pmd(&vmf);
+		if (ret & VM_FAULT_FALLBACK)
+			goto fallback;
+		else
+			return ret;
+	}
+#endif
+
 	vmf.orig_pmd = pmdp_get_lockless(vmf.pmd);
 	if (pmd_none(vmf.orig_pmd))
 		goto fallback;
diff --git a/mm/rmap.c b/mm/rmap.c
index 038435994b99..79ba99efb2c8 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -3202,3 +3202,57 @@ void hugetlb_add_new_anon_rmap(struct folio *folio,
 	SetPageAnonExclusive(&folio->page);
 }
 #endif /* CONFIG_HUGETLB_PAGE */
+
+#ifdef CONFIG_PARTIAL_THP
+/**
+ * folio_add_new_anon_rmap_pte_partial - Initialize a new large anon folio
+ *     for partial PTE mapping (skhuge).
+ * @folio:  The newly allocated folio (must be PMD-mappable order)
+ * @page:   The first page to map via PTE
+ * @vma:    The VMA
+ * @address:    The PMD-aligned base address for the folio
+ * @page_address: The user virtual address for the specific page
+ *
+ * Unlike folio_add_new_anon_rmap() which initializes a PMD-mappable folio
+ * with ENTIRELY_MAPPED (PMD-level rmap), this initializes the folio for
+ * PTE-level partial mapping: only one page is mapped initially, with
+ * per-page mapcount tracking. Additional pages can be mapped later via
+ * folio_add_anon_rmap_pte().
+ *
+ * This is used by skhuge which allocates a 2M folio but maps pages
+ * one-at-a-time via PTEs, potentially promoting to PMD later.
+ */
+void folio_add_new_anon_rmap_pte_partial(struct folio *folio,
+		struct page *page, struct vm_area_struct *vma,
+		unsigned long address, unsigned long page_address)
+{
+	int nr;
+
+	VM_WARN_ON_FOLIO(folio_test_hugetlb(folio), folio);
+	VM_WARN_ON_FOLIO(!folio_test_large(folio), folio);
+
+	if (!folio_test_swapbacked(folio))
+		__folio_set_swapbacked(folio);
+	__folio_set_anon(folio, vma, address, true);
+
+	/*
+	 * Initialize like a non-pmd-mappable large folio with PTE-level
+	 * tracking, but only set mapcount for the one page being mapped.
+	 * _entire_mapcount stays at -1 (unmapped at PMD level).
+	 */
+	nr = folio_nr_pages(folio);
+
+	/* Set the one page being mapped: increment from -1 to 0 */
+	atomic_set(&page->_mapcount, 0);
+	/* nr_pages_mapped = 1 (one PTE-mapped page) */
+	atomic_set(&folio->_nr_pages_mapped, 1);
+
+	folio_set_large_mapcount(folio, 1, vma);
+	SetPageAnonExclusive(page);
+
+	/* Account only the 1 page being mapped, not the whole folio */
+	__folio_mod_stat(folio, 1, 0);
+	mod_mthp_stat(folio_order(folio), MTHP_STAT_NR_ANON, 1);
+}
+
+#endif

-- 
2.34.1


