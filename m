Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D317606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RGC8JwVw
Received: by kanga.kvack.org (Postfix)
	id 500536B06A7; Wed,  9 Dec 2026 22:25:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D8456B06AA; Wed,  9 Dec 2026 22:25:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C6AD6B06AC; Wed,  9 Dec 2026 22:25:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A08D26B06A7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:25:06 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 24881A0659
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:25:06 +0000 (UTC)
X-FDA: 85526632212.16.2439422
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by imf29.hostedemail.com (Postfix) with ESMTP id 5344E120006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:25:04 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RGC8JwVw;
	spf=pass (imf29.hostedemail.com: domain of 3jhsaawoKCI00Ay5BxyA54x55x2v.t532z4BE-331Crt1.58x@flex--jthoughton.bounces.google.com designates 209.85.216.70 as permitted sender) smtp.mailfrom=3jhsaawoKCI00Ay5BxyA54x55x2v.t532z4BE-331Crt1.58x@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873104;
	b=d4eW0t8a0DVNBwzBedJJvVEC2MMsntDY25WQARhrKerfKpQAwPne0G+boBbOOJv4Sloqdt
	ir9YLKpUKkNMtPC4ugYKm5Z0OvmeMgBoE/nrIbCT1A1itklWm6kctiypUHVZdEuXGJHqbj
	+eaHYV1lQzBSx8u+ZmTROSl5DyKY+CY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873104;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5CFBTJXzw3y+WJZU+bt29L5w8zdhsWvsnqh2ravpcxY=;
	b=r0hjCN3RschtsZ3PYJ4LOagsEWHZsdqQwppThKqV6irGRJYBxnYJfD+Smqjl693J3jpnsN
	KXqx+E4BsR3HjqR1CwhQIpE00CtJWh82oRqgCo12QLvITPn+5y9CUhuD+A3P3qGULq1pFG
	Ar9rCXpSC0IIXYEE+YWETjA0l1Zi6Vw=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RGC8JwVw;
	spf=pass (imf29.hostedemail.com: domain of 3jhsaawoKCI00Ay5BxyA54x55x2v.t532z4BE-331Crt1.58x@flex--jthoughton.bounces.google.com designates 209.85.216.70 as permitted sender) smtp.mailfrom=3jhsaawoKCI00Ay5BxyA54x55x2v.t532z4BE-331Crt1.58x@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so1122262a91.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873103; x=1797477903; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CFBTJXzw3y+WJZU+bt29L5w8zdhsWvsnqh2ravpcxY=;
        b=RGC8JwVw6M588JHCcg3i0n1yGTK3GLM9+KGbHF7yY+4rG4vvrK5nt00AlfM9LzSaTd
         V9zdhiiBCXynfrSrnS48fEIhosq1ZXHoV31tiaR6rHiXBzPmlZteMwj1OYzQOCD6HTq4
         8BBPTI69D+hiubeoTpqLPmZXGthnHuHIrwggb0EsGY05AjzqSSYtqpl4j/3WmbX0zGwe
         PxjBPCCJYly7L6RIXqXRFQh3Rd/mSdie4UONPkxSsTIVjpherYQfIYhsn+lP+ilyndmP
         5RvK0ruNg/mhlT95PnhShhf9vyPb9Pcgy3dw36t3qe7/xKWtKMmWngknMGloGoh07dwh
         Ji0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873103; x=1797477903;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5CFBTJXzw3y+WJZU+bt29L5w8zdhsWvsnqh2ravpcxY=;
        b=YBMTxqezMBqS43q5TRi5fRVlCIk0S2xyLwODk8kVUgcvQyrBURkE/YFos82c7m2R4Q
         pzd8gfaFeb/Nixp2nUKhKmbXa0Ug16/cAuJYOVtEGN7jzhcAWC0dImgeRxZ8osbMlgwQ
         Zuu+MGyjMIYTQkuVdFcif12QlczZ1yEi/JoTK3R0kFzDzm0srdnzPlmr/7yYcfIZYUK8
         5bnws/1Z9NsoD8b0WUGQt+z9UQfCKRO/g31sSLXauXERLUrCmTdYYvaxOezZ/4TiaEbv
         p8i8HgslpOSktbB61V1oO5PAbG8C+u35++cycn250gffZCK2hMO23i2An675EX8hV3Vm
         CTpg==
