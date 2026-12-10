Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77801606A69F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G2SDhrhq
Received: by kanga.kvack.org (Postfix)
	id 7BDCE6B0664; Wed,  9 Dec 2026 22:24:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7496D6B0687; Wed,  9 Dec 2026 22:24:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 610D76B0689; Wed,  9 Dec 2026 22:24:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 390FE6B0664
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:24:42 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9B41240605
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:41 +0000 (UTC)
X-FDA: 85526631162.17.A06E8BE
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by imf12.hostedemail.com (Postfix) with ESMTP id E3A2D40009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:39 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=G2SDhrhq;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf12.hostedemail.com: domain of 3dhsaawoKCHUcmahnZamhgZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--jthoughton.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3dhsaawoKCHUcmahnZamhgZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873080;
	b=YwbV3snydnZbf6et7FDzUXDPJ+1c44p59RL/SmRwdLsnJuLE0HWGrvY2DZfWriXF0xh/VR
	O+KrmM8BtQQ/ImmwkeK00f9O/vrWKkuFWIP9jLUuHe/50iqQeb+4VAV1m//XzYBPCjvxUJ
	yGoZSpeO4XlskiSKLmWOC7Lof5U9Cv4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873080;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lDBygUADfUf60vWtd1+bFdPtdNUug2JjH8v+N+TNBgA=;
	b=JK+sZNoohzgoiHH8L86sXW06me4CctLKwQ1SPe5Z1DcyBqosqfaBRQMHl26j1ywRmYHtET
	2Z586J55HyioCySIeMO/SBM/M53nN5iRw5m8PTOe8ujDTRpJQ2JTCjQ+lzketfM1beS44B
	7saFiwJ1dKH10b4eFb3j/U5btMRUg6o=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=G2SDhrhq;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf12.hostedemail.com: domain of 3dhsaawoKCHUcmahnZamhgZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--jthoughton.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3dhsaawoKCHUcmahnZamhgZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--jthoughton.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-55bf11583d9so794527b6e.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873079; x=1797477879; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lDBygUADfUf60vWtd1+bFdPtdNUug2JjH8v+N+TNBgA=;
        b=G2SDhrhqSIjQ2Kp0d9jHhPo0LpkGkrOhUno3on5dih/+bcZjftnYkFAPIy6iPqa+bA
         VCPze7c1ddJ+uzaO0L/ZURzoPltkpciIlJFarkv8LtbyMPwNkUPJmctIAsqcCFnHTQII
         uTtDa6jm9bkzH+akm7AqpPjuXNxUtVhBt09deDLX4J7gvO9azavt4g+pr54EcrOuYKGL
         /tDhPDZyLCBW5tuGVBFWFj73E6mIZphlnVDlHwpJpZ+2A+A/TI2xO0K+AiShhLDtLsWF
         Ijb75W45YNbB1P8Xp6O+/ZBgnGWGiUAevxEX3hMPwMnAUCIRvXRGceS3/LTixlN0YmRH
         CFDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873079; x=1797477879;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lDBygUADfUf60vWtd1+bFdPtdNUug2JjH8v+N+TNBgA=;
        b=FVNKDhw2044nYzYFZdDgEe6lSeRfio52uS/D+Jpjc9deVLBwgBzp8MPk92uCbIpCAD
         IxYg2J4PIueas4rKkYIBhWm9ZnKq5r5rpWu3D1JxGdtOaPf0TixuDDjOKJ8Tbi4I1Yrr
         JFcInJ1V4FfI6lzLmh9ig+aEdFuI4NB4afsxyVEOQPtBJJwxl8zviAo8rgFTGpUx0hzB
         G+BeYptN7NPQCY3JicUfQuIrmwPE/acfLooI82v4qIxUi7RMl5GXlDkyTffzhYrB5Mi4
         s/x4qZpAdQlD93el46lzSHXb2nGWuafgSvs0s7MFIFIz5+FIxrjt1TZCea4o5QrSHUBQ
         k9Xg==
X-Forwarded-Encrypted: i=1; AL+hErEzow9YhfK2S9kXt5l2VfFNmgpd/FkCZFWYokSolHMsTQfIOYpZ7kEn6pp682h1u3DeCQOJF2ugdw==@kvack.org
X-Gm-Message-State: APuU4Z8o4d4xdez9uVtZuO+FyIVaMrdWwUvnIy0WYMSKYNG5MEPVCOg8
	hhoVBijtsNj57a21pZwtT/zHdeyh0COtu9l5/2Y5ni8ANc/hKZtLt6+YA4EGgp2gI0n8Nq70Fih
	aIX0jTjUNVt02dnZgmlp0dw==
X-Received: from jabjt8.prod.google.com ([2002:a05:6638:a088:b0:621:aeff:7855])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3187:b0:4fb:b543:dc3c with SMTP id 5614622812f47-57faabf896cmr1290219b6e.5.1796873078752;
 Wed, 09 Dec 2026 19:24:38 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:11 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-4-jthoughton@google.com>
