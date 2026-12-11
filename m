Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F9A8606A33B
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=PLi1A1DZ
Received: by kanga.kvack.org (Postfix)
	id E72D36B060A; Fri, 11 Dec 2026 11:39:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E23C96B060B; Fri, 11 Dec 2026 11:39:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC4506B060C; Fri, 11 Dec 2026 11:39:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A9F386B060A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:39:04 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 470B580AD0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:39:04 +0000 (UTC)
X-FDA: 85532261808.12.833F9BE
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	by imf21.hostedemail.com (Postfix) with ESMTP id 5D49C1C0016
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:39:02 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=PLi1A1DZ;
	spf=pass (imf21.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.41 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007142;
	b=ZVOe+P9ZuJPPRDKxKaxT/DELMf1imX8OvqyrESgcQRKZBMXJN20GHp4AapMCch/ns+w5U+
	GMdyU4vTUXNXKRFGdTEqpXXoJAHKU62vJzoRBwIuYC8MIkNA5nQEeVmwKf380xU3D7LKGW
	llH+a8e49OPl7nNtGE7iCZLLGOt089I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007142;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lQCHQKJQSQuzxfvZCy8kUqJdWF5z9S6q8Mom8U0WPMg=;
	b=tjXzGuKbzLrrezOPA3JFy81RzNGJ6xQt2cZuu3wNv7uB/gDBVkCdtzBHUjRaJ/fwk/1qer
	OLcBQNRTuP9we4Q4HNnGLhCd6PC1SGXwVXYTfwJ+YaNSXnQ4UqZ3UUdWaXMJvPlWteJQ4p
	o0JvMEOl26GrlwZKuAGF+SghGCrJzNw=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=PLi1A1DZ;
	spf=pass (imf21.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.41 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921e822b7f1so11870786d6.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007141; x=1797611941; darn=kvack.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQCHQKJQSQuzxfvZCy8kUqJdWF5z9S6q8Mom8U0WPMg=;
        b=PLi1A1DZTR63JaG6S417ZzOsRTF9vRgST2CnXZ3K0A5KUXfFGrUS07zP5DpuGO0rDF
         wsjCe8o/lhYLwkMhuv8uWkyjM+jGzChF+Odl9Xp088/zp0/cowI5eTArnbAFGKtmUAKq
         OoNX1v/EP2cS00Kk56h6jQKW8wrNEwTQW0O8fIaXniXvzLYnAphgkqlYeCNjG2JRTBL2
         PXNE2OjDMpCwc31mCfgutP1DLPZjILj+0avXP/4rUIWIm35R+1Hz9ar4XNikBJi2abmu
         vK41qz7/4r7YS+qaki7HGz2KdtjdUrZXZFlPsXoONXPjzFoOVzmmJbiaW/Aam41Zg3LK
         e7lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007141; x=1797611941;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQCHQKJQSQuzxfvZCy8kUqJdWF5z9S6q8Mom8U0WPMg=;
        b=OuJsHwGN9hVEOA8w8XKUAxrfxb3uglE9hAIib7grrXojX0PXSva9WOppeMVxg1MJg1
         e+YFVLZEHzA+mwshG5yKGPhAXBHHPwIJ3W+qHWDmnZBCjnxQGtAC8j/SnF0DgNcfK3i9
         YIkGG4T5fgEJe5Wboy8SnNiwCgWUvyjLWNEqre4JNpcsrTguAYIWTFWIv/W9F3zgp5vh
         dhJyGTElhRdYFpGPLVtQL51DC22msn5M8l7NfD/6kPKSppNviUnV0/m/Zw6JlrW3K5SL
         A3qab37PbF9M5PoTi/54SrVpMwynHgYWl89NSufKbB4+AejjQGHWN+xJ9qiU5HwFbiBS
         xdsQ==
X-Gm-Message-State: AB4q+uFiNgLk7faQnncRqI5SJfRNOs/UYqzc1j+sxR7V318C5C7WDvno
	o/Imh7vqvUbJICienMn4c7ixaOA0QnVtOctDTtIvi2cpp7jwXxzUu5IsN/0LtB2N9Jc=
X-Gm-Gg: AZFdTZdeEQDXsP+r9j0FlQbaQ5qQRrXocV2tkn+ZwJ7KqPmhvmETk+sZYKh20va77hH
	IQhLjaOJnNgsK0+Fv6dpRK2U0E2VlBt7HCTKR6rKFxr6Dy1ZYVlUa/aLm5jVjlF3S54IS4lvoJz
	rcYTzJ9fX3BGv54J1b9xYhH95hLzJTuA1GiRM1HSX3uxP/HMvSegKtyUBFc5Qa8c8iTn6JwNoTP
	/VVFLV0NCGwVl4kW5f8oZTaHcextY0wadiUUt0dGRasbf9qckTZJe6AcRnplQ4Mrk0qxf4WMbVx
	9kgXHjPHLfAS1Cu71EvlBC2emf8rD7+l2CbAGzWDe3ZzUaBYCY3gBQb/A+5MkDb+iKt8+hPk1kc
	meSqHCxp+/cn5e3/F5W4CocHKat6x/7j9C37eSkPzopmA+AAQ0nejs7EhQ/jxd9UcpGSrAyMd8P
	8hNaodIDCzvRkq6NZMAJ8o8EtoRytoqH8bdSW6E0kTrbizGrjd3LS+1yOUUEk2W0yELyFXqHTNV
	ZAh4SrKch33zLArpaJoabTbrX2kCAfN+KKv2ozu+5DJvkMGsckGocTvxelvNLEq2iRsx4yWJRdg
	KKMd8s1iwj2d8KURuVeE6+2VkAvl8AdOlN0D2lWcnqwvOnn1kP/6MrIvjlCenWAzmxWwUKUguMq
	6f5misdYVDVrSvqbtX8Qi9h6xF1mL
X-Received: by 2002:a05:6214:320f:b0:921:e061:fe1f with SMTP id 6a1803df08f44-923e574ab80mr43247126d6.41.1797007141486;
        Fri, 11 Dec 2026 08:39:01 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.39.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:39:01 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:42 -0500
Subject: [PATCH 6/6] selftests/mm: cover mempolicy nodemask bounds
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mempolicy-fixes-v1-6-25d5529aa0d6@gourry.net>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
In-Reply-To: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=6023;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=kINHdN5etzDspKFNPhPN7Y3mea7rDiKxW4Pg3EW6Fkw=;
 b=fuMGW+1gVehMOrXIzRq1Sp8dfpYlusMjQQTBsCNHT2uHATA9mhd/UHf7FI35Fo+hTSrQ42jma
 B7wTImn6VKnB20PHYn2St6qFQBy3ng7LFrWZ9vgIqRZEvJeQWfO9Y1V
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5D49C1C0016
X-Stat-Signature: 3uxurubjx6ubr1qffutg1j8sncjd9uo3
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797007142-304049
X-HE-Meta: U2FsdGVkX1//VvPlRyVRoZqGpUY/bi0FuP9p1UlCpmFAEfuDa47P6xw43Glu9z1gQ5rQTS/pY78qj6jwXnm74mvCPDDWh4gVLnE5nxXcjrBMt0p15LR7hvp+hDUSAs/XNkzhcTUEM8qdNM2zgEWXEDW7by7lLM8IXG3QzYN8s3883ZiApZLpVN4XvJcQbdl/XFzdVtNDvz82JxxnHLpw47ypF98RO4/nPkQ3K4KQem6R4c/pxSvEAt1nTn9tRiomv6fGiBIm86zqKdPIIsQhaqVm5DAAdO7nEMlKCisk0CkHdUm3do7zTm2iUHV2XqL1ZPuOrjBZTAtjljH1gLFRUMzGh90cXGd1sF5UteFyWSjXUZIjxmo+mwpr9FNooSkNCrQxtriE+qmXVApO2nYTG9R0LqgsSyhcQMYRQ2+tbYe/LR3J5ef+53e7sGrj/PqshZ7J4AuQSmnQ2SjjE9Y/EahAXEQ8KP1jMgJ3ky8avr50sVqpzhjFYVCQCLfCFVM0bpvkiWafwGLg/zVFbwwq2Ih5LxVdh8Zi3Dt5lXP5p8kr5sl4lfuCfPOwy8QjbOlIxWcer1jTp4RSQbXL+pcSFT3Y/g2wJtT+CSCfgRc3qhyNGyOHTf2gGxBGeZ9z25D6f8q0EFnbrJ2rP101KgNiZFmulhLnaoFe5zXBBfk3k3L3GUY0StmWysau3ioiswJvzu3vh1GiTKx6BNkfsQ5fIFh+tfOZF30iMFSxuipWn9Migd8W0MZV1JiJx2px8ZmhX+oNcekElxSCgiHwfmkVZTinGTXpXT6dDrBtwg+wfGWx3SGzhxhn3YC1PV6g7Wj9YOK4hujuSWJ0Mk5hydLGb29CXQdBSFdYV/P2dzRWlEvOcJVLxfanIC+/TkF+FnHMp2GXn/XUmU9Sd9kk3uZSH4AfXfsE8sS17Is0xoSxKPcnn96iiksMnPR8A+M647znb/pxNpsJ8PpoOB1/975
 B08EE6cD
 R1RbAOAdLMOIJBvj+lUsB6wteGZ02M7AJJgwlXbMByNDOQDL3Q0iTL0ScuTM/m/coaC1xyQSkiWRdPJCdeWz+Uy0ylJJUTkwbVemIMxsjOZYYUNoev6FIIcjZi49c47Q5ZudGa0b4Z8zh3+wYeo94700RZ4AeZsxAfuaTX2bD5PmiteAMITRhftHb/nIFvd59fOkCutBISD3CEtXbHQVEbpoeIU5yBY1B3Eos43xlCli8XGXEK+zOI6LmliB2AmF87yNj0gmME4ut9IOgoJwdZXmSaJ6cYi6aSTrRfZHhU+/N1zu+PrQ2K6WB3AWA9+YVoTOR2zdm9tWtfdep9Afm8+qVrEn6CNLztn65GzLIt35jitrDkUsfG+Ad+3xdeFCLrnKWwTQxduHZ45WlBIos9mx5UocnQxWmSlef8bt2MxzMRyecV3dNXqo8s5EdFOHLo/gi1+92qgm1i2C2XDsIAZU7r6vYyxX7+6Ey7/hSaZaMmEt9udlSEPSuQy6Y9eGtlBEmMbPtNjcPbwwV2g3IaMiCu85oiC9SQy/Ww+rnB+yNTBIhSQdOw0s1/CsNw6dXJpdM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Exercise the variable-sized nodemask ABI with set_mempolicy() and
get_mempolicy(). Check that input padding is ignored, significant bits
are validated, and masks ending at a guard page are not overread. Check
the largest permitted output buffer and oversized lengths that can
wrap the output-size calculation.

Run the same tests as a 32-bit binary on x86_64 when the existing
multilib probe succeeds. The guard-page case then covers odd numbers
of compat words without depending on the kernel's configured node
limit.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 tools/testing/selftests/mm/Makefile       |   7 ++
 tools/testing/selftests/mm/mempolicy.c    | 113 ++++++++++++++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh |   4 ++
 3 files changed, 124 insertions(+)

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 675ec57d47de..4617fd808076 100644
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
@@ -127,6 +128,7 @@ endif
 
 ifeq ($(CAN_BUILD_I386),1)
 TEST_GEN_FILES += $(BINARIES_32)
+TEST_GEN_FILES += mempolicy_32
 endif
 
 ifeq ($(CAN_BUILD_X86_64),1)
@@ -201,6 +203,11 @@ $(OUTPUT)/uffd-wp-mremap: uffd-common.c
 $(OUTPUT)/protection_keys: pkey_util.c
 $(OUTPUT)/pkey_sighandler_tests: pkey_util.c
 
+$(OUTPUT)/mempolicy_32: CFLAGS += -m32
+$(OUTPUT)/mempolicy_32: mempolicy.c
+	$(call msg,CC,,$@)
+	$(Q)$(CC) $(CFLAGS) $^ $(LDLIBS) -o $@
+
 ifeq ($(ARCH),x86_64)
 BINARIES_32 := $(patsubst %,$(OUTPUT)/%,$(BINARIES_32))
 BINARIES_64 := $(patsubst %,$(OUTPUT)/%,$(BINARIES_64))
diff --git a/tools/testing/selftests/mm/mempolicy.c b/tools/testing/selftests/mm/mempolicy.c
new file mode 100644
index 000000000000..acf8ab090707
--- /dev/null
+++ b/tools/testing/selftests/mm/mempolicy.c
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: GPL-2.0
+#define _GNU_SOURCE
+#include <errno.h>
+#include <limits.h>
+#include <linux/mempolicy.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+#include "../kselftest_harness.h"
+
+#define BITS_PER_LONG (sizeof(unsigned long) * CHAR_BIT)
+
+FIXTURE(mempolicy)
+{
+	unsigned long page_size;
+	unsigned long *mask;
+};
+
+FIXTURE_SETUP(mempolicy)
+{
+	int ret;
+
+	self->page_size = sysconf(_SC_PAGESIZE);
+	self->mask = mmap(NULL, self->page_size * 2, PROT_READ | PROT_WRITE,
+			  MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	ASSERT_NE(MAP_FAILED, self->mask);
+	ASSERT_EQ(0, mprotect((char *)self->mask + self->page_size,
+			      self->page_size, PROT_NONE));
+
+	ret = syscall(SYS_set_mempolicy, MPOL_LOCAL, self->mask, 2);
+	if (ret && (errno == ENOSYS || errno == EPERM))
+		SKIP(return, "NUMA policy syscalls unavailable");
+	ASSERT_EQ(0, ret);
+}
+
+FIXTURE_TEARDOWN(mempolicy)
+{
+	munmap(self->mask, self->page_size * 2);
+}
+
+TEST_F(mempolicy, input_padding)
+{
+	unsigned long bits, limit = self->page_size * CHAR_BIT;
+
+	/* The input ABI uses maxnode - 1 significant bits. */
+	for (bits = 1; bits < limit; bits++) {
+		self->mask[bits / BITS_PER_LONG] =
+			1UL << (bits % BITS_PER_LONG);
+		ASSERT_EQ(0, syscall(SYS_set_mempolicy, MPOL_LOCAL,
+				     self->mask, bits + 1)) {
+			TH_LOG("padding at bit %lu was not ignored", bits);
+		}
+		self->mask[bits / BITS_PER_LONG] = 0;
+	}
+}
+
+TEST_F(mempolicy, input_significant_bits)
+{
+	unsigned long bit, bits, limit = self->page_size * CHAR_BIT;
+
+	/* MPOL_LOCAL rejects every nonempty mask, supported nodes or not. */
+	for (bit = 0; bit < limit - 64; bit++) {
+		bits = (bit / 64 + 1) * 64 + 1;
+		self->mask[bit / BITS_PER_LONG] =
+			1UL << (bit % BITS_PER_LONG);
+		errno = 0;
+		ASSERT_EQ(-1, syscall(SYS_set_mempolicy, MPOL_LOCAL,
+				      self->mask, bits + 1)) {
+			TH_LOG("significant bit %lu was ignored", bit);
+		}
+		ASSERT_EQ(EINVAL, errno);
+		self->mask[bit / BITS_PER_LONG] = 0;
+	}
+}
+
+TEST_F(mempolicy, input_guard_page)
+{
+	unsigned long words, *mask;
+	char *end = (char *)self->mask + self->page_size;
+
+	/* Also exercise an odd number of compat words in a 32-bit build. */
+	for (words = 1; words <= self->page_size / sizeof(long); words += 2) {
+		mask = (unsigned long *)end - words;
+		ASSERT_EQ(0, syscall(SYS_set_mempolicy, MPOL_LOCAL, mask,
+				     words * BITS_PER_LONG + 1)) {
+			TH_LOG("read beyond %lu words", words);
+		}
+	}
+}
+
+TEST_F(mempolicy, output_bounds)
+{
+	unsigned long limit = self->page_size * CHAR_BIT;
+	unsigned long invalid[] = { limit + 2, ULONG_MAX - 61, ULONG_MAX };
+	unsigned int i;
+
+	memset(self->mask, 0xff, self->page_size);
+	ASSERT_EQ(0, syscall(SYS_get_mempolicy, NULL, self->mask,
+			     limit + 1, NULL, 0));
+	for (i = 0; i < self->page_size / sizeof(long); i++)
+		ASSERT_EQ(0UL, self->mask[i]);
+
+	for (i = 0; i < ARRAY_SIZE(invalid); i++) {
+		errno = 0;
+		ASSERT_EQ(-1, syscall(SYS_get_mempolicy, NULL, self->mask,
+				      invalid[i], NULL, 0));
+		ASSERT_EQ(EINVAL, errno);
+	}
+}
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
index 973cb715b326..3e554bf806bd 100755
--- a/tools/testing/selftests/mm/run_vmtests.sh
+++ b/tools/testing/selftests/mm/run_vmtests.sh
@@ -453,6 +453,10 @@ CATEGORY="thp" run_test ./transhuge-stress -d 20
 CATEGORY="thp" run_test ./folio_split_race_test
 
 CATEGORY="migration" run_test ./migration
+CATEGORY="migration" run_test ./mempolicy
+if [ -x ./mempolicy_32 ]; then
+	CATEGORY="migration" run_test ./mempolicy_32
+fi
 
 CATEGORY="mkdirty" run_test ./mkdirty
 

-- 
2.56.1