X-Forwarded-Encrypted: i=1; AL+hErGF9fNz57lVuYyq9mN/WL113bLhAtr6dYk72GwLh7nX1L6KOjxLIZt6nIvskhkY/c1R7F2ZlBB3pA==@kvack.org
X-Gm-Message-State: AB4q+uFeCIx/BwefBmHfJZB6FSPzX0OWRWn3Fuc3HoOgc9T4KoGVI5Ia
	AZ7NBW5gh+As5d5IpFMIGrzF53XZHt3sEW1sLdb0LNOKgSe1Gl5eYXI1cosNUpSoZUdVL2QmnmZ
	NlevliTdBGX2KnODTDjg96A==
X-Received: from pjnz11.prod.google.com ([2002:a17:90a:8b8b:b0:3b6:321a:2d1c])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:51c3:b0:3b7:e613:3408 with SMTP id 98e67ed59e1d1-3b86f386a52mr4234624a91.4.1796873102806;
 Wed, 09 Dec 2026 19:25:02 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:25 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-18-jthoughton@google.com>
Subject: [RFC PATCH v5 17/18] hugetlb_vmemmap: Add fault injection for
 in-place vmemmap PMD splits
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
X-Rspamd-Queue-Id: 5344E120006
X-Rspam-User:
X-Stat-Signature: mwfgutsch1aeam4uramkj4get4qf8qxd
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873104-791120
X-HE-Meta: U2FsdGVkX1/UDxtvpcl0oaxtmT8H8s0IpTKXnUt8Og57pAFBEuDnARbwMU1zHrC8kdzCBkijvrU/JBLI+7KyTpxcjirLshAVEJw7XXv9qxiNk+7+5ETmVJ2yp9eOxZ6jZ/xPzB9Zjiz/00JTWPs6F3YyyYpvEtATdBvii2mIs+IWpllugcAPB8Wvn4K1MDxHzWbW/YPoFh5iL09cxr98hPMR4kXZzkhAx70wN+oblEmH9AP7XYatAsF7BdJeTodaqjw9hbm5EuupGAtCTmPelOkPd7IT4ht88dm5SeeWZ3LQFrVJowyfElXCPc8Lf1C0pxCQayeTfdRjq1gT63qvBUW6UwUkcNbhzJxqxsCvVkRNi4VIjeqZYTDnhLVRDkL2DrzIiTh6YM3gJE8qLyKNVIO9CMYYX4Ijvat1TpwiMjoURY+1bG/PdOnaifFBXh6e0c1jhcKlnrJAWe+MNpPGIsXJXvqaQVOI6VMGV4yoTLRCyEV8uOgIwwBbC9DIbIgPk/Jxh/QZB+qbMUZb0u6YRSGqijNrd2TPIKov7VmK9V1zh7AZ0LwMl03q/sKs/iki2V/TkNyxX04HSjEKMWOVUHZGTowkmjereFpMbqrYpZQFK4o0/x80gSv2belw/X+/L3rthZM8uTEAqNLPrm0fHiVn30gAuphAXyisLZeVoZFrIgD2XohBBcGF+/8pdAX6X1uzD3/gtmFGG24L3V1HnBwCHnq+DyRV1M/blmp6syZO1IXIP/692Zd9YDb1fi1OtA6GWRpJXHgTn4OEP6xrG8C/Nb8tfVjERHs+6cyP2UkrfLy2b2DUVuhQU7UqdPPHoRuALhsCHrSp2bd7SbTeIKhl5TWkDLHNMmsBZ+c/xQyaEBj5b4zs45pDtMOLFzoVQiq9hX7q1sPjyC0ALIB4T0Q/ak84knfcs/3Fknrd1IuC/YSc2UPkHtCx6V8pSQQ8gtRgK43Ox9wE37ILBxg
 nCoY84bP
 S3RDxl7YMPJG28J0mtH9EuVb6YO/slw4CBTbkcoaLqIgrYc8GhXFzDCOELIgv/7ScH1cG12H2L+UZi5Jfc57LqrIGhGbToIjnWC0FgaFRFfDGi6De44YbAjrn6+gkyOcnLNlRKW1qRHFoDV7hbnVGXe8wLycCO73CmLXwjFUOpibwuObH4ZYvxa2oWx5nkL9ieTXJBdTJTdS/87XGOJ3dX2dI7D98u0wuQkWSe2Q11JVhESNEhqq4UC4zBUsRRhdPJ6n5aKSqQbcCIfVsyPgUu9jYEfb5XNTKZi512HBqfnLgjXMgnHIU8YpH5O/mZnP2azgynrMkOKhaRSjdhzEKXDuJw+bzKt8DN7RotmkyDdvAlX1N+5qFl/s+vNcYyr78YI+kYl++OjZ3bG8BpiTdQZimML5aoz75vK+ZYMdbz1cdpsJpXvNoHFR4N4Vl2jORZ88uEL5OIeAKKzvog7ctrT5LDhybcglZoBKn9DART2PEr1zwdWTDX/MqxVuHnFRvxbHH37CfKvGKqggth5q7Wj8WrnBSsMIFuFVZNNT31cZWfauHdHYEFjjnXHTixvvllOIXUMHK3jgq5GYmgnS0ESuYUq73vMvuQSEpgTcIpkG7lraiaq1SRvy8/tvyD3giFgW6Vd5kSawDS8HbEB3VX0AQbCwH16egXfu6/yC0top2Db4B7FLTU53GPJLmvZWN68T7Vo9291bYQG3akIsFUcUnEdyl3OKpHEfZA7LdjpiEthu8eaf/u7YxV7zm2FF6Z5FZqdro2R89/TLdDk8bIBaC0TJI81BOh+1F0IXoZLNWZ6gD6n3qk3ez06fVSDeRwWnNDejiKi9kxr/oHewfaufH7/6ywtv/4xrz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Like vmemmap_update_pte(), vmemmap_update_pmd() may fail,