Subject: [PATCH v5 03/18] hugetlb_vmemmap: Leave pages partially HVOed upon
 restore failure
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E3A2D40009
X-Stat-Signature: tb1gbpeiro3yxo653yejcjto1zc5kwxc
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873079-726699
X-HE-Meta: U2FsdGVkX1+XgNh5ZSokit3JG2St8QyNIuoRK3AYCrGxSwhqD+Ac5or+ChaVrGU306xNMDzA7Wkh2n4e9dYjeazi7ml4l80+NjdBapD1kDSsbjbQfluUnWS/bK7FHsq8OlFHC8PRAwcx3HEYyLAVUsxbkRAK2zF10lsbmdlB3r5oxPMUU0F+dh/pr0GRKS2wavzqmbDWDsLuq4wKVEyxZOdH9rjA9PF8T1tnqyuT1FIHSJMXd9w0Ze5LJt8hvqWdvIn0xeVFGWzNIaEdK7DfRUpgZX09NbUporCP0+N6+0/Od4l+dwuOUfrdloA9mY+ZxyU1MUrj4ORSDoV1B5knk28EIpYCnjoGAETVOYHSiZOKuYAe/QoNEYhXppk38Rn1/wtgTCjosuzCsdk/bWoFIMEIDU6s/NEWRSLlDhx8Uvu8vVx1RT3WBJcXcH0R8Y0DnTF41w7pJSkimRIy5o877s0RzAfZYUoTXtgYG3g81MsaivB8a3ibHgamhYAwT1xfDywDN9uTkR5nF8xFvfmADUSKdoMSAHoex2O9uQRJXlUtfLdktQmVm/Bpo33UtrlBBpz9WqYrhXDQ4ffubOFaki5HZJ8Fxjv9nedOLeaSqqvbFs0DF1ZlZe20vShg/7ON9pgExY2nD0GzEkJkLIpm14GpoDoGc0N8ZQopYjF2UV9StdGpnITMK0kkgtVbCkdfgblkpOIjT1tgvwd9ksokVd80fDiW+xfavAt8PXc57J8kSYmDPZiJkzg1e+T0UyvqdJScrZ4Y0xXew5C/rjSXRU3gUEKSaVbH2yaWgm4ovjMuEDPEGoSrEZp/b8qRyByEWrsJS+HU76cvRS1DgYWC+xBz0d3FtiGPm5CDaykvq/P0aSXnTYIJtG0r/xFd9l80StlHmaXdh2JzykldbwdW45fPeX8rdmylpOWe/HXmQVJhJwunL1UZdJcV5Kq3XFV1NCic2xrruIpSVFM8SCi
 MAWBNXZu
 zsZykzACvwYVymzGdgBlypGD0HNcP4Uk7ZzaUkoBTRTV1Biy1wYZUhjz+eh6wORVVY2OQHW7Sdb1mT5FExuHsZEtreq83tYEil1GRB2K8GuBTQHqc2NWHdY/dtpakONYg5krUgeT71KfdEh1pnvgt3Vc9ha3KjTgO/25ZFR2pSMfQzCJ8MC/4AEtQa0rfnjWXGifv6TST3BBparZ48wgsLlwym9lYMdzIGInKoyq3oSJIfsF2VVJ6MJKjT2CNIxOyZfKo/TxbzIjOYYPs1o4KrCoFNqVEwFCew5ArJT/2pIKTQcDJc7RIQGsCkZjCZCHZPmFw892JmtV2t0IYX0oOOvJ4iHDjWOuSDe694ohTD3ZeOk8Q4UpnTRt5iGq0FLpu9eFFJJZCWLwZtjq8t2f82b21Viljj9/5QiG2HMeYPqmwKJLC1ecMi3Vy7qtgOibAlkbGCP2SnkxbNqYyIGn5RBPjkZgfD3AvPjf6BQ660kCwtToLzq3tD7VutZ9+p4YluLIbYifqZ1f+CY+wXtu8atEfqThBqF3u0CUdpAueegys8K8FYxN+yBuWhbKwrNrwE2/uL/m/dUt1CzEUPcywxcWAMb9AJSuSkyrbrh3JgLII+wrpPSTIabPfwXDYrUAOXAitrCs1uodEzIxokGFrOnRd8ZB/LfdNUYgCqfhk1FlZSjHiJjYzIGHuYv/m/hgSIP8AwPiHvsBaPtkDC/l4+OmCY7z2s70KuOLYwYCiyWGy9/h376oFOFrPEB5vQjrmo09tl+kQMdSARw0ozALXZZQyAjHSaGFDmutIBeM6YPC60JeGiQK+l31ThzMzZHY89tHHjq2T5PSp60K8X+hnuytcjdsNSrR2bsZV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When vmemmap_optimize_folio() fails partway through, it rolls back the
PTEs it has already remapped with vmemmap_restore_range(). Right now it
is assumed that this rollback will not fail; that is, if we fail to fully
optimize a folio, it is assumed that restoring the folio's vmemmap is
guaranteed to succeed.

