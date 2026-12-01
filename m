Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0894A606A331
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ipnxaZg/
Received: by kanga.kvack.org (Postfix)
	id 3F8516B05F7; Tue,  1 Dec 2026 10:08:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 382646B05F9; Tue,  1 Dec 2026 10:08:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D4EE6B05F8; Tue,  1 Dec 2026 10:08:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D23986B05F9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:25 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5A4A9120F10
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:25 +0000 (UTC)
X-FDA: 85495745370.23.01D6C66
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by imf10.hostedemail.com (Postfix) with ESMTP id 81E0EC0012
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:23 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="ipnxaZg/";
	spf=pass (imf10.hostedemail.com: domain of 35eIOawoKCEYr1pw2op1wvowwotm.kwutqv25-uus3iks.wzo@flex--jthoughton.bounces.google.com designates 209.85.216.69 as permitted sender) smtp.mailfrom=35eIOawoKCEYr1pw2op1wvowwotm.kwutqv25-uus3iks.wzo@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137703;
	b=ob+vAAybR6AqLmQ8ER6+mHk9Te2JYT0vJ1nh55yawpirQhHMw3oCBPtiBH5Vr0oltS3MHm
	LFmLnbqPF3fRwbtStbFYwtOSFEpBqvbdIwMmc2monOkmlSkscSuFYMVuoxq2dlr0EVF4/O
	Sgp6TnUpwsB2T+HvL8kSg8YmtIIa/JM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137703;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hc0UwOiPNy+kOvHlbVSJt+OGY5btzVcmtkJYP2iAXmo=;
	b=oBb66zIwcx/an2FO52E1sQVIKmytWc8+PmQsLOTDApZN76vyQ9eJTddhFxWGo622Jew0pb
	j/LQl3RPShDoph9Oj4TsH8NBlsvy79OMR6NTcTzSLjfBA7nLJwF87PmKpiOCaopJmzKv3l
	sI7CrIpbtoL780E+oqFft7sMWQyLWOY=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="ipnxaZg/";
	spf=pass (imf10.hostedemail.com: domain of 35eIOawoKCEYr1pw2op1wvowwotm.kwutqv25-uus3iks.wzo@flex--jthoughton.bounces.google.com designates 209.85.216.69 as permitted sender) smtp.mailfrom=35eIOawoKCEYr1pw2op1wvowwotm.kwutqv25-uus3iks.wzo@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b55745994eso2575028a91.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137702; x=1796742502; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hc0UwOiPNy+kOvHlbVSJt+OGY5btzVcmtkJYP2iAXmo=;
        b=ipnxaZg/0Xj6tfb6GW8o2ZoLloIlxQbh6vDEYUH9XGvoo53LFg939VVucLK9x2FP7N
         6bFJfn6pIZ5+gw08fYXDS4Yd8mUGH4DjlXGkknrs4ERfu5Vwbog7ynABy+I3senSNo3c
         mK8/JNP4PIf6WpMoJj0DHp8zIRRZkVPZP9CPaTAT2Rv9hGesCsneb2LdC7mChHegCWol
         5svivFyRHJYDORWVzEQ/5BxlQk/5LfMak3EJR00CjV3CTfT0sqxTzJJtpvaBxuz3asrc
         fZtiVbAWjmx9F46u7huSddaU6ugdcRuTy9TS9ATg3f2zweT7n+SPfbdLoWhQ34vm4DAE
         WXkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137702; x=1796742502;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hc0UwOiPNy+kOvHlbVSJt+OGY5btzVcmtkJYP2iAXmo=;
        b=RmCfhFnrPJgFTD02HXAqtuS/Eqkz5VjFHF0DevnjP8gAL8VSbOzqzTwVQjc0yHp32P
         bNun8WhUeTJkGKtu57w+UqOb7FN9iZINvCD7i8DvEcYDJQbqOS4DI+UJYqw/h9d4BXFp
         p0Gra37vPFolnNZsmDSrQJy+x6lQrTDIfG+7G30Ss+Si4fTI12UmhnOx19eghpb7ANya
         Pz2gitmLxA5zETEvV4tMphaAbnHJ/qzS9qOrca9GBGFU73FrIEUturot9sGHGGP76dF/
         p6YYlszEUb/XbF/cz2l+SskooMzoGcW0eZcknS4O3A+d99PZjL9sSD14jKlmNB1vbecW
         B/kw==
X-Forwarded-Encrypted: i=1; AL+hErH3yGihAyWaadyAGONCHAsgonocbOZdy5qvlGalXEpJMJRyqfHZK1SG3SWZ6JPmGtrSwAIORHcLbA==@kvack.org
X-Gm-Message-State: APuU4Z8NAvjb43Lhww2RBihFYherNo7oqZyjmjQSSazxJ7tEFFVChN8l
	l74mvMJ4sEYnyisviJiga560xKC6LKd+V8Y21H/3AP6876Op/TBLeiHHEZnmYyhhR6w4/wD9aoe
	KnTwsk/AOQImqnRdu+Mz77g==
