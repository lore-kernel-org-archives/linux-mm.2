Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27015606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b+hX/DtF
Received: by kanga.kvack.org (Postfix)
	id 54BDA6B05B2; Wed, 30 Dec 2026 14:16:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DC1D6B05B3; Wed, 30 Dec 2026 14:16:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 328926B05B5; Wed, 30 Dec 2026 14:16:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D89116B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:16:44 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3F8FE120C15
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:16:44 +0000 (UTC)
X-FDA: 85601606328.20.229717B
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	by imf08.hostedemail.com (Postfix) with ESMTP id 5C6BC160013
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:16:42 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="b+hX/DtF";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 3mFg1awgKCH8ulhqwmhvjrrjoh.frpolqx0-ppnydfn.ruj@flex--rientjes.bounces.google.com designates 209.85.160.69 as permitted sender) smtp.mailfrom=3mFg1awgKCH8ulhqwmhvjrrjoh.frpolqx0-ppnydfn.ruj@flex--rientjes.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798658202;
	b=FFY5+0dWpfrPLaD/iCCgAh9QloGc+wnnvkV646jTGRSSNWdysGP9qaTPgEPkDXab/mo5FO
	K1wHGprJml9WPz+MRynn4nhq35HGKRgoWbYxGHg3pf5wCEQ66hMAft4r7YuiHFm2fkVIkw
	XbMovB+l1zqjH1OLNbo8XxqR8eOqlOA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798658202;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rqC2mw2oF1He1AlBe82MYyEtnLEJNYwHemw2B0TRPK0=;
	b=jRmdkrCWLcHjJpYtG98MzYf0z93oc3+SVuV1ZTP4QRAIiXzRbscr3z53cv3RhYG1DjM46U
	UZSyDiv1IvPcoaHsedDyex6a2gjOE8QUlKI+bitSHwubZhU0WGBOvzGzxAtA4IJZo1kKY1
	cOXYWmTzjdVXiovWfiWSe1cVrjuJ8hI=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="b+hX/DtF";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 3mFg1awgKCH8ulhqwmhvjrrjoh.frpolqx0-ppnydfn.ruj@flex--rientjes.bounces.google.com designates 209.85.160.69 as permitted sender) smtp.mailfrom=3mFg1awgKCH8ulhqwmhvjrrjoh.frpolqx0-ppnydfn.ruj@flex--rientjes.bounces.google.com
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-466d41a1d9aso7722157fac.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798658201; x=1799263001; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rqC2mw2oF1He1AlBe82MYyEtnLEJNYwHemw2B0TRPK0=;
        b=b+hX/DtF01R76/DWIdsjW0c57YspF905ytkVjttR8N03/rMRbLgtljpyT0jVsE4dhL
         k4TGqygH65wcczasVk9dkYpveZFNvgAnAg5pefDOsHIkJNOMUJDjPIRd5aX1itHb2HPA
         LS8BrLKXd992y/nYWJenKTAWKVjZsDQzwTzuCME5R5S/XqqJ6RlJ/d3OigdasBhMaq/G
         zrIozm3AwisDoa83xAKJ20Bndt7+H2zNg1vTC+1ojEpJxDTJSBQMGGmuuq1uU32N9Jak
         0BwtyLWoIMFctuvUa+n0iqtYtLg+/rNvTEiunTL9zpoWO9KgXsAVY/FuxhF6HiZucIHK
         KnFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658201; x=1799263001;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rqC2mw2oF1He1AlBe82MYyEtnLEJNYwHemw2B0TRPK0=;
        b=hZQcrTwQ+X6DHM+s+jjUnuSswCVKNlsUcSz2zWq5lq415LVopYfquCOdaWqY+sKOQ7
         4uZn0g2npWZ09Vo3xA/sbRBT8FjFCwoIlbrXgQd1QdrDjFCZTlbKLja7lwBIvQ308CCi
         ajH9l1VG2kDBPhXRy1q5rVSfYC1Y3SHDAeydZTpaKXWrzHy1/uFGksv9Kw0hLI8CCr9n
         uXeahj+aAq/modcCj++v2xRES7hQk+n5AR4j2GvzOz4RLFf0993pNOKjgZ6itD11jvzU
         LXMX4MHgmvQhmO2aF3+WTXf605Ew1wJqXE7gklim4KLh2gWNwaf8MsIDqeg+vrP1Dayl
         BYIA==
