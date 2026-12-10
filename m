Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CA21606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H8WYS8Ha
Received: by kanga.kvack.org (Postfix)
	id 5C2DE6B069F; Wed,  9 Dec 2026 22:25:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59AF06B06A1; Wed,  9 Dec 2026 22:25:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 462796B06A2; Wed,  9 Dec 2026 22:25:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 13E256B069F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:25:00 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8A6CB8060E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:59 +0000 (UTC)
X-FDA: 85526631918.01.EDDE0C8
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by imf07.hostedemail.com (Postfix) with ESMTP id CF98E40007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:57 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=H8WYS8Ha;
	spf=pass (imf07.hostedemail.com: domain of 3iBsaawoKCIcu4sz5rs4zyrzzrwp.nzxwty58-xxv6lnv.z2r@flex--jthoughton.bounces.google.com designates 209.85.210.200 as permitted sender) smtp.mailfrom=3iBsaawoKCIcu4sz5rs4zyrzzrwp.nzxwty58-xxv6lnv.z2r@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873097;
	b=ZxhtrxKsuyfPLGtOzy8q4NPAawQfKp4a0e4yVbg/IAWu8AH0TdhMd/Dn8e4GGukZaDT3Q/
	oHpH5kg9O5AyH8ovmhgdtahFF5VY/F1RdRwFVpbcYALTtFJ0CJ9asIzhZXzuB05GLZUQPj
	VgtyZIKb1gRLMl6U9Z3bgmkV6CkeoGc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873097;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XTXDV2/98Rw4I1VPJOGellddFTVAbxv1xVofQE64oRs=;
	b=zzm4ucrMnk5D2siwqhoNSiFuolEKBziowmmVLhMlFy8gGYg+bhMgnCqG1wcgUB7h1KrK4j
	OuJuiv6+DMNQj2bz7pv+QbjBTT+GAAjzgiuvDFjr7q4g/3Z5wn2Pce9MrXSPKGbHBe4Cqj
	uUXWCRw6ek1yPmgulRs0Se98k2j03KI=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=H8WYS8Ha;
	spf=pass (imf07.hostedemail.com: domain of 3iBsaawoKCIcu4sz5rs4zyrzzrwp.nzxwty58-xxv6lnv.z2r@flex--jthoughton.bounces.google.com designates 209.85.210.200 as permitted sender) smtp.mailfrom=3iBsaawoKCIcu4sz5rs4zyrzzrwp.nzxwty58-xxv6lnv.z2r@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso205253b3a.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:24:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873097; x=1797477897; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XTXDV2/98Rw4I1VPJOGellddFTVAbxv1xVofQE64oRs=;
        b=H8WYS8Haow3DB4OcYFzQVGcJu4SKrQHNG6agpBYHDwuiNyWDkA3pIFPNqcCovif8vM
         Z4DgzULxzhIg7GlgydQ1e5qSyX604F2XpL8WGkuUf0sXv0RHVFzyvZbw9Akn/mN1scI/
         qHMxmIWViwTTkv5S8wrrIwpjUv5z2BVhwj9CTf0Nddsf3iROju9nomE8iY0qCsXH9NKN
         S10QdNX82QqCcra1uMCQR3sUCo66PN4WfyTtlqeTHrU6k8O4rpZCk0vY9BqJ26OSNDOS
         78sGbm+UxpGQ56aj/uJcNh/dqcv1GrdH8RQ3Wsd50K/T4IGURk+5UHtxvCRamOJR4jh0
         KE7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873097; x=1797477897;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTXDV2/98Rw4I1VPJOGellddFTVAbxv1xVofQE64oRs=;
        b=pd+HuswDp++XZNzoNXaNhjKcFR1TGCAe52qmpiF66dCdtTfOIhmHzIVG2H+Q7Oi0RP
         e7Rfp99iFDX/aNb02cZ3TuAw+Vuyr9urVcw3S/5iC9mviPOQ10RlKLYY2ZUGpMwpIbco
         XNJp/1pwZc6JGkh9Aa624HbYBJ9TS/HdkL7nT4u+X6lLFdYc43+d1gF8gxle+zGbaJS6
         4GjtnafRTPMHjBOhQ2zCJJ+ZAARiFvIq5CsihT02e9CDnwPp9JX7K/SKsc6YufGprOSS
         J72uQjhVic2UWEZHYLW2r8OOjc9/dOfwa3Pc9e/j4/SY7vkGW86II5xJGTs73sojZErn
         g57Q==
