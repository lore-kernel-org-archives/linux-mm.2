Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DE66606A32E
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yef8KL4X
Received: by kanga.kvack.org (Postfix)
	id 383E16B05F1; Tue,  1 Dec 2026 10:08:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 333A86B05F2; Tue,  1 Dec 2026 10:08:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1ACD56B05F3; Tue,  1 Dec 2026 10:08:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AF7276B05F1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:21 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 04F25A8E81
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:20 +0000 (UTC)
X-FDA: 85495745202.19.23970C7
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by imf02.hostedemail.com (Postfix) with ESMTP id 47F528000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:19 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Yef8KL4X;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf02.hostedemail.com: domain of 34eIOawoKCEInxlsyklxsrksskpi.gsqpmry1-qqozego.svk@flex--jthoughton.bounces.google.com designates 209.85.216.70 as permitted sender) smtp.mailfrom=34eIOawoKCEInxlsyklxsrksskpi.gsqpmry1-qqozego.svk@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137699;
	b=7WcR0NzS8UAPoauw6c4Rl8foM4oi6ReoJdLdfALyodbOxbt+AiIJRqS72oHe0ZM5qXZN7S
	yT7OUsCf4yKjiDJgKDsfpnOM33+fXW8A26qu76MNn1YDBkJHxSkGbHD+pRwAMmgu9liIgD
	CTutb40QEu2KCHlJkIwFcfu91qPAA9o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ut+wdNdJQVuQ1jebi8OM+aaebDGarmHwPMM6yQjSGDw=;
	b=LUz7XGc5uSV1eCZEqa19ibQ6wYhqd4rv6eRCmniUene6ws10rh5ytceWWvvuFGXz9AR86H
	bCvaN9W9ZmECt62QGZr9WnNW5xCXfrOXhzXQuDxAWP7/zAniGe+QdGimuwVzI06MxlQzC/
	WRKVYcI9NfXOIWHPW2/9R9NFRa0Hs2g=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Yef8KL4X;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf02.hostedemail.com: domain of 34eIOawoKCEInxlsyklxsrksskpi.gsqpmry1-qqozego.svk@flex--jthoughton.bounces.google.com designates 209.85.216.70 as permitted sender) smtp.mailfrom=34eIOawoKCEInxlsyklxsrksskpi.gsqpmry1-qqozego.svk@flex--jthoughton.bounces.google.com
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3ae19907a31so11768473a91.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137698; x=1796742498; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ut+wdNdJQVuQ1jebi8OM+aaebDGarmHwPMM6yQjSGDw=;
        b=Yef8KL4XU1O3zdBKUg+0yH6NfPOlZudFnf7UKefZ1rWSnV9bpnC17eufe5vCs+uW6l
         hqX/tbBvJbTIeI6gQzZu4JEVr64eSb8Qe4lDitMTZNhQ6ha9bAdMe3D/cak/bnXggYmd
         YZ2cnp/7SJbF7AHl8fjLx0GvNt5c32LRwdlRj15cQZrVCttpZKnacY+DF4UAx9hgrzRT
         0I25VAH4Ln+ysloveK33n+D0eF5VusRfgz+OM2sMlElq3Pp6hPRr6vHPkSjJwGgne3+g
         CGhsV/su18iN496GBwTlBnVqxoY6HJ5R/5Vusra5TXRpX9EcVjZhRVgiOJEt0Ua6hngK
         ISrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137698; x=1796742498;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ut+wdNdJQVuQ1jebi8OM+aaebDGarmHwPMM6yQjSGDw=;
        b=b/zgUTyDhNP4/EwkMBbGPb1ddUdj5sTtB2TfVS7tjkQMKMrDk2c5mDX2QPiz24dQul
         5tRWwqFyWGAaq5E4TFeem7o+6GQ077h5cq3MCDK+ggtoAsfn210PzT/ZqPjw9Oyd1Blr
         5pJu303OcS+WJ+ry4CPCxvSs/14/bjEChKw89HN5ByXm5N2BRRdCu/3prbP147X6Jq3H
         qoGpYsZpdpQeST0E1rZroPIF2iJOvWNJd3fMkqpiaNX8m3OKbsYiXsOwmosWVATIlp3A
         cZzzj8MVrcocF4HQXBinp56TBMM+eLdx23KOGJtBgFN64tDhp2mtJEB38mn0TIBNF//R
         NLrw==
X-Forwarded-Encrypted: i=1; AL+hErFhWhFSEXEbb9+IgLQKz59TeoQt+Owx9G22tSHNzXph366Jzt7bRBAq5D49HG0UTXPEeVRFbmz9YQ==@kvack.org
X-Gm-Message-State: APuU4Z95zTVAnrw2YniECMbyQlmF4WbiG0SYmAerDCn2bMw07QXrK44x
	ZX2n1MLh2GJsPKiq0STi6bYJDDFUilSNOWNGzIbee70azw4BP1m5FBHKPW2t1nlo25lcdrnQWxM
	NZyUpxxtaZWBQ95kkYG0pxg==
X-Received: from pjnh20.prod.google.com ([2002:a17:90a:8314:b0:3b5:8d70:10ea])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2e8c:b0:3ac:a6a5:5757 with SMTP id 98e67ed59e1d1-3b41c8df55amr25412296a91.11.1796137697793;
 Tue, 01 Dec 2026 07:08:17 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:54 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-13-jthoughton@google.com>
