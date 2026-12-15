Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10FCF606A32D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 17:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CvLd95kz
Received: by kanga.kvack.org (Postfix)
	id D8EF86B05B2; Tue, 15 Dec 2026 12:59:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3FDA6B05B3; Tue, 15 Dec 2026 12:59:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2DED6B05B4; Tue, 15 Dec 2026 12:59:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 938756B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:59:02 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1EE61A070A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:59:02 +0000 (UTC)
X-FDA: 85546978524.13.EB5F61B
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	by imf03.hostedemail.com (Postfix) with ESMTP id 5723920016
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:59:00 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CvLd95kz;
	spf=pass (imf03.hostedemail.com: domain of rientjes@google.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797357540;
	b=da4CAO0saNJjX6sSBjesJp9izCBaQNCn3B3xozaT6oBi5fVPWJbLn/PelkLbLDBPslnWEp
	A5ssM+4NYRxf39BvYpk5ZgdiVQnUxvwrFXq/Zkmr5tOHwvq6CbCpN1iuLKzwkq/DPT1utY
	Ce3LnfIxUYZVPqymFtqeLYCFvNhr5CA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797357540;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=TsGTCtE0e++ot6Wf1fJHyd/rtM9wa73CqlkB5eqiotU=;
	b=gBMeZ/W3I7mHg1KJ7KSimy8m7CiqheY8OS4S+Rjv3QC1dvGALQEr+vm2NplwxM2Wro8uk5
	F0HEEVWfTt/cV/qgyAnLtUuwugIY8II0sK2CkNw3CHVR46rqyK9vmNt5acgmRWB6EdjLmH
	RRvg4hgXxtgMDM0Z+y/UaUziipqVeKA=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=CvLd95kz;
	spf=pass (imf03.hostedemail.com: domain of rientjes@google.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f429e7f22eso72605ad.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797357539; x=1797962339; darn=kvack.org;
        h=content-type:mime-version:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TsGTCtE0e++ot6Wf1fJHyd/rtM9wa73CqlkB5eqiotU=;
        b=CvLd95kz2hi8zyRihq2dkvv6DZsXYhkBSgA6j3226RAJhZNyr6rmYq0egekRcOOQ2B
         +mDbBDBT10lw1xmPZxwcAdS5wJNRCxqSLrd+GRpLGwDY0m3FUxprAG1ohtrDACTqdNlu
         VA6Vysi/cZsBafscX7m7sOzSlcq9Myxh53kM32IHilVnWyAfUUDx1OVy6f/JBN83K0LD
         S05yA2DcSUDYhGG1cccMw9Ddj7pabaKW88DJaAHmPi6+eK8fsDjrLVrUdXkTN+hzfL+T
         rll5isAAfgvjXuz8kkv5RC8EMxRdqibUdz4DS0S5/MMkJz9sttSylpP8YfgQ7zPHdbE4
         L0uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797357539; x=1797962339;
        h=content-type:mime-version:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TsGTCtE0e++ot6Wf1fJHyd/rtM9wa73CqlkB5eqiotU=;
        b=xjd7cqAlHOvtOEbJjyOQ+2ocDP/F9o5lZrqgVUAXmEZofq882ndDTUdG0hwNraUQPC
         7q3wowhpLBGMsreN/eqVQVlUeQCBBfjCHTgpNflvHT2XEsFr3tumbHcnHZro2fyLM9Ns
         LdlI6/s8dGGqVwfhuqLx2LKxWev0V6/7FmIvWBhRdcuNsBhSOF86h57Ite3QLW2yg4Ps
         MuEsGVX2GAknFuG+Iveu9RmW38pD3DsbK4U2sscL0eh3MoLCL14BeI+w6vI8ybwX6IOH
         GTi/Iy3ZJPTK6BpqGPbhdyk8y7ZUIPxpKXKrz4BGoFEbA1cMX6SeahC7ZBcaXiqqaF5f
         WFRQ==
X-Forwarded-Encrypted: i=1; AL+hErEQaIeEE+S69f+zT64dQ5xQhWMtQte+9IlHgd+/msSrqHYFwHFajdr83imzZJ+oXhItIZMHx/cY9Q==@kvack.org
X-Gm-Message-State: AB4q+uEv6sOUcthr2SCd/wwMx4Up14gDKKmF31aw47qYehKBszpwhCBU
	IhKhX5fNEfEhVXd/JIE7GLvkf17oNKY0uzj256WAT+VRioDZtYNCES8MY6JTrnQeQw==
X-Gm-Gg: AZFdTZeNlRWDZnHuNFrcsGKicVI/E6nGZYcK5teAa70VC6LckfF6h0S5X623dnMwfPc
	1igw3Xi9t3lggoPeZ81GBb/rUmp5Slf9cCMJ0PzIHeKHcDo4O2wGnKplWgsGWXOApUK02tnE2Ls
	5Cjlb9wGLxx9+lMj/p2UZMZ9XWPpHNudsArrb9UkxyhaTyhuRJrxc1qGqzCX+c09YIJG1nK6FeI
	xvoflKDVXCNL6am8TJMcE4HnPfn6ma5cBVkrgHzis8MYyC/FNvS+aO7+BoLlM0fCoyQ2k9C5/eb
	4oCR2q1Rt/vlNP2jwkY7QSqp7ttwHap6PWKg+T8gfjVhEeT4A3FGVdVUs861OawGUhX+AYCGuJU
	JsAGgqGnilAHZkKbTBWYm3tiRlla9GYRXg1z4H/UFvUFmFG++hNy03o22/no1qX+H27jqTRQ9rE
	5YRQ4Rgj60znqqIyiR6CmiI9/xnsf1maBb79D6BWqyzlgdJmMVN2Tl7QfE3LCLDrGgOTji//rM/
	uKpnYcFnFaFmRtCaq1yFIlHodBaUy/dPljErbIX879pN2vKj6uHBKZLRcfZRDmq8b8MhULEk7Vo
	CZU0JauY0IEhn9hbChv7/0bS4qJZGEP/p2X8guMRHRmvg85EQ/2pKPwOvopIFIC8Q54D4FBGIex
	hytBQzsJ7lY8HLxfvpYCX15bVLtSCqVEhjx1yHAdxp7llgfxg56vfHKrZf6xATneVfZcv52pK7y
	S7t/nNLULZvMwQbJi+ol7uMQs7Ga291fbcEye7qruIJ8Uv4SrD/+KA8781IF2e99vl3EQ6SD2Ra
	y/CgPsupAnvRgvX3A==
X-Received: by 2002:a17:903:1aad:b0:2f1:b82a:9274 with SMTP id d9443c01a7336-2f51ec5310fmr364255ad.22.1797357538510;
        Tue, 15 Dec 2026 09:58:58 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:689b:aba7:7cd3:97e9] ([2a00:79e0:2eb4:9:689b:aba7:7cd3:97e9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59d407sm2767699b3a.46.2026.12.15.09.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:58:58 -0800 (PST)
Date: Tue, 15 Dec 2026 09:58:57 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
    "David Hildenbrand (Arm)" <david@kernel.org>, 
    Vlastimil Babka <vbabka@kernel.org>
cc: Christoph Lameter <christoph.lameter@sifive.com>, 
    Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
    linux-kernel@vger.kernel.org
Subject: [patch v4] mm: page_alloc_bench: add synthetic benchmark for the
 page allocator
Message-ID: <0e189ac2-f228-441f-f4a7-8613e39288e4@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Stat-Signature: iqdmf1wd1ywuby5313n7rzafgcg3batn
X-Rspam-User:
X-Rspamd-Queue-Id: 5723920016
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797357540-729442
X-HE-Meta: U2FsdGVkX18oDe8EGeG5D/xI4FDzIAdVmz1vh0NwKlsNQEKIfbud3OFdiX3401UZJIBc7hfqYn08mlqM7eCMix5FgTr2+4KJXApuLWGa1mxbrGZWecmHp9Fb8frEps+TCIG/IjcThOib5t696+WOlkzBZ2OqX8Qt3boVcREs2+qOzOhWyjfwLOkzW1t0+/AKIIu+RDgJIDHh3XA4aBl+WaOpSLPZ+DdQEuJBfkmggYEV1IfLKCVngqyFsKtXEjXVpQzo0dzgYUwL77TpCau/+dPuj22KmN6HfGi9IqEKrfLny5mPmYO1YGcIgEErZuFisQ5HxV+x0JjPjZbMGJGqU/Pcs/1ioL2eBkHoKvCEaqNFFVE81Cp0Tna+ajbYwnzUUvANkrOmtT5sMe/naXiYB3BiapMQMEonPJLP7m2lT8AAl8unpunDLE1hVDsbHKMthvcoAnSy1V708Mnyr4OgnGAoi7rIVwBsViDMD35P184EP2fXIkyYR4T2xBe6FGh7DSLKDbBdEou2J8WLX5a3FvUWWY8zJtANtSHzp3auqjFTmjWd4kHDKUhaW9kkPy4P0Tz2yUdEe23znLqmZgjtVeVXTzmOhBiUEvdAaqvuEXwefSuMNAWZcRAEXIxDgW/KUbioGkkF+tqvcywdtTJmcls83amiUPYiN7I4tmqVMKLaJdg8opy7PXszAzTS2OZ5jC6+vPskqsSd4wXlznh7Sj7OJQ4tKab5aprTggbMxYlUV97eOc207KoR7ERgfgfnsKDIfrfcEgxIYc5W3zKqsRoE842wIuDo+Y/+SshSr7OLXahexr8Bx33blPnCvmgSNMhs1ETP25ssnbzI+MPoCxC6eoylFxuuw9WARQPaAznP1ddC/H1I5vzUSSriP19g1KMsUIkaDESeZc47ph8dj5dZpF56qsU9Qs1/4vH+YgUUPaTQXb04DkFyCkuinZQ8QwKHhEPbBVSN+tZ+FxA
 Yx/VkH2H
 kq2Oz1hZoCskw2XjUkOG3O4kfBuA9wXteaF9vBpx/vJPgGrCl59vpUPwBwXcAJAKibbJwGroSENjy+BxjAOTalBKPglbyY0l7npFjOk7FD3Ud3cGa20RVqNoSrf+ADF0vHGfXxnOWoRKNVWw9siKrnLQkCQ4M6fPjHP80Ixrs7RblUCq1+D/hJSv2uR383PTO0ZiVy6vWp1T4ECWej7fBknlrMS2JHunvQjVLiv8dCpUeOPcw/HLqesW4OvQyg4QjBpBq4SUdLzZTJ+fJR5ktZfkvMjH+GSzqKMTaR1nOy8oqmYUrEtQN6iZIbZG0zjZW3qjljr4+ibeCgRmW4oe8juLE8LNLxNzEVlVDb5fDDTmf6w+jyT7wiATCR2JXnPNVBbE9ER1iZMfegH0YJ2Eu6RJ06YSRc5cBg5mmGvzbC+qiXft0c09kV04IrnlvSgB2JRMtJMpbr1KWwswf9iZfv1kM9R+Er+vmD5GzZHcgKf34YvHGgRRoAcdjiRwvkysd5jRNjDJras7Dm7xeqnPMfZbECHwq+/lcHTp5lQYfNVbFezRO7CbycHV38w1/yj9RJWMZ0BKAVL973Aa+bYW8U3RJLTJajuUjgC21tV44wQ34Ug2kbFd2bh1FoZAjUcn6IeOJ/sHFFhDMcgvsRKR+t0nNsR9+wB2BIN9cyDlKi9B59dznUS1jPTGXznhuW8IQguZHMrrldVOUSh4ZON3ISdkbWd+MyxCU/m16JfKrBpZZBsxpDg+fW2rKLA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christoph Lameter <christoph.lameter@sifive.com>

Add a synthetic benchmark that can be used to measure performance of the
page allocator.  This is used to analyze any improvements or regressions
in the allocation and free paths, which are among the hottest paths in MM.

This is the second of three tests that measure the execution times of
critical MM functions anticipated to be used by developers to measure the
impact of any core changes that would end up causing workload performance
issues.  Google has carried these tests internally and kept them updated
since Christoph posted them back in 2009 for this purpose.

This can also be used to detect regressions over time, from kernel
version to kernel version, independent of development use cases.

The benchmark covers, for each page order:

 - allocating a batch of pages and then freeing them, from a single thread
 - allocating and immediately freeing a page, from a single thread
 - both of the above concurrently on all online CPUs
 - allocating pages on all CPUs but one and freeing them all from that
   one CPU (remote free)

Allocations use __GFP_NORETRY | __GFP_NOWARN so that the benchmark does not
invoke the oom killer on small systems; if memory runs out, the results
are reported for the pages that could be allocated.

The memory of the allocated pages is not touched so that only the cost of
the page allocator itself is measured.

Since this is a benchmark that allocates large amounts of memory on all
CPUs rather than a correctness test, it is opt-in: CONFIG_PAGE_ALLOC_BENCH
is not enabled by KUNIT_ALL_TESTS, and all test cases are marked as slow
so that they can be filtered out by speed.

The test is run by KUnit or doing modprobe page_alloc_bench directly.

Sample output (abbreviated):
 KTAP version 1
 1..1
     KTAP version 1
     # Subtest: page_alloc
     # module: page_alloc_bench
     1..5
     # page_alloc_test_alloc_then_free: order 0: 1000 ops: alloc_pages -> 3379 cycles (830 ns/op), __free_pages -> 2245 cycles (547 ns/op)
     ...
     # page_alloc_test_alloc_then_free.speed: slow
     ok 1 page_alloc_test_alloc_then_free
     # page_alloc_test_alloc_free_pair: order 0: 1000 ops: alloc/free pair -> 4683 cycles (1156 ns/op)
     ...
     # page_alloc_test_alloc_free_pair.speed: slow
     ok 2 page_alloc_test_alloc_free_pair
     # page_alloc_test_concurrent_alloc_then_free: order 0: 4 cpus, 4000 ops: alloc_pages -> 3992 cycles (944 ns/op), __free_pages -> 2103 cycles (513 ns/op)
     ...
     # page_alloc_test_concurrent_alloc_then_free.speed: slow
     ok 3 page_alloc_test_concurrent_alloc_then_free
     # page_alloc_test_concurrent_alloc_free_pair: order 0: 4 cpus, 4000 ops: alloc/free pair -> 4428 cycles (1066 ns/op)
     ...
     # page_alloc_test_concurrent_alloc_free_pair.speed: slow
     ok 4 page_alloc_test_concurrent_alloc_free_pair
     # page_alloc_test_remote_free: order 0: 4 cpus, 3000 ops: alloc_pages -> 2774 cycles (693 ns/op), remote __free_pages -> 2884 cycles (709 ns/op)
     ...
     # page_alloc_test_remote_free.speed: slow
     ok 5 page_alloc_test_remote_free
 # page_alloc: pass:5 fail:0 skip:0 total:5
 # Totals: pass:5 fail:0 skip:0 total:5
 ok 1 page_alloc

Signed-off-by: Christoph Lameter <christoph.lameter@sifive.com>
Co-developed-by: David Rientjes <rientjes@google.com>
Signed-off-by: David Rientjes <rientjes@google.com>
---
v4:
 - address Sashiko feedback from v3
 - update Christoph's email address

 MAINTAINERS                 |   1 +
 mm/Kconfig                  |  15 ++
 mm/Makefile                 |   1 +
 mm/tests/page_alloc_bench.c | 503 ++++++++++++++++++++++++++++++++++++
 4 files changed, 520 insertions(+)
 create mode 100644 mm/tests/page_alloc_bench.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 20f89db25d5d..66f65ef77a1f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18071,6 +18071,7 @@ F:	mm/page_reporting.h
 F:	mm/show_mem.c
 F:	mm/shuffle.c
 F:	mm/shuffle.h
+F:	mm/tests/page_alloc_bench.c
 F:	scripts/gdb/linux/page_owner.py
 F:	tools/mm/page_owner_filter.c
 F:	tools/mm/page_owner_sort.c
diff --git a/mm/Kconfig b/mm/Kconfig
index d6131fb7c1e6..54ea9fc43981 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1492,6 +1492,21 @@ config VMSTAT_KUNIT_TEST
 
 	  If unsure, say N.
 
+config PAGE_ALLOC_BENCH
+	tristate "KUnit benchmark for the page allocator"
+	depends on KUNIT
+	help
+	  Enable this option to benchmark the performance of the page
+	  allocator: allocating and freeing pages of each order from a
+	  single thread, concurrently on all CPUs, and freeing pages on a
+	  different CPU than the one that allocated them.
+
+	  This is a benchmark rather than a correctness test: it allocates
+	  large amounts of memory on all CPUs and so is not enabled by
+	  KUNIT_ALL_TESTS.
+
+	  If unsure, say N.
+
 config ARCH_HAS_CHECK_WX
 	bool
 
diff --git a/mm/Makefile b/mm/Makefile
index 149195570b59..16309f362229 100644
--- a/mm/Makefile
+++ b/mm/Makefile
@@ -151,4 +151,5 @@ obj-$(CONFIG_EXECMEM) += execmem.o
 obj-$(CONFIG_TMPFS_QUOTA) += shmem_quota.o
 obj-$(CONFIG_LAZY_MMU_MODE_KUNIT_TEST) += tests/lazy_mmu_mode_kunit.o
 obj-$(CONFIG_VMSTAT_KUNIT_TEST) += tests/vmstat_kunit.o
+obj-$(CONFIG_PAGE_ALLOC_BENCH) += tests/page_alloc_bench.o
 obj-$(CONFIG_MEM_ALLOC_PROFILING) += alloc_tag.o
diff --git a/mm/tests/page_alloc_bench.c b/mm/tests/page_alloc_bench.c
new file mode 100644
index 000000000000..f77896ba60b3
--- /dev/null
+++ b/mm/tests/page_alloc_bench.c
@@ -0,0 +1,503 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * KUnit synthetic performance benchmark for the page allocator.
+ *
+ * (C) 2009 Linux Foundation, Christoph Lameter <christoph.lameter@sifive.com>
+ * (C) 2026 Google LLC, David Rientjes <rientjes@google.com>
+ */
+#include <kunit/test.h>
+#include <linux/cache.h>
+#include <linux/completion.h>
+#include <linux/cpu.h>
+#include <linux/cpumask.h>
+#include <linux/err.h>
+#include <linux/gfp.h>
+#include <linux/kthread.h>
+#include <linux/ktime.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
+#include <linux/mm.h>
+#include <linux/sched.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+#include <linux/timex.h>
+#include <linux/topology.h>
+
+#define TEST_COUNT 1000
+
+/* Highest order used by the concurrent tests, which allocate on every CPU. */
+#define CONCURRENT_MAX_ORDER min(5, MAX_PAGE_ORDER)
+
+/*
+ * This is a benchmark, not a stress test: fail the allocation rather than
+ * retry hard or invoke the oom killer if the system is short on memory.
+ */
+#define TEST_GFP (GFP_KERNEL | __GFP_COMP | __GFP_NOWARN | __GFP_NORETRY)
+
+#define BENCH_FMT_LEN 48
+
+struct bench_stat {
+	cycles_t start_cycles;
+	u64 start_ns;
+	u64 cycles;
+	u64 ns;
+	u64 ops;
+};
+
+static void bench_start(struct bench_stat *stat)
+{
+	stat->start_cycles = get_cycles();
+	stat->start_ns = ktime_get_ns();
+}
+
+static void bench_stop(struct bench_stat *stat, u64 ops)
+{
+	u64 stop_ns = ktime_get_ns();
+	cycles_t stop_cycles = get_cycles();
+
+	stat->cycles = (cycles_t)(stop_cycles - stat->start_cycles);
+	stat->ns = stop_ns - stat->start_ns;
+	stat->ops = ops;
+}
+
+static void bench_add(struct bench_stat *sum, const struct bench_stat *stat)
+{
+	sum->cycles += stat->cycles;
+	sum->ns += stat->ns;
+	sum->ops += stat->ops;
+}
+
+/* Format the average cost of an operation; not all arches have get_cycles() */
+static const char *bench_fmt(char *buf, const struct bench_stat *stat)
+{
+	u64 ops = max(stat->ops, 1);
+	u64 cycles = div64_u64(stat->cycles, ops);
+	u64 ns = div64_u64(stat->ns, ops);
+
+	if (cycles)
+		scnprintf(buf, BENCH_FMT_LEN, "%llu cycles (%llu ns/op)", cycles, ns);
+	else
+		scnprintf(buf, BENCH_FMT_LEN, "%llu ns/op", ns);
+	return buf;
+}
+
+/*
+ * Test 1: Allocate TEST_COUNT pages of each order, then free them all.
+ */
+static void page_alloc_test_alloc_then_free(struct kunit *test)
+{
+	char alloc_buf[BENCH_FMT_LEN], free_buf[BENCH_FMT_LEN];
+	struct bench_stat alloc, free;
+	struct page **pages;
+	unsigned int order;
+	unsigned int nr, i;
+
+	pages = kunit_kcalloc(test, TEST_COUNT, sizeof(*pages), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, pages);
+
+	for (order = 0; order <= MAX_PAGE_ORDER; order++) {
+		bench_start(&alloc);
+		for (nr = 0; nr < TEST_COUNT; nr++) {
+			struct page *page = alloc_pages(TEST_GFP, order);
+
+			if (!page)
+				break;
+			pages[nr] = page;
+		}
+		bench_stop(&alloc, nr);
+
+		bench_start(&free);
+		for (i = 0; i < nr; i++)
+			__free_pages(pages[i], order);
+		bench_stop(&free, nr);
+
+		if (!nr) {
+			kunit_info(test, "order %u: unable to allocate pages\n", order);
+			continue;
+		}
+
+		kunit_info(test, "order %u: %u ops: alloc_pages -> %s, __free_pages -> %s\n",
+			   order, nr, bench_fmt(alloc_buf, &alloc),
+			   bench_fmt(free_buf, &free));
+	}
+}
+
+/*
+ * Test 2: Allocate a page of each order and immediately free it, TEST_COUNT
+ * times.
+ */
+static void page_alloc_test_alloc_free_pair(struct kunit *test)
+{
+	char buf[BENCH_FMT_LEN];
+	struct bench_stat pair;
+	unsigned int order;
+	unsigned int nr;
+
+	for (order = 0; order <= MAX_PAGE_ORDER; order++) {
+		bench_start(&pair);
+		for (nr = 0; nr < TEST_COUNT; nr++) {
+			struct page *page = alloc_pages(TEST_GFP, order);
+
+			if (!page)
+				break;
+			__free_pages(page, order);
+		}
+		bench_stop(&pair, nr);
+
+		if (!nr) {
+			kunit_info(test, "order %u: unable to allocate pages\n", order);
+			continue;
+		}
+
+		kunit_info(test, "order %u: %u ops: alloc/free pair -> %s\n",
+			   order, nr, bench_fmt(buf, &pair));
+	}
+}
+
+/*
+ * Concurrent tests: one kthread is bound to each online CPU.  All threads
+ * run phase 1 at the same time and, once every thread has completed it, run
+ * phase 2 at the same time.
+ */
+struct page_alloc_ctx;
+
+/*
+ * Per-CPU state.  Each thread writes its results here, so keep the threads
+ * from sharing cachelines with each other.
+ */
+struct page_alloc_thread {
+	struct page_alloc_ctx *ctx;
+	struct task_struct *task;
+	unsigned int cpu;
+	struct page **pages;
+	struct bench_stat alloc;
+	struct bench_stat free;
+} ____cacheline_aligned_in_smp;
+
+/*
+ * State shared by all threads.  The completions are written to as threads
+ * start and finish a phase, so nothing here may be accessed while a thread is
+ * being timed: the phases copy what they need before starting the clock.
+ */
+struct page_alloc_ctx {
+	struct page_alloc_thread *threads;	/* indexed by CPU */
+	void (*phase1)(struct page_alloc_thread *t);
+	void (*phase2)(struct page_alloc_thread *t);
+	unsigned int order;
+	unsigned int free_cpu;	/* CPU doing the frees for remote free */
+	struct completion ready;
+	struct completion start1;
+	struct completion done1;
+	struct completion start2;
+};
+
+/*
+ * Allocate TEST_COUNT pages and later free them all again.
+ */
+static void alloc_then_free_phase1(struct page_alloc_thread *t)
+{
+	unsigned int order = t->ctx->order;
+	struct page **pages = t->pages;
+	unsigned int nr;
+
+	bench_start(&t->alloc);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		struct page *page = alloc_pages(TEST_GFP, order);
+
+		if (!page)
+			break;
+		pages[nr] = page;
+	}
+	bench_stop(&t->alloc, nr);
+}
+
+static void alloc_then_free_phase2(struct page_alloc_thread *t)
+{
+	unsigned int order = t->ctx->order;
+	struct page **pages = t->pages;
+	unsigned int nr = t->alloc.ops;
+	unsigned int i;
+
+	bench_start(&t->free);
+	for (i = 0; i < nr; i++)
+		__free_pages(pages[i], order);
+	bench_stop(&t->free, nr);
+}
+
+/*
+ * Allocate a page and immediately free it, TEST_COUNT times.
+ */
+static void alloc_free_pair_phase1(struct page_alloc_thread *t)
+{
+	unsigned int order = t->ctx->order;
+	unsigned int nr;
+
+	bench_start(&t->alloc);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		struct page *page = alloc_pages(TEST_GFP, order);
+
+		if (!page)
+			break;
+		__free_pages(page, order);
+	}
+	bench_stop(&t->alloc, nr);
+}
+
+/*
+ * Allocate TEST_COUNT pages on every CPU except one, and then free all of the
+ * pages from that one CPU.
+ */
+static void remote_free_phase1(struct page_alloc_thread *t)
+{
+	/* Perform no allocations on the freeing CPU */
+	if (t->cpu == t->ctx->free_cpu)
+		return;
+
+	alloc_then_free_phase1(t);
+}
+
+static void remote_free_phase2(struct page_alloc_thread *t)
+{
+	struct page_alloc_ctx *ctx = t->ctx;
+	struct page_alloc_thread *threads = ctx->threads;
+	unsigned int order = ctx->order;
+	unsigned int nr = 0;
+	unsigned int cpu, i;
+
+	/* All frees are completed on a single CPU */
+	if (t->cpu != ctx->free_cpu)
+		return;
+
+	bench_start(&t->free);
+	for_each_online_cpu(cpu) {
+		struct page **pages = threads[cpu].pages;
+		unsigned int ops = threads[cpu].alloc.ops;
+
+		for (i = 0; i < ops; i++)
+			__free_pages(pages[i], order);
+		nr += ops;
+	}
+	bench_stop(&t->free, nr);
+}
+
+static int page_alloc_thread_fn(void *data)
+{
+	struct page_alloc_thread *t = data;
+	struct page_alloc_ctx *ctx = t->ctx;
+
+	complete(&ctx->ready);
+	wait_for_completion(&ctx->start1);
+	ctx->phase1(t);
+	complete(&ctx->done1);
+	wait_for_completion(&ctx->start2);
+	if (ctx->phase2)
+		ctx->phase2(t);
+
+	set_current_state(TASK_INTERRUPTIBLE);
+	while (!kthread_should_stop()) {
+		schedule();
+		set_current_state(TASK_INTERRUPTIBLE);
+	}
+	__set_current_state(TASK_RUNNING);
+	return 0;
+}
+
+/*
+ * Run @phase1 and then the optional @phase2 concurrently on all online CPUs
+ * and sum up the results.
+ *
+ * Returns the number of CPUs that the test ran on, or -errno if the test
+ * could not be run.
+ */
+static int page_alloc_run_concurrent(void (*phase1)(struct page_alloc_thread *t),
+				     void (*phase2)(struct page_alloc_thread *t),
+				     unsigned int order,
+				     struct bench_stat *alloc,
+				     struct bench_stat *free)
+{
+	struct page_alloc_ctx ctx = {
+		.phase1 = phase1,
+		.phase2 = phase2,
+		.order = order,
+	};
+	struct page_alloc_thread *t;
+	unsigned int nr_threads = 0;
+	unsigned int cpu, i;
+	int ret = 0;
+
+	memset(alloc, 0, sizeof(*alloc));
+	memset(free, 0, sizeof(*free));
+
+	init_completion(&ctx.ready);
+	init_completion(&ctx.start1);
+	init_completion(&ctx.done1);
+	init_completion(&ctx.start2);
+
+	ctx.threads = kvcalloc(nr_cpu_ids, sizeof(*ctx.threads), GFP_KERNEL);
+	if (!ctx.threads)
+		return -ENOMEM;
+
+	/* Keep the set of online CPUs stable while the test is running */
+	cpus_read_lock();
+	ctx.free_cpu = cpumask_first(cpu_online_mask);
+
+	for_each_online_cpu(cpu) {
+		t = &ctx.threads[cpu];
+		t->ctx = &ctx;
+		t->cpu = cpu;
+		t->pages = kvcalloc_node(TEST_COUNT, sizeof(*t->pages),
+					 GFP_KERNEL, cpu_to_node(cpu));
+		if (!t->pages) {
+			ret = -ENOMEM;
+			goto out;
+		}
+
+		t->task = kthread_create_on_node(page_alloc_thread_fn, t,
+						 cpu_to_node(cpu),
+						 "pa_kunit/%u", cpu);
+		if (IS_ERR(t->task)) {
+			ret = PTR_ERR(t->task);
+			t->task = NULL;
+			goto out;
+		}
+		kthread_bind(t->task, cpu);
+		nr_threads++;
+	}
+
+	for_each_online_cpu(cpu)
+		wake_up_process(ctx.threads[cpu].task);
+
+	/* Wait until all threads are running */
+	for (i = 0; i < nr_threads; i++)
+		wait_for_completion(&ctx.ready);
+	complete_all(&ctx.start1);
+
+	/* Wait until all threads have completed phase 1 */
+	for (i = 0; i < nr_threads; i++)
+		wait_for_completion(&ctx.done1);
+	complete_all(&ctx.start2);
+
+out:
+	/* Threads exit once they have completed phase 2 */
+	for_each_online_cpu(cpu) {
+		t = &ctx.threads[cpu];
+		if (t->task)
+			kthread_stop(t->task);
+		kvfree(t->pages);
+
+		bench_add(alloc, &t->alloc);
+		bench_add(free, &t->free);
+	}
+	cpus_read_unlock();
+	kvfree(ctx.threads);
+
+	return ret ? ret : nr_threads;
+}
+
+/*
+ * Test 3: Concurrently allocate TEST_COUNT pages on all CPUs, then
+ * concurrently free them.
+ */
+static void page_alloc_test_concurrent_alloc_then_free(struct kunit *test)
+{
+	char alloc_buf[BENCH_FMT_LEN], free_buf[BENCH_FMT_LEN];
+	struct bench_stat alloc, free;
+	unsigned int order;
+	int cpus;
+
+	for (order = 0; order <= CONCURRENT_MAX_ORDER; order++) {
+		cpus = page_alloc_run_concurrent(alloc_then_free_phase1,
+						 alloc_then_free_phase2,
+						 order, &alloc, &free);
+		KUNIT_ASSERT_GT(test, cpus, 0);
+
+		if (!alloc.ops) {
+			kunit_info(test, "order %u: unable to allocate pages\n", order);
+			continue;
+		}
+
+		kunit_info(test, "order %u: %d cpus, %llu ops: alloc_pages -> %s, __free_pages -> %s\n",
+			   order, cpus, alloc.ops, bench_fmt(alloc_buf, &alloc),
+			   bench_fmt(free_buf, &free));
+	}
+}
+
+/*
+ * Test 4: Concurrently allocate and immediately free pages on all CPUs.
+ */
+static void page_alloc_test_concurrent_alloc_free_pair(struct kunit *test)
+{
+	struct bench_stat pair, unused;
+	char buf[BENCH_FMT_LEN];
+	unsigned int order;
+	int cpus;
+
+	for (order = 0; order <= CONCURRENT_MAX_ORDER; order++) {
+		cpus = page_alloc_run_concurrent(alloc_free_pair_phase1, NULL,
+						 order, &pair, &unused);
+		KUNIT_ASSERT_GT(test, cpus, 0);
+
+		if (!pair.ops) {
+			kunit_info(test, "order %u: unable to allocate pages\n", order);
+			continue;
+		}
+
+		kunit_info(test, "order %u: %d cpus, %llu ops: alloc/free pair -> %s\n",
+			   order, cpus, pair.ops, bench_fmt(buf, &pair));
+	}
+}
+
+/*
+ * Test 5: Concurrently allocate TEST_COUNT pages on all CPUs but one, then
+ * free all of the pages from that one CPU.
+ */
+static void page_alloc_test_remote_free(struct kunit *test)
+{
+	char alloc_buf[BENCH_FMT_LEN], free_buf[BENCH_FMT_LEN];
+	struct bench_stat alloc, free;
+	unsigned int order;
+	int cpus;
+
+	if (num_online_cpus() < 2)
+		kunit_skip(test, "remote free requires at least 2 online CPUs");
+
+	for (order = 0; order <= CONCURRENT_MAX_ORDER; order++) {
+		cpus = page_alloc_run_concurrent(remote_free_phase1,
+						 remote_free_phase2,
+						 order, &alloc, &free);
+		KUNIT_ASSERT_GT(test, cpus, 0);
+
+		/* CPUs may have gone offline since the check above */
+		if (cpus < 2)
+			kunit_skip(test, "remote free requires at least 2 online CPUs");
+
+		if (!alloc.ops) {
+			kunit_info(test, "order %u: unable to allocate pages\n", order);
+			continue;
+		}
+
+		kunit_info(test, "order %u: %d cpus, %llu ops: alloc_pages -> %s, remote __free_pages -> %s\n",
+			   order, cpus, alloc.ops, bench_fmt(alloc_buf, &alloc),
+			   bench_fmt(free_buf, &free));
+	}
+}
+
+static struct kunit_case page_alloc_test_cases[] = {
+	KUNIT_CASE_SLOW(page_alloc_test_alloc_then_free),
+	KUNIT_CASE_SLOW(page_alloc_test_alloc_free_pair),
+	KUNIT_CASE_SLOW(page_alloc_test_concurrent_alloc_then_free),
+	KUNIT_CASE_SLOW(page_alloc_test_concurrent_alloc_free_pair),
+	KUNIT_CASE_SLOW(page_alloc_test_remote_free),
+	{}
+};
+
+static struct kunit_suite page_alloc_test_suite = {
+	.name = "page_alloc",
+	.test_cases = page_alloc_test_cases,
+};
+kunit_test_suite(page_alloc_test_suite);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Christoph Lameter <christoph.lameter@sifive.com>");
+MODULE_AUTHOR("David Rientjes <rientjes@google.com>");
+MODULE_DESCRIPTION("KUnit benchmark test for the page allocator");

