Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17425606A336
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OPQhmIFW
Received: by kanga.kvack.org (Postfix)
	id C2C3F6B0696; Wed,  9 Dec 2026 22:24:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BDD766B0697; Wed,  9 Dec 2026 22:24:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A08366B0698; Wed,  9 Dec 2026 22:24:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6CA6C6B0696
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:24:51 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 993898060E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:50 +0000 (UTC)
X-FDA: 85526631540.26.3389E43
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by imf26.hostedemail.com (Postfix) with ESMTP id D668A140004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:48 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=OPQhmIFW;
	spf=pass (imf26.hostedemail.com: domain of 3fxsaawoKCH4lvjqwijvqpiqqing.eqonkpwz-oomxcem.qti@flex--jthoughton.bounces.google.com designates 209.85.214.200 as permitted sender) smtp.mailfrom=3fxsaawoKCH4lvjqwijvqpiqqing.eqonkpwz-oomxcem.qti@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873089;
	b=1iLciKmm6sAb3IqN48nFm+oqL9K4+iLRrFlP9OC4PE0j/0CAiZyHt2AkkOyiZ7WncK4ZtY
	xKrOKqWibggYz8iM77X96ZSYGv24NlGLMXCsu97+KKyihzxaSD/y31BM7zLX0TOyj2xL2C
	Gl1aylLT0x3qr895PcRmwwrqTfkPrFI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873089;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PexpeQB2V8g9OV6YHfqiLjJ4+n5B6Ud9NzFCwRWWZXA=;
	b=TGjeThr/MQOqfcCf1gtBuK9hi0CwMD6ajZ1fVeGPLNtuo8MmwTEI+8MYkkwWiJXZT3kpgD
	YdvRrEIbef4koY4rSgVQ1ADfgBMU6Bovk8+p5/y8hp69vRaLg+jROoqf0m6QGb8THTeswL
	LCgEw1QY9Xw6nUG3g4KGPAdSGXoiCyQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=OPQhmIFW;
	spf=pass (imf26.hostedemail.com: domain of 3fxsaawoKCH4lvjqwijvqpiqqing.eqonkpwz-oomxcem.qti@flex--jthoughton.bounces.google.com designates 209.85.214.200 as permitted sender) smtp.mailfrom=3fxsaawoKCH4lvjqwijvqpiqqing.eqonkpwz-oomxcem.qti@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so20489595ad.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873088; x=1797477888; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PexpeQB2V8g9OV6YHfqiLjJ4+n5B6Ud9NzFCwRWWZXA=;
        b=OPQhmIFWaGWaLL3AygUb6DsdkYc3BfzkcC8VfUY4k4iYEAT/DgaWLksqYGm82xbDOP
         zC9z3o/YTg2iIvN42+HXi4gzeX6PXQCCotC7Q2PDbbpemAV5+vJn7kFCAFxIB1LFg5EA
         D76cPIrHgMBzkehUGfs6t6iibSLoxnpuWfs/kv+Ro2pQPpmBaMt0XANVcroiLbYr3bM8
         F6kNElz3QLrY6usbhcDOsPeXjUSZ9wbdrPgf15xobT6fBbchwwDQy0+/9t5REmO0j6hE
         7x6+TKmXDUKJz1s1CtVe5X792JkFIOl4CUE8+uqL9j228m3Lv6SVgvsbnwuGd6qVbLRp
         xEMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873088; x=1797477888;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PexpeQB2V8g9OV6YHfqiLjJ4+n5B6Ud9NzFCwRWWZXA=;
        b=SKPMR6pscuUjBIu+GscymRdt6wBp1gJVLkpk18k3230/0UFOwv/TMQOb/SE303AEjU
         7emh6a3dRWd4ft4V9lT6GWc0wKMO8x30mmNNGAM5h8qHtIl3C2MoKQ6OzY1z0h9xCDTm
         CsYCCQKa5Ij1fgOU4bGfmlQADEeLmkCzaFho+317uUMcT3F1tUjxcsclca1f+dIFuuXC
         OoQOXevO0Fn44t7CUL7jAWmlEmTh2KgNy56lqbZ/SPMZAhRyTKlSxy2hvkP2VZU6Tt5H
         5eMDrorE/24W15RHm+xugXZFun+YGoqinAqfoZKBu+po9+1NCIS/M89i9BSnxy8rz9PP
         es9g==