Subject: [PATCH v4 12/18] hugetlb_vmemmap: Add fault injection for in-place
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
X-Stat-Signature: 7fie6nh1qwjoooyoajkos7izfxfn3t6g
X-Rspamd-Queue-Id: 47F528000F
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796137699-94318
X-HE-Meta: U2FsdGVkX1/n+JKxD5ng3XdKmCIr3ZYEUdU+k9yIAb3qBsjqMMxgUkBXhIAz+VlmQTxwxSCpbjPLnBaVuQS+PTZyyqFSAnIKf2ymuNoVlkx2EH3UKdHUQwD0u3W3DEeVoqX0HmH5beaEqTpf9AZZyqV/5cnrF4LQrJC/CwUoXlQ0dx0zMMbpBqZR9STlADuBtYZWwrSnVPxd1L9oLJimsVTsXN/15rlxkSATYR55QGgi3Gt/YvFYqWzhDPIA4uleM7zQtiVrVbRy+8cLzypBtjuGqY15dW/aFjZpgA8ibaJDHQo4FqVjcFWV20f6coU40lYN+qzryZWz6DL+DZ20Z3rdgA7S2j4ULrLh2PyAKen25uNp2Dn+TwgKZr1zFPt4LmLVxxBLiXij1SLlSmUDcr3oBcpr6IhThLbQNZIXp1fU2Ry9hhHpCvjpZJYXaA1Otb4FF5YhyIdg1DQTmqDJjTO7ZzTy5gJ2d4ig6rGQ1L2PTTckRibfKrOG1QadYJHpHMy6WJMoxLCcpdBhgCyF3JUtAlyNWA/KqVB9BV5YYfogNkDy3mehI1ABQYipnoyg7DU2vl34q+JTiz7L8nRCn1PMvpFK8P2xMhB64k06kzWs+MxBT68fFnYmlNhjv1T5PC5oHm51pYHcGAcuiIYBw1Tn/LTYpqkHOwLo9Fu70n96vaqNmHjQn0YvQl1GQZIBDO6Uj0lzf2NcAxLpoEA4ttXB3zry9RwY+QGI3RheiXFSVoKf15FKCkWlVDy2Z4sRcXvOLINZONn9NQFXgprdc9bokJHSV0gtaW6wqJ/xBcV+XLIBORHGlxJ37AjfY+l9a4qjvICYo6kP1Lswy0OiMsb9c4Ob3WcHDPZbKCoR8ghB5aT/W/WPqvA1BvvV+kZ/XEBOMfExa7+8o8arEdcNy4LepuhGg4New72af3dvGf5lgXv4Hei/CKLUvX7d5LX8ZZQGlxcEXQ9BUN+6TX4
 GowQdN/C
 anI7xGgV801umSt9XdK2CTRZXsZNEyv/sYT+3n8rEW4Artj8BJdIqX3ehX/xNcVgDQUYwJWEbTNE3AbW5LkLJs7TOEOAlDU35L4gRoDGdxkGxoSRIz8lZeekQbd2uaEcFZ4ZFEyy6OkwsUYQpmAanbxO9/enJxDLlMmAekVuL4U6pep2P3XcOTFTCkizeGy5vMyu5hUicFEQO8X92zNTph9dA2wO1XJkanhx+qyQzqEkC4C94CHP1E7/c6UxdL13EnhuixODTM15xUTRJFX+BQNnVKiSJBsz1jVugUNWUrecxduEG/Uyq4CA+63VTxv2yC+RDb3VCmIl/samcZwgCgwf7qqgv4b6RkTISxHfOlOlKNFVv4LN8CViJRD4Gb6nJP+L91tpsey5PFB+gl1E+sGCmi2zBmvCp6WLcjYG612073umF3X5NAdz/kFfIrYSgHBu2MjhUblmD4LiF71xt9DtLWjLbpzAf8l3BjnFRQ6hfspm2DeeZdaf+gYFVIm3Ae6bwO8NCwkmMt7UX96kALJ80e8qtkiATwLTxMWVnkaIOqqllBDMq3DgRYwOS7mEdAuVEh3O83odzApwGEo3aFr1UU6cs1X9uQUMdWylwtwThPHTJvcucPWqyv6lr3ZArjFRZCt1SdyclUUJ90Pyodo4X05dfCPkmo6+4PL79fiqc01DQNvdhU+4YrhRKz3OLYa4Qs9iL6V27E9JUZfBgGZvU+y/1qR2X6n3DRvpm/SPUv5+rC40yT2UdYbxn3ky3n662COpyT94ZL8XlhItDxSafefw63KO6c3kTPLINbBA9d2mxGRH89WpjuD4O23r74lq+wO8RpjLhR7Eaptx6StToGHRhx5Tzv2LNYjR+bkD9kS8JGtt776a5FC2nL0J8d5oe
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
index dce9b8f3ae98..76bb05ce4332 100644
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
index 1cc503a22699..0f424093581c 100644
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
@@ -272,7 +306,7 @@ static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
 	 * after it. The refcount is zero, so the cmpxchg fails and leaves the
 	 * page unchanged.
 	 */
-	ret = vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
+	ret = hvo_update_vmemmap_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
 	if (ret)
 		return ret;
 
@@ -311,7 +345,7 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 		return 0;
 
 	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
-	ret = vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
+	ret = hvo_update_vmemmap_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
 	if (ret)
 		return ret;
 
-- 
2.56.1.839.g22a8290db9-goog