e.g. on arm64 when replacing the block mapping keeps racing with
hardware access flag updates. HVO handles such failures by not
optimizing the folio.

Add a fault-injection capability, fail_hugetlb_vmemmap_pmd, alongside
fail_hugetlb_vmemmap_pte. When a fault is injected, the PMD split fails
with -EAGAIN without touching the page tables.

It can be configured through debugfs or through the
fail_hugetlb_vmemmap_pmd= boot option. Since vmemmap PMDs are only split
once, the boot option is the most effective way to exercise this path.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 .../admin-guide/kernel-parameters.txt         |  1 +
 .../fault-injection/fault-injection.rst       |  8 +++++---
 lib/Kconfig.debug                             |  4 ++--
 mm/hugetlb_vmemmap.c                          | 20 ++++++++++++++++++-
 4 files changed, 27 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 6f9e572d1a22..1136baa8cb78 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1698,6 +1698,7 @@ Kernel parameters
 	fail_page_alloc=
 	fail_skb_realloc=
 	fail_hugetlb_vmemmap_pte=
+	fail_hugetlb_vmemmap_pmd=
 	fail_make_request=[KNL]
 			General fault injection mechanism.
 			Format: <interval>,<probability>,<space>,<times>
diff --git a/Documentation/fault-injection/fault-injection.rst b/Documentation/fault-injection/fault-injection.rst
index 57bf3604153b..a0764354248e 100644
--- a/Documentation/fault-injection/fault-injection.rst
+++ b/Documentation/fault-injection/fault-injection.rst
@@ -16,10 +16,11 @@ Available fault injection capabilities
 
   injects page allocation failures. (alloc_pages(), get_free_pages(), ...)
 
-- fail_hugetlb_vmemmap_pte
+- fail_hugetlb_vmemmap_pte, fail_hugetlb_vmemmap_pmd
 
