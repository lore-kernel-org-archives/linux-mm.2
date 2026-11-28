Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EEA6B606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 22:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VmVcVm2S
Received: by kanga.kvack.org (Postfix)
	id BC5716B05B3; Sat, 28 Nov 2026 17:54:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B9CF66B05B4; Sat, 28 Nov 2026 17:54:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8D0A6B05B5; Sat, 28 Nov 2026 17:54:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2AA156B05B3
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:54:28 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2A312A07A0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:54:27 +0000 (UTC)
X-FDA: 85486033374.30.B621092
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	by imf06.hostedemail.com (Postfix) with ESMTP id 5A63B180005
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:54:25 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=VmVcVm2S;
	spf=pass (imf06.hostedemail.com: domain of rientjes@google.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795906465;
	b=67A77sHvIHdu+77NNf427n7bGe7JkZSDkPJzMU/GTUEnaGYxXO4skya8jitYzmG6+GTDoQ
	YqnLmLLZYHXHOclDaPWe8fg0gunSvCuds21OSQubh1tEkymWr2XP6w3hwaCCBBceNrDiyn
	8fjBZw+3MRpdv/ubHPY269Nf3egClM4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795906465;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=eZ/C0MjLctzDUF6Twskdb3vgozRB4N9gCenz5ZATy2M=;
	b=y+cMvSl7z7LqquFSyIFwSd6ABTIjpzDTrH5PO+HKXIguYBNiVQa3hVsXbVyYBdCJiAYKDy
	6HIDrEV4hsf2qPvY2M7EMZgro+FAtjxwY1HC1/evTjDHv3Rs4TYjlm/VQ+wqjcySQvPjco
	qkdYcpU4RkmRREo3p1yGHNYLz6bCO40=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=VmVcVm2S;
	spf=pass (imf06.hostedemail.com: domain of rientjes@google.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so180785ad.1
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795906464; x=1796511264; darn=kvack.org;
        h=content-type:mime-version:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eZ/C0MjLctzDUF6Twskdb3vgozRB4N9gCenz5ZATy2M=;
        b=VmVcVm2SaFXe4702D5mVvDHGUEqho49M87+DQIsSRRMmDt1MQ0V4sjdQ728nH+WE5W
         rm+I0SaZ7kpP1ixY8UfsyKI8k68o0aVhWrtaX9/Bff6Ezxctp6Xkylz7aQ3jxm+4C2l8
         0e0k+xscAoVnm0VGLof6C1LGT2tqikphc8yv/VWVJlbWKNH/piJ9KGBHduWEZILj8DBm
         QxpgY5I0hDTAEftfuqe44EpuYlW0kEFSjl2FVUsmdWeORC9i/5EESwCSSxuUxR/XqyJn
         7j+8G5Wko1dAacy+PrKTYQB/OKi2HBgDBh3AanUB5Gdw8n+zmY/aH9dqJaU4vNn9aCtF
         Ve7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795906464; x=1796511264;
        h=content-type:mime-version:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eZ/C0MjLctzDUF6Twskdb3vgozRB4N9gCenz5ZATy2M=;
        b=of5nRWaRg480Otcd0YmclKjeezmnBbzC6SxzWiPvXP8tETReahIyuX4mIx9dwgE1Zb
         AO5iUxmpXN/Ge+r7gH5C1mf90pQgGIRhSh1w5b+bdvjk4ZYN6D0LMiNub4zYKlznhx1r
         t/9HsQpm/4pLDvYJGFKyqp3mVsLwpO/6VM823JKgIHbRc/NxCwaVkctmB61F0ed4zpqi
         7C+qiEX2rlFnZ/UfNkY/2xX2oL4oJMKuJV280axllJldYyyfxjfEeSj+6JQS/qLwZA4I
         CcfuoJ2SiP005nfg41C5fYxWppw+fe1DXIa2TNx6AX69jKuGMtNVl5mkpY+ns4ibO5Yb
         gPpQ==
X-Forwarded-Encrypted: i=1; AL+hErEQ+j5bWhNwVOLFaUnFSbdlOU6igJz5Td7VAC6nwPALPl/UDNbe0dKV8bbhdWCvjqc9iwWKqycfmA==@kvack.org
X-Gm-Message-State: APuU4Z/kaJsVsM6GWldvaEqqJucOtA+tO4dtctZ9EXZ7uMZ+f76e7s+y
	F6l1arKz/Zm3wN+07xPuQ55KSmzblwzevevhJ9988g9E8U/XgDICX1X1PE6eOspxzw==
X-Gm-Gg: AZFdTZcAHT3i+vU9FYSZZBVjhajoT6noLEnXyX3f+Ke+4xsvIOoptdakyJUr4zf/MlO
	VD5EmmZAQaFrNRzX/hzYCbOQzXRlFKHynKLOnsrRYACSL3gBNYcb1d43+8a5yZm6PkhHWshBKbo
	lSDjxT7x8c2L0vzF9FPg5zRFWlkkzIpmOLwfNwj5H3ipU4KNpZc8+Mb6b0DxznFRQOVckUdGk4t
	uZbpMWTqBc6FpLvbdAAiECnKp5oKDldc8xWf04T++XlXFrWs4x9hYE39gknIixemoTDfA8di42Y
	jAimntsa6s+JQYo8y0FUiT9q/EMm+Vx8vNscwVc1AVZRqPuUsbpJaquShf4Ua57j1ZukMZMhQaG
	k5/yO6IgSyuO8+NegnL/9KPDk6X7j3EA+vrNTAUYThp6c7Jo1zz3M/XtKmI/W1FLmVb6LSBslba
	6junnjCCVHOH6mQUcGicjOn2lmSyRldcuAqXHKp4HlVkV89xF4jNEFeX2VZnbH0KzyiaIg4Vbd/
	t1WIDHuBeFkE3OCmrpfXGa2mULWV1f6un9M4c5gtSKZ6rpAUquY0hOthXrrjHmBe0G9gpp9emba
	ULHkjZxusbE0OUP73+E1Mld2zFjz3hCUabtb177PtmfokUzcUu13byda5xHwCpKUc2yqa/c8sXA
	JyFTEmrZC2dffUb9RXFbWGrbpEaR+Ibh9EcGo8dKXPGokMblFRULWE38PKxRQsXRkqJwFLteqLh
	+xWdbJ67Zb2C/KrQNGP+K68RfbVEKtRKtIUA90TxMDbL+wcg==
X-Received: by 2002:a17:902:ccd1:b0:2dd:8958:f8d5 with SMTP id d9443c01a7336-2f062f6d9b0mr24944455ad.6.1795906463303;
        Sat, 28 Nov 2026 14:54:23 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:7f3f:c867:d9c5:c705] ([2a00:79e0:2eb4:9:7f3f:c867:d9c5:c705])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120016sm141590745ad.58.2026.11.28.14.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 14:54:22 -0800 (PST)
Date: Sat, 28 Nov 2026 14:54:21 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
    "David Hildenbrand (Arm)" <david@kernel.org>, 
    Vlastimil Babka <vbabka@kernel.org>
cc: Christoph Lameter <cl@gentwo.org>, 
    Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
    linux-kernel@vger.kernel.org
Subject: [patch resend 1/2] mm: page_alloc_kunit: add synthetic benchmark
 for the page allocator
Message-ID: <6c589775-0fc3-42c2-7fbd-4c441040ec96@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Rspam-User:
X-Rspamd-Queue-Id: 5A63B180005
X-Stat-Signature: rrans53jdna4oy9dd9sw48cjqtuwcteq
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1795906465-332922
X-HE-Meta: U2FsdGVkX1+Hp8PjwrqE2WYnGKdK1kAazMxhjfhlq2Wg4+k0Slf+RmcGlowKLPIYmdjqberB3oEKb2jiVMvLdtkLuWsyhuRXS8LyhXkKpPuJ4d78SPY4RYvdI5hyFWfXUP6VWIEv/9aPoNH3iu3kIkzLbISr58q/3IHcwtK6wLI4VGc2TPDnG8IXTPfEPpS5NWxR2CSl9RzkAT/c52LGtEseXQYRLD1BjrXkwua5OBk28w9ZXaBEJdYsABpMmvqYYMJW+rIFlkT8rwru13H8n6+XZkQ+wlGCBu/OUthtJ0E9MCkuoD7aqEQELjmwZmpfF7GCJMojb4r2gCYV5rRHanjWl9gT6ygHHkm5dlfXaEkNyUPgbKgdErjP+sxkY6hcI2Q8EVPhXYzDXbR/ZD+9CPRkp2L22TQ2cknoGzFulzAYJ8FPoIqQBBvu4xxdZvszZcgkon10lrNMc7U25FFGQB/DZnSG9UYcICA5hnLw9d5cgjAzrsGMefUNqAa2BkN8dz18akN1CyT3AxFlDTaLDzAvenbSWisLPF9qC2Dp4kxgK8k479dc6cMvNMebTCqzUYbw5X2EXUwydvJ93JVCLXQJyWWU70vRKLONq5YII3EGd6aVhp4HUub8IvYSDiQMEEmUctHt3W61CZ8mbHuVpzc9TIAUkgzwulPCRlibT1HL2atjGiX/TczWZEBzvPMlPZyI007NAIw6d/t2VLNCNvwGy1rqUg1DsK7Q3OruLtzgKx4RZlTyD8DBvWawtSiqKtMnCpQDqSw0KHVi14k8EReplbFD//wNjJf4lzUI136DYiWdPL/0Q0E10XSCHiWydrIeFhoutneICwIRwNRU+oEhbCTbLL2gW1lUNHzfAh7/FlKe4dvGrmjBgMDADkL4QstObLa74v+aMBlQUMbmk/DttOktldDm7sEpuFoE8BAe2hd5u4cJ+xd4lRhWNin4nptKAqDS396bVo9Xfqn
 enABd8gK
 BIif0cLoIgcqWmvi2PUcjTquyiaejcLg97wYxjSSyHD0GXJE0R2bm2Tb0nCLomPpVWQihdooopBEhlDnV9bq9o8N5FiaYChtxWDJnoXnCMun4x1PQ7Pm4Q49LhHDLyei1uAM19qWY/SAcqaVOqgW5gxhJqm7Dz1wW/fh4N5hOIwnvIJHxVLlb4LP3dS0KRLo0X2XLOxChoK3jYfS0xp80h/YDk2n6S1DzUJ6OF/rT9+1UYPh1AOgEqlw4KtjOkEw7sgtW5MebZCwilJZaJ6gF0eoEAfk3LCtrUGCbUoD+sRSZUd+szq+4C1UulNOmVE1ImLX6FMVia9BNGBDWk5ylaeclxUw5b6kl5zOyAdtrbrfL3Ix8m4CSOJYYQtyXZ5rTPkfmmr0OfUTIwgigb5gawXoS2rrs0bcNb5aZlHgvybaC8WlwHcH7qLPUy/4xf08IlfYgW/2f2HDbGyy+WU/ZwJ8d/BMUKNr3NFDdJj/ZCdQiKzELx2s9IKsuEeU7FX9e2p1cWYz07bX9Vx6LpbHtR8TavgSJUyKCfD+AL8ULG6QhkHU6j5izBTKbkWRWyEdgIYeSa/efke6MWhF8M4Ka5YYkGGZz017j+ZMESKbwn/gT26/tDFdyPbYoI0rwtO2fwE0RzOO6V3NkfpMD6octUWHxp/2Cv9/bD6vF1zVh5N8U7XyBu/fVHO2nk1JipkfzQ2HrI3n8GcE+5aZb9gvS9B3/ixU+KiU9mqKJlKq5qGIxAttsduLVeO71hQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christoph Lameter <cl@gentwo.org>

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

The test is run by KUnit or doing modprobe page_alloc_kunit directly.

Sample output (abbreviated):
 KTAP version 1
 1..1
     KTAP version 1
     # Subtest: page_alloc
     # module: page_alloc_kunit
     1..5
     # page_alloc_test_alloc_then_free: order 0: 1000 ops: alloc_pages -> 4074 cycles (1008 ns/op), __free_pages -> 1240 cycles (298 ns/op)
     ...
     ok 1 page_alloc_test_alloc_then_free
     # page_alloc_test_alloc_free_pair: order 0: 1000 ops: alloc/free pair -> 3036 cycles (746 ns/op)
     ...
     ok 2 page_alloc_test_alloc_free_pair
     # page_alloc_test_concurrent_alloc_then_free: order 0: 4 cpus, 4000 ops: alloc_pages -> 4880 cycles (1208 ns/op), __free_pages -> 4832 cycles (1171 ns/op)
     ...
     ok 3 page_alloc_test_concurrent_alloc_then_free
     # page_alloc_test_concurrent_alloc_free_pair: order 0: 4 cpus, 4000 ops: alloc/free pair -> 3695 cycles (892 ns/op)
     ...
     ok 4 page_alloc_test_concurrent_alloc_free_pair
     # page_alloc_test_remote_free: order 0: 4 cpus, 3000 ops: alloc_pages -> 5763 cycles (1442 ns/op), remote __free_pages -> 1707 cycles (414 ns/op)
     ...
     ok 5 page_alloc_test_remote_free
 # page_alloc: pass:5 fail:0 skip:0 total:5
 # Totals: pass:5 fail:0 skip:0 total:5
 ok 1 page_alloc

Signed-off-by: Christoph Lameter <cl@gentwo.org>
Signed-off-by: David Rientjes <rientjes@google.com>
---
 MAINTAINERS                 |   1 +
 mm/Kconfig                  |  12 +
 mm/Makefile                 |   1 +
 mm/tests/page_alloc_kunit.c | 490 ++++++++++++++++++++++++++++++++++++
 4 files changed, 504 insertions(+)
 create mode 100644 mm/tests/page_alloc_kunit.c

diff --git a/MAINTAINERS b/MAINTAINERS
index cc8e9dc4c98f..8747eff14532 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17927,6 +17927,7 @@ F:	mm/page_reporting.h
 F:	mm/show_mem.c
 F:	mm/shuffle.c
 F:	mm/shuffle.h
+F:	mm/tests/page_alloc_kunit.c
 F:	scripts/gdb/linux/page_owner.py
 F:	tools/mm/page_owner_filter.c
 F:	tools/mm/page_owner_sort.c
diff --git a/mm/Kconfig b/mm/Kconfig
index d6131fb7c1e6..1fa0c824fbe9 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1492,6 +1492,18 @@ config VMSTAT_KUNIT_TEST
 
 	  If unsure, say N.
 
+config PAGE_ALLOC_KUNIT_TEST
+	tristate "KUnit test for the page allocator" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	default KUNIT_ALL_TESTS
+	help
+	  Enable this option to test and benchmark the performance of the
+	  page allocator: allocating and freeing pages of each order from a
+	  single thread, concurrently on all CPUs, and freeing pages on a
+	  different CPU than the one that allocated them.
+
+	  If unsure, say N.
+
 config ARCH_HAS_CHECK_WX
 	bool
 
diff --git a/mm/Makefile b/mm/Makefile
index f49994e61b03..9e0c4c6c6cbb 100644
--- a/mm/Makefile
+++ b/mm/Makefile
@@ -150,4 +150,5 @@ obj-$(CONFIG_EXECMEM) += execmem.o
 obj-$(CONFIG_TMPFS_QUOTA) += shmem_quota.o
 obj-$(CONFIG_LAZY_MMU_MODE_KUNIT_TEST) += tests/lazy_mmu_mode_kunit.o
 obj-$(CONFIG_VMSTAT_KUNIT_TEST) += tests/vmstat_kunit.o
+obj-$(CONFIG_PAGE_ALLOC_KUNIT_TEST) += tests/page_alloc_kunit.o
 obj-$(CONFIG_MEM_ALLOC_PROFILING) += alloc_tag.o
diff --git a/mm/tests/page_alloc_kunit.c b/mm/tests/page_alloc_kunit.c
new file mode 100644
index 000000000000..3cb78514c060
--- /dev/null
+++ b/mm/tests/page_alloc_kunit.c
@@ -0,0 +1,490 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * KUnit synthetic performance benchmark for the page allocator.
+ *
+ * (C) 2009 Linux Foundation, Christoph Lameter <cl@gentwo.org>
+ * (C) 2026 Google LLC, David Rientjes <rientjes@google.com>
+ */
+#include <kunit/test.h>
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
+
+			/* Touch page */
+			memset(page_address(page), 22, 4);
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
+struct page_alloc_thread {
+	struct page_alloc_ctx *ctx;
+	struct task_struct *task;
+	unsigned int cpu;
+	struct page **pages;
+	struct bench_stat alloc;
+	struct bench_stat free;
+};
+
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
+	unsigned int nr;
+
+	bench_start(&t->alloc);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		struct page *page = alloc_pages(TEST_GFP, t->ctx->order);
+
+		if (!page)
+			break;
+
+		/* Touch page */
+		memset(page_address(page), 14, 4);
+		t->pages[nr] = page;
+	}
+	bench_stop(&t->alloc, nr);
+}
+
+static void alloc_then_free_phase2(struct page_alloc_thread *t)
+{
+	unsigned int nr = t->alloc.ops;
+	unsigned int i;
+
+	bench_start(&t->free);
+	for (i = 0; i < nr; i++)
+		__free_pages(t->pages[i], t->ctx->order);
+	bench_stop(&t->free, nr);
+}
+
+/*
+ * Allocate a page and immediately free it, TEST_COUNT times.
+ */
+static void alloc_free_pair_phase1(struct page_alloc_thread *t)
+{
+	unsigned int nr;
+
+	bench_start(&t->alloc);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		struct page *page = alloc_pages(TEST_GFP, t->ctx->order);
+
+		if (!page)
+			break;
+
+		/* Touch page */
+		memset(page_address(page), 12, 4);
+		__free_pages(page, t->ctx->order);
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
+	unsigned int nr = 0;
+	unsigned int cpu, i;
+
+	/* All frees are completed on a single CPU */
+	if (t->cpu != ctx->free_cpu)
+		return;
+
+	bench_start(&t->free);
+	for_each_online_cpu(cpu) {
+		struct page_alloc_thread *remote = &ctx->threads[cpu];
+
+		for (i = 0; i < remote->alloc.ops; i++)
+			__free_pages(remote->pages[i], ctx->order);
+		nr += remote->alloc.ops;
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
+	ctx.threads = kcalloc(nr_cpu_ids, sizeof(*ctx.threads), GFP_KERNEL);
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
+	kfree(ctx.threads);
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
+	KUNIT_CASE(page_alloc_test_alloc_then_free),
+	KUNIT_CASE(page_alloc_test_alloc_free_pair),
+	KUNIT_CASE(page_alloc_test_concurrent_alloc_then_free),
+	KUNIT_CASE(page_alloc_test_concurrent_alloc_free_pair),
+	KUNIT_CASE(page_alloc_test_remote_free),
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
+MODULE_AUTHOR("Christoph Lameter <cl@gentwo.org>");
+MODULE_AUTHOR("David Rientjes <rientjes@google.com>");
+MODULE_DESCRIPTION("KUnit benchmark test for the page allocator");

