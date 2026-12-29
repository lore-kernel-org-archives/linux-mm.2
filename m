Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59789606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 06:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XTlHHNHv
Received: by kanga.kvack.org (Postfix)
	id ECDBD6B05B4; Tue, 29 Dec 2026 01:01:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EA5846B05B5; Tue, 29 Dec 2026 01:01:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DBA956B05B6; Tue, 29 Dec 2026 01:01:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6B25E6B05B4
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:01:42 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 964741C42F7
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:01:21 +0000 (UTC)
X-FDA: 85595973162.14.83C4F5B
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by imf29.hostedemail.com (Postfix) with ESMTP id 966A0120006
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:01:19 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=XTlHHNHv;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf29.hostedemail.com: domain of 3rkwzawgKCHUkbXgmcXlZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--rientjes.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3rkwzawgKCHUkbXgmcXlZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--rientjes.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798524079;
	b=BOI4RdprXU7lt/XxNnLlzeJd1XkVpwnv66RHFvUCOyAK8Yxh/wzWP62o9SloOxMj2L35T3
	/3zdDtZ8v1hFnbKqlxfYCe2jihUfPQ8efGBwy6jx2AbjZiBPHkzem84QMN1NDMpN8RkK7s
	UEIT6NkLmchYBabNqeEihQUAB0btOaE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798524079;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CWMFHjZtdiAMOgIWuxKvveg0yo11eJihXsDSOFBpMA8=;
	b=gsiRltda4Kp54lGY6FGkpfIqZltV6VlMqx4vphc0/dHcY6W7HMgVt839tu1asMFN28g5SM
	w0rL0CQP0JtAlcwUaeMLWSmj0erw0tR+i/B4BS0NPNBrc4h/pYFcJysLegwKE5fD07gR2X
	8IUTKX3cTQvmlOfSA0giDadD3/ZNdQQ=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=XTlHHNHv;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf29.hostedemail.com: domain of 3rkwzawgKCHUkbXgmcXlZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--rientjes.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3rkwzawgKCHUkbXgmcXlZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--rientjes.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4dc57e2a3f2so7336184b6e.0
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 22:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798524079; x=1799128879; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CWMFHjZtdiAMOgIWuxKvveg0yo11eJihXsDSOFBpMA8=;
        b=XTlHHNHvCOjDbuXM7ZS6Z1kkfrx2abI1QW/cl4zwHIxWN9sLSn2hUE3Y84OkaO4DWY
         mwyMVYp3T5Wj3XBtFAp7GjGyqEX4ASt0AQ1Ok0UC5LyjTHuJs5MgU7WiIVK8thw7UdiR
         dKBsq48kjBRRDjoFgR4uPp/y3aX4UfscVr4wHdb3s6zGbRrjYXpXSRkww+7jLt8wTbwA
         vn+aJUf4+z1NTRCkLXzxr2DHVVtEvY/vXCA7ciKreZt6u4Wc5hYse9Dt1kO5qcY+BN8M
         8E11rET2l+SqI6ypBrBJAo4xcysL5J1ruPZnDaqpcoZ2N05dQswvFQOxug23owh58yQJ
         B7Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524079; x=1799128879;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CWMFHjZtdiAMOgIWuxKvveg0yo11eJihXsDSOFBpMA8=;
        b=uxRZLxS1wEhGjcuGmiTOHX2NsiWPFFxgjBEsHyuQr6fv/KFzv7UL2Dxiid+b7tchqC
         Da6JxfvCvXbLuJgFdPGUrIJjhnEUBqGFyN2xD+YXiTd4UrbOOt5vIXsV3IWGS8Fa6hXA
         XGyEhMW9nVm1xnC23SSVXDG26kQvKO2U3zpRO4HId9R/dW2/m626wmWq1zRMmqRdq/Nb
         /SNz0TGkwqpM57DIoQ3Pi7vmWHpZXCV+aRKZv9+Y02u27Pk9nB/zXaU8D9rbWVh6KNhf
         46GhiyWvMBERbq6e3f9ZL04tDH1nWm7nn/VPUw9QSlVoOUEczwYBHp/POfk/gnsHpA+X
         Hz9g==
X-Forwarded-Encrypted: i=1; AL+hErEbygsQgTqEZqtO1Gc+grh3BdlO+nEaMCwEq7g3UlJBeF7yhAN97mwBKgGbQY9bNVf+NxMIISIxLA==@kvack.org
X-Gm-Message-State: AB4q+uHjIhesppUggadd4YALwR5o2ofUIyycSu7AvEpojYCkzpsJGFSJ
	fqFBXi45TMmAPQpSyY+xrb4Xyy5u3ScHman8IOvlHqa5Fi7ytKC+XqQezAlReNB1KAAuyRQ9x1V
	hBwTNMNp1UoVbFw==
