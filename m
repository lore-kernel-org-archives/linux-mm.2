Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97483606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SPrzwuBK
Received: by kanga.kvack.org (Postfix)
	id 96D316B0699; Wed,  9 Dec 2026 22:24:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9441B6B069B; Wed,  9 Dec 2026 22:24:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 85A346B069C; Wed,  9 Dec 2026 22:24:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5A35B6B0699
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:24:54 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D83841A03FC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:53 +0000 (UTC)
X-FDA: 85526631666.03.1886059
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by imf14.hostedemail.com (Postfix) with ESMTP id 22A05100012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:51 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=SPrzwuBK;
	spf=pass (imf14.hostedemail.com: domain of 3ghsaawoKCIEoymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com designates 209.85.216.70 as permitted sender) smtp.mailfrom=3ghsaawoKCIEoymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873092;
	b=nnAcZkIHL9tA8bwv/deDunl1ZkzTdd3OYWXHUroXtO/19aPOb1NWarHoVt2AqNzmWvH+eM
	P1hQ00tWzeBBTk428U0xm0Tral4vqZ83vv2iF8s977nM5oWIYzUsL88adipBmrYel1xJsg
	1zIn3Jx89iOszipLza4OIQKCc4kKQbQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873092;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fIchP7ZfsTnddJN9uux837PmSW4eY6d+IhnIntbXRX8=;
	b=tu8YPl7vildyNFBBFdTwZiyZTXXf5G8r4jpMymM+wxFpjlZ0FDAX2UaukNUx6TlHbt+lVW
	iNFLnPyvFLi2sVsXsPCL3oJ9jKRvXncukW+eaAvEYD8lV9t/o7DWWOTEvJQ77q6tpJwbHy
	yYXjVIFRDBcG0XvR9Q1YkFnHCPsYoSE=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=SPrzwuBK;
	spf=pass (imf14.hostedemail.com: domain of 3ghsaawoKCIEoymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com designates 209.85.216.70 as permitted sender) smtp.mailfrom=3ghsaawoKCIEoymtzlmytslttlqj.htrqnsz2-rrp0fhp.twl@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2061337a91.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873091; x=1797477891; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fIchP7ZfsTnddJN9uux837PmSW4eY6d+IhnIntbXRX8=;
        b=SPrzwuBKVTObJwHcJx0+UMj73pJBy5n6pj2kUd9IkUbfe1XgzgGT+nufUlnP4Ovtit
         7885H+rLsAWtzAKYPkpg2MGz4SvGOJe0r64b721q9yTgqf8K2NsNi+U+NJCZ2uqP0cK3
         DfMvlug5lRsWembmX9JPplgON/liP7IRupxRTV+yWg/T4un6Rbejn6QrIvKlqL0oTlsw
         2ed06mt8O1QLYmIomdSuxBHkjzP/1KVKkfQgukL3V3jjNAY7s7l8/qilEh76UQEyva0Z
         9qGHosNSRAIKAa1KLVSm1JcBGA4eB6oUpyN0AatWvUxRRuZfMJACXvwuZKaNv0fLGOnM
         fd3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873091; x=1797477891;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fIchP7ZfsTnddJN9uux837PmSW4eY6d+IhnIntbXRX8=;
        b=oPLSCTRlUWCEXzVzSOK5Ld1UpB19Bzdho3U07SMGgjMDuOFvoEaTTSPWxu8nekYPiP
         xHYJBw7SptcFG30VblOFnDD5/8Fhdqv+gcLUFfB8Rt2HyrkJ+nIpWzGwiTsSjmfpg7lh
         Vxu5FED8VZ6q6izF57LrWjshw+tWRG16R28v9lMFENzTi/8Q4FmHgOuKP6MjiuyHu7bO
         uH6na0RiHhF7LA8hwJAZMBd3Kh8FrEr3M5+40pJ/dl92EDS6plCZS2dn5Iik8mtuaA8C
         DFnVVjb+3qJhoFxyftGj5WibT80wMNoui9qUTkPXfUgVskarHhxnWbYo/HnAdHkuoAUA
         IV4A==
X-Forwarded-Encrypted: i=1; AL+hErG1wC+4hq4pGTMTLsjBGQdTgHZa5QgGjDUmXeBgTZayOBKdcxbxqdgZLwE4P2tEHKIFODJY+cUffQ==@kvack.org
X-Gm-Message-State: AB4q+uF+VRcI99YoGgHFbV49NEmOBCxdXCjLxBPs5CH5l4ZSqDMBQ0cs
	tgbHxYqfpZsJlJ7Av+/HhCXYxPtVwfjqf+ZwtGTR6JCt4qnmW9SihWE4dZqfEaHQ+5lXmUrz+BG
	HGn6lrm/cdYU822XpBTyD5w==
