Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 630F4606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 21:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nm9Unbc8
Received: by kanga.kvack.org (Postfix)
	id D43C66B05B2; Sun, 29 Nov 2026 16:26:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D1B116B05B4; Sun, 29 Nov 2026 16:26:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C072A6B05B2; Sun, 29 Nov 2026 16:26:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4094D6B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 16:26:01 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B58B4A8605
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:26:00 +0000 (UTC)
X-FDA: 85489439280.16.8F14CF0
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by imf26.hostedemail.com (Postfix) with ESMTP id DB293140004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:25:58 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=nm9Unbc8;
	spf=pass (imf26.hostedemail.com: domain of 3ZZgMawgKCCgVMIRXNIWKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--rientjes.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=3ZZgMawgKCCgVMIRXNIWKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--rientjes.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795987559;
	b=AKbguI2SXIMFxxwTb9zzjLbxfKvIUrF8+BngBD9i5FAETxHnyb8mjIpRdhBl9ZlgC8WlIl
	Bz3eidehpd+QHtq2B6Hidtdx8XfQNkG9d11B2vMfRcTGzonhff8lk7xAFqecOTRKBZREu2
	a1i7ctYrpVIxez9hpMLQF1WOgGAtzCY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795987559;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P59eCGL326gsxURkrI8vSbRDDUPJ8hNc/zaVmAlW8o4=;
	b=iQwM5T2gFWtqYDCt2tIrI+vyY/sXIVuF2W4aewrxX5+Gg7LwoOP1BPMvnwsWo6mP+hOp29
	rrMEmgb4K4h2Po9t/rwCwO9KsNYv9zwjvOmFoKyXxaV4v1YplQXNKqRgHDUwZ2SinmzkBd
	2xRJr0EPy4TD1sDz1qmIn2W+Zy57w9M=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=nm9Unbc8;
	spf=pass (imf26.hostedemail.com: domain of 3ZZgMawgKCCgVMIRXNIWKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--rientjes.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=3ZZgMawgKCCgVMIRXNIWKSSKPI.GSQPMRYb-QQOZEGO.SVK@flex--rientjes.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f033dc37cfso91089665ad.0
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795987558; x=1796592358; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P59eCGL326gsxURkrI8vSbRDDUPJ8hNc/zaVmAlW8o4=;
        b=nm9Unbc8mnQO6ajcN6rqkcGi7nyPIKCWYufvn3C+Z6XPugp13LT58+tGmcMK9H7Oih
         zTHahrsBspysYm6BKVa31A8rXcTLLkln2Ov24caoVvr3G0ZoZ7M6wfT9hxKSFxK6ogOC
         Yrh8/fjXomAjQU47jHr50Gg3jYJAum2p/GT46hSvJHE0tz7LFyrneJEur+cyGelrE33t
         5hq02Vat/J2ApY6uJIkZp4ZoytBSY65cm7SDWT+bv6OVG5X+tCdq3m8pL8RbAZwbiGUA
         qMrhCUwo9ppQC4XZgWV1nJAuSF4q/K1HwXyVobUg0GqgijuOYZcmnQBluK7SJ0QMLNzn
         nnWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987558; x=1796592358;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P59eCGL326gsxURkrI8vSbRDDUPJ8hNc/zaVmAlW8o4=;
        b=W4E7dAthvfBKNwO4WtkVLTi3oOmfekbxwWUaIwpchMsyOgVSbsrOjXcc3VPSdKcdwE
         TW3LBaH4c9LQLRgLleyuhfu9LdNH1/v4UTWL7fxD719frY5nv7BmsulqfmQQh8G37eOC
         a4shup6W80ezXPHa7ZdydPkPswopUfg2MmZSq1bE1NZaw6zzbvwoUjTI50oi5Qp7hDye
         +mWByN7C2pEdNRys4pdxara8fG+oUo3B5cReT8G14L3XSyFqu5MXfKMyqr4SZLK0Hg8k
         Ug6aATHOQBiIE7PN9AtIqBMDsAvIs1tsgTAouP8EpKu8Z7lG/VNumsGGkMMz0qmskR6m
         ZsrA==
X-Forwarded-Encrypted: i=1; AL+hErEoAPfxxO7VBZclDRf73WXJF7ng/uSVpgrJemW6fibPf0Hv/d4v5fLq2bLBVx2ZHN8erVR8jS00PQ==@kvack.org
X-Gm-Message-State: APuU4Z+nw4KZ0Kr94V4ydQqkqJW1kj4mnJ/FiiQuiGwCOBlRsy4dqku9
	USSG0HHS3cix6mepg0FRt0PHMklWEeTvCGUDYuhKY1Svn/XzLiV+Ku760yc0Ev+r+V2kAXi+G3H
	MJPNA3MYNC/1elA==
X-Received: from plfn18.prod.google.com ([2002:a17:902:e552:b0:2f0:3b45:e122])
 (user=rientjes job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f54c:b0:2ed:2176:2455 with SMTP id d9443c01a7336-2f03f15f6c6mr290868155ad.38.1795987557376;
 Sun, 29 Nov 2026 13:25:57 -0800 (PST)
Date: Sun, 29 Nov 2026 13:25:51 -0800
In-Reply-To: <20261129212551.1812084-1-rientjes@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261129212551.1812084-1-rientjes@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129212551.1812084-3-rientjes@google.com>
Subject: [patch v2 2/2] mm: slab_kunit: add synthetic benchmark for the slab allocator
From: David Rientjes <rientjes@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Sarthak Sharma <sarthak.sharma@arm.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: DB293140004
X-Stat-Signature: ok7fekrg7ixn9bu5s4obyrt6zsdfzh8b
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795987558-468285
X-HE-Meta: U2FsdGVkX1/LZCz3gIz2Cq7cOlTsm4YN7jJlH7vRMN5LndbRgRIiwCAAQVGbUUxdZm5rf/7Stp2bMPCsDVwSLSgWOMpNN+D0M/Uh/SgVOoptQqXfw0wbjj/wQqHRr5ABUwTicpDTFVFbA68tBzgOwd/T33vBFSpHEDVtO1PXZZxJPV+ylb2BJSUeP8j7Y0AYXS3Fo9qsCGVOQQX+9pYjGMFik+wgYmEPVI2AHGljgRVX5P+3nACoRcQi3vAX9TptMlcOf5/9gG3GgCh+M45R00+u5qJtZbEak4bvgGcBrQZNUyRqLE22EOU+2CF+vKRlyr8j89zkpfM5oKXFhoX2gjGOnjayE2RNWoWhx1cDi0RoHPUZASe5N0VQzAS5HUNKc8XapnZdTy4jBNVnZgwFs/skxF+qzdAHYC8tW8Siwp8HxAwsudhnIlUFWbD3GK5OrwGrtC1lMpQVQwWB+Z4jKZXwL8yGufqvFo/9Lx2b/ORPwVYOOvSUA0JclIQfRaljo3h5g6oyQTxhAkHm86xJBuJSpShCaZvUcFh/dnQ2IMDu6scOQ6TCu4LJdCw/9sr+yT6aSz5JZsgF46q1Mt1goV5xTDJOU4AaJAX+om7dEeL7Eb+A8Nx7gBt963Kd9+4q99hl71Tf4dEv7hQ5Qd9CFvxLXmFsnpbfaCKimy8jKxDILaq3XhGoQ1AjtEsjRXhCtE2/tHPmoaUW+UNlBI3bqYg5/6rFx9kGvtmWBap8htpxjgmI8gku2065wJG7Iu4LEt53SpGaSU7/4OVacTipFurYK5S7ETKzkGBnkKdIWgBi61zo8P35NdFBSWqP5fo7xvjhc1RV47AstfOZveHO9F46xDBmRQX54mly/Zn2AtBJQPmwWNqBAu/pldIEqxGtUCKlRc/ztpOFef4f+XwGW6sH0fykUFiZOYg85erJSTPSnGQLylMzlJOyxF1fJeDPzDBGLOEtW6pW5m1vDG/
 IiYlSaGc
 HmgWsl5lIl8t11MX6/5O5lISbzmvZExfhxpism9MlFyZm0b+vtLKfck2V7420mPyf66xYImDafasHvKj/tP575PUkHi+AuMDnAPGsjZK3cMnR0cLAIc4dMTTqk+w5nfcu+1Wfr2uU8+uhScz9s5rNwGAG+KKEYFpFQqE5QOoTizXnfqz19A4NfFu4lnf6IPJUMWjskLgNiCaiODjPO0sJtl68KgLikgzr1QqJelY2Kbz7rIX7n36pL3i1JTUkBWWrP0vuas5IAoYWNq7Id5Ihpz65s1jKegaXt67W/S2WTsJYysFbiVO3H1gPqZ4T2fRm4BRnQ+b1CrJCrh28fa0zSiEReY34dMhYJGM9gwGXitW5mz/greZi1/kLcPPP3zeX3Rs3VhodM+LmPfriraxKfcM/QgYij3dioCNzWb9DT6panhMvEewgJ11oa9RwFTM2C/AXRxlRnHo4u757Bm2vV/QtHc1fcLykkCvipmIi4QWcNv1F5+ZsP1pmqo+CXH1eSGHtYccayPXKcVlYDK19k8DLjFXXFgaoafAK7SwDNl6A+4iACJlIKER5VhExwMwXzkzTWhSRgz+ovThmFE7mtm6Z4WotcPIZDFlxdOJU1/r12inM3Ws+AR8Ue3mxGlb0eFLLXdifK+K9qBiqmlrJeFjS3tGo9M6Gaz3UmX0A2pBcvZio8nijajR33nBYr9CHrwvIb5DiZNG1sDrwI0o7nzwZtooWVEqZ9s+JPHODU01sSo90VmMjQYyeQjPc+Sy8uQ8NyJBwx6I6kqOfzTgg/JboFf5IzxEpYeFZOOveCV3CoMtIcRyZqtKulCHRgHDTl49Ke+KnBtHnaq4i3htwPB2CLdx0oKVobAGYsLQ8c9aHAtd4pHQPHx0KCf2Bz0uUjdLPSDJ1/ApeIKqvbXqSwDON73VqqvpZd450aQGEV1CtdZfieZQcH2cg7aFt/lGMlW+KvMW7xOVv90/w9qSn+J8b4dnj
 0v0JO1iI
 KIgOAMFyFG9Iso6aTxgGwkHXbRcSeTjj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christoph Lameter <cl@gentwo.org>

Add a synthetic benchmark that can be used to measure performance of the
slab allocator.  This is used to analyze any improvements or regressions
in kmalloc() and kfree(), which are used throughout the kernel in hot code
paths.

This is the third of three tests that measure the execution times of
critical MM functions anticipated to be used by developers to measure the
impact of any core changes that would end up causing workload performance
issues.  Google has carried these tests internally and kept them updated
since Christoph posted them back in 2009 for this purpose.

This can also be used to detect regressions over time, from kernel
version to kernel version, independent of development use cases.

The benchmark covers, for kmalloc object sizes that are powers of two:

 - allocating a batch of objects and then freeing them, from a single
   thread
 - allocating and immediately freeing an object, from a single thread
 - both of the above concurrently on all online CPUs
 - allocating objects on all CPUs but one and freeing them all from that
   one CPU (remote free)
 - allocating objects on one CPU while all other CPUs concurrently free
   them (1 alloc N free)

Allocations use __GFP_NORETRY | __GFP_NOWARN so that the benchmark does not
invoke the oom killer on small systems; if memory runs out, the results
are reported for the objects that could be allocated.

This is a performance benchmark and is complementary to the functional
tests in lib/tests/slub_kunit.c.

The test is run by KUnit or doing modprobe slab_kunit directly.

Sample output (abbreviated):
 KTAP version 1
 1..1
     KTAP version 1
     # Subtest: slab
     # module: slab_kunit
     1..6
     # slab_test_kmalloc_then_kfree: size 8: 10000 ops: kmalloc -> 996 cycles (248 ns/op), kfree -> 449 cycles (111 ns/op)
     ...
     ok 1 slab_test_kmalloc_then_kfree
     # slab_test_kmalloc_kfree_pair: size 8: 10000 ops: kmalloc/kfree pair -> 832 cycles (206 ns/op)
     ...
     ok 2 slab_test_kmalloc_kfree_pair
     # slab_test_concurrent_kmalloc_then_kfree: size 8: 4 cpus, 40000 ops: kmalloc -> 951 cycles (236 ns/op), kfree -> 530 cycles (131 ns/op)
     ...
     ok 3 slab_test_concurrent_kmalloc_then_kfree
     # slab_test_concurrent_kmalloc_kfree_pair: size 8: 4 cpus, 40000 ops: kmalloc/kfree pair -> 1071 cycles (263 ns/op)
     ...
     ok 4 slab_test_concurrent_kmalloc_kfree_pair
     # slab_test_remote_free: size 8: 4 cpus, 30000 ops: kmalloc -> 1118 cycles (280 ns/op), remote kfree -> 420 cycles (103 ns/op)
     ...
     ok 5 slab_test_remote_free
     # slab_test_alloc_n_free: size 8: 4 cpus, 30000 ops: kmalloc -> 902 cycles (223 ns/op), remote wait+kfree -> 2705 cycles (665 ns/op)
     ...
     ok 6 slab_test_alloc_n_free
 # slab: pass:6 fail:0 skip:0 total:6
 # Totals: pass:6 fail:0 skip:0 total:6
 ok 1 slab

Signed-off-by: Christoph Lameter <cl@gentwo.org>
Signed-off-by: David Rientjes <rientjes@google.com>
---
 MAINTAINERS           |   1 +
 mm/Kconfig            |  14 +
 mm/Makefile           |   1 +
 mm/tests/slab_kunit.c | 614 ++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 630 insertions(+)
 create mode 100644 mm/tests/slab_kunit.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 741354a460fe..8f588b1b09db 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18001,6 +18001,7 @@ F:	mm/mempool.c
 F:	mm/slab.h
 F:	mm/slab_common.c
 F:	mm/slub.c
+F:	mm/tests/slab_kunit.c
 F:	scripts/gdb/linux/slab.py
 F:	tools/cgroup/memcg_slabinfo.py
 F:	tools/include/linux/slab.h
diff --git a/mm/Kconfig b/mm/Kconfig
index 1fa0c824fbe9..0cfdf3dac0f0 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1504,6 +1504,20 @@ config PAGE_ALLOC_KUNIT_TEST
 
 	  If unsure, say N.
 
+config SLAB_KUNIT_TEST
+	tristate "KUnit test for the slab allocator" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	default KUNIT_ALL_TESTS
+	help
+	  Enable this option to test and benchmark the performance of the
+	  slab allocator: allocating and freeing kmalloc objects of various
+	  sizes from a single thread, concurrently on all CPUs, and freeing
+	  objects on a different CPU than the one that allocated them.
+
+	  For functional tests of the slab allocator, see SLUB_KUNIT_TEST.
+
+	  If unsure, say N.
+
 config ARCH_HAS_CHECK_WX
 	bool
 
diff --git a/mm/Makefile b/mm/Makefile
index 9e0c4c6c6cbb..11b695539357 100644
--- a/mm/Makefile
+++ b/mm/Makefile
@@ -151,4 +151,5 @@ obj-$(CONFIG_TMPFS_QUOTA) += shmem_quota.o
 obj-$(CONFIG_LAZY_MMU_MODE_KUNIT_TEST) += tests/lazy_mmu_mode_kunit.o
 obj-$(CONFIG_VMSTAT_KUNIT_TEST) += tests/vmstat_kunit.o
 obj-$(CONFIG_PAGE_ALLOC_KUNIT_TEST) += tests/page_alloc_kunit.o
+obj-$(CONFIG_SLAB_KUNIT_TEST) += tests/slab_kunit.o
 obj-$(CONFIG_MEM_ALLOC_PROFILING) += alloc_tag.o
diff --git a/mm/tests/slab_kunit.c b/mm/tests/slab_kunit.c
new file mode 100644
index 000000000000..e04b3db18fdd
--- /dev/null
+++ b/mm/tests/slab_kunit.c
@@ -0,0 +1,614 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * KUnit synthetic performance benchmark for the slab allocator.
+ *
+ * (C) 2009 Linux Foundation, Christoph Lameter <cl@gentwo.org>
+ * (C) 2026 Google LLC, David Rientjes <rientjes@google.com>
+ */
+#include <kunit/test.h>
+#include <linux/completion.h>
+#include <linux/cpu.h>
+#include <linux/cpumask.h>
+#include <linux/err.h>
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
+#define TEST_COUNT 10000
+
+/* Object sizes used by the single threaded tests */
+#define TEST_MIN_SIZE 8
+#define TEST_MAX_SIZE (PAGE_SIZE << 2)
+
+/* Largest object size used by the concurrent tests, which run on every CPU */
+#define CONCURRENT_MAX_SIZE PAGE_SIZE
+
+/*
+ * This is a benchmark, not a stress test: fail the allocation rather than
+ * retry hard or invoke the oom killer if the system is short on memory.
+ */
+#define TEST_GFP (GFP_KERNEL | __GFP_NOWARN | __GFP_NORETRY)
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
+ * Test 1: Allocate TEST_COUNT objects of each size, then free them all.
+ */
+static void slab_test_kmalloc_then_kfree(struct kunit *test)
+{
+	char alloc_buf[BENCH_FMT_LEN], free_buf[BENCH_FMT_LEN];
+	struct bench_stat alloc, free;
+	unsigned int nr, i;
+	size_t size;
+	u8 **objs;
+
+	objs = kunit_kcalloc(test, TEST_COUNT, sizeof(*objs), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, objs);
+
+	for (size = TEST_MIN_SIZE; size <= TEST_MAX_SIZE; size <<= 1) {
+		bench_start(&alloc);
+		for (nr = 0; nr < TEST_COUNT; nr++) {
+			u8 *p = kmalloc(size, TEST_GFP);
+
+			if (!p)
+				break;
+
+			/* Use object */
+			*p = 22;
+			objs[nr] = p;
+		}
+		bench_stop(&alloc, nr);
+
+		bench_start(&free);
+		for (i = 0; i < nr; i++) {
+			u8 *p = objs[i];
+
+			*p = 23;
+			kfree(p);
+		}
+		bench_stop(&free, nr);
+
+		if (!nr) {
+			kunit_info(test, "size %zu: unable to allocate objects\n", size);
+			continue;
+		}
+
+		kunit_info(test, "size %zu: %u ops: kmalloc -> %s, kfree -> %s\n",
+			   size, nr, bench_fmt(alloc_buf, &alloc),
+			   bench_fmt(free_buf, &free));
+	}
+}
+
+/*
+ * Test 2: Allocate an object of each size and immediately free it, TEST_COUNT
+ * times.
+ */
+static void slab_test_kmalloc_kfree_pair(struct kunit *test)
+{
+	char buf[BENCH_FMT_LEN];
+	struct bench_stat pair;
+	unsigned int nr;
+	size_t size;
+
+	for (size = TEST_MIN_SIZE; size <= TEST_MAX_SIZE; size <<= 1) {
+		bench_start(&pair);
+		for (nr = 0; nr < TEST_COUNT; nr++) {
+			u8 *p = kmalloc(size, TEST_GFP);
+
+			if (!p)
+				break;
+			kfree(p);
+		}
+		bench_stop(&pair, nr);
+
+		if (!nr) {
+			kunit_info(test, "size %zu: unable to allocate objects\n", size);
+			continue;
+		}
+
+		kunit_info(test, "size %zu: %u ops: kmalloc/kfree pair -> %s\n",
+			   size, nr, bench_fmt(buf, &pair));
+	}
+}
+
+/*
+ * Concurrent tests: one kthread is bound to each online CPU.  All threads
+ * run phase 1 at the same time and, once every thread has completed it, run
+ * phase 2 at the same time.
+ */
+struct slab_ctx;
+
+struct slab_thread {
+	struct slab_ctx *ctx;
+	struct task_struct *task;
+	unsigned int cpu;
+	u8 **objs;
+	struct bench_stat alloc;
+	struct bench_stat free;
+};
+
+struct slab_ctx {
+	struct slab_thread *threads;	/* indexed by CPU */
+	void (*phase1)(struct slab_thread *t);
+	void (*phase2)(struct slab_thread *t);
+	size_t size;
+	unsigned int single_cpu;	/* CPU with a special role, if any */
+	bool producer_done;		/* 1 alloc N free only */
+	struct completion ready;
+	struct completion start1;
+	struct completion done1;
+	struct completion start2;
+};
+
+/*
+ * Allocate TEST_COUNT objects and later free them all again.
+ */
+static void kmalloc_then_kfree_phase1(struct slab_thread *t)
+{
+	unsigned int nr;
+
+	bench_start(&t->alloc);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		u8 *p = kmalloc(t->ctx->size, TEST_GFP);
+
+		if (!p)
+			break;
+
+		/* Use object */
+		*p = 14;
+		t->objs[nr] = p;
+	}
+	bench_stop(&t->alloc, nr);
+}
+
+static void kmalloc_then_kfree_phase2(struct slab_thread *t)
+{
+	unsigned int nr = t->alloc.ops;
+	unsigned int i;
+
+	bench_start(&t->free);
+	for (i = 0; i < nr; i++) {
+		u8 *p = t->objs[i];
+
+		*p = 13;
+		kfree(p);
+	}
+	bench_stop(&t->free, nr);
+}
+
+/*
+ * Allocate an object and immediately free it, TEST_COUNT times.
+ */
+static void kmalloc_kfree_pair_phase1(struct slab_thread *t)
+{
+	unsigned int nr;
+
+	bench_start(&t->alloc);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		u8 *p = kmalloc(t->ctx->size, TEST_GFP);
+
+		if (!p)
+			break;
+
+		/* Use object */
+		*p = 12;
+		kfree(p);
+	}
+	bench_stop(&t->alloc, nr);
+}
+
+/*
+ * Allocate TEST_COUNT objects on every CPU except one, and then free all of
+ * the objects from that one CPU.
+ */
+static void remote_free_phase1(struct slab_thread *t)
+{
+	/* Perform no allocations on the freeing CPU */
+	if (t->cpu == t->ctx->single_cpu)
+		return;
+
+	kmalloc_then_kfree_phase1(t);
+}
+
+static void remote_free_phase2(struct slab_thread *t)
+{
+	struct slab_ctx *ctx = t->ctx;
+	unsigned int nr = 0;
+	unsigned int cpu, i;
+
+	/* All frees are completed on a single CPU */
+	if (t->cpu != ctx->single_cpu)
+		return;
+
+	bench_start(&t->free);
+	for_each_online_cpu(cpu) {
+		struct slab_thread *remote = &ctx->threads[cpu];
+
+		for (i = 0; i < remote->alloc.ops; i++) {
+			u8 *p = remote->objs[i];
+
+			*p = 16;
+			kfree(p);
+		}
+		nr += remote->alloc.ops;
+	}
+	bench_stop(&t->free, nr);
+}
+
+/*
+ * Allocate TEST_COUNT objects for each of the other CPUs on a single CPU (the
+ * producer) while all of the other CPUs (the consumers) free the objects as
+ * soon as they are handed over.
+ */
+static void alloc_n_free_produce(struct slab_thread *t)
+{
+	struct slab_ctx *ctx = t->ctx;
+	unsigned int nr = 0;
+	unsigned int cpu, i;
+
+	bench_start(&t->alloc);
+	for (i = 0; i < TEST_COUNT; i++) {
+		for_each_online_cpu(cpu) {
+			u8 *p;
+
+			if (cpu == t->cpu)
+				continue;
+
+			p = kmalloc(ctx->size, TEST_GFP);
+			if (!p)
+				goto out;
+
+			/* Use object */
+			*p = 17;
+			/* Pairs with smp_load_acquire() in the consumer */
+			smp_store_release(&ctx->threads[cpu].objs[i], p);
+			nr++;
+		}
+	}
+out:
+	bench_stop(&t->alloc, nr);
+	/* No more objects will be handed over, e.g. if an allocation failed */
+	smp_store_release(&ctx->producer_done, true);
+}
+
+static void alloc_n_free_consume(struct slab_thread *t)
+{
+	struct slab_ctx *ctx = t->ctx;
+	unsigned int nr;
+	u8 *p;
+
+	bench_start(&t->free);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		for (;;) {
+			/*
+			 * Check whether the producer is done before looking
+			 * for the object so that no object is missed.
+			 */
+			bool done = smp_load_acquire(&ctx->producer_done);
+
+			/* Pairs with smp_store_release() in the producer */
+			p = smp_load_acquire(&t->objs[nr]);
+			if (p)
+				break;
+			if (done)
+				goto out;
+			cpu_relax();
+		}
+
+		*p = 18;
+		kfree(p);
+	}
+out:
+	bench_stop(&t->free, nr);
+}
+
+static void alloc_n_free_phase1(struct slab_thread *t)
+{
+	if (t->cpu == t->ctx->single_cpu)
+		alloc_n_free_produce(t);
+	else
+		alloc_n_free_consume(t);
+}
+
+static int slab_thread_fn(void *data)
+{
+	struct slab_thread *t = data;
+	struct slab_ctx *ctx = t->ctx;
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
+static int slab_run_concurrent(void (*phase1)(struct slab_thread *t),
+			       void (*phase2)(struct slab_thread *t),
+			       size_t size,
+			       struct bench_stat *alloc,
+			       struct bench_stat *free)
+{
+	struct slab_ctx ctx = {
+		.phase1 = phase1,
+		.phase2 = phase2,
+		.size = size,
+	};
+	struct slab_thread *t;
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
+	ctx.threads = kcalloc(nr_cpu_ids, sizeof(*ctx.threads), GFP_KERNEL);
+	if (!ctx.threads)
+		return -ENOMEM;
+
+	/* Keep the set of online CPUs stable while the test is running */
+	cpus_read_lock();
+	ctx.single_cpu = cpumask_first(cpu_online_mask);
+
+	for_each_online_cpu(cpu) {
+		t = &ctx.threads[cpu];
+		t->ctx = &ctx;
+		t->cpu = cpu;
+		t->objs = kvcalloc_node(TEST_COUNT, sizeof(*t->objs),
+					GFP_KERNEL, cpu_to_node(cpu));
+		if (!t->objs) {
+			ret = -ENOMEM;
+			goto out;
+		}
+
+		t->task = kthread_create_on_node(slab_thread_fn, t,
+						 cpu_to_node(cpu),
+						 "slab_kunit/%u", cpu);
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
+		kvfree(t->objs);
+
+		bench_add(alloc, &t->alloc);
+		bench_add(free, &t->free);
+	}
+	cpus_read_unlock();
+	kfree(ctx.threads);
+
+	return ret ? ret : nr_threads;
+}
+
+/*
+ * Test 3: Concurrently allocate TEST_COUNT objects on all CPUs, then
+ * concurrently free them.
+ */
+static void slab_test_concurrent_kmalloc_then_kfree(struct kunit *test)
+{
+	char alloc_buf[BENCH_FMT_LEN], free_buf[BENCH_FMT_LEN];
+	struct bench_stat alloc, free;
+	size_t size;
+	int cpus;
+
+	for (size = TEST_MIN_SIZE; size <= CONCURRENT_MAX_SIZE; size <<= 1) {
+		cpus = slab_run_concurrent(kmalloc_then_kfree_phase1,
+					   kmalloc_then_kfree_phase2,
+					   size, &alloc, &free);
+		KUNIT_ASSERT_GT(test, cpus, 0);
+
+		if (!alloc.ops) {
+			kunit_info(test, "size %zu: unable to allocate objects\n", size);
+			continue;
+		}
+
+		kunit_info(test, "size %zu: %d cpus, %llu ops: kmalloc -> %s, kfree -> %s\n",
+			   size, cpus, alloc.ops, bench_fmt(alloc_buf, &alloc),
+			   bench_fmt(free_buf, &free));
+	}
+}
+
+/*
+ * Test 4: Concurrently allocate and immediately free objects on all CPUs.
+ */
+static void slab_test_concurrent_kmalloc_kfree_pair(struct kunit *test)
+{
+	struct bench_stat pair, unused;
+	char buf[BENCH_FMT_LEN];
+	size_t size;
+	int cpus;
+
+	for (size = TEST_MIN_SIZE; size <= CONCURRENT_MAX_SIZE; size <<= 1) {
+		cpus = slab_run_concurrent(kmalloc_kfree_pair_phase1, NULL,
+					   size, &pair, &unused);
+		KUNIT_ASSERT_GT(test, cpus, 0);
+
+		if (!pair.ops) {
+			kunit_info(test, "size %zu: unable to allocate objects\n", size);
+			continue;
+		}
+
+		kunit_info(test, "size %zu: %d cpus, %llu ops: kmalloc/kfree pair -> %s\n",
+			   size, cpus, pair.ops, bench_fmt(buf, &pair));
+	}
+}
+
+/*
+ * Test 5: Concurrently allocate TEST_COUNT objects on all CPUs but one, then
+ * free all of the objects from that one CPU.
+ */
+static void slab_test_remote_free(struct kunit *test)
+{
+	char alloc_buf[BENCH_FMT_LEN], free_buf[BENCH_FMT_LEN];
+	struct bench_stat alloc, free;
+	size_t size;
+	int cpus;
+
+	if (num_online_cpus() < 2)
+		kunit_skip(test, "remote free requires at least 2 online CPUs");
+
+	for (size = TEST_MIN_SIZE; size <= CONCURRENT_MAX_SIZE; size <<= 1) {
+		cpus = slab_run_concurrent(remote_free_phase1,
+					   remote_free_phase2,
+					   size, &alloc, &free);
+		KUNIT_ASSERT_GT(test, cpus, 0);
+
+		if (!alloc.ops) {
+			kunit_info(test, "size %zu: unable to allocate objects\n", size);
+			continue;
+		}
+
+		kunit_info(test, "size %zu: %d cpus, %llu ops: kmalloc -> %s, remote kfree -> %s\n",
+			   size, cpus, alloc.ops, bench_fmt(alloc_buf, &alloc),
+			   bench_fmt(free_buf, &free));
+	}
+}
+
+/*
+ * Test 6: Allocate objects on one CPU while all other CPUs concurrently free
+ * them.  The cost of a free includes the time that a consumer spent waiting
+ * for the producer to hand over the object.
+ */
+static void slab_test_alloc_n_free(struct kunit *test)
+{
+	char alloc_buf[BENCH_FMT_LEN], free_buf[BENCH_FMT_LEN];
+	struct bench_stat alloc, free;
+	size_t size;
+	int cpus;
+
+	if (num_online_cpus() < 2)
+		kunit_skip(test, "1 alloc N free requires at least 2 online CPUs");
+
+	for (size = TEST_MIN_SIZE; size <= CONCURRENT_MAX_SIZE; size <<= 1) {
+		cpus = slab_run_concurrent(alloc_n_free_phase1, NULL,
+					   size, &alloc, &free);
+		KUNIT_ASSERT_GT(test, cpus, 0);
+
+		if (!alloc.ops) {
+			kunit_info(test, "size %zu: unable to allocate objects\n", size);
+			continue;
+		}
+
+		kunit_info(test, "size %zu: %d cpus, %llu ops: kmalloc -> %s, remote wait+kfree -> %s\n",
+			   size, cpus, alloc.ops, bench_fmt(alloc_buf, &alloc),
+			   bench_fmt(free_buf, &free));
+	}
+}
+
+static struct kunit_case slab_test_cases[] = {
+	KUNIT_CASE(slab_test_kmalloc_then_kfree),
+	KUNIT_CASE(slab_test_kmalloc_kfree_pair),
+	KUNIT_CASE(slab_test_concurrent_kmalloc_then_kfree),
+	KUNIT_CASE(slab_test_concurrent_kmalloc_kfree_pair),
+	KUNIT_CASE(slab_test_remote_free),
+	KUNIT_CASE(slab_test_alloc_n_free),
+	{}
+};
+
+static struct kunit_suite slab_test_suite = {
+	.name = "slab",
+	.test_cases = slab_test_cases,
+};
+kunit_test_suite(slab_test_suite);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Christoph Lameter <cl@gentwo.org>");
+MODULE_AUTHOR("Mathieu Desnoyers <mathieu.desnoyers@efficios.com>");
+MODULE_AUTHOR("David Rientjes <rientjes@google.com>");
+MODULE_DESCRIPTION("KUnit benchmark test for the slab allocator");
-- 
2.56.1.839.g22a8290db9-goog