X-Received: from ilff3.prod.google.com ([2002:a05:6e02:5e03:b0:555:a83c:da59])
 (user=rientjes job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:670c:b0:539:dfe8:9953 with SMTP id 5614622812f47-5899e5b75d7mr19266416b6e.50.1798524078378;
 Mon, 28 Dec 2026 22:01:18 -0800 (PST)
Date: Mon, 28 Dec 2026 22:01:11 -0800
In-Reply-To: <20261229060111.4114083-1-rientjes@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261229060111.4114083-1-rientjes@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229060111.4114083-3-rientjes@google.com>
Subject: [patch v5 2/2] mm: slab_bench: add synthetic benchmark for the slab allocator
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
X-Stat-Signature: 9comtydrc1ncqg8kq87tmkykfhrknxip
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 966A0120006
X-HE-Tag: 1798524079-135918
X-HE-Meta: U2FsdGVkX1+jf2Ib09fbgDUqH7X6XWTQVKCdrdGWDZu3fOTMot5HUctL+uSBC2W/y7S9+K2VdjBRkLi1MeTF8v2+PMT52g8f66YsrRcHn5tqXO9SXEEOl4fvcqMajlGDFeqyD/fTudXnrE//VocIgRnGbCfpXTz1rdfgbsqJ3t7F1Owm+9DzcCOEJUhWatxFWtQVswHTxwqnWThjPO1mAVbnsrTBnf7aUdWFwHwa8yUPaGeYLZiZtvRB6thGFp8NkoqGUNRoEEHCoZlI5++JpM4XwCNJGAYLlq18kXiYuUGaT5tlmsXPcw5aDWCKRSlkZrRfpOAJPUSV0ajtB6MgGXpOIv+2S4/pFkGuDzTEpAAozsB955rkx796TWq65k+RvlN2/9ddNNFQGJIfB3lNCbM9i2M7TmQl4S4pVvUxsUEh4SPiNXobkTLhDdhQkO+ojZyqMgg2YcDkLlXP4h5oZl80X4TnYwCz6IbJwxYTCZ8gBFXlnU06DHNIrY1JxpssFKNR5Onq+EVzVpeqBZYrtSQ/s1EHu0NMthcla/KDeM+uxOMJOIveF++zWVE7Q9PiS9Mr0inBmK3oMG1t+tXmljGtRnwYGEt7af4d2iTGBexgehKNOViSEVpGAwfzWnjBQIlb1ZqoguV0HiIjciYZFwl+i4yAYhKBTUcGohYt0SCsZ5qdRnkdtVUa44WnrGKii0VZtjNBA+x+u90vf17jYydfZ7GVDuajPpv6AuepTSpNGtz2ZKPnoMBzrUka6wB9IaHUJ2Ln3hOQVMU8SQlP4MteVgYZl0Sndy0Ag6pFg7FSjnBJ9b28q+5K1Zi0IK1frZX1M/syPYWKzT2A+9VgVSsBKvq+Yqm2/84T2nnH8w9iq3guSATTCxDLQG2l2ElkCr+isRGfytg9fMrnJLGzcA6XUxUlMM5nGFcgSufZk0Qra6nupBMy70b9xpt5iIA3pM4Ma2s/0UG2iV4i5/S
 c5AIWs+1
 odjncKwoSV/jHAb2hPyY3HmXXQYIxfNX78NHXSqkkp1+//iaAqOjITNpTSjck3zvnYtJbHyEyPNxNYEif5mDojtiNInuIa5eFja3Qq481tdQkCUm5ZIyW23cHDxDIVulaByyJBeayx3/7sM8tirIHKqYfuq8LavCfyzNl3Vh/xN1Jsh+q7+bv/FE42l88di0yWF0tHG/cjVQF8MsI1ojAM6+No5exj4rPMX8DPBzI++k67XHCxJrF6Jw7mJxxILx6jZu8KJY7+RCNiraGSyOu/JNjwartkJFo/2IVdoChnkjD7gGdqU5zu+yHTrSWoER26WS7zT1c3lUWxPSaMS2kj5w9fjqeEsdPb4gTLiNvOBTqHvKVTnMqBWfvJ3IJz+eKIkywWFFX64fzDPV3wX4PRzDrdhxLT1AlZZgcISTHTgSoygX1VLqqzYYhWawdXWRQi4uRjFBP3DwrCO0AWEUaQgT0k+Z6Cbz6AyitrazbRdknzo6dSl5g026U92QGi5UWo+Lw/gny4mQSpIWGNfmo4LDAXKsNa0HzUD6P/wKG6Mie/XVpxgELkVo/konBv1eOAC6/DLKfVuPZG7eGj1oC8u5HLOMxkpshmxI4XuAUOJUCy7fzkRMZNY30zhBumvVV5i3zXUv3L6hIoCc4Ian19BflOQ4P9FbGc0OGUnirW3zUq7q63vPgO3l4QS2mvRl47b6S21jXwxscHCshnoZgHpEjMOnQhAYfdZHK98J7gQNnu/qBnebI7uuQwRoCsTRCzF8x0UEJHhvSwPh0mY2piH++ceq7J2DL2bIHal9VqvPR2B6FB+VgfFkdISe+AJw3cujtfFHY1CWyqlA3p8VL6EgmeYPcrpAxtX01+3YyQ5Ihwdhj18mKdjxl2oSCYPCHm6JfLsd8twdkiiyQIOn3IVJNa7toQXhjn7SuOYWJrz6U6TcqR9ATaTPOM1x9odgbAt9S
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
v5:
 - applied the same treatment as page_alloc_bench:
   + rename slab_kunit.c -> slab_bench.c per Vlastimil
   + remove writing to slab objects after allocation
   + add Co-developed-by lines for prior ~17 years of rebases :)
 - removed Mathieu's authorship line per email

 MAINTAINERS           |   1 +
 mm/Kconfig            |  16 ++
 mm/Makefile           |   1 +
 mm/tests/slab_bench.c | 616 ++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 634 insertions(+)
 create mode 100644 mm/tests/slab_bench.c

