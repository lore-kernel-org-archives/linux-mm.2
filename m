Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8382C606A699
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lz9cGIOk
Received: by kanga.kvack.org (Postfix)
	id 6AB5E6B05B1; Wed, 30 Dec 2026 14:16:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 634B16B05B2; Wed, 30 Dec 2026 14:16:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4AF976B05B3; Wed, 30 Dec 2026 14:16:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DEEFA6B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:16:42 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D14D680C8E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:16:41 +0000 (UTC)
X-FDA: 85601606202.19.E4BA16F
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by imf01.hostedemail.com (Postfix) with ESMTP id 0975340010
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:16:39 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Lz9cGIOk;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf01.hostedemail.com: domain of 3llg1awgKCH0sjfoukfthpphmf.dpnmjovy-nnlwbdl.psh@flex--rientjes.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3llg1awgKCH0sjfoukfthpphmf.dpnmjovy-nnlwbdl.psh@flex--rientjes.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798658200;
	b=5mNuWwrnYdiDA/2pSGxWMpsSQBlz4mrWKob9yhls0vcK2Q9+YKQAr7DBG+hom36+2atfTr
	vKeiAPf79j+SUjDl5wqJIP0Qc1jctRwq1CM/tMZ8cIQMkcjhb94NrQJidKofpz6+8s+NKi
	TnKJKjg/v7qUyeTF9PyOXNbki7WBk+s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798658200;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mHZenvu9HvM16UMp3d8/TImizqlU+I2Yw55Kqu8U2QI=;
	b=HeQlFtf1+8O781OLX2+AhSow3kvgodJTUNI6iho1rgDJbqE7X9sppPC5juF4eR/EQbHw/d
	wWGmY7pwUlGMalFW5gh0DThShs/9+aOiZy+I+dhflIrXvgMUYzqeCdf4nUIyXbe8bxYIQ/
	+N5tMAERTeNBUTZBbtEodkyn9R834v0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Lz9cGIOk;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf01.hostedemail.com: domain of 3llg1awgKCH0sjfoukfthpphmf.dpnmjovy-nnlwbdl.psh@flex--rientjes.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3llg1awgKCH0sjfoukfthpphmf.dpnmjovy-nnlwbdl.psh@flex--rientjes.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-59542d21b00so2273672b6e.3
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798658199; x=1799262999; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mHZenvu9HvM16UMp3d8/TImizqlU+I2Yw55Kqu8U2QI=;
        b=Lz9cGIOkIugVGbseKRHtHXBwQv54ecvJGQRMgR5uKnPU7MCpkr/Fth+4Nf30fwXaeV
         OIh+dFHLdQbNmNCJW6zpw/ViYjxapiKpagvRd3duxMgqJp2HZ2bnFV2fdGwk/lRbYVoW
         XEjnRk7DNEzJfc1Bl016x/MNIw4pnbqFcKL6jeIrWyyo+gE3TxpjHqZDbRWvtYO9GfQ+
         HIEvck17Ycn+etZk18Rim6GywJOOlmDQjKY5ehsLYLkejH40ilAJSsQneC2fH1l+UkBT
         4jv3iTJSTm4NHAnlV0FjMPjWL5KXcjtTaKmZLd8psUuSzxIXExypl4NQcIHQM5Rcjx61
         zRFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658199; x=1799262999;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mHZenvu9HvM16UMp3d8/TImizqlU+I2Yw55Kqu8U2QI=;
        b=R1K8QnIIS2CPmQOId+MSBmWwquP/LbKjImeb/Jt5Xr6xs/QYmie7raxRgcMKYh4emi
         OsLj9apLu3sNjp81xmUzRTgmFlmyvJ+/BMNtMFEkDMYjqcoyVVtw7Tq6Xd6dcBQnbGrl
         H3g+5b7GLu1psDQacpx338h1UB7o9gs+cl8ju+rbZJOhs9NxFA7+C1USSr1VGiu0oysz
         dTkBSHVjLxsxNsnq8j9+jsuCq+YCzsRGsT7fanVqYUm5kNPzgqvxwT6NuVF2DxHa4ig0
         4l6v2YO6np50o9Zhw/bDN9OsITAlSmndBO4mGsWayQCfn4DbhSYbnrNwF0R0A3rm+EdP
         CRUQ==
