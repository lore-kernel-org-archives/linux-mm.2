Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4702606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XALGH6Br
Received: by kanga.kvack.org (Postfix)
	id AB2D86B0821; Thu, 10 Dec 2026 08:00:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A63B96B0823; Thu, 10 Dec 2026 08:00:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 92C206B0824; Thu, 10 Dec 2026 08:00:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B8F7B6B0821
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:00:47 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 31CC11606F6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:00:47 +0000 (UTC)
X-FDA: 85528082934.02.526FCF1
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	by imf29.hostedemail.com (Postfix) with ESMTP id 504BB12000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:00:45 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XALGH6Br;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.41 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796907645;
	b=bZ0PRjjFmx8Y5BddoGqDG69HFHYjP+NXOudxWFE+VFgYCmnSwH/jE/vslYLg/FTWm3+ZAr
	vD9nhM3FTm4Sti6/e3YrLycHyUXoME5vnqyg0uiUOxMudCDUjPXsLt/8j8gPZIyEJiIOss
	BPf+FO6kZQ/B3MaIdo7XppUHYNPcOl0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796907645;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=MFntligQ4JDHbWj3k4yoRbblfdAEiR75E4qFtJiRqic=;
	b=vvPaYwPKUAhW5bfEWJmGURluN2lS0XWfZyVierfTnj5NPkgnbHjDXo2GhSfJOF09xNOSAQ
	GHYdqKmA3yOybiiDWkPG+tWmP8BsU4JXSCoBPVUa9dbl/Rh1EoMIctkoLt1v598mr/25BV
	JYlcrUmy5jRCRJBp+AgEMozJGMKjONY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XALGH6Br;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf29.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.210.41 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8629fc8ad64so289643a34.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907644; x=1797512444; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MFntligQ4JDHbWj3k4yoRbblfdAEiR75E4qFtJiRqic=;
        b=XALGH6BrWJIU0MkdqBSdHjP+TRJs8tqgHlHLqNqJDnTmngwXmJGKGNKd4100f2m8DG
         eFyKjNcI8FEr+8+p8+l07Bp2a4js0Un+sOmW83X7bA2tJbPpa0TEyqUQI5frIK0EAw6f
         ExQPi+Lv2AlKUpKFDsXqhxYW2eA/RvzCw38ymt73KdCbMoyoetdHCCFldmX/dCDmoKpk
         6r2YlwJHU31hmR42LyCg7r5tvEBfAEwBAFm+mcrDxagUydSJJpsa3rqT0O07gEjGz5zn
         prRKesvP5vrRTf5FmrYaiI8P6lrjNDmJiciVQSkH2FK5AbVnEXwPsNsUePv225PpPHPv
         cc+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907644; x=1797512444;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFntligQ4JDHbWj3k4yoRbblfdAEiR75E4qFtJiRqic=;
        b=hXJuvYcTQX96xU7BzRZmXHALBNcsFWodVFaLhKjiQqVQuC+KvFLrUbPp6cfeusCf6w
         JySUIAXp1K7PaOWyEAF56FTCsF+ctFsNNWWECfdT8ZQSa/NyYB+t5Musomxt1NNqXa+J
         ANN0oGKhVMUXMnKHS48B1fsqAJUEfysiEuxjZGTB2v/bc8QOwu2ugnfZfpK32vR4pRQD
         VSGcOV6SkDjb0mHpN26699hmrGjJRIf6k+aFQteVOEdIzF2peckMquLUUxnBfjPu8x0n
         ws5DQMYL5aElK/4dvajc92IhnmclrWq6VmnPIjZkvDRtmjBqg3ymicDyoimDB/ScPcrY
         98wg==
X-Forwarded-Encrypted: i=1; AL+hErGm4xAOo0AcouFPFX+x2rZvDYbHrMjzU9yqSucb1viLzHfUFAHRz/5/EgDtv0vu3Er/qc+AXPoNLQ==@kvack.org
X-Gm-Message-State: APuU4Z89f7K8lC8zfi8be52ShqDkkoKoY2nr4DbMeieQXvMnq+KMNhrk
	zICDVSYUoMUpQwP+YM/ueVF5GnYYKZr2mLCj5HONnr1WhXJx75eQRcT5