X-Received: from pjua7.prod.google.com ([2002:a17:90a:cb87:b0:3b4:51c7:396f])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1d43:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b86f57a0a3mr4794572a91.62.1796873090686;
 Wed, 09 Dec 2026 19:24:50 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:17 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-10-jthoughton@google.com>
Subject: [PATCH v5 09/18] arm64: Implement vmemmap_update_pte using the AF trick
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
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 22A05100012
X-Rspam-User:
X-Stat-Signature: kif8wpd45e156iornhgyqcrzpijcgnci
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873091-828425
X-HE-Meta: U2FsdGVkX1/VaJLirVQ/uqHBXUekPWwPeOIpwR+9LJJRrAkalDQ+x+v2YfMbC/1d7CtdqhKn263j2JsmQrFvalgaH7GVq3PPnJGKx1TvHhv+6iDthWWd+9oo+kq101hYAsXaDHaN/lxhSTCiaUo3+1h1uGk2rl5kF60cVaHNJ0vpelpBvseL3KM32RsUAMvlA+5ucxEaWQB9r/6RZbW6QshlngyF1d6s/VLyh4iGmd+JiCVrOaC0r5vVKsCxF0/1ykVDWWJJyycB1y+hh17F0V/lL+bXgXvoLFIuM6OUIcjVDPrH6vtjzC8InaIL3Si3YSVh93pxSJUiviWJ+/wake86i1D9R6wjHe/oiAmVkL/rchpdjkJy7O8+VHpl+2xOQVm4luZRIQSoelxYJNrnF760hS2Qa+5Y7k4oW/IV1Tmrd80162Yl+on13iOYbr3L6UZrUqhVaYVjyI4lZQCz1sNNwo0vXHC6z0Rd+fRtSXLChEOeN3SIuWUy6XZkwzIzPK7UK92T6/o9zUbXcSIHdiJSDiERpCgFNupIUxEq2KVZWAbcKVXDQWjVFXozhhuEQ6e1QrRT1s16uDYIiGVIF2TuFh8gnBru3ww/81V2womzUMLNXipLDpsdRSH1BU6I++vi1E4fiiSJTQADr3bDKrWXD13zqMOEHHgVW/jRECs8wpqsY8Rub7fq0X2yGL1H2HzaxT5/8xNSY1XFYhmSkykUc6NkpHBpcJuaJSd++turbkEW2WinOBk2IaCl6LD75W4uLnMrymyQ4o6KH5uTtW9e5VVHswVzd03dLpaM5vOSiotRprfFrI5XOXcP0seVn9C1JIW3SEnh7mRj8CwFqeaayS80057EA4qh9QX3DxQlaWP3W89gKDW5p4mt60SdP2+zFBxFG36UaeS48pHVflBYrwtQQ92lX046YPondZzhqOOL7Qj32hOYmGpABcCkYRvV3lp3agUiJBUPwaf
 Pk7pLVVa
 Yy4mRij7J8m4uo43+j7DLjyGx+ojneaKX9m223idMMrXF0cuF2oGWn+mdGDKdGXBTEV728EIt/6EYzvvWFzgSp0W2K+8z/U8e95GXdQbqia+Uo0dTSe1FAwWwnLHUsW5dn2K4rGECzfke1HtNXL9UaJdcOBAJmtVRcjZ2kApywI0leSamdnv2lCW6E3ZkE1U2fmYz813I7UBUYzccABikex3QtLinQQ8mk8vlqm1+lB+TuYq3z824qEZ/CyD/yxgz20Bbe4EZLnNEP5D34R5YUJgy+zPVV6egDAim+QZdj+Z4UJjvVafQGmOwHwUg/LwBcFTuWONaxqpr0ZXzsoDfMCksq68NrDl699W6W3UE9QmcatlFjRnA8kCsb+axvupEnjrPvPrRqrWFw7SFvPizk8FOZTGfEZyohuymtI5HhX8Pqh8Nd4mZzyUyKPhKn3vtcVWfYROpRlS0QM0+QcLypTqIqCb3ifdG7uYj+1VjF7soFSlkIZfXx7OjWC2HchrpZuCBJ/OeXiwHvPxyWOstBcnURvLHNeGhna/TB/HDI4C6B9p6EfI1gE8DBHU0mAs8gOKKGI+wqh+s4lTmeUW4uzgCdE6oefX1ZO6sJDkzkhgfiwd3mVA7NxzbhuMGH+koq4JRkm2rXi0xVuTgVoZMvxJRE/gb/YphChDG8NR1Z2iA1uVihotlXdBReQbusekNzAH67+v2i4EMp8yreDXM98Mzew180L985OAusSqtL0/CMJySCeXmyElJHXEOK8udO7JlEjp0QkdG1ZHTfxbbCLNUJhS1zE31rUUtUBc+0HtOpVGwvdYtC5XoYN44bF9ur3diJCIh17hMjLJyS2r1Pm2IAjBDcr/wDjDG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vmemmap_update_pte() must modify vmemmap PTEs without introducing a