X-Forwarded-Encrypted: i=1; AL+hErHCPxClcrmbxjoePXk/QXHncg3rWsN6ghbtgAREIDS0Hv4IwSrhhpLg7wen+/JzxJSYux31yS5JfQ==@kvack.org
X-Gm-Message-State: AB4q+uGw+DoEXz2UgNyjOjeOi03SsYjzGyR4HZ2gL+FzuLGJD9Bf1RY3
	LEUZrP4grPNKgcvkc85ZbI8NRJtWjat3EBUnT8QcrfKhfMh5ITVywG2c1OrHtcx6mP4Scqqku0J
	7KsmbKc3IhDAOfw==
X-Received: from ilmt18.prod.google.com ([2002:a05:6e02:112:b0:555:9138:642b])
 (user=rientjes job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:5198:b0:587:8387:c9a2 with SMTP id 5614622812f47-5899cabdb62mr23647520b6e.31.1798658198739;
 Wed, 30 Dec 2026 11:16:38 -0800 (PST)
Date: Wed, 30 Dec 2026 11:16:32 -0800
In-Reply-To: <20261230191633.796421-1-rientjes@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261230191633.796421-1-rientjes@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230191633.796421-2-rientjes@google.com>
Subject: [patch v6 1/2] mm: page_alloc_bench: add synthetic benchmark for the
 page allocator
From: David Rientjes <rientjes@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <christoph.lameter@sifive.com>, Sarthak Sharma <sarthak.sharma@arm.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 6yi8qe36u4j1ep4o8jhhqn94iasgqfd3
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0975340010
X-HE-Tag: 1798658199-475459
X-HE-Meta: U2FsdGVkX18lLjSnE8bk3UVXD4V9/PUcYmFmXSvhUuof4lRog7du1P9vqOBYbqt7K/BYhwY/59CJsAfYzLd2sOIRlpZsLJA480uHl8Wj5AKOuMEVEQF/SPbiyEDldsE4wHAI9g+yx7wXRiy04SRBXC6//NC/2djduP2oOyZJFjlImnf9SBrnVDtQliQyVi2okRhbWbkCIJry9NeMVfz42qTJeCkapDf4h1jIZKbu8bu/J9YDVAHkQQKKWzXoL8pnFWXuFZwmX4oQzWZ7D+4hMl5gsmVgaMfFcQ2QDnolHE3JgSq599u0SSlDBpffT6hlOuHZ4odI+UV5E/lvWLnvuCYNp2twIHVh8fHSEOosEdIg8t5aTairta4rlNGdZ0q0BiF33Sn1xRJZ5RLESkq+QrPPZHcbDcQHnFtzlIPPSuCpOsMncwGS9XPlaadZM/MfYrYDe/odrcSZGvrOiPsSlkedznt0zTg6nEq0JMRnKWs0sZw9MARg5Dsm+S9c5tSLtV0V5Q28UvhUTxFzPDYnpZ1O53KuplU0PwxtdJo9tVix60jzj7/l7uHdhCTveKsTDnadjPZW8CaOcAfPoMbMfYAP7mCjeRWEK0mO9vgCLwuh/yy5NZ9opdoYu+Y75QHZHK24OCzk9lM4yd6vZjyRqvMGDDUdO/WKu7lDfGdv+Jbwj5Lfhjp+jYWHYVaCO/rGCCdas292jqQ9pdkvT2DYwom5OPrVxrYGqp9wCwIrIFZUQYd75v0N4tsOoK4f5qcw+BfItf654hSnMLxqkb8EfHNenjP4h1UA4l+XW66rl8CkkYJrtQzBfdyX/5BZT1BKAULvKPA9hBNzdUBH7UFTsOHoH4AYL+zXfZcHrwdjT6DqtZm7elcJlGkG2SC0OAZn2GT5TPYDoK+DkqLp3saAv9KKWWKSVnRRIcx77bcnJ8LdVQqU5RBrgABQhvSbtpBzv6gpONKHA8/r1BfG7Gg
 X1lltEhP
 LMsn9pNWL/TPn8lnJPmdUPRLy/5+xqiIzFimMiweDABwwMa6Is+YxlR7boPMcyvfrkX6XrA8eBLG8ae9zzFS3uS33VFBvBtsJe3iIUWzary8Bg2OC3lPVJwAd4QdUcXZecwluWGqNqMhRgQccUcxKMurkXtpNUrNld682fK4efRo5bS3CVJFNHJeyk3AYhr8+Gs/eJRO9FyUgzD6CjdMTH7j+7Y9nvRfAxrLo+dp/38K2IvlaeyktAxTGz0DqQPm+qqbhA+YKSw8k3CExYYF7p37f01T62HfR/j3vZHSLvHQrji34JxziyNdO5cT0qBhbNPoJSazoGUKxcmG8PmY4ACoz61xifbw7Jnns2MmsqdI3xBNegEx59oUnFk3F4sTHS7Ha0lyAMI73OoJxIpduJ3bLkgQ96UyktLR2WgHYZBAkWJZDfhH8Bcp8C8LhU0BXGcrZWnsA81zcwjDBhShLZZzqb2XtyMp7QGM8aspbb4IHK2EOR8/u7tv8hnHGj1WYyVzehxQNWqjG0Kaqy7AafAEZysjFKxVB3hmdRufRMETDSEoz/qTBRIyyTGmBzKTspfBGyd1QJwXqYR3/vwLMdv38Hr7070gxfechKMfg0dlOwybGVwpyArw0QRIT81zddOHVwNLOpKssalgbamcirtstYZpUuzk6SJG2kP+Cu9joQX7DTmxikJA+ZROrDcA+H74szAqvqhgs6aTyvTfoJAH9seLsWGLApML7OUant4QZZAjTkgjsNY84wmjx9b3/BNWrGUIbDBO24ZMRTT/3CJDSeGd0NcrP/adFpxHdLrghCnGzV80ep13qFC2XOni653sTWfkLGkDLHEdqba96HTNFSukSq03HDiNK6helyw5rAPwivgC+k2IYgWhIRvECZL7NY0d0hxDQUFweUmD9qJel2jxrn8QWmJkK/UBXc1IOrSrlaYYHvxFTeajyBk7QVayr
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

The timing helpers and the harness that runs a benchmark concurrently on
all online CPUs live in mm/tests/bench.h so that they can be shared with
other benchmarks.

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
 MAINTAINERS                 |   2 +
 mm/Kconfig                  |  15 ++
 mm/Makefile                 |   1 +
 mm/tests/bench.h            | 239 +++++++++++++++++++++++++++
 mm/tests/page_alloc_bench.c | 310 ++++++++++++++++++++++++++++++++++++
 5 files changed, 567 insertions(+)
 create mode 100644 mm/tests/bench.h
 create mode 100644 mm/tests/page_alloc_bench.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 0b3fecac6f3d..3ac52559f4a4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18164,6 +18164,8 @@ F:	mm/page_reporting.h
 F:	mm/show_mem.c
 F:	mm/shuffle.c
 F:	mm/shuffle.h
+F:	mm/tests/bench.h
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
diff --git a/mm/tests/bench.h b/mm/tests/bench.h
new file mode 100644
index 000000000000..b74f969fb97d
--- /dev/null
+++ b/mm/tests/bench.h
@@ -0,0 +1,239 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Helpers shared by the KUnit synthetic performance benchmarks in mm/tests:
+ * timing of operations and running a benchmark concurrently on all CPUs.
+ *
+ * (C) 2009 Linux Foundation, Christoph Lameter <christoph.lameter@sifive.com>
+ * (C) 2026 Google LLC, David Rientjes <rientjes@google.com>
+ */
+#ifndef _MM_TESTS_BENCH_H
+#define _MM_TESTS_BENCH_H
+
+#include <linux/cache.h>
+#include <linux/completion.h>
+#include <linux/cpu.h>
+#include <linux/cpumask.h>
+#include <linux/err.h>
+#include <linux/kthread.h>
+#include <linux/ktime.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
+#include <linux/sched.h>
+#include <linux/slab.h>
+#include <linux/sprintf.h>
+#include <linux/string.h>
+#include <linux/timex.h>
+#include <linux/topology.h>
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
+static inline void bench_start(struct bench_stat *stat)
+{
+	stat->start_cycles = get_cycles();
+	stat->start_ns = ktime_get_ns();
+}
+
+static inline void bench_stop(struct bench_stat *stat, u64 ops)
+{
+	u64 stop_ns = ktime_get_ns();
+	cycles_t stop_cycles = get_cycles();
+
+	stat->cycles = (cycles_t)(stop_cycles - stat->start_cycles);
+	stat->ns = stop_ns - stat->start_ns;
+	stat->ops = ops;
+}
+
+static inline void bench_add(struct bench_stat *sum,
+			     const struct bench_stat *stat)
+{
+	sum->cycles += stat->cycles;
+	sum->ns += stat->ns;
+	sum->ops += stat->ops;
+}
+
+/* Format the average cost of an operation; not all arches have get_cycles() */
+static inline const char *bench_fmt(char *buf, const struct bench_stat *stat)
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
+ * Concurrent benchmarks: one kthread is bound to each online CPU.  All threads
+ * run phase 1 at the same time and, once every thread has completed it, run
+ * phase 2 at the same time.  Nothing is torn down until every thread has
+ * completed phase 2, so a phase is never timed while another thread's state
+ * is being freed and may access the state of the other threads.
+ */
+struct bench_ctx;
+
+/*
+ * Per-CPU state.  Each thread writes its results here, so keep the threads
+ * from sharing cachelines with each other.
+ */
+struct bench_thread {
+	struct bench_ctx *ctx;
+	struct task_struct *task;
+	unsigned int cpu;
+	void **objs;		/* bench_ctx.nr_objs zeroed slots */
+	struct bench_stat alloc;
+	struct bench_stat free;
+	unsigned long data;	/* for use by the benchmark */
+} ____cacheline_aligned_in_smp;
+
+/*
+ * State shared by all threads.  The completions are written to as threads
+ * start and finish a phase, so nothing here may be accessed while a thread is
+ * being timed: the phases copy what they need before starting the clock.
+ */
+struct bench_ctx {
+	struct bench_thread *threads;	/* indexed by CPU */
+	void (*phase1)(struct bench_thread *t);
+	void (*phase2)(struct bench_thread *t);
+	unsigned long arg;		/* benchmark parameter, e.g. the size */
+	unsigned int nr_objs;
+	unsigned int single_cpu;	/* CPU with a special role, if any */
+	struct completion ready;
+	struct completion start1;
+	struct completion done1;
+	struct completion start2;
+	struct completion done2;
+};
+
+static inline int bench_thread_fn(void *data)
+{
+	struct bench_thread *t = data;
+	struct bench_ctx *ctx = t->ctx;
+
+	complete(&ctx->ready);
+	wait_for_completion(&ctx->start1);
+	ctx->phase1(t);
+	complete(&ctx->done1);
+	wait_for_completion(&ctx->start2);
+	if (ctx->phase2)
+		ctx->phase2(t);
+	complete(&ctx->done2);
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
+ * Run @phase1 and then the optional @phase2 concurrently on all online CPUs,
+ * each with @nr_objs slots to store objects in, and sum up the results.
+ *
+ * Returns the number of CPUs that the benchmark ran on, or -errno if it could
+ * not be run.
+ */
+static inline int bench_run_concurrent(const char *name,
+				       void (*phase1)(struct bench_thread *t),
+				       void (*phase2)(struct bench_thread *t),
+				       unsigned long arg, unsigned int nr_objs,
+				       struct bench_stat *alloc,
+				       struct bench_stat *free)
+{
+	struct bench_ctx ctx = {
+		.phase1 = phase1,
+		.phase2 = phase2,
+		.arg = arg,
+		.nr_objs = nr_objs,
+	};
+	struct bench_thread *t;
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
+	init_completion(&ctx.done2);
+
+	ctx.threads = kvcalloc(nr_cpu_ids, sizeof(*ctx.threads), GFP_KERNEL);
+	if (!ctx.threads)
+		return -ENOMEM;
+
+	/* Keep the set of online CPUs stable while the benchmark is running */
+	cpus_read_lock();
+	ctx.single_cpu = cpumask_first(cpu_online_mask);
+
+	for_each_online_cpu(cpu) {
+		t = &ctx.threads[cpu];
+		t->ctx = &ctx;
+		t->cpu = cpu;
+		t->objs = kvcalloc_node(nr_objs, sizeof(*t->objs),
+					GFP_KERNEL, cpu_to_node(cpu));
+		if (!t->objs) {
+			ret = -ENOMEM;
+			goto out;
+		}
+
+		t->task = kthread_create_on_node(bench_thread_fn, t,
+						 cpu_to_node(cpu),
+						 "%s/%u", name, cpu);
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
+	/* Wait until all threads have completed phase 2 */
+	for (i = 0; i < nr_threads; i++)
+		wait_for_completion(&ctx.done2);
+
+out:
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
+	kvfree(ctx.threads);
+
+	return ret ? ret : nr_threads;
+}
+
+#endif /* _MM_TESTS_BENCH_H */
diff --git a/mm/tests/page_alloc_bench.c b/mm/tests/page_alloc_bench.c
new file mode 100644
index 000000000000..d184eb59dc67
--- /dev/null
+++ b/mm/tests/page_alloc_bench.c
@@ -0,0 +1,310 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * KUnit synthetic performance benchmark for the page allocator.
+ *
+ * (C) 2009 Linux Foundation, Christoph Lameter <christoph.lameter@sifive.com>
+ * (C) 2026 Google LLC, David Rientjes <rientjes@google.com>
+ */
+#include <kunit/test.h>
+#include <linux/cpumask.h>
+#include <linux/gfp.h>
+#include <linux/minmax.h>
+#include <linux/mm.h>
+
+#include "bench.h"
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
+ * Concurrent tests, see bench_run_concurrent().  bench_ctx.arg is the order
+ * and bench_thread.objs holds the allocated pages.
+ */
+
+/*
+ * Allocate TEST_COUNT pages and later free them all again.
+ */
+static void alloc_then_free_phase1(struct bench_thread *t)
+{
+	unsigned int order = t->ctx->arg;
+	void **pages = t->objs;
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
+static void alloc_then_free_phase2(struct bench_thread *t)
+{
+	unsigned int order = t->ctx->arg;
+	void **pages = t->objs;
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
+static void alloc_free_pair_phase1(struct bench_thread *t)
+{
+	unsigned int order = t->ctx->arg;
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
+static void remote_free_phase1(struct bench_thread *t)
+{
+	/* Perform no allocations on the freeing CPU */
+	if (t->cpu == t->ctx->single_cpu)
+		return;
+
+	alloc_then_free_phase1(t);
+}
+
+static void remote_free_phase2(struct bench_thread *t)
+{
+	struct bench_ctx *ctx = t->ctx;
+	struct bench_thread *threads = ctx->threads;
+	unsigned int order = ctx->arg;
+	unsigned int nr = 0;
+	unsigned int cpu, i;
+
+	/* All frees are completed on a single CPU */
+	if (t->cpu != ctx->single_cpu)
+		return;
+
+	bench_start(&t->free);
+	for_each_online_cpu(cpu) {
+		void **pages = threads[cpu].objs;
+		unsigned int ops = threads[cpu].alloc.ops;
+
+		for (i = 0; i < ops; i++)
+			__free_pages(pages[i], order);
+		nr += ops;
+	}
+	bench_stop(&t->free, nr);
+}
+
+static int page_alloc_run_concurrent(void (*phase1)(struct bench_thread *t),
+				     void (*phase2)(struct bench_thread *t),
+				     unsigned int order,
+				     struct bench_stat *alloc,
+				     struct bench_stat *free)
+{
+	return bench_run_concurrent("pa_bench", phase1, phase2, order,
+				    TEST_COUNT, alloc, free);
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