X-Received: from pjkk16.prod.google.com ([2002:a17:90b:57f0:b0:3b3:f7b5:a10a])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1a92:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b532db040emr10624244a91.18.1796137701950;
 Tue, 01 Dec 2026 07:08:21 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:59 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-18-jthoughton@google.com>
Subject: [RFC PATCH v4 17/18] hugetlb_vmemmap: Add fault injection for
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
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 81E0EC0012
X-Rspam-User:
X-Stat-Signature: 5jze5tofqisno8px6teac6sjwzyqz15o
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796137703-409047
X-HE-Meta: U2FsdGVkX1/kFY6QxKkYw7EQ8W/2z2Ud5pQeN2O7sx1txz+nj/LFounluj5nhlHt1Gb0kqwz1fbmMMCjMGcId/t3cErxTo1mrvXoq1wzIMuDzlhwO+AfxWsnnvxMs8AIR1yRhuU5THO7VBQaYoG+6/x04XanhrZ0ymAGTzk3FsyjakBguiZWs2Jusj1n1ZEMdZeFp3/hIUpr/CJ+JBtsil2tRxjI32mf8AGbIW2k0snM1DIxoOZwfe0XyJ2b6Juo3pmaTXPNGjmCPHlEKWv7Q088a8R3m1RoWxea5+Ng1UOs7fDRGMp2v4kLHk4gWZD8OMYVuQ4j4I7xAdytwXeGB27R3s5XwQ0MqLsA1CNgnWKJKVt6uhyguHZcVHb+q5Ji0lRlSt4CZ54jRONPKmSvyBbf+jtAO77pVNWngE486BDl9+G9NgrY5ghvQ6flkxrIkUALEf7G/5OG8yBrgJtoO07wD4ZWzhs4L5tUr5Dmyu7gL0jhzJayU/Ei3QSMFbAGtTsh7UlR+iWuwIRjqMI2HK5jQBew1j3SWAsCfOJNMk3+oBvaBm5l9nQys8fOO2CmRfs00Q6Hstiu4TjVsT3QBnbXOTcvNUPsBcjZr/4Ql/Gg3FUlt6lRipYHa1cVUR55/QBWdpK4ose7veV41wOI8yovohslm1eT9CBn+J6AzYafqWA1oiff3V5MfVlao0bv+CIG1haNuFZvh9sN4o8NrD608M+ahjT55vfRxTnHsgL69xm6XblSr9pbMNNEaLAeiAJ9R65xlX0IECgiPWf7uH3xLeQlEjXp4UiJ9xeLQdAxWLsrcS4orJbnG2Y42AN2BcAFNJAQlGJCnQmDgfvVf9thpNZUTiwYP03vc74illqCSnR13YP15/jX+eHG64zQ/c4lUxi4Q9E5nO139lv9hoC1D3Zcg/rBvXVmuZe8asQrEKVqwLO08s26NZz7+D30J3ukoE2Q0qzIFpf2/eB
 M6odgq5y
 nEHWR87muMS3NGahl5KfuMxrPl9tmdUGx2OQLxiX/xzJ/2IIJX1HPH8/tGskGyT6XDbMZ5NgVITXTV5McohCwSzirJ7zuYWLc3awmIhuTx7lGA60iItHeHD4YCCKgvkiY4jCLPpTnRjCHaHT+txUOK9tHdhyyB4dbLM0rgVXtbbsSRUOhgiov0w61IjW0kDER4u1PfPeAoSM2N91Y/Ub7Ufp7ib6qYhFxxrKxSzZb/0WsWfctrdVbqOlC9MuaOiCOU78XI5V1qOf0OH1/YhYDyFRYsS1K1bRfqFwuzyQv7YkoIgQJ/07WB2yluNbruVPixd3f/HseMZcU1qv8nm4vOAIbcM0l3PdQn/92IDSuHS8UMjfRH0psKtDBKLsXBwyG6vtQDEXQIiYgBVDQlBWIuRUHXY2DbyCFaSnd/de412OXuDelEqqIgdIpF2ow2snO91wAd155dc3EM1dlhr81bhZBAppPPmFoRS4MqwjgyNr4oL4Y5Wxr3dGUSDY6pnhSo8xJZpbQEl3wPUCxS2149/6AoAA28rj/S53IIEt61HRe4ySuDDI76kH0cbyMwU0VV8mfmgRxSL2qh3mnFKzIflZ5Svu4kxZdz8jPMtE30/9IU+h6eZKqsdqBxju3dvpCKQmK0qB5zkZfBGkapPN/MQ0IjQveymvEv/jE/pBj7nRtg+M2XaCF/BT4rCmGDTXyDM7ETlY1Qk9lXVL1dSTM+DA+yGs+BobYZHxkNLMHoTGUhqnEyYh17P+sh5vxC1JH2QE/KlbXLNEq5CAEKWdZ8/hsr9vo34ffsmYXTVgIxY8kUZjiJxFJU+Y/NJ6o2MgyWGWXJAqPWrLPoIKM4dGCwMHzrDHzb+RvOt/t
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
index 76bb05ce4332..6c31576bfd74 100644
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
index 99b40d4540e2..afd4ecec319f 100644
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
2.56.1.839.g22a8290db9-goog


