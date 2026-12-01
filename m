Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A1A3606A33F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AC77Nhy5
Received: by kanga.kvack.org (Postfix)
	id A60F16B05ED; Tue,  1 Dec 2026 10:08:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A11476B05F0; Tue,  1 Dec 2026 10:08:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 906AC6B05ED; Tue,  1 Dec 2026 10:08:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 573F76B05ED
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:19 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B26BB1A0DFD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:18 +0000 (UTC)
X-FDA: 85495745076.01.C1655FA
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by imf12.hostedemail.com (Postfix) with ESMTP id E6A0E40009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:16 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AC77Nhy5;
	spf=pass (imf12.hostedemail.com: domain of 33-IOawoKCEAlvjqwijvqpiqqing.eqonkpwz-oomxcem.qti@flex--jthoughton.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=33-IOawoKCEAlvjqwijvqpiqqing.eqonkpwz-oomxcem.qti@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137697;
	b=n9kw9UKtahg+7DxZkLAcusXK7SfieQSBXm5m40z/XNuidVS88tXK7V386ZokAKfAUkEDSS
	ZFeOpLIhk8iRciycMu8jcvnRrcR8EHwCvcUT8uU/aoiOzw8hPC6PzyQhN9MZtuHPsbTBmJ
	stZBwTwpq8PeFm+x/54D037sGF6Qk1s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137697;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PIKCAwzB8bRauv+TLzB1vFIBGfWwAmtPsw5bNH64b0w=;
	b=vbnCIyIX9LJqvnuY2Oq5JnMSdxwZAyubYaCF2XEEVEmxUkA6vjOdZqZDzfwsBkcIoMx1S4
	X4a+V+A+3e46p8aMhULUQ9Eg34mz4ln/mX3hRHZ75I5iuLCAKIocs7H+YElC+pjcY6G2+F
	mlXUsUqE72UGalRDCY4xFkzvtvD9GKI=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AC77Nhy5;
	spf=pass (imf12.hostedemail.com: domain of 33-IOawoKCEAlvjqwijvqpiqqing.eqonkpwz-oomxcem.qti@flex--jthoughton.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=33-IOawoKCEAlvjqwijvqpiqqing.eqonkpwz-oomxcem.qti@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0717e54b0so92229455ad.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137696; x=1796742496; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PIKCAwzB8bRauv+TLzB1vFIBGfWwAmtPsw5bNH64b0w=;
        b=AC77Nhy5+LcTZ4nEHYlU2hlkFhHnMTeMB5HfycyoUgBSPDM6zq4g7NLdyvF6GwMsNZ
         lXxq5HhHMrMJoGBNGcATAd+tuWHwvYc1j3Ph2qI/LBGz6whoAo9hZNIvNFJ9tevpp3rH
         +PElBT+1RvPaUw9paSjgqNRR3mMpe7wY9ZIjEEJyE6usTHyDgHAzP+vhVknNVZh331LQ
         qFnH1RxUSr5nlD6bphy5HKzIxpakjAJVU37d2wqQ5WZgWWt36wab8dt2FbrO4/lSkp7G
         NGZoQQBqcB/VkY7HqLXI13rVVwR/CVhjbRg9dU7zR8cUnruYOjdSxqmsHnTKTKu2UAFm
         5h4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137696; x=1796742496;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PIKCAwzB8bRauv+TLzB1vFIBGfWwAmtPsw5bNH64b0w=;
        b=wWjmqXykeSwcy6OrSVWXAJGjbYnzZHSAvm7+VaWBFvCEuIKZngsgavmportFbPLS64
         rzORZQdguyqFkV90PbvfAKmjAuE+TE2OyyZ/rOd1xojIaA9LOgmuQbbjrLud1k/Lc9vl
         30gYg5vDxsskfVKg26e+8sGRbpbkAEMFxnZ/sHFRS+NXAe8IRWltwKK0tg4LLyQ92js4
         ofYFcdCnHbiYF5HZUsaHbS5W73leD8hfQs5Ni68Nx5w6tH7rV3gpubkW//LzTrEbig4T
         X6dRsJ6Kji0xioina6/RhiCjAo+U38hi+3Mrwi6jVbUHYDCPWe+qQLArYPgNBvYguzOU
         Qq0Q==
X-Forwarded-Encrypted: i=1; AL+hErE7bmyJqQCK5JeiKbRzxvMLOjs7UoUxXpJIxeywOjd/Ni5cTsN1KSGVVnH3j/bAD29hereRvGsXFA==@kvack.org
X-Gm-Message-State: APuU4Z+0JOifUpcueeSaR/vDHGGt447cbj9z0qq3TC81G9o3tGXvZtOH
	5W6gOPtuGksfkhtZrIFn7dcenRjAW8y37qElumUl4XeQfKxby+HKs8zX2qfrDtDLn2+3QdU+Hv+
	IfePY3wkkIaVsRaGBOOruXg==
X-Received: from plje1.prod.google.com ([2002:a17:902:ed81:b0:2ed:4e53:853d])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:fd8c:b0:2f0:7f99:e46b with SMTP id d9443c01a7336-2f07f99e585mr326523095ad.47.1796137695470;
 Tue, 01 Dec 2026 07:08:15 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:51 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-10-jthoughton@google.com>
Subject: [PATCH v4 09/18] arm64: Implement vmemmap_update_pte using the AF trick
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
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: E6A0E40009
X-Stat-Signature: s96h8rugkar4q53r6wu1cnukeqfgq5k9
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796137696-278310
X-HE-Meta: U2FsdGVkX1+r9KQttZCXFdQBFRrTB6kvM8sQIrunLQgXJu0mvWpkZ8dolhExR/dEnNO9J10E+xBXAwcPhQYAxg6BFYgiL8CS2XzOEOFXQSoefzTxKq1zuxCd50MfiJNYK8xd+GPgSl3aHCz+X6UxQuN86UrXM3BB1n4+9R+fOVEVbDuCpuQiHXnXU8HUFVSvvGBOXhAinvHas47ovA2cn7+DYOqjVaOVPTFle7H4KCES4Pafszt89QD3gTypxvV/3/414PKJkF83cQZQKOs5+7EcV4pNZR7bo0ZzySWcGYUOR4qtVUCvOojrAPRNRxiuaXQi2HemWKu0IQ1YwgcxTpfXG8463fPg7rURF9thXuHGlbXWKWRBhY40fkPZq6I2HMTC4/9GU5+bgdnTPHx46NlC3Sjv4TO3Upn0lcgn3F3wtWDlQO8ymU+OvD7RlTTSkQAmcVntW2t8caoEIATTU0aMNLC75DumryJYzgPuze8V6p/slhcT3FUG/Xa2D3/qH6V0iLItvaO/tnjiddOYFfN5fXu22a4RWbU2t6fTs0XweuRsxdtaq7BqxdFl/gyjjl4Iqyu4gtHnsfIpR/T4AwwLysVcN33d8VcqCozi0Jw0NJX7v04oFWCi7DfSzHbWiHIps2kTeFudXTKRomYGnmXGKOn/UkIWwS13K/QEOpxWqjobEPwTJYcX4uq5K59cpE1pscqXjObW5HAh3JxqpqafVT/COCL7yFhGjcyrGs4+VTyawl8r+ma6qmoQ9d+qCW+407O8Lm/6GE3VRVmIrLWy1k75MQvwLD8OVjAM5XpEV9c5X/5+ZKexYPsbJmBloTKb1LdAN9cFPQtHqVhctU73Fv6OI/NQaUpj5jK6EubiLPdEKRyO2RrUOvVxOraJ4tBIzhkY8pCIizs53DFNiVxxAmunOTNzdlyFlVNKX7XMXc8qZXohMizoaC15ZLsIaZowD3O/blVi43QAOnG
 /WrY149w
 ijAXZ2aB/bEHLgy4JjzsDcEIzgy+QIbPownuGxF3xMeC6p6u4fzdQtFRHq7ZXtnhlTZa91pnnTfhpKU8TDR3NtQo1l6kSZ+s+LqzfTj/TjVgGjA0n3RBbU5Uff8sk2703uG8CSCSf8UIeYiEmWOv6To7TSWDndNO50SxcNgWtk64Zz4d/dtCa5AFpkkXgRJCFKUfumJWJIxbbmiAP7oCqNg3z0AxTErYnfTDsIzaxQV8mZ63MJZQh7b/jnBfGxiZ+r6+xXVAI8PGAZpiZOHzACpH9Dau4v9zmpF9N+/pmtXAbwKdwvjmlUDv4Md8ZuSjxy3IxXcpWVR9vAcL1FpYJzRqGyQhQtooO2CjC3gCrKkcqPfsTHn6BuNymt0ITZHpkjlqHia9xCx+79kg7lgdAwDFZtq5JMFYcQBJ/rupqvJWF77x6T8cMpZTfyLUNeDM0XWNqUkNwaQzHiIafFwf3sQydiD+6w5yafeMx9s521E6w0I+ihZTA8s7ZdZTrjUsMTXTeIq7BQpYps1vvP4fRAyZzJ6PcnXlK7tfnyfzqsEXE4dElxOg985ahC8XDIaKRSjzEpmJPXWqqLzAQnKG1OvowXdb+sWZYR6TvrpBX/eC0QrYJo/w2wK/xkUrUpWKzZHZnnXtgZXdgDfd/OLFfdnwXxHemxyi8EKp3/4ULF29mRZ0qSMQerSVZyDNcnklHDl+Lsu64hktfo3Ci2Va9nIiJ/k4uoBlz7n4O8TbqMIG5oah+FKqKFoielhh/0/TqaTpKDhZvlRwAJ5xUC97w3r1498exfkW70X3ukam/s3iWCYcuXP9+n/tv1IIDuBqZW/g3YaaY004CHQ6OGslGA1uIXTiIcxHxSBo5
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
2.56.1.839.g22a8290db9-goog