X-Gm-Gg: AZFdTZfyY0hY7l4o5dWQdtCixrFMrOZ5iHbg27n0P4yBLGMzJp5Otp8KMNrhvei+bz9
	tV/TDNElkwQj0SRA+9THlPTI8Gfekv6Pam3Y2+/xJ8uhL2KIBKFuZOIXFSkNoMJlsrmLUtAVglp
	VTvM2r1V34SqhJEMgnt327hYJnrdnCujLthrJlkA6I/zQk1Y9lzdDnLy396Vz7h3fypUvz7fBSW
	EelljUSiwBWvA4/suuuNt94Rik3CF3czMKGtqUH2vbLTCs4anljUosBWR2SMX+V6InmRfTKeQs6
	16aNvR4mSIVohNAi2n/MbRh4vXTVpN/PbTAwxElgPBZdJxGGrNaUvC17wMu0Qj6rkYgkFvZCS3o
	xdKGVZVkuUkLa1EETlJAdkltVYbIZ6LCcIZtn/5S4FQgb41b1pOYSqc9QMKC7o3yniQP7T2n8eY
	8sPL0lCntCEzg1wMuAPnBCTJdmVh8RPie01ftcqIHuxDJWacvmPZNWiHZyThXt/B+3Dd6rB3BvW
	Cm9/cJRG8zkKzC7y8W0B0AIA3FaZ2Us/RZ6ko2B3EOIG+XaCD7oYw+MJBzxgLJDfTJTaQXTJnmx
	XFQO6osIl32F0IyA9/BxtrqcDcEPmb1cTjADtbjJUOw6XlyqjKE+RjibeDybdw==
X-Received: by 2002:a05:6830:6414:b0:863:acd7:a749 with SMTP id 46e09a7af769-8643c35b8fdmr5406997a34.7.1796907643237;
        Thu, 10 Dec 2026 05:00:43 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:14::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9666f6sm5219276a34.15.2026.12.10.05.00.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:00:42 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Krush Chavan <krushchavan@outlook.com>