X-Forwarded-Encrypted: i=1; AL+hErHQrw3YEvaQEcqb2KGCs8i4uZGjCm6BtxVxJ7uiD2+SGDnLIcvH6i3iHdO8IHT09Z34EYis7IKSmA==@kvack.org
X-Gm-Message-State: AB4q+uG8jHukbwlxmU56WVp1aQyWhXmqlIO77fp/++waulSv2+vPpkzC
	znPvuFufTMckIecm39JRlyKU8iylHccnhktkTrsg1qS5mvYBahk1cF/yXa6l5KgbmS/uBuKG6AU
	Nvu3RvkLyklrKGg==
X-Received: from jabay1.prod.google.com ([2002:a05:6638:4101:b0:624:d051:f90c])
 (user=rientjes job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1305:b0:582:e503:915b with SMTP id 5614622812f47-589a3ea2974mr24553121b6e.55.1798658200960;
 Wed, 30 Dec 2026 11:16:40 -0800 (PST)
Date: Wed, 30 Dec 2026 11:16:33 -0800
In-Reply-To: <20261230191633.796421-1-rientjes@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261230191633.796421-1-rientjes@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230191633.796421-3-rientjes@google.com>
Subject: [patch v6 2/2] mm: slab_bench: add synthetic benchmark for the slab allocator
From: David Rientjes <rientjes@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <christoph.lameter@sifive.com>, Sarthak Sharma <sarthak.sharma@arm.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: nazbb67cczyktd71kdb5e8dw41mph4hr
X-Rspamd-Queue-Id: 5C6BC160013
X-HE-Tag: 1798658202-711839
X-HE-Meta: U2FsdGVkX1/TqOj7mQHyRXTBtaTdotsTGvhSN3StBboSshRZV3/nMT63AlFQaLmt6UUmHwDPavsR5YCT/oXw8RzRablbiHiInw3OKU8r4Mq2scMUtko0GC40jXi7eEGRmdPYzErCgLzDz+Jomi3pDBnN4B9696dW+XZBKEYYwggBNby6S4HGJA8h/vGFwEYD5EfqzSQv7ADEPk6K/k6tLrpC+uzSzfyrFF6O+wfsYkIolqXBHRKtvk6EOV7+99LpCsromLRCv2Sf6+PZt0nL/HIT0wwzJ6dbhcglBOwxLPxhGTvAWjmJz6vpJrWGUSrRzKeRQ3ynuopbPHwnMum0qfYeWH3mAA0Lv0EpEIkePrUGQADRndv5chsLlV3cOC+sRtBAQhcvZO23LRaeI69hDQXrD8gnlqkvWO7iIzNw7TUvIcArD5IH35A2AkX+A4BsRfUFwbMwVP11nPd4V9DPTYAGrGB17K+o97JTY6SHNkxIdfZhwtx8bmctDdc9EBKoyPTwrBLSGxJYXxktdZjX9pxCyYccQy1/N+yKPI89DU1OtVx3XquTd/YZy53iNzYtqD9yejMoJNt6y7UZmjX97sbIWvKeAHezajiJYH/aZY4UyEsPuwlsKYqZmHk/UMrs2HOVdrmolJvqt7VbevWKe1kHW5xgASU/GJfTriNO9NPCCXm/QNaxiYDkcSH+8552N4AU5sxwlLx1+zwouXPxHDuQYX0a6StWdZbiwm8MFLJmjMXKOVKzI+EB9FMT6I2Sa/WwwYKUp2T5eH0ESwPi/IdIPZzBYbG06YB0Rsnyl/kI2I2jwO7j8N9+1QAMWSpUpF85C/3HV9AocG/f9eEM1AS+xshEmkyF5oZlxqYuvUJicK9jM6Q/KFsPpoxr5djgK8ZZ8Y5JZnYRnP6JdOFh/yOYzUbz8zYnjAgdNc4J+bc4F9C/uWdZvJ+oWm/vaYq3map5whhpheINCb3TunQ
 222dpKNi
 uMb8WsQtJVwR10znGnYrIeXG4BFmMM+08jWZb60OJV/RBKOVivoIyd5osagY88mkM7kfcx3Y71xarH6Euq/Qr6BPtvYDYwOZZ+wgIywGky+Et7VYxx7URcqdwSS3QI/cL3C/YDqU11j4hJr9FV+g8z+nqWwT3vzFeyuPqMirgb81kGEQetQ7wQu20JzJ1y9bKDwtWoxWo/5t/0gycxB8DF7Z11t1kSGkyZtd1cBXRw4evLlpuwB2dfLdYygmImsLERBl5+xuMYjmSo+9DmLvMFHO8QmN6yqAqJfTKYOGFcqxDBlsxz5Q+c51sDkvAyYYRyvQtw8P37zU4uuWLyBM4Rwr8LG9coXSFkFxAQhpun7dOayb5wNnPj0gVzbyEkEmKu+tralPs+n5G/s9fs11honVdSrFz2fDo5YXFH0NaGTHFzqYJdXZz5Ah+uB1OPln8iMvBrEBh5xKcQwPVyNvOsD3O3p26PjYqQHr+ZOMhadgl/Cy7ldOMw0rLewQmpevasWI4W6lmltt0cIrx5jFn6ZknnXS/c+lLpJhzpQX20l3ElO0IVyXWwlMLgH/Wie5sK9A1/10byT3eut+tAWzuL5wytqZK9EFmntE4V7D6JJ1K66tJCIFwV2XEksUbvqKqTpf0CscvTwaJqGYm7/DXmPKJy3c1Ac4w1f+x7i9WuffhPQte/ptwHgJKTf+CbqNLYJmvMtKgKcb4IsH0po5TJUCyPg5eUczlHSn6DrzViKPHCK2OP8tu0IL5320qMsuQj99n3hgDKVu6RKyAOWfsVN4uMp4eF9okkXhGx02TNhmXiuU718QB9eOlxs5TUuhVMAgLmu+TBVPYCxjlLc6j5171tct0FXphPHV648MOX7AljW1F3jgCTVuB/BiYvzLgikG19XVCphuuIc/x075SevBSu5alsCNG/Q7QDtT4V+Tci/9u1b7QI9cidFkqLu4PG6Kp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christoph Lameter <christoph.lameter@sifive.com>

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

The memory of the allocated objects is not touched so that only the cost
of the slab allocator itself is measured.

Since this is a benchmark that allocates large amounts of memory on all
CPUs rather than a correctness test, it is opt-in: CONFIG_SLAB_BENCH is
not enabled by KUNIT_ALL_TESTS, and all test cases are marked as slow so
that they can be filtered out by speed.

This is a performance benchmark and is complementary to the functional
tests in lib/tests/slub_kunit.c.

The timing helpers and the concurrent harness are shared with the page
allocator benchmark through mm/tests/bench.h.

The test is run by KUnit or doing modprobe slab_bench directly.

Sample output (abbreviated):
 KTAP version 1
 1..1
     KTAP version 1
     # Subtest: slab
     # module: slab_bench
     1..6
     # slab_test_kmalloc_then_kfree: size 8: 10000 ops: kmalloc -> 469 cycles (116 ns/op), kfree -> 515 cycles (127 ns/op)
     ...
     # slab_test_kmalloc_then_kfree.speed: slow
     ok 1 slab_test_kmalloc_then_kfree
     # slab_test_kmalloc_kfree_pair: size 8: 10000 ops: kmalloc/kfree pair -> 691 cycles (171 ns/op)
     ...
     # slab_test_kmalloc_kfree_pair.speed: slow
     ok 2 slab_test_kmalloc_kfree_pair
     # slab_test_concurrent_kmalloc_then_kfree: size 8: 4 cpus, 40000 ops: kmalloc -> 711 cycles (168 ns/op), kfree -> 582 cycles (143 ns/op)
     ...
     # slab_test_concurrent_kmalloc_then_kfree.speed: slow
     ok 3 slab_test_concurrent_kmalloc_then_kfree
     # slab_test_concurrent_kmalloc_kfree_pair: size 8: 4 cpus, 40000 ops: kmalloc/kfree pair -> 889 cycles (220 ns/op)
     ...
     # slab_test_concurrent_kmalloc_kfree_pair.speed: slow
     ok 4 slab_test_concurrent_kmalloc_kfree_pair
     # slab_test_remote_free: size 8: 4 cpus, 30000 ops: kmalloc -> 802 cycles (200 ns/op), remote kfree -> 555 cycles (137 ns/op)
     ...
     # slab_test_remote_free.speed: slow
     ok 5 slab_test_remote_free
     # slab_test_alloc_n_free: size 8: 4 cpus, 30000 ops: kmalloc -> 794 cycles (197 ns/op), remote wait+kfree -> 2426 cycles (592 ns/op)
     ...
     # slab_test_alloc_n_free.speed: slow
     ok 6 slab_test_alloc_n_free
 # slab: pass:6 fail:0 skip:0 total:6
 # Totals: pass:6 fail:0 skip:0 total:6
 ok 1 slab

Signed-off-by: Christoph Lameter <christoph.lameter@sifive.com>
Co-developed-by: David Rientjes <rientjes@google.com>
Signed-off-by: David Rientjes <rientjes@google.com>
---
 MAINTAINERS           |   2 +
 mm/Kconfig            |  16 ++
 mm/Makefile           |   1 +
 mm/tests/slab_bench.c | 438 ++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 457 insertions(+)
 create mode 100644 mm/tests/slab_bench.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 3ac52559f4a4..2cd0d650c4af 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18247,6 +18247,8 @@ F:	mm/mempool.c
 F:	mm/slab.h
 F:	mm/slab_common.c
 F:	mm/slub.c
+F:	mm/tests/bench.h
+F:	mm/tests/slab_bench.c
 F:	scripts/gdb/linux/slab.py
 F:	tools/cgroup/memcg_slabinfo.py
 F:	tools/include/linux/slab.h
diff --git a/mm/Kconfig b/mm/Kconfig
index 54ea9fc43981..f1778acb456f 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1507,6 +1507,22 @@ config PAGE_ALLOC_BENCH
 
 	  If unsure, say N.
 
+config SLAB_BENCH
+	tristate "KUnit benchmark for the slab allocator"
+	depends on KUNIT
+	help
+	  Enable this option to benchmark the performance of the slab
+	  allocator: allocating and freeing kmalloc objects of various
+	  sizes from a single thread, concurrently on all CPUs, and freeing
+	  objects on a different CPU than the one that allocated them.
+
+	  This is a benchmark rather than a correctness test: it allocates
+	  large amounts of memory on all CPUs and so is not enabled by
+	  KUNIT_ALL_TESTS.  For functional tests of the slab allocator, see
+	  SLUB_KUNIT_TEST.
+
+	  If unsure, say N.
+
 config ARCH_HAS_CHECK_WX
 	bool
 
diff --git a/mm/Makefile b/mm/Makefile
index 16309f362229..155f800eb828 100644
--- a/mm/Makefile
+++ b/mm/Makefile
@@ -152,4 +152,5 @@ obj-$(CONFIG_TMPFS_QUOTA) += shmem_quota.o
 obj-$(CONFIG_LAZY_MMU_MODE_KUNIT_TEST) += tests/lazy_mmu_mode_kunit.o
 obj-$(CONFIG_VMSTAT_KUNIT_TEST) += tests/vmstat_kunit.o
 obj-$(CONFIG_PAGE_ALLOC_BENCH) += tests/page_alloc_bench.o
+obj-$(CONFIG_SLAB_BENCH) += tests/slab_bench.o
 obj-$(CONFIG_MEM_ALLOC_PROFILING) += alloc_tag.o
diff --git a/mm/tests/slab_bench.c b/mm/tests/slab_bench.c
new file mode 100644
index 000000000000..40019d4bf6e3
--- /dev/null
+++ b/mm/tests/slab_bench.c
@@ -0,0 +1,438 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * KUnit synthetic performance benchmark for the slab allocator.
+ *
+ * (C) 2009 Linux Foundation, Christoph Lameter <christoph.lameter@sifive.com>
+ * (C) 2026 Google LLC, David Rientjes <rientjes@google.com>
+ */
+#include <kunit/test.h>
+#include <linux/cpumask.h>
+#include <linux/mm.h>
+#include <linux/sched.h>
+#include <linux/slab.h>
+
+#include "bench.h"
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
+static void slab_test_kvfree(void *arg)
+{
+	kvfree(arg);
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
+	void **objs;
+
+	/* The array is too large to require physically contiguous memory */
+	objs = kvcalloc(TEST_COUNT, sizeof(*objs), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, objs);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, slab_test_kvfree, objs), 0);
+
+	for (size = TEST_MIN_SIZE; size <= TEST_MAX_SIZE; size <<= 1) {
+		bench_start(&alloc);
+		for (nr = 0; nr < TEST_COUNT; nr++) {
+			void *p = kmalloc(size, TEST_GFP);
+
+			if (!p)
+				break;
+			objs[nr] = p;
+		}
+		bench_stop(&alloc, nr);
+
+		bench_start(&free);
+		for (i = 0; i < nr; i++)
+			kfree(objs[i]);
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
+			void *p = kmalloc(size, TEST_GFP);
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
+ * Concurrent tests, see bench_run_concurrent().  bench_ctx.arg is the object
+ * size and bench_thread.objs holds the allocated objects.
+ */
+
+/*
+ * Allocate TEST_COUNT objects and later free them all again.
+ */
+static void kmalloc_then_kfree_phase1(struct bench_thread *t)
+{
+	size_t size = t->ctx->arg;
+	void **objs = t->objs;
+	unsigned int nr;
+
+	bench_start(&t->alloc);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		void *p = kmalloc(size, TEST_GFP);
+
+		if (!p)
+			break;
+		objs[nr] = p;
+	}
+	bench_stop(&t->alloc, nr);
+}
+
+static void kmalloc_then_kfree_phase2(struct bench_thread *t)
+{
+	void **objs = t->objs;
+	unsigned int nr = t->alloc.ops;
+	unsigned int i;
+
+	bench_start(&t->free);
+	for (i = 0; i < nr; i++)
+		kfree(objs[i]);
+	bench_stop(&t->free, nr);
+}
+
+/*
+ * Allocate an object and immediately free it, TEST_COUNT times.
+ */
+static void kmalloc_kfree_pair_phase1(struct bench_thread *t)
+{
+	size_t size = t->ctx->arg;
+	unsigned int nr;
+
+	bench_start(&t->alloc);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		void *p = kmalloc(size, TEST_GFP);
+
+		if (!p)
+			break;
+		kfree(p);
+	}
+	bench_stop(&t->alloc, nr);
+}
+
+/*
+ * Allocate TEST_COUNT objects on every CPU except one, and then free all of
+ * the objects from that one CPU.
+ */
+static void remote_free_phase1(struct bench_thread *t)
+{
+	/* Perform no allocations on the freeing CPU */
+	if (t->cpu == t->ctx->single_cpu)
+		return;
+
+	kmalloc_then_kfree_phase1(t);
+}
+
+static void remote_free_phase2(struct bench_thread *t)
+{
+	struct bench_ctx *ctx = t->ctx;
+	struct bench_thread *threads = ctx->threads;
+	unsigned int nr = 0;
+	unsigned int cpu, i;
+
+	/* All frees are completed on a single CPU */
+	if (t->cpu != ctx->single_cpu)
+		return;
+
+	bench_start(&t->free);
+	for_each_online_cpu(cpu) {
+		void **objs = threads[cpu].objs;
+		unsigned int ops = threads[cpu].alloc.ops;
+
+		for (i = 0; i < ops; i++)
+			kfree(objs[i]);
+		nr += ops;
+	}
+	bench_stop(&t->free, nr);
+}
+
+/*
+ * Allocate TEST_COUNT objects for each of the other CPUs on a single CPU (the
+ * producer) while all of the other CPUs (the consumers) free the objects as
+ * soon as they are handed over.
+ *
+ * The producer sets its bench_thread.data once it will not hand over any more
+ * objects.
+ */
+static void alloc_n_free_produce(struct bench_thread *t)
+{
+	struct bench_thread *threads = t->ctx->threads;
+	size_t size = t->ctx->arg;
+	unsigned int nr = 0;
+	unsigned int cpu, i;
+
+	bench_start(&t->alloc);
+	for (i = 0; i < TEST_COUNT; i++) {
+		for_each_online_cpu(cpu) {
+			void *p;
+
+			if (cpu == t->cpu)
+				continue;
+
+			p = kmalloc(size, TEST_GFP);
+			if (!p)
+				goto out;
+
+			/* Pairs with smp_load_acquire() in the consumer */
+			smp_store_release(&threads[cpu].objs[i], p);
+			nr++;
+		}
+	}
+out:
+	bench_stop(&t->alloc, nr);
+	/* No more objects will be handed over, e.g. if an allocation failed */
+	smp_store_release(&t->data, 1);
+}
+
+static void alloc_n_free_consume(struct bench_thread *t)
+{
+	struct bench_ctx *ctx = t->ctx;
+	unsigned long *producer_done = &ctx->threads[ctx->single_cpu].data;
+	void **objs = t->objs;
+	unsigned int nr;
+	void *p;
+
+	bench_start(&t->free);
+	for (nr = 0; nr < TEST_COUNT; nr++) {
+		for (;;) {
+			/*
+			 * Check whether the producer is done before looking
+			 * for the object so that no object is missed.
+			 */
+			unsigned long done = smp_load_acquire(producer_done);
+
+			/* Pairs with smp_store_release() in the producer */
+			p = smp_load_acquire(&objs[nr]);
+			if (p)
+				break;
+			if (done)
+				goto out;
+			cpu_relax();
+			/*
+			 * The producer may sleep in the allocator: do not
+			 * hog this CPU on kernels without preemption.
+			 */
+			cond_resched();
+		}
+
+		kfree(p);
+	}
+out:
+	bench_stop(&t->free, nr);
+}
+
+static void alloc_n_free_phase1(struct bench_thread *t)
+{
+	if (t->cpu == t->ctx->single_cpu)
+		alloc_n_free_produce(t);
+	else
+		alloc_n_free_consume(t);
+}
+
+static int slab_run_concurrent(void (*phase1)(struct bench_thread *t),
+			       void (*phase2)(struct bench_thread *t),
+			       size_t size,
+			       struct bench_stat *alloc,
+			       struct bench_stat *free)
+{
+	return bench_run_concurrent("slab_bench", phase1, phase2, size,
+				    TEST_COUNT, alloc, free);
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
+		/* CPUs may have gone offline since the check above */
+		if (cpus < 2)
+			kunit_skip(test, "remote free requires at least 2 online CPUs");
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
+		/* CPUs may have gone offline since the check above */
+		if (cpus < 2)
+			kunit_skip(test, "1 alloc N free requires at least 2 online CPUs");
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
+	KUNIT_CASE_SLOW(slab_test_kmalloc_then_kfree),
+	KUNIT_CASE_SLOW(slab_test_kmalloc_kfree_pair),
+	KUNIT_CASE_SLOW(slab_test_concurrent_kmalloc_then_kfree),
+	KUNIT_CASE_SLOW(slab_test_concurrent_kmalloc_kfree_pair),
+	KUNIT_CASE_SLOW(slab_test_remote_free),
+	KUNIT_CASE_SLOW(slab_test_alloc_n_free),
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
+MODULE_AUTHOR("Christoph Lameter <christoph.lameter@sifive.com>");
+MODULE_AUTHOR("David Rientjes <rientjes@google.com>");
+MODULE_DESCRIPTION("KUnit benchmark test for the slab allocator");