Although vmemmap restoration may never fail in practice, properly handle
such failure cases now. This will leave folios in a partially HVOed
state. In a follow-up patch, failure certainly becomes possible.

In the event we end up with partially-HVOed folios, make sure to:
  1. Leave the HVO page flag in place. vmemmap_optimize_folio() now
     returns VMEMMAP_REMAP_INCOMPLETE in this case.
  2. Free any replacement vmemmap pages that vmemmap_restore_folio()
     did not consume.

Because a folio may now be only partially optimized, vmemmap_restore_pte()
only restores PTEs that still map the shared tail page (as returned by
folio_vmemmap_shared_tail_page()), instead of warning about PTEs that
map anything else.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/hugetlb_vmemmap.c | 46 ++++++++++++++++++++++++++++++++++++++------
 1 file changed, 40 insertions(+), 6 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 15c87c001f40..ca36602cf131 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -95,6 +95,9 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 	return 0;
 }
 
+static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
+			       struct vmemmap_remap_walk *walk);
+
 static int vmemmap_pmd_entry(pmd_t *pmd, unsigned long addr,
 			     unsigned long next, struct mm_walk *walk)
 {
@@ -133,6 +136,15 @@ static int vmemmap_pmd_entry(pmd_t *pmd, unsigned long addr,
 	if (!head || ret)
 		return ret;
 
+	/*
+	 * A leaf PMD cannot map the shared tail page, so there is nothing to
+	 * restore. This happens if a folio is only partially optimized.
+	 */
+	if (vmemmap_walk->remap_pte == vmemmap_restore_pte) {
+		walk->action = ACTION_CONTINUE;
+		return 0;
+	}
+
 	return vmemmap_split_pmd(pmd, head, addr & PMD_MASK, vmemmap_walk);
 }
 
@@ -265,12 +277,22 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 {
 	const struct page *page = (const struct page *)addr;
 	const struct folio *folio = page_folio(page);
-	struct page *src = pte_page(ptep_get(pte)), *dst;
+	struct page *src = pte_page(ptep_get(pte)), *dst, *tail;
 
 	if (unlikely(!vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio))))
 		return 0;
 
-	VM_WARN_ON_ONCE(folio_vmemmap_shared_tail_page(folio) != src);
+	tail = folio_vmemmap_shared_tail_page(folio);
+	if (WARN_ON_ONCE(!tail))
+		return -EINVAL;
+
+	/*
+	 * The folio may be only partially optimized, so restore only PTEs
+	 * currently pointing at the shared tail page.
+	 */
+	if (src != tail)
+		return 0;
+
 	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
 	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
 
@@ -316,6 +338,7 @@ static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
 	return vmemmap_remap_range(start, end, &walk);
 }
 
+#define VMEMMAP_REMAP_INCOMPLETE 1
 /**
  * vmemmap_optimize_folio - optimize the vmemmap backing of a folio
  * @folio:	folio whose vmemmap pages should be optimized.
@@ -331,7 +354,8 @@ static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
  * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
  * the lock must remain held until the final TLB flush.
  *
- * Return: %0 on success, negative error code otherwise.
+ * Return: %0 on success, VMEMMAP_REMAP_INCOMPLETE if the folio is incompletely
+ *         optimized, negative error code otherwise.
  */
 static int vmemmap_optimize_folio(const struct folio *folio,
 		struct list_head *vmemmap_pages, unsigned long flags)
@@ -368,7 +392,8 @@ static int vmemmap_optimize_folio(const struct folio *folio,
 		return ret;
 
 	end = start + walk.nr_walked * PAGE_SIZE;
-	vmemmap_restore_range(start, end, vmemmap_pages, 0);
+	if (vmemmap_restore_range(start, end, vmemmap_pages, 0))
+		return VMEMMAP_REMAP_INCOMPLETE;
 
 	return ret;
 }
@@ -398,7 +423,12 @@ static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 		return ret;
 
 	guard(rwsem_read)(&vmemmap_remap_rwsem);
-	return vmemmap_restore_range(start, end, &vmemmap_pages, flags);
+	ret = vmemmap_restore_range(start, end, &vmemmap_pages, flags);
+
+	/* Not all pages may have been consumed */
+	free_vmemmap_page_list(&vmemmap_pages);
+
+	return ret;
 }
 
 static bool vmemmap_optimize_enabled = IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON);
@@ -498,7 +528,11 @@ static int __hugetlb_vmemmap_optimize_folio(struct folio *folio,
 	 */
 	folio_set_hugetlb_vmemmap_optimized(folio);
 	ret = vmemmap_optimize_folio(folio, vmemmap_pages, flags);
-	if (ret)
+	/*
+	 * If ret == VMEMMAP_REMAP_INCOMPLETE, the folio might be partially
+	 * HVOed. Leave the HVO page folio flag in place.
+	 */
+	if (ret < 0)
 		folio_clear_hugetlb_vmemmap_optimized(folio);
 
 	return ret;
-- 
2.56.1.987.g2ec0ab4260-goog