Cc: David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Zi Yan <ziy@nvidia.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH] mm/selftests: add a test for mempolicy
Date: Thu, 10 Dec 2026 05:00:41 -0800
Message-ID: <20261210130042.3674640-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 504BB12000A
X-Stat-Signature: 4tftku5oatchspcy7k58mip9yn7ze3m4
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796907645-710735
X-HE-Meta: U2FsdGVkX1+jaksJXNQ+6DAezjH06GarmMiW1/kRBJL1xwmvuWHI2m++G/7jCMzIeGJBYXysIRt4l12I1MP6MyCfKxNG/k6v0jNtnKkCu0IJMdcRrb4UACejC/sXkRtuj1iC4u/TAi2P+CBTRDlbQyn2w8W15x5dknGgKCjy6rgVZ322Q4fGyd8whIQGFcQ/zvnJVl7YAlODhDLURMdezUyY/HFs1DGt8OvKToOvtfYkUVHnh/ZCj1R9enDYegNX+FBhrBaw8dTNyFYLqrTR3EqzMgL0++HW0upJ00qbMIMSVuZaN1eStPq2d/Qgz1g3Jt3f9DQZiipKNozEi9TkDzYyOc9P7x3rMQL63joBec8Ti9Qz9XxvSxLk0ACWGfGDGBfF52H0mrQx5EVw/eGAiubLL6JoCoRAsIzWk4dGvMaMc1kimEbd8u2WSijy9z3yUy3vz2jZEc4gUp7mh9Ub8FPXSXxL5bJG9MMQveVRt3j2rCHcBav96OnqlkhJxBszPQSSdpncujQwpSZmUvA9ASmoRLaP2aSAhC31AWXEuQd5QOGMNOosBjq4DBOmnH/B97Y9yw+e8qpCVJpU3SU44RgBsbLqREe8uNERkMmeKRbWt/lJxAm1lkEwSfaDFSFQmR4AMyls06JxddQP+metp3QsM0/Ar6ovTj6SlOtFm2Uan2JyIbiSmk36XQUq1VtoLiWiZKjyIH+MoD5pVBV6dI9kHTk063GCtL8ghnLbZ7G3NlVAm8XzKovwCCLVoy10jsxHbeHc07r6gTcehTAD6557NEZXkQKyGHa79NwiJCAqZKzvi09Ef2TTvMJ65zQ5/Kwj2f4ECn7N2kM4c7LCAaEcsl8baDEn1fi+Bja3dyOM9d2vuPlc6ZDL4fmLoY+/uHy97oaCLwt5gsBzFsj89KnKZ8nwvffBn5VrMKzrNJ6npEvbPueJiEaKetJIXXohxOzN6qd1RP4o+MJ0vBa
 HUhnvbFM
 K9+R446iTFMsQ0i5w2cznOlmO1Pt3qfAF/P62Yf1/EQlR0GL+yLgW5nb0QVjNpFVowxVWhbUw1IQKDJu3v4N/f7252r7XDHIafs0uFyJwEqbNVuVq2AnvRL/ek2xVyR/LeNimCSeHrML+wMQe+TuovtEfOlXqH/ElclWcudYCcHuNinZXz+zW+Ej/Lynw4Wka/Sj4794KhcRo40QPvNJoy5DozkmOCxvQJWbNfCVUC/vm2etOdTR4Gv2E5mOajzwza1uxnIPCMS2kjevQs+WZzKEHA9s1WRtuSq8JVoL84UfCL7/Q8oIAdKerQIx4jevFz/wPj8aEmQeFGI+vzKGMWVw+jFz9Rp89hO3OolqIZw8uhrwaZn+Queg4DTyspXVHXX8zbQdXg7Bs+DFG2ckWFupo7xc+qcnEo/nIqolyM7jeJPpjWYf8zTICATYL1lgyn1h+sk6dgHtmhbqcAhfPW2M08+p/JOxsauUNVqYHdC/8xdoA9WYKmeBT1kBW1PMa5p0hG7lk/bZpw7Scu1dPBSW1K78xIhlSp/4dtkSBNPGH9cHM+FDs3/N2xWmrJWu/KUJ17llekLSekAnkEz7nNMu/mcb0OKAJ/NIvrjJkLC2O+8V3wH+1qx+927OdWGeJWiCoJFza+i3wxqE+3se4LscXaMf+25R6H577+sbQ0afht6BZ90z5V59zSb9vPHnGEjKU/NxHXN7j/ElYQhkG9HQ2JYjnpyr3tdd1eMc4Ea2lFcIE2q4teihoQoQiH2tRTUteScGSBmrmp34MRwturVvSug==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Krush Chavan recently reported that the mm selftests barely cover
mm/mempolicy.c. Given that there are many ways that userspace interacts
with mempolicies, let's add a mempolicy selftest to cover the many
user-visible mempolicy changes that can be made.

We can start simple by checking the basic operations, like
get_mempolicy(), set_mempolicy(), and mbind(). Add mempolicy.c to the
selftest files, and check that those three functions behave as expected
for each policy mode, for the task and for the policy of a VMA. It also
checks a few invalid arguments.

Also add a "mempolicy" category to run_vmtests.sh and CONFIG_NUMA to the
config of the mm selftests. Finally, add this as an entry in the NUMA
placement section of MAINTAINERS.

These tests can be run on one node and need no privileges. If the kernel
lacks NUMA support, the tests are skipped.

These tests were written with the help of an LLM. I reviewed and tested
the tests myself.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 MAINTAINERS                                  |   1 +
 tools/testing/selftests/mm/Makefile          |   2 +
 tools/testing/selftests/mm/config            |   1 +
 tools/testing/selftests/mm/ksft_mempolicy.sh |   4 +
 tools/testing/selftests/mm/mempolicy.c       | 336 +++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh    |   4 +
 6 files changed, 348 insertions(+)
 create mode 100755 tools/testing/selftests/mm/ksft_mempolicy.sh
 create mode 100644 tools/testing/selftests/mm/mempolicy.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 87fd8c40cad4f..d4798d6d68953 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17752,6 +17752,7 @@ F:	include/linux/mempolicy.h
 F:	include/uapi/linux/mempolicy.h
 F:	mm/memory-tiers.c
 F:	mm/mempolicy.c
+F:	tools/testing/selftests/mm/mempolicy.c
 
 MEMORY MANAGEMENT - OOM KILLER
 M:	Michal Hocko <mhocko@suse.com>
diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 675ec57d47dec..f0399ddb5acc9 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -76,6 +76,7 @@ ifneq (,$(filter $(ARCH),arm64 riscv riscv64 x86 x86_64 loongarch32 loongarch64)
 TEST_GEN_FILES += memfd_secret
 endif
 TEST_GEN_FILES += memory-failure
+TEST_GEN_FILES += mempolicy
 TEST_GEN_FILES += migration
 TEST_GEN_FILES += mkdirty
 TEST_GEN_FILES += mlock-random-test
@@ -160,6 +161,7 @@ TEST_PROGS += ksft_madv_guard.sh
 TEST_PROGS += ksft_madv_populate.sh
 TEST_PROGS += ksft_memfd_secret.sh
 TEST_PROGS += ksft_memory_failure.sh
+TEST_PROGS += ksft_mempolicy.sh
 TEST_PROGS += ksft_migration.sh
 TEST_PROGS += ksft_mkdirty.sh
 TEST_PROGS += ksft_mlock.sh
diff --git a/tools/testing/selftests/mm/config b/tools/testing/selftests/mm/config
index 06f78bd232e2e..f21bb33518387 100644
--- a/tools/testing/selftests/mm/config
+++ b/tools/testing/selftests/mm/config
@@ -14,3 +14,4 @@ CONFIG_UPROBES=y
 CONFIG_MEMORY_FAILURE=y
 CONFIG_HWPOISON_INJECT=m
 CONFIG_PROC_MEM_ALWAYS_FORCE=y
+CONFIG_NUMA=y
diff --git a/tools/testing/selftests/mm/ksft_mempolicy.sh b/tools/testing/selftests/mm/ksft_mempolicy.sh
new file mode 100755
index 0000000000000..e1c5641aa2793
--- /dev/null
+++ b/tools/testing/selftests/mm/ksft_mempolicy.sh
@@ -0,0 +1,4 @@
+#!/bin/sh -e
+# SPDX-License-Identifier: GPL-2.0
+
+./run_vmtests.sh -t mempolicy
diff --git a/tools/testing/selftests/mm/mempolicy.c b/tools/testing/selftests/mm/mempolicy.c
new file mode 100644
index 0000000000000..0c958a4aa2a8c
--- /dev/null
+++ b/tools/testing/selftests/mm/mempolicy.c
@@ -0,0 +1,336 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Basic testing for NUMA memory policies.
+ */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <limits.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/mman.h>
+#include <sys/syscall.h>
+#include <sys/wait.h>
+#include <linux/mempolicy.h>
+
+#include "kselftest_harness.h"
+#include "vm_util.h"
+
+/* The largest MAX_NUMNODES the kernel can have */
+#define MAX_NODES	1024
+#define LONG_BITS	(8 * sizeof(unsigned long))
+#define MASK_LONGS	(MAX_NODES / LONG_BITS)
+/* The kernel reads one bit less than maxnode */
+#define MAXNODE		(MAX_NODES + 1)
+
+/* How many times interleaving goes around the nodes. */
+#define ROUNDS		4
+
+/* The system call wrappers return 0 or -errno. */
+static long sys_set_mempolicy(int mode, const unsigned long *nmask,
+			      unsigned long maxnode)
+{
+	return syscall(__NR_set_mempolicy, mode, nmask, maxnode) ? -errno : 0;
+}
+
+static long sys_mbind(void *start, unsigned long len, int mode,
+		      const unsigned long *nmask, unsigned long maxnode,
+		      unsigned int flags)
+{
+	return syscall(__NR_mbind, start, len, mode, nmask, maxnode, flags) ?
+		-errno : 0;
+}
+
+static long sys_get_mempolicy(int *mode, unsigned long *nmask,
+			      unsigned long maxnode, void *addr,
+			      unsigned long flags)
+{
+	return syscall(__NR_get_mempolicy, mode, nmask, maxnode, addr, flags) ?
+		-errno : 0;
+}
+
+static void set_node(unsigned long *mask, int node)
+{
+	mask[node / LONG_BITS] |= 1UL << (node % LONG_BITS);
+}
+
+static bool test_node(const unsigned long *mask, int node)
+{
+	return mask[node / LONG_BITS] & (1UL << (node % LONG_BITS));
+}
+
+/* The weight of node for weighted interleaving. */
+static int il_weight(int node)
+{
+	char path[PATH_MAX];
+	unsigned long weight;
+
+	snprintf(path, sizeof(path),
+		 "/sys/kernel/mm/mempolicy/weighted_interleave/node%d", node);
+	if (read_num(path, &weight))
+		return 1;
+	return weight;
+}
+
+enum nodes {
+	NO_NODES,	/* an empty nodemask */
+	LAST_NODE,	/* the last node the task may allocate from */
+	ALL_NODES,	/* all the nodes the task may allocate from */
+};
+
+FIXTURE(mempolicy)
+{
+	int nodes[MAX_NODES];		/* the nodes the task may allocate from */
+	int nr_nodes;
+	unsigned long mask[MASK_LONGS];	/* the nodemask of the policy */
+	int expected[MAX_NODES];	/* pages per node, -1 for any number */
+	int nr_pages;
+	size_t page_size;
+};
+
+FIXTURE_VARIANT(mempolicy)
+{
+	int mode;	/* the mode, with any mode flags */
+	enum nodes nodes;
+	int shown;	/* the mode that get_mempolicy() reports */
+};
+
+#define POLICY(_name, _mode, _nodes, _shown)			\
+	FIXTURE_VARIANT_ADD(mempolicy, _name) {			\
+		.mode = _mode,					\
+		.nodes = _nodes,				\
+		.shown = _shown,				\
+	}
+
+POLICY(default,		MPOL_DEFAULT,		NO_NODES,  MPOL_DEFAULT);
+POLICY(local,		MPOL_LOCAL,		NO_NODES,  MPOL_LOCAL);
+POLICY(preferred,	MPOL_PREFERRED,		LAST_NODE, MPOL_PREFERRED);
+POLICY(preferred_local,	MPOL_PREFERRED,		NO_NODES,  MPOL_LOCAL);
+POLICY(preferred_many,	MPOL_PREFERRED_MANY,	LAST_NODE, MPOL_PREFERRED_MANY);
+POLICY(bind,		MPOL_BIND,		LAST_NODE, MPOL_BIND);
+POLICY(bind_static,	MPOL_BIND | MPOL_F_STATIC_NODES, LAST_NODE,
+			MPOL_BIND | MPOL_F_STATIC_NODES);
+POLICY(bind_relative,	MPOL_BIND | MPOL_F_RELATIVE_NODES, LAST_NODE,
+			MPOL_BIND | MPOL_F_RELATIVE_NODES);
+POLICY(bind_balancing,	MPOL_BIND | MPOL_F_NUMA_BALANCING, LAST_NODE,
+			MPOL_BIND | MPOL_F_NUMA_BALANCING);
+POLICY(interleave,	MPOL_INTERLEAVE,	ALL_NODES, MPOL_INTERLEAVE);
+POLICY(weighted_interleave, MPOL_WEIGHTED_INTERLEAVE, ALL_NODES,
+			MPOL_WEIGHTED_INTERLEAVE);
+
+FIXTURE_SETUP(mempolicy)
+{
+	unsigned long allowed[MASK_LONGS] = {};
+	int mode, last, i, n;
+	long ret;
+
+	ret = sys_get_mempolicy(&mode, allowed, MAXNODE, NULL,
+				MPOL_F_MEMS_ALLOWED);
+	if (ret == -ENOSYS)
+		SKIP(return, "NUMA memory policies are not supported");
+	ASSERT_EQ(ret, 0);
+	for (n = 0; n < MAX_NODES; n++)
+		if (test_node(allowed, n))
+			self->nodes[self->nr_nodes++] = n;
+	ASSERT_GT(self->nr_nodes, 0);
+	last = self->nr_nodes - 1;
+
+	/* A relative nodemask numbers the nodes the task may allocate from. */
+	if (variant->nodes == LAST_NODE)
+		set_node(self->mask, variant->mode & MPOL_F_RELATIVE_NODES ?
+			 last : self->nodes[last]);
+	else if (variant->nodes == ALL_NODES)
+		for (i = 0; i < self->nr_nodes; i++)
+			set_node(self->mask, self->nodes[i]);
+
+	self->nr_pages = ROUNDS * self->nr_nodes;
+	for (i = 0; i < self->nr_nodes; i++) {
+		if (variant->nodes == NO_NODES)
+			self->expected[i] = -1;
+		else if (variant->nodes == LAST_NODE)
+			self->expected[i] = i == last ? self->nr_pages : 0;
+		else if (variant->mode == MPOL_WEIGHTED_INTERLEAVE)
+			self->expected[i] = ROUNDS * il_weight(self->nodes[i]);
+		else
+			self->expected[i] = ROUNDS;
+	}
+	if (variant->nodes == ALL_NODES)
+		for (self->nr_pages = 0, i = 0; i < self->nr_nodes; i++)
+			self->nr_pages += self->expected[i];
+
+	self->page_size = getpagesize();
+}
+
+FIXTURE_TEARDOWN(mempolicy)
+{
+}
+
+/*
+ * Check that get_mempolicy() reports mode and mask for the policy of addr,
+ * or for the policy of the task if addr is NULL.
+ */
+static bool policy_ok(void *addr, int mode, const unsigned long *mask)
+{
+	unsigned long got[MASK_LONGS];
+	int got_mode;
+	long ret;
+
+	ret = sys_get_mempolicy(&got_mode, got, MAXNODE, addr,
+				addr ? MPOL_F_ADDR : 0);
+	if (ret) {
+		ksft_print_msg("get_mempolicy() failed: %s\n", strerror(-ret));
+		return false;
+	}
+	if (got_mode != mode) {
+		ksft_print_msg("Mode is %#x instead of %#x\n", got_mode, mode);
+		return false;
+	}
+	if (memcmp(got, mask, sizeof(got))) {
+		ksft_print_msg("Nodemask is %#lx... instead of %#lx...\n",
+			       got[0], mask[0]);
+		return false;
+	}
+	return true;
+}
+
+/*
+ * Fault in the pages at mem, and check that they are on the nodes that the
+ * policy picks.
+ */
+static bool pages_ok(FIXTURE_DATA(mempolicy) *self, char *mem)
+{
+	int count[MAX_NODES] = {};
+	bool ok = true;
+	int node, i, p;
+	long ret;
+
+	memset(mem, 1, self->nr_pages * self->page_size);
+	for (p = 0; p < self->nr_pages; p++) {
+		ret = sys_get_mempolicy(&node, NULL, 0, mem + p * self->page_size,
+					MPOL_F_NODE | MPOL_F_ADDR);
+		if (ret) {
+			ksft_print_msg("get_mempolicy() failed: %s\n",
+				       strerror(-ret));
+			return false;
+		}
+		for (i = 0; i < self->nr_nodes && self->nodes[i] != node; i++)
+			;
+		if (i == self->nr_nodes) {
+			ksft_print_msg("Page %d is on node %d\n", p, node);
+			return false;
+		}
+		count[i]++;
+	}
+	for (i = 0; i < self->nr_nodes; i++) {
+		if (self->expected[i] < 0 || count[i] == self->expected[i])
+			continue;
+		ksft_print_msg("Node %d has %d pages instead of %d\n",
+			       self->nodes[i], count[i], self->expected[i]);
+		ok = false;
+	}
+	return ok;
+}
+
+static char *map_pages(FIXTURE_DATA(mempolicy) *self)
+{
+	size_t len = self->nr_pages * self->page_size;
+	char *mem;
+
+	mem = mmap(NULL, len, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	/* Interleaving goes by folio, so keep to small ones. */
+	if (mem != MAP_FAILED)
+		madvise(mem, len, MADV_NOHUGEPAGE);
+	return mem;
+}
+
+TEST_F(mempolicy, task_policy)
+{
+	char *mem;
+
+	ASSERT_EQ(sys_set_mempolicy(variant->mode, self->mask, MAXNODE), 0);
+	EXPECT_TRUE(policy_ok(NULL, variant->shown, self->mask));
+
+	mem = map_pages(self);
+	ASSERT_NE(mem, MAP_FAILED);
+	EXPECT_TRUE(pages_ok(self, mem));
+}
+
+TEST_F(mempolicy, vma_policy)
+{
+	char *mem;
+
+	mem = map_pages(self);
+	ASSERT_NE(mem, MAP_FAILED);
+	ASSERT_EQ(sys_mbind(mem, self->nr_pages * self->page_size,
+			    variant->mode, self->mask, MAXNODE, 0), 0);
+	EXPECT_TRUE(policy_ok(mem, variant->shown, self->mask));
+	EXPECT_TRUE(pages_ok(self, mem));
+}
+
+TEST_F(mempolicy, fork)
+{
+	int status;
+	char *mem;
+	pid_t pid;
+
+	mem = map_pages(self);
+	ASSERT_NE(mem, MAP_FAILED);
+	ASSERT_EQ(sys_set_mempolicy(variant->mode, self->mask, MAXNODE), 0);
+	ASSERT_EQ(sys_mbind(mem, self->nr_pages * self->page_size,
+			    variant->mode, self->mask, MAXNODE, 0), 0);
+
+	pid = fork();
+	ASSERT_GE(pid, 0);
+	if (!pid)
+		_exit(!(policy_ok(NULL, variant->shown, self->mask) &&
+			policy_ok(mem, variant->shown, self->mask) &&
+			pages_ok(self, mem)));
+
+	ASSERT_EQ(waitpid(pid, &status, 0), pid);
+	ASSERT_TRUE(WIFEXITED(status));
+	EXPECT_EQ(WEXITSTATUS(status), 0);
+}
+
+TEST(invalid_arguments)
+{
+	unsigned long mask[MASK_LONGS] = {};
+	size_t page_size = getpagesize();
+	char *mem, *hole;
+	int mode;
+
+	if (sys_set_mempolicy(MPOL_DEFAULT, NULL, 0) == -ENOSYS)
+		SKIP(return, "NUMA memory policies are not supported");
+
+	mem = mmap(NULL, 2 * page_size, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	ASSERT_NE(mem, MAP_FAILED);
+	hole = mem + page_size;
+	ASSERT_EQ(munmap(hole, page_size), 0);
+
+	/* Unknown modes, and mode flags that exclude each other. */
+	EXPECT_EQ(sys_set_mempolicy(MPOL_MAX, NULL, 0), -EINVAL);
+	EXPECT_EQ(sys_set_mempolicy(MPOL_BIND | MPOL_F_STATIC_NODES |
+				    MPOL_F_RELATIVE_NODES, NULL, 0), -EINVAL);
+
+	/* MPOL_BIND needs nodes, and MPOL_LOCAL takes none. */
+	EXPECT_EQ(sys_set_mempolicy(MPOL_BIND, mask, MAXNODE), -EINVAL);
+	set_node(mask, 0);
+	EXPECT_EQ(sys_set_mempolicy(MPOL_LOCAL, mask, MAXNODE), -EINVAL);
+
+	/* mbind() needs a page aligned range that is mapped. */
+	EXPECT_EQ(sys_mbind(mem + 1, page_size, MPOL_LOCAL, NULL, 0, 0),
+		  -EINVAL);
+	EXPECT_EQ(sys_mbind(hole, page_size, MPOL_LOCAL, NULL, 0, 0), -EFAULT);
+
+	/* An address needs MPOL_F_ADDR, and must be mapped. */
+	EXPECT_EQ(sys_get_mempolicy(&mode, NULL, 0, mem, 0), -EINVAL);
+	EXPECT_EQ(sys_get_mempolicy(&mode, NULL, 0, hole, MPOL_F_ADDR),
+		  -EFAULT);
+
+	munmap(mem, page_size);
+}
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
index 973cb715b3266..d10fab766b916 100755
--- a/tools/testing/selftests/mm/run_vmtests.sh
+++ b/tools/testing/selftests/mm/run_vmtests.sh
@@ -79,6 +79,8 @@ separated by spaces:
 	test transparent huge pages
 - hugetlb
 	test hugetlbfs huge pages
+- mempolicy
+	test NUMA memory policies
 - migration
 	invoke move_pages(2) to exercise the migration entry code
 	paths in the kernel
@@ -452,6 +454,8 @@ CATEGORY="thp" run_test ./transhuge-stress -d 20
 
 CATEGORY="thp" run_test ./folio_split_race_test
 
+CATEGORY="mempolicy" run_test ./mempolicy
+
 CATEGORY="migration" run_test ./migration
 
 CATEGORY="mkdirty" run_test ./mkdirty
-- 
2.53.1-Meta


