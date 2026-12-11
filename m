Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59270606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 21:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ThpYiVyw
Received: by kanga.kvack.org (Postfix)
	id 244826B00EF; Fri, 11 Dec 2026 16:53:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F5A96B05B1; Fri, 11 Dec 2026 16:53:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E4FD6B05B2; Fri, 11 Dec 2026 16:53:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D2AD16B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:53:55 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 56A48A0510
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:53:54 +0000 (UTC)
X-FDA: 85533055188.06.ADD5C15
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8BEBDC000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:53:52 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ThpYiVyw;
	spf=pass (imf10.hostedemail.com: domain of rientjes@google.com designates 209.85.214.174 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797026032;
	b=pvQSkzsKX1oMwbEJWy5TjxRtZI/ZA1t5FcFj4znjd63pDKSsOrMiPf1gSWbNubqE1ufLpO
	B/REdXgkotgDRxPHScbUbopT5RybjMp+61IFc4Fhw1TggBk13OFbLa6QfjQEzK+yqnB8cu
	hbaCq8t1DhXsjcj+jEd6ikeHSZQzTb8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797026032;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=hWVbrfBA6jfmYWtJu5IQNwP1XNPVXWWXXSUU1c4iYa0=;
	b=lauL/x7pBPQKEC5YKuOJoMs4XH6d8nU43Br7Usj0/bwfdipZfRY9wg9lWbtVl4qT8dKGSc
	//MpNNSH6FLvZ/7Ez20snPZaiIf4oNOeYQpNQOJJR8EFscAdXbH6xHU/xF56kLD6p+ryIa
	GTolaSOQhhxNDkuqQpcVxQrVWFBNbwY=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ThpYiVyw;
	spf=pass (imf10.hostedemail.com: domain of rientjes@google.com designates 209.85.214.174 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so16225ad.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797026031; x=1797630831; darn=kvack.org;
        h=content-type:mime-version:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hWVbrfBA6jfmYWtJu5IQNwP1XNPVXWWXXSUU1c4iYa0=;
        b=ThpYiVywwp7xcuuVkJj9tst4W6UbT3ef2f+myNZbc/qgTr4vS/EqkTFG7MoBMp2d3f
         7SCN22oEEnQyYi9E/YJlwTWSrz/KDzMomEbLQH3n9I46C/gU0lvib23JZ6ode+uD45Ye
         DdT/RHsyp8dRFKeHmZsacGysrZYtO6Ee4pdukZ+OERXkegMx/eqpu0nPVk6KLZqzgUdM
         AqqgjWpkkbI2FA++NHjRSllm/zg65ntXEqUtAwsQzfM/eMfGPTKzO8Dmw3DV6kxPzNx4
         HOhFA385ye0CEBLhJgxzHR52tVoPpEZLgbU16yOuKuVk59g4aTliP92j4EQ03ErRNza/
         42ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026031; x=1797630831;
        h=content-type:mime-version:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hWVbrfBA6jfmYWtJu5IQNwP1XNPVXWWXXSUU1c4iYa0=;
        b=zi/VZ9Uw8+W3qoW/kc/GLBzyJ6piFI8u2VSU7/syHu/PGVENN1RdLfoPAY483mXyO2
         ouvLsVuFg02taatUkDOHlp9vPEU48djQcxpNdECLvGCGYPYQsoS0bU5Amr1itRI2Z3CN
         tTKKIKt3K3YQopGUmpzWaxad6Hxfg9GAAM5uHdTydaUEp3qBzd3OZfooMKPX2TVBMfUd
         acl3rJABheVBt3srCHjijs+8i9UMeokd4EfZquTAMMutexiBCPj0q/V8l9LCZm6lyE4G
         YolNiHh2g//C22T39PiyY2XnYIYyUghduAMOgXNa3oGgCCH5AE6QE61YP0UGLbV6iiRV
         BjkQ==
X-Forwarded-Encrypted: i=1; AL+hErHgX4lC0UQFGYuAWk2GqZuSNvIj6xYQjrvLOX6JAXzYkUDXIvF0oXEVGimyTkJnh0DeBcLISvRz5Q==@kvack.org
X-Gm-Message-State: AB4q+uHmq4UV7lVaq5wtlylO6MN5yjjbOn2qOc1Setl8YQGY1tRD1K0x
	C4vUPnX6UI1RRbAr5sCMdL+dV4voygyja8m8sM42Gqbt+rP60WFeLdE5abE+Bv2AuA==
X-Gm-Gg: AZFdTZcCd9ENR42Kd46jW6WdDj6sG7kDT7uuUk30YaTmQ2xqjrnqNQS3jC4703/L089
	zRjF3/fW/N8fBcXLBGOTvGrIomK21TD6TfwDd69mLm5H8HHEX3dhBL01uQbzZLcgvJzAyV3itqi
	O0/WWHynh5q0VBusxcfKccgiHy+jgSFwb2sEtmR7mjnNdSBDnsvYxCW+hMMnF3RRGUgYzzdmXqI
	NgycMqGBfDQI+hsg5eeZ6mrgU2klXJj0yk68JixSaEzpc6U2DlA3DSlBOiXfvmP2SGFaV7MAbub
	oBpL26uoWy/R3cWaCpHeNe8b83JSlyO2QHIUOi2K6kBE59GRFx+cCs1d4iacZeoZ6qkqGtLqwe3
	dp4WzhPiN9uSN3K6P8+k17cbbQ031ARiQLi+V8KaNkTLdqKUH24rJUQ0Tvs5l5UayVnpZ34IHBI
	oS/0RBGJ+fAtu+BfLaW4KHRYVGHGSVLqRN+AQ40NtXTH0iJZBdWrZM5TupRK5yfQqw0yWJXmscd
	RS3lhGF/Gz7wIb41MgnVwv63m6CNrCqpm3oT75e1Q0ZSPhi8jvWUysLWTrFfBjmuqPOd1hyz5kE
	h+BnAU0S3QczavfDHb6/zRljVGNXh+Rvvj55yvnTackN3yfJi/SUDuc8PyFsVL9SbN98DvLeDLR
	MUZ2EGZUcz4/PY5WgqV+nrE1hzHJGU916UJYBgOoO0p2VjZmgeCwe5bDWrwb6V37zsbAGEC0riY
	0e5ShIoyXxHX/kftOFs5Z2oYUWJqVdKBMSUjwzFTGlroVrJH506KiYZvRzr98lXxvBD32m4Z6v+
	C06R0AxwDkmlg==
X-Received: by 2002:a17:902:e790:b0:2f1:b8a0:2238 with SMTP id d9443c01a7336-2f49b42c7famr683015ad.36.1797026030528;
        Fri, 11 Dec 2026 13:53:50 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:cfd:d853:5013:6cf8] ([2a00:79e0:2eb4:9:cfd:d853:5013:6cf8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm5371326a91.6.2026.12.11.13.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:53:50 -0800 (PST)
Date: Fri, 11 Dec 2026 13:53:49 -0800 (PST)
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
Subject: [patch v3] mm: page_alloc_bench: add synthetic benchmark for the
 page allocator
Message-ID: <f0b77945-c1d9-cdce-3c7b-0940a7432111@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8BEBDC000C
X-Stat-Signature: 9oygtztwsenqkg95pjqri4r1fmi3gnir
X-Spam-Status: No, score=-23.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797026032-242237
X-HE-Meta: U2FsdGVkX1+y6FsvDVGbV0+TY6+FF6gummNpWXLqDN9b8gfK6TmwYWWKOoLmUIhtKMC7CyAOsCzmseNvsFSRQFHlUdfGvfse1YRL6BT/vGG/FHcGAWBfVjRvjXQu+6TgOtvUAl8XXJtI70/6RCj3cLPl3L9qJfrghgIhyPuvqOl/plbw+jWjxLSvOEx8suVoAcUxssGFz0C9KZPmF2BniL+gQFzmR6HKZSMuZJW3Nh+UpgwRnul1dkt98a0jBOVPc/izLclRWVD5lrMtCdFLp087kvyz8+lh/b6DQlbKS+PWRgHY7NboRMyXowfmlU9WJ8D1oNHRo3RBQkVl2ON3lYNyq3yMKo9GzoCqsAkX8p+t13F7nae349CDurNQ0YbQLJ5OjGn0VEvcVV9TpRZGOcVD+g8+JZzwxBiLm7JvxDjyuL3VbPoF2zIDCcXlokWcLMqqUtipfV18zisKTh5ML0lej8o1wm9HQXf+PR/oJaEtDqpJKIjtTrnNHuQXGnx1xtbQEWMZFtzaLUGp45fCZdOBXqJNBCeAiWTkpRtK0Ay1yoxT6p4aMgDFymsa8uKAXb5ieAma+09KPkaOhoNaRGH2B2ZtudpvjDcMPUebi2YtWD7J/85P8oxxqoqpZaENhDQDW77HHsZocN4cKk1xusgwkvLNzuT/aMC/vH5754uYr0sGaCCGpJWuAZDtLkHUxhjtOlvkt1bRcC1EMgY4Ez3jmLTBy4WeuK8S4tP9KF8ciRsMiEmYfjZOyvH2cmHt//RVw8nsiMZ6+Tn9vr8Gt1PuAG62y6pOIeTbHgxwuiXxq3B8FLSjovb0ms9lgAhG92rgCYkEexEDaoszFHjAwRjsSqVQ7Qj09lM7aV8WkEEgEUTdfe0Kp4anokzrkVSfmS3eTUDeMfUyT3PJ7ZmIyHB+fWA/Q9SwA3jawWVxpO2HDNM5eb4XAyTUpY+hKvGFTWiYYIxqQ0mdSZYwmuA
 E7QR/+Vx
 rDrwWn5jhxCH2+2UcpMDrVIrmlKL+GrnwDK9kMh1ZgKSbwp7AKKBdaQXoGu/1squuyHNOtuliW1DuNpyKKx27PARsDDHq5Nyj75qDLU8hvuqcmZt6YEKsEogbvX0T8HMOYF3RX2RKIy6X81VFfbPNb7OWH/CJmWCq+qnQh/fZ9/CZtm4zKWhV9dmvvjuma2ydo8DDyYL2MkibH26BcJePCCBpbRjuFE00UeEqF9dP9lnE0E8Z0AH4nOnj1WyudjP4qTJyZJyp+n2qaNfcS9uH5kNyE3rGFUPY2QorsqvV1VG7xb5aZ6Zo1pJaGqN0p4Oq9PtMUPfJXpl0u54ANSXFVCgfbVEvQ1k9Nwg3jDaf09HPX1b9mQIYH//9WbuDYESF0y42P8F77GY32wyF+vbBX5okM+p8LkdJoSJTtsmlzrQBZvRqvNKclzXlJkm2n0aaucX9Bf8cRnKq8K7cnl3A5gs8De/LuqtsSpvmfAARyBto7AW1DUIHwR4MjYw9N0UX/XJXZRyw3R2EHq2oEt0e09uA0IDmlY6b0gXGcAHQa1rbvVhbNBxqav4so8ejaXoGwxqNTPY5KIaR4TV2FmLFjSCCndO8GgBnBr9ZYPQNMEAeyM932x59UeblTGZ8ny9pT4dtSN8BpPzF9o/ACliYufL16KCpbE+jzcwl27o39LhpH/OzDJwQMhJ53MPG99cOkFcB5/kzBUSP21dJwKpIEwdXR8k0OkMTgCu0UM7sDtB1GTZB4TtZoY6tPw==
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

The memory of the allocated pages is not touched so that only the cost of
the page allocator itself is measured.

The test is run by KUnit or doing modprobe page_alloc_bench directly.

Sample output (abbreviated):
 KTAP version 1
 1..1
     KTAP version 1
     # Subtest: page_alloc
     # module: page_alloc_bench
     1..5
     # page_alloc_test_alloc_then_free: order 0: 1000 ops: alloc_pages -> 3260 cycles (803 ns/op), __free_pages -> 1364 cycles (329 ns/op)
     ...
     ok 1 page_alloc_test_alloc_then_free
     # page_alloc_test_alloc_free_pair: order 0: 1000 ops: alloc/free pair -> 4005 cycles (988 ns/op)
     ...
     ok 2 page_alloc_test_alloc_free_pair
     # page_alloc_test_concurrent_alloc_then_free: order 0: 4 cpus, 4000 ops: alloc_pages -> 4238 cycles (1033 ns/op), __free_pages -> 1637 cycles (396 ns/op)
     ...
     ok 3 page_alloc_test_concurrent_alloc_then_free
     # page_alloc_test_concurrent_alloc_free_pair: order 0: 4 cpus, 4000 ops: alloc/free pair -> 3831 cycles (937 ns/op)
     ...
     ok 4 page_alloc_test_concurrent_alloc_free_pair
     # page_alloc_test_remote_free: order 0: 4 cpus, 3000 ops: alloc_pages -> 3142 cycles (786 ns/op), remote __free_pages -> 1957 cycles (482 ns/op)
     ...
     ok 5 page_alloc_test_remote_free
 # page_alloc: pass:5 fail:0 skip:0 total:5
 # Totals: pass:5 fail:0 skip:0 total:5
 ok 1 page_alloc

Co-developed-by: David Rientjes <rientjes@google.com>
Signed-off-by: Christoph Lameter <cl@gentwo.org>
Signed-off-by: David Rientjes <rientjes@google.com>
---
v3:
 - I've been unsuccessful in reaching Mathieu for signed-off-by on the
   slab test, so will decouple this one and push it separately; I'll
   continue to pursue Mathieu's sign off
 - rename page_alloc_kunit.c -> page_alloc_bench.c per Vlastimil
 - remove memset()s after page allocation per Vlastimil
 - add Co-developed-by lines for prior ~17 years of rebases :)

 MAINTAINERS                 |   1 +
 mm/Kconfig                  |  12 +
 mm/Makefile                 |   1 +
 mm/tests/page_alloc_bench.c | 481 ++++++++++++++++++++++++++++++++++++
 4 files changed, 495 insertions(+)
 create mode 100644 mm/tests/page_alloc_bench.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 8eaabe2747c5..21559dda5489 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18057,6 +18057,7 @@ F:	mm/page_reporting.h
 F:	mm/show_mem.c
 F:	mm/shuffle.c
 F:	mm/shuffle.h
+F:	mm/tests/page_alloc_bench.c
 F:	scripts/gdb/linux/page_owner.py
 F:	tools/mm/page_owner_filter.c
 F:	tools/mm/page_owner_sort.c
diff --git a/mm/Kconfig b/mm/Kconfig
index d6131fb7c1e6..3c12459574ec 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1492,6 +1492,18 @@ config VMSTAT_KUNIT_TEST
 
 	  If unsure, say N.
 
+config PAGE_ALLOC_BENCH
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
index f49994e61b03..3ea4718b1828 100644
--- a/mm/Makefile
+++ b/mm/Makefile
@@ -150,4 +150,5 @@ obj-$(CONFIG_EXECMEM) += execmem.o
 obj-$(CONFIG_TMPFS_QUOTA) += shmem_quota.o
 obj-$(CONFIG_LAZY_MMU_MODE_KUNIT_TEST) += tests/lazy_mmu_mode_kunit.o
 obj-$(CONFIG_VMSTAT_KUNIT_TEST) += tests/vmstat_kunit.o
+obj-$(CONFIG_PAGE_ALLOC_BENCH) += tests/page_alloc_bench.o
 obj-$(CONFIG_MEM_ALLOC_PROFILING) += alloc_tag.o
diff --git a/mm/tests/page_alloc_bench.c b/mm/tests/page_alloc_bench.c
new file mode 100644
index 000000000000..b2f17e9db6b5
--- /dev/null
+++ b/mm/tests/page_alloc_bench.c
@@ -0,0 +1,481 @@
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