X-Forwarded-Encrypted: i=1; AL+hErE4AYsLMAbF2ovRZ//kmNIBerJamMof0dZe38okvdoUlfxzNQMKZxU330KjbqTwQg7+g4i3ZZJUIA==@kvack.org
X-Gm-Message-State: AB4q+uFIF1eD0kXrhW++586/wrb/a6cADRvNXC7c6TcP4F0mwY6lrzCa
	sWEzDaUVIvClqnKTD83XSG4cpaxb9CQktz6KORE3W1O2MP0U5zTLFkWL703N0QAchlF88/w7j0G
	xssXPg75W4tQaGqLFI1Ek9Q==
X-Received: from plma8.prod.google.com ([2002:a17:902:7d88:b0:2f0:bc7e:63f1])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:41cc:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f42c586649mr53149435ad.39.1796873096442;
 Wed, 09 Dec 2026 19:24:56 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:20 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-13-jthoughton@google.com>
Subject: [PATCH v5 12/18] hugetlb_vmemmap: Add fault injection for in-place
 vmemmap PTE updates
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
X-Rspamd-Queue-Id: CF98E40007
X-Rspam-User:
X-Stat-Signature: 3setmyawxa7p9g71c3updsnfrdkdfbnt
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873097-261141
X-HE-Meta: U2FsdGVkX1+34rUxQnuk7eNGgaMVi5C7D0MbY1UD3HVa2u3xQ5+y9drt01d1V3eQjLVjAHorPP5wHhVPrOU+1nNR9YNUuADvLEIoo53fGamc/2KKg1BR+W7xH7oU9BuWcWhVSVZV8Q/FAGuCYSJO6sabah+sb8csY3zSadTS3wF0KfPLyHNEdxCSD2LlvNDAElZJOyS3Yp4L1V19X2yxIWkhQZyREDgp6B9H1+0SxwMxe8OmMGgoipVSMbvXyhvUhY3YaHz4zWh1Aqy/A4kYtuMU42Xb0iMSkf5z5XLp+O+4THhv+jvVdltcPgkhhhh2ZrXlG69Q+YJOiup8yEDe79Xm6NU50Q3qLbSSz8sDZaLejVzab5do24WHVA+lf55VNZ04qd8rLcnPAwKU0OZ7o9WWAH68oA/7zvw/3u1IzxoDeB7dzFSQRwJd0wOHb2dXCPvYEwaKav7jYibkQ93ndVUQRL9ZNgNn0dbrZepVzS1fvJWTbYxSuHr0V91g1X8O5mwC+EVDqRYYj1R1EUk6+ZAVQO1OxBPFU0NrrFgPsDcmHanfC7knkt/eeelJjLwiNUjOWSUKqdMo17Qxishr1S74NU0gkBKAkBRTnOlTt9TjNeQWoD8FmDFrVK3c4FVREAst0cxYkMczkybbFpEmXbiylXVsxZFlR5JRLUo2A7x3e/Nbbq5I9occIbCl2TP7BX09JUQYZ2RjemUo/jIksd/i5m/pwvOOA0UlOq1eawEsE4379rcIVqlUmGXE7SWeFLZlphpQ8dzzJFOfHCPJF3jmZT9BvulelbCATZ2mQsekEtgA+WHUbVwPSp645/LPCfXM/rtL9mcXRpX30/AIS5vvBB5wLE9cBk9L04utA0MlEFkSh3EgblwhS+xiZKRLR7bZPL7H3/1+WMKo8SkzXZD4o3CqYzXcgmodzCxRNE4bi9x/kXWPMQKm2Fc/QfvYO2LhLNm21+1gBFYD0QE
 18rTiPbD
 eEx9FjYwwD6uLR1Fb0qu4wQ88+f4zo23wPio5/Qf2RYE3xhs3LOPphX2Uqd5bj8LEAiBUNKGewucoKxt5/KWobD6XJD+CMpu2quFLXv3HWiSHHHCcBlBIa8HcjPtXLS6dBU9/ivIFynC1GjDBfg+XLsWseTAOUFn7WQvtM6qeQdiVLrDHQHArSBWW1jUQOTPVxPvqRvRYObeGpCxFra36QMfQP9n1rnA4+N0DwEpr9rSkJWbGv+vzzvZV+4Cz2s5kXQnJk3arokJilQt5s+3FuI7c2KEhWArhZsZpvVc9nL9UGOcUlZnNrOWoypY9z0W4WMezvZNxs2OyBr0Wp3fueHrSapm2qsYlTSXiV84uJoQTlrNoukxPZ8Kkn9vhfqRXJ5WcVxxXOfTAa0m1XZf3Rk98gEXzctNXL08O5rtlUwMnwBX1/n3WAKZJUl+Ti8GWz/XRIalMMqfLmfvKNEmooQqQ6zXD8SBpU35JvcTpoMhYPX66+a39zTDjxRzwzckbrjOA0vCFwD5c610Ql5DYaR8uItHcjpJF7qSDPFbKDgbqtiBJOWwOwh92N/y3BRwcGUojcxVt2cxvFvt8vV58kboNULKPcaKdynW69gRyvlERrJN7+6CTBlfhFwMpwRakCMUng0ZShM4xCO83PQv/CZB2Z8+bEwHQ1Jpdv4FFV2NrEs/k1ZxurYKnqokagfRzAusT99pf7KtwlrOEhUWKKTV5WYmv886X+N5kGMiNbQmD102naJObEYTYtFi7dguSa2v1hQ9x9BKbVSsqp1Pvlb738Ci8fi8Vhih0siGOqlc1w3knOaZq/Nv7nY+2VceEwVZP7WWw8QwNkHjJ78GMHOHWhwSqjNcKfXdB5BBIH8hUqJoSYymn3TEj4SxKj5faJqrT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vmemmap_update_pte() may fail, e.g. on arm64 when the update keeps