diff --git a/MAINTAINERS b/MAINTAINERS
index faa432fcd3d5..8221c6b48bd2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18240,6 +18240,7 @@ F:	mm/mempool.c
 F:	mm/slab.h
 F:	mm/slab_common.c
 F:	mm/slub.c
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
index 000000000000..033f78bc46e6
--- /dev/null
+++ b/mm/tests/slab_bench.c
@@ -0,0 +1,616 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * KUnit synthetic performance benchmark for the slab allocator.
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
+ * retry hard or invoke the OOM killer if the system is short on memory.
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
+	void **objs;
+
+	objs = kunit_kcalloc(test, TEST_COUNT, sizeof(*objs), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, objs);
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
+ * Concurrent tests: one kthread is bound to each online CPU.  All threads
+ * run phase 1 at the same time and, once every thread has completed it, run
+ * phase 2 at the same time.
+ */
+struct slab_ctx;
+
+/*
+ * Per-CPU state.  Each thread writes its results here, so keep the threads
+ * from sharing cachelines with each other.
+ */
+struct slab_thread {
+	struct slab_ctx *ctx;
+	struct task_struct *task;
+	unsigned int cpu;
+	void **objs;
+	struct bench_stat alloc;
+	struct bench_stat free;
+	bool producer_done;	/* 1 alloc N free only: set by the producer */
+} ____cacheline_aligned_in_smp;
+
+/*
+ * State shared by all threads.  The completions are written to as threads
+ * start and finish a phase, so nothing here may be accessed while a thread is
+ * being timed: the phases copy what they need before starting the clock.
+ */
+struct slab_ctx {
+	struct slab_thread *threads;	/* indexed by CPU */
+	void (*phase1)(struct slab_thread *t);
+	void (*phase2)(struct slab_thread *t);
+	size_t size;
+	unsigned int single_cpu;	/* CPU with a special role, if any */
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
+	size_t size = t->ctx->size;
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
+static void kmalloc_then_kfree_phase2(struct slab_thread *t)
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
+static void kmalloc_kfree_pair_phase1(struct slab_thread *t)
+{
+	size_t size = t->ctx->size;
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
+	struct slab_thread *threads = ctx->threads;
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
+ */
+static void alloc_n_free_produce(struct slab_thread *t)
+{
+	struct slab_thread *threads = t->ctx->threads;
+	size_t size = t->ctx->size;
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
+	smp_store_release(&t->producer_done, true);
+}
+
+static void alloc_n_free_consume(struct slab_thread *t)
+{
+	struct slab_ctx *ctx = t->ctx;
+	bool *producer_done = &ctx->threads[ctx->single_cpu].producer_done;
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
+			bool done = smp_load_acquire(producer_done);
+
+			/* Pairs with smp_store_release() in the producer */
+			p = smp_load_acquire(&objs[nr]);
+			if (p)
+				break;
+			if (done)
+				goto out;
+			cpu_relax();
+		}
+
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
+	ctx.threads = kvcalloc(nr_cpu_ids, sizeof(*ctx.threads), GFP_KERNEL);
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
+						 "slab_bench/%u", cpu);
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
+	kvfree(ctx.threads);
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