-  injects failures of the in-place vmemmap PTE remaps done by HugeTLB vmemmap
-  optimization. (vmemmap_update_pte())
+  injects failures of the in-place vmemmap PTE remaps and PMD splits done by
+  HugeTLB vmemmap optimization. (vmemmap_update_pte(),
+  vmemmap_update_pmd())
 
 - fail_usercopy
 
@@ -269,6 +270,7 @@ use the boot option::
 	failslab=
 	fail_page_alloc=
 	fail_hugetlb_vmemmap_pte=
+	fail_hugetlb_vmemmap_pmd=
 	fail_usercopy=
 	fail_make_request=
 	fail_futex=
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 6205508f1261..23a6ff0f5767 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2104,8 +2104,8 @@ config FAIL_HUGETLB_VMEMMAP
 	help
 	  Provide fault-injection capability for the in-place vmemmap page
 	  table updates done by HugeTLB vmemmap optimization (HVO), i.e.
-	  vmemmap_update_pte(). This exercises the rollback and
-	  partially-optimized folio paths.
+	  vmemmap_update_pte() and vmemmap_update_pmd(). This
+	  exercises the rollback and partially-optimized folio paths.
 
 config FAULT_INJECTION_USERCOPY
 	bool "Fault injection capability for usercopy functions"
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 9d91d1717a87..358605dd8b92 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -47,6 +47,7 @@ DECLARE_RWSEM(vmemmap_remap_rwsem);
 
 #ifdef CONFIG_FAIL_HUGETLB_VMEMMAP
 static DECLARE_FAULT_ATTR(fail_hugetlb_vmemmap_pte);
+static DECLARE_FAULT_ATTR(fail_hugetlb_vmemmap_pmd);
 
 static int __init setup_fail_hugetlb_vmemmap_pte(char *str)
 {
@@ -54,11 +55,19 @@ static int __init setup_fail_hugetlb_vmemmap_pte(char *str)
 }
 __setup("fail_hugetlb_vmemmap_pte=", setup_fail_hugetlb_vmemmap_pte);
 
+static int __init setup_fail_hugetlb_vmemmap_pmd(char *str)
+{
+	return setup_fault_attr(&fail_hugetlb_vmemmap_pmd, str);
+}
+__setup("fail_hugetlb_vmemmap_pmd=", setup_fail_hugetlb_vmemmap_pmd);
+
 #ifdef CONFIG_FAULT_INJECTION_DEBUG_FS
 static int __init fail_hugetlb_vmemmap_debugfs(void)
 {
 	fault_create_debugfs_attr("fail_hugetlb_vmemmap_pte", NULL,
 				  &fail_hugetlb_vmemmap_pte);
+	fault_create_debugfs_attr("fail_hugetlb_vmemmap_pmd", NULL,
+				  &fail_hugetlb_vmemmap_pmd);
 	return 0;
 }
 late_initcall(fail_hugetlb_vmemmap_debugfs);
@@ -74,8 +83,17 @@ static int hvo_update_vmemmap_pte(unsigned long addr, pte_t *ptep, pte_t pte)
 		return -EAGAIN;
 	return vmemmap_update_pte(addr, ptep, pte);
 }
+
+static int hvo_populate_vmemmap_pmd(unsigned long addr, pmd_t *pmdp,
+				    pte_t *pgtable)
+{
+	if (should_fail(&fail_hugetlb_vmemmap_pmd, PMD_SIZE))
+		return -EAGAIN;
+	return vmemmap_update_pmd(addr, pmdp, pgtable);
+}
 #else
 #define hvo_update_vmemmap_pte		vmemmap_update_pte
+#define hvo_populate_vmemmap_pmd	vmemmap_update_pmd
 #endif /* CONFIG_FAIL_HUGETLB_VMEMMAP */
 
 static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
@@ -107,7 +125,7 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 	if (likely(pmd_leaf(*pmd))) {
 		/* Make pte visible before pmd. See comment in pmd_install(). */
 		smp_wmb();
-		ret = vmemmap_update_pmd(start, pmd, pgtable);
+		ret = hvo_populate_vmemmap_pmd(start, pmd, pgtable);
 		if (ret)
 			goto free;
 
-- 
2.56.1.987.g2ec0ab4260-goog