racing with hardware access flag updates. HVO handles such failures by
rolling back the optimization, or by leaving folios partially optimized
if the rollback or a later restore fails. These paths are rare to hit
normally.

Add a fault-injection capability, fail_hugetlb_vmemmap_pte, under
CONFIG_FAIL_HUGETLB_VMEMMAP. When a fault is injected, the PTE update
fails with -EAGAIN without touching the page tables, as if the in-place
update had given up.

It can be configured through debugfs or through the
fail_hugetlb_vmemmap_pte= boot option, the latter allowing failures to
be injected when optimizing bootmem folios.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 .../admin-guide/kernel-parameters.txt         |  1 +
 .../fault-injection/fault-injection.rst       |  6 +++
 lib/Kconfig.debug                             |  9 +++++
 mm/hugetlb_vmemmap.c                          | 38 ++++++++++++++++++-
 4 files changed, 52 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746143..6f9e572d1a22 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1697,6 +1697,7 @@ Kernel parameters
 	fail_usercopy=
 	fail_page_alloc=
 	fail_skb_realloc=
+	fail_hugetlb_vmemmap_pte=
 	fail_make_request=[KNL]
 			General fault injection mechanism.
 			Format: <interval>,<probability>,<space>,<times>
diff --git a/Documentation/fault-injection/fault-injection.rst b/Documentation/fault-injection/fault-injection.rst
index c2d3996b5b40..57bf3604153b 100644
--- a/Documentation/fault-injection/fault-injection.rst
+++ b/Documentation/fault-injection/fault-injection.rst
@@ -16,6 +16,11 @@ Available fault injection capabilities
 
   injects page allocation failures. (alloc_pages(), get_free_pages(), ...)
 