time window where other CPUs on the system might fault.

Normally a break-before-make sequence is required to avoid conflicts
with cached translations. However, if we can guarantee that the existing
translation cannot be cached, a BBM sequence is not needed.

Translations with the AF unset may not be cached (see Arm ARM Rule
DWZCQ); the implementation of vmemmap_update_pte() on arm64 takes
advantage of this fact to replace a PTE without BBM and therefore
without leaving a window open where PE might fault on this translation.

Of course, if some CPUs on the system do not support HW AF management,
clearing the AF will introduce potential faults.
system_supports_bbm_through_af() will return false if any CPUs on the
system do not support HW AF.

Note that issuing a TLB invalidation per PTE in this loop defeats the
deferred TLB flushing in HVO (VMEMMAP_DEFER_TLB_FLUSH) and can issue a
large number of TLBIs. This has not been an issue in practice; if it
becomes one, it can be further optimized later (e.g. by batching the AF
clears).

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/pgtable.h | 60 +++++++++++++++++++++++++++++---
 1 file changed, 56 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index 4285b7e7a6a7..199ca086b430 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1249,14 +1249,24 @@ static inline void __pte_clear(struct mm_struct *mm,
 	__set_pte(ptep, __pte(0));
 }
 
-static inline bool __ptep_test_and_clear_young(struct vm_area_struct *vma,
-		unsigned long address, pte_t *ptep)
+/*
+ * Atomically clear the Accessed flag. Return the old value of the PTE.
+ */
+static inline pte_t __ptep_clear_young(pte_t *ptep)
 {
 	atomic64_t *pteval = (atomic64_t *)&pte_val(*ptep);
 	s64 af_mask = PTE_AF;
 
-	/* Atomically clear PTE_AF, checking that it was set before. */
-	return af_mask & atomic64_fetch_andnot_relaxed(af_mask, pteval);
+	/* Atomically clear PTE_AF. */
+	u64 oldval = atomic64_fetch_andnot_relaxed(af_mask, pteval);
+
+	return __pte(oldval);
+}
+
+static inline bool __ptep_test_and_clear_young(struct vm_area_struct *vma,
+		unsigned long address, pte_t *ptep)
+{
+	return pte_young(__ptep_clear_young(ptep));
 }
 
 static inline bool __ptep_clear_flush_young(struct vm_area_struct *vma,
@@ -1921,6 +1931,48 @@ static inline void clear_young_dirty_ptes(struct vm_area_struct *vma,
 
 #endif /* CONFIG_ARM64_CONTPTE */
 
+#define vmemmap_update_pte vmemmap_update_pte
+static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
+				     const pte_t pte)
+{
+	const int max_attempts = 16;
+	int attempts = 0;
+	pte_t old_pte;
+
+	if (!system_supports_bbm_through_af())
+		return -EOPNOTSUPP;
+
+	/* This routine is only to be used for valid-to-valid transitions. */
+	if (WARN_ON_ONCE(!pte_valid(pte)))
+		return -EINVAL;
+
+	old_pte = __ptep_get(ptep);
+
+	do {
+		if (WARN_ON_ONCE(!pte_valid(old_pte)))
+			return -EINVAL;
+
+		/* We should never get a contiguous PTE here. */
+		if (WARN_ON_ONCE(pte_valid_cont(old_pte)))
+			return -EINVAL;
+
+		if (pte_young(old_pte)) {
+			/* __ptep_clear_young() returns the overwritten PTE */
+			old_pte = pte_mkold(__ptep_clear_young(ptep));
+
+			flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
+		}
+	/*
+	 * Translations without AF cannot be cached, so we can replace
+	 * them without BBM.
+	 */
+	} while (!try_cmpxchg_relaxed(&pte_val(*ptep), &pte_val(old_pte),
+				      pte_val(pte)) &&
+		 ++attempts < max_attempts);
+
+	return attempts == max_attempts ? -EAGAIN : 0;
+}
+
 #define __HAVE_ARCH_VMAP_PTE_SET_HUGE
 void vmap_pte_set_huge(pte_t *ptep, unsigned long addr, phys_addr_t phys,
 		       pgprot_t prot, unsigned long size);
-- 
2.56.1.987.g2ec0ab4260-goog