X-Forwarded-Encrypted: i=1; AL+hErEI7fCkrrNGEa3hV922/9lgyi0fRT/7jqJSVb9lSJZCeVTrPtnmRJqeTxWs+0ByORDvYM/xgGgcKQ==@kvack.org
X-Gm-Message-State: AB4q+uHFzZT9Z3JbVd5VbvDbsE5V7htXLyyzRc+aPZHafFxr5NBwZa+J
	Ni1DmCiF56wAWqwkwxZGxCRHVDVyd1roBSzVIy2FREPKIAoTCusNByXeXkZ4lhDXzyhWr40hRyE
	kzjKfFGa+KFxzdDKFnIVTQw==
X-Received: from plev16.prod.google.com ([2002:a17:903:31d0:b0:2ea:7f9c:2ce])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:1b6f:b0:2f0:6576:280f with SMTP id d9443c01a7336-2f42c3ebbafmr51321685ad.19.1796873087562;
 Wed, 09 Dec 2026 19:24:47 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:15 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-8-jthoughton@google.com>
Subject: [PATCH v5 07/18] hugetlb_vmemmap: Allow architectures to make HVO
 enablement boot-time only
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
X-Stat-Signature: 4a6qwmbp3wrx94ct4smoi67g8wtis59x
X-Rspam-User:
X-Rspamd-Queue-Id: D668A140004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873088-860204
X-HE-Meta: U2FsdGVkX18t/3qO7ZCxjqyRnk5RAjMwIZQnwbevxV6WzzXsM4slEKOJl942KMopOKJs7kZokRSoNCV8aJSyaJ2Z8ttTH7axIM1kYRTxz7PrPgSdbVABRKhBVRmKA/O7Z64SA4Fup7P+HUpiBPPHNnqHDyiiuV+Vvax/XOzaxUHsWOfQe6lUfslP5je2mH8x0IRYmLu8YxiaDP/e1zQ3M1c0IPkHYMl2CSoOWBNXaZ9IM0tZKOjfxarjBuhonFk2+xWAgsKqwyxiUd9e1pS6MeDgpLOb5y/dXDBwctSulZSy53Hur8RxSS/9NsHlhH5B8NuUYEinl7uodRuOermUI3txMM689u+Bru6jQdjRYsbtxCY1fsSsdKdTji/LpabYuP5r8RK1VPjEicU0p5FlBTu0Fwv55cJks13gqtdvy8FE+ctMDC/PVPBDedJaR/qS6tnSCZY5ncBSriewUcL6GP42waR9mIQVgKcFIHQ89kie06zf4yLV7DrvYhID2UBAQ++okNK3bsmmvOCMOm5Qdd3c0iv4db5in9ekcCF5KYsurvR2SuK1q3NPWrYm3FSOzIK7E2WZ7bBzIbc1l3TPJih9UFkPiODHfjGRYCAq2iV9uv8QPfEknmKZJj6LuxqCJcCs7vSFIbT+15NZu6CTazZvuEA1i41BpYB3jSFW5j0Xt9eTYawUvJv6rfB95NT82by/wkHICPnLHdEAvTUw6CBJ/q9ZhOAgSMhkgN1SahSfUmLt/i4ZEJB6Vzei9ro7weFxI6QLkMbKNfbkG1/QU5UaITtIRpXlvc6JKFqvKR6Abra0F790V9DNynFYVOFGqGW9ND0v4/iBkXBD9JNgu/S6VqlIltaRejS/coYzIUbBwuxX/hTXCY+nveVyvS87JNdV7gpZ0TBaR09NbBomC4vnoNWaKbXi41GONVNBYKDMAlg37bvU2L9PSmA5LRXeJB6LVxYhsQHk0lbhq/A
 8RXnKSDl
 LnfV479sDtNVGJWFbp/Ti4a2B8uJtdFyUqnW8TI1S4i3EwrPgAi9UtdYrUlGwoBSqeHPtHAzStPvnxW8RPEk8y0BQpfV7w093qBwsj06aq+mcl97iyb5TnZSyiVqZFQ5gursBDGNgKSEU8lzIAOTA9KlWvzigcAdpPxpU/SdrH6Lo3bIHf5xV8TPO89beiFlA52ld6QEdjhMw5SJFfLXkoUJBObjGb5pojzeubZ63vInKTYnc0tjiPwsBylQHpRCnbhTef1+l7nJ+PlZ2jnYty04rO8791FW0CL/u7dkqLCLXSgLsSgskYSMx/6SP0tj2XffbiWQ8HKSZa/9aNOGvWS8s8XahVf/RmE/TZa4An8jfpllZ2wUTPEN6s84VgfATiCXrB17NUGgjLwRHQA8a/NR5XjZtY0psAb8kbrtw+OnHshjNhZYM+swsAUBLY4cjz0JRwtRUC8uU1sb770IrC4Ak6eooKp62tbv4EWyhVpug2nwklH/4cDtO+j7NQvJ4fdHej9qUpfoQ5/PEMeCmupX0atCLLQ8gMBYjJ3zYXq2ljS6mFJtz4BHhAviv/MRmIXk53xrTJiLdgjKfuWWjZrZnWY3x9U3925h6j583BnjQ6AZGKPNo/J1IZRbPt/NSlFjqnqvRB+YS0PP2ox+BUAlyiQVz5dvfAGFkl4Mc1l0AggHwSH7Io5GoakSBFQBAz/vU7wFAMyNUQ2Ik6JtAL9nEjuYXP8HS549ZY9qyiNAPMMBWzy+aBcUKLJHcP01wYs8lc/HsarnVMBeuPnW6fRDN3K/btH/iAFzSZndRDJKMDOoDtzkiGC0w0iaOCJKcVvVaKuI/hvDSZSZJYJ+9JLgTbIC+go+Gv7Y/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Architectures may need to configure the system at boot depending on