+- fail_hugetlb_vmemmap_pte
+
+  injects failures of the in-place vmemmap PTE remaps done by HugeTLB vmemmap
+  optimization. (vmemmap_update_pte())
+
 - fail_usercopy
 
   injects failures in user memory access functions. (copy_from_user(), get_user(), ...)
@@ -263,6 +268,7 @@ use the boot option::
 
 	failslab=
 	fail_page_alloc=
+	fail_hugetlb_vmemmap_pte=
 	fail_usercopy=
 	fail_make_request=
 	fail_futex=
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a..6205508f1261 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2098,6 +2098,15 @@ config FAIL_PAGE_ALLOC
 	help
 	  Provide fault-injection capability for alloc_pages().
 
+config FAIL_HUGETLB_VMEMMAP
+	bool "Fault-injection capability for HugeTLB vmemmap optimization"
+	depends on FAULT_INJECTION && HUGETLB_PAGE_OPTIMIZE_VMEMMAP
+	help
+	  Provide fault-injection capability for the in-place vmemmap page
+	  table updates done by HugeTLB vmemmap optimization (HVO), i.e.
+	  vmemmap_update_pte(). This exercises the rollback and
+	  partially-optimized folio paths.
+
 config FAULT_INJECTION_USERCOPY
 	bool "Fault injection capability for usercopy functions"
 	depends on FAULT_INJECTION
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 7c43af7d1ec5..5033dc23cada 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -17,6 +17,7 @@
 #include <linux/pgalloc.h>
 #include <linux/rwsem.h>
 #include <linux/vmemmap-optimization.h>
+#include <linux/fault-inject.h>
 
 #include <asm/tlbflush.h>
 #include "hugetlb_vmemmap.h"
@@ -44,6 +45,39 @@ struct vmemmap_remap_walk {
 
 DECLARE_RWSEM(vmemmap_remap_rwsem);
 
+#ifdef CONFIG_FAIL_HUGETLB_VMEMMAP
+static DECLARE_FAULT_ATTR(fail_hugetlb_vmemmap_pte);
+
+static int __init setup_fail_hugetlb_vmemmap_pte(char *str)
+{
+	return setup_fault_attr(&fail_hugetlb_vmemmap_pte, str);
+}
+__setup("fail_hugetlb_vmemmap_pte=", setup_fail_hugetlb_vmemmap_pte);
+
+#ifdef CONFIG_FAULT_INJECTION_DEBUG_FS
+static int __init fail_hugetlb_vmemmap_debugfs(void)
+{
+	fault_create_debugfs_attr("fail_hugetlb_vmemmap_pte", NULL,
+				  &fail_hugetlb_vmemmap_pte);
+	return 0;
+}
+late_initcall(fail_hugetlb_vmemmap_debugfs);
+#endif /* CONFIG_FAULT_INJECTION_DEBUG_FS */
+
+/*
+ * Inject failures as if the in-place update lost a race too many times
+ * (see the arm64 implementations), without touching the page tables.
+ */
+static int hvo_update_vmemmap_pte(unsigned long addr, pte_t *ptep, pte_t pte)
+{
+	if (should_fail(&fail_hugetlb_vmemmap_pte, PAGE_SIZE))
+		return -EAGAIN;
+	return vmemmap_update_pte(addr, ptep, pte);
+}
+#else
+#define hvo_update_vmemmap_pte		vmemmap_update_pte
+#endif /* CONFIG_FAIL_HUGETLB_VMEMMAP */
+
 static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 			     struct vmemmap_remap_walk *walk)
 {
@@ -273,7 +307,7 @@ static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
 	 * after it. The refcount is zero, so the cmpxchg fails and leaves the
 	 * page unchanged.
 	 */
-	ret = vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
+	ret = hvo_update_vmemmap_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
 	if (ret)
 		return ret;
 
@@ -312,7 +346,7 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 		return 0;
 
 	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
-	ret = vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
+	ret = hvo_update_vmemmap_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
 	if (ret)
 		return ret;
 
-- 
2.56.1.987.g2ec0ab4260-goog