whether HVO is enabled. For example, arm64 needs all CPUs to support
hardware updates of the access flag to safely update the vmemmap in
place, and may want to refuse to online CPUs that lack it, but only if
HVO may be used.

Such configuration is only valid if HVO cannot be enabled later at
runtime through the vm.hugetlb_optimize_vmemmap sysctl.

Add CONFIG_ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO for architectures
to select. When selected, the vm.hugetlb_optimize_vmemmap sysctl is
read-only, so HVO can only be enabled or disabled with the
hugetlb_free_vmemmap= kernel command line parameter.

Signed-off-by: James Houghton <jthoughton@google.com>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
---
 Documentation/admin-guide/sysctl/vm.rst | 3 +++
 fs/Kconfig                              | 3 ++-
 mm/Kconfig                              | 7 +++++++
 mm/hugetlb_vmemmap.c                    | 3 ++-
 4 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/vm.rst b/Documentation/admin-guide/sysctl/vm.rst
index 3cb0138e850c..f29da7a35289 100644
--- a/Documentation/admin-guide/sysctl/vm.rst
+++ b/Documentation/admin-guide/sysctl/vm.rst
@@ -699,6 +699,9 @@ pages.  So, those surplus pages are still optimized until they are no longer
 in use.  You would need to wait for those surplus pages to be released before
 there are no optimized pages in the system.
 
+On some architectures, this knob is read-only, and HVO can only be enabled or
+disabled with the hugetlb_free_vmemmap= kernel command line parameter.
+
 
 nr_hugepages_mempolicy
 ======================
diff --git a/fs/Kconfig b/fs/Kconfig
index 70a1d0760d28..0c1a436280f8 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -267,7 +267,8 @@ config HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON
 	help
 	  The HugeTLB Vmemmap Optimization (HVO) defaults to off. Say Y here to
 	  enable HVO by default. It can be disabled via hugetlb_free_vmemmap=off
-	  (boot command line) or hugetlb_optimize_vmemmap (sysctl).
+	  (boot command line) or hugetlb_optimize_vmemmap (sysctl, if the
+	  architecture allows changing it at runtime).
 endif # HUGETLBFS
 
 config HUGETLB_PAGE
diff --git a/mm/Kconfig b/mm/Kconfig
index 18925ccb4adc..eeab97e84ed9 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -466,6 +466,13 @@ config ARCH_WANT_OPTIMIZE_DAX_VMEMMAP
 config ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
 	bool
 
+#
+# Select this from the architecture Kconfig if the hugetlb_optimize_vmemmap
+# sysctl must be read-only.
+#
+config ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO
+	bool
+
 config HAVE_MEMBLOCK_PHYS_MAP
 	bool
 
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 0119c530dcf9..7c43af7d1ec5 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -673,7 +673,8 @@ static const struct ctl_table hugetlb_vmemmap_sysctls[] = {
 		.procname	= "hugetlb_optimize_vmemmap",
 		.data		= &vmemmap_optimize_enabled,
 		.maxlen		= sizeof(vmemmap_optimize_enabled),
-		.mode		= 0644,
+		.mode		= IS_ENABLED(CONFIG_ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO) ?
+				  0444 : 0644,
 		.proc_handler	= proc_dobool,
 	},
 };
-- 
2.56.1.987.g2ec0ab4260-goog


