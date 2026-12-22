Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 006CF606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 14:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbLiuJlA
Received: by kanga.kvack.org (Postfix)
	id 189D96B05B5; Tue, 22 Dec 2026 09:37:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 112CB6B05B6; Tue, 22 Dec 2026 09:37:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1CB56B05B7; Tue, 22 Dec 2026 09:37:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CB2256B05B5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 09:37:41 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4F41D1201DA
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:37:41 +0000 (UTC)
X-FDA: 85571872722.19.D0C4223
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	by imf31.hostedemail.com (Postfix) with ESMTP id 7527220012
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:37:39 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IbLiuJlA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of tom.fw8687@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=tom.fw8687@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797950259;
	b=GhDugIum6wC6hjZt7zP3OunRZWo3A3/W5/UY4BUoKt25e8z7k5DoBOFul2biysplY9PqP1
	ySr38hFuRGgotyp1DT+px5164AFREM2NJVRwm3AuyOJ+tTX378wUu6yK1cWnPG0iEFO7LU
	LBdZ7pdPVEAvTB9xQ4ECyYLDNbNOX2M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797950259;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I5le9HWAWLkZKDIzCLBHBOxN+F74Zoex4owPx0y++C8=;
	b=4U4oM4IUs+HJ7k/+pp0p7hnGa9auY5bPiJ8pAQVfy9kczAxUNe7CcPCv/N6hHI2RTfsy1p
	IjXyAXaeDDxcemQSxuVlRAT3HqZ+zs2RcO6T55LbJ5sYhOgy4G6GXF8SFIbURDSP2KZFx8
	068v8IcLRfPoDLL4JuqDNzb6OsfGLCc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IbLiuJlA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of tom.fw8687@gmail.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=tom.fw8687@gmail.com
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38af265f23cso1411407eec.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950258; x=1798555058; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5le9HWAWLkZKDIzCLBHBOxN+F74Zoex4owPx0y++C8=;
        b=IbLiuJlA2cdEh4Myo40yxJYBY7nEHDUcQAJ5QJvdoNYNiFEZCb03Codg5wsKKRoExx
         XoPtafATTEbWUS06+fhhf5vT+u2/f/3LNolL51S1OhQrZk/Q9/O3oTWxnReLGMIcn4ep
         bmAvvFXkuouJRtN8sqFIF0gTufvXxb4k4IvDZfezvd6fwh+MHHubGuS3LAkww09qYg5o
         Z+f9IP844lJrH2tD7iS1gJW4TsXSocjrN8inRIbW31jpOWzddKx5QD8i69iYx4uvG3fE
         bihrzrHjF8qw+aV0Lzb9ExV/WThPAgbckFEhaQKfq2Kb3cwwy1iufhjykd8YbgjppEey
         zH9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950258; x=1798555058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I5le9HWAWLkZKDIzCLBHBOxN+F74Zoex4owPx0y++C8=;
        b=USm6/wHjqMuw2mkmIxi9+JPWuciR7eivbsiko2i156QNFbYEZcOnwBB6TTW20d5SXZ
         hhYaDoDxvtaq+3kvnLug5FSA3CpT7ktnfxh/4RaNMkE2kk6msc03RSSgPuQBTc5nlvUS
         heP6+jJ/0QZK8UmTzZqmPPVR6CHgYLcYFfYanuk1XugXK6NAzcIneLuMjhFEVj8TtWNh
         4+ZFNzwSx5NAlGamYf65y7+Di1Ln4PtLAiyX/VJ5VgE+EoT2NPWJho+BRnmnhe/x6Ax9
         yB6DpObvLoZK3xcXaZ7NMen3oHuhBmFAvXm1nFxV3AtMkzrVuoEcqyczpHFZJGaaP0K0
         y2/w==
X-Forwarded-Encrypted: i=1; AL+hErEec8EDlXznjRKu0BeFYqPWhaHYjsrm0+gF15PbgXC9dbbwjH/mFDzrSr6XMdtpRNNL+suUZ2o3Kg==@kvack.org
X-Gm-Message-State: AB4q+uEkXRR/cmglze/GvizORxSWa1He/gAiRWcnnm2Ko/5hP/TacYKF
	kB4iNLOgDSmDF0rrFoJwWc6OhJSSGhsVB2IASqrCJLg1C33gAW1zfKh4
X-Gm-Gg: AZFdTZfecjZJzE0xWGRnCooHgoBsy/lRi4KEpwyFGWfUzH3jLjpA0egISJ7BGbIq1gl
	lKxkPfs6LOOH09nwDfuo+/IHdtaIr1qAsHybLHizd/yJGrvD6D6MOEUUxbvXib6/a2+BKx4GLeC
	GZt+lHLFGJHBjnw9rA0ohM37RSC0QjmFe5fF1Te2MxUST4119DaO46SWtuflI2IJwq+WtUHgf4s
	xBI3gXq/tWFfVm045XEyWA9V1Gucp0R7SQIeMSl1bhvmYhGcihbq9sO3r9VMJQotpBSj0Zf89Ts
	BLkSNOc/Jq+dgTn3kBGWTu+SssdjfEUOyxGxByQbnoDzEZi3EFQWT1SfCmIxtRo3frNh4RJbn5n
	331TJMK25o4Vz80MStLsoyOIVrM0IercrDO+ujD451Nc4ukNrzDiP1Tgusmm8vgj++Ev1vPxr9g
	fV2haLAeovbVr7wPz3nPj6NKI9UgOS+gVFj5P+xf5cWuwM4ZKxCETWkmRKI+RiciF6TNWrVfxdj
	P6+z0WPT0EjcSkTKavYjSCKqpTK1t1vlJfeA6QhdXXv+oVsbMOT1LqXJ5dFMeBT51DGCP++ACh1
	WVndAlGrZUru1sxGLE4DailkLGrokxXMcPHCTrRGOrKcIO6sWQKeGWBv+w==
X-Received: by 2002:a05:7300:f692:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38b182d1f1amr3417368eec.5.1797950258050;
        Tue, 22 Dec 2026 06:37:38 -0800 (PST)
Received: from tom-linux.semidrive.cc ([2407:cdc0:8303:1403::b7fb:32f8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm27590418eec.4.2026.12.22.06.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:37:37 -0800 (PST)
From: tom <tom.fw8687@gmail.com>
To: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Andy Whitcroft <apw@shadowen.org>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tom <tom.fw8687@gmail.com>
Subject: [PATCH 2/2] selftests/mm: add hugetlb UFFDIO_COPY vs mmap() reservation race test
Date: Tue, 22 Dec 2026 22:36:48 +0800
Message-Id: <20261222143648.13115-3-tom.fw8687@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222143648.13115-1-tom.fw8687@gmail.com>
References: <20261222143648.13115-1-tom.fw8687@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 7527220012
X-Stat-Signature: py5tbhhcwzm5n6nrtxmhac59g999tcg5
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797950259-48684
X-HE-Meta: U2FsdGVkX18hHmRincmmNu6D4hNMMJSxzSikSglaObyK4FzTJaoZIggK8Z8s0zIybYek+OsxKsEQQAl9pzOchK5WCpLb9XPUOeuICB3dvaMVxtfHDdjlRj7XfqSXovnPnHZ/swIqd8c8uaLhXyaFLE2JUyqxW77Wip5XB/FMGDCi6d/VOVVFCd7Iod9J+iFCCfz4qgE/QwkCu3AzeepIz1m80VdkSUXtBJ1BQKfekxJhLXTxfRuj1hN1DqS8QiEjyhMijAGrAKgmuDcR3gq5hAjw0eXCT7T79pKSxVCNV4zWDMKA7FVeX0D5IyMYsu3/OA3zxE3CjPtd0GyLR4VoDbFc3G5XIzGZ9l6VAsjZPr9TGMjb4DsWcS3+Sfe/emn8e/PgW9ERZuaULA1CdwKopZWdi65SHKo1AS7wBhXk2zxPfP60hkSGhevCIYZZMmPGIeg+sNJ0rZ6VwGj/ZnVz613xpKDAS2f/E8h7/1ENAmXctVR5J13dRXX/jgD4n85YYJjbuuwjIxCqmEwwzzobrAzBAzAkllcw9BYSV7ppltiotCRE2wSPBtRnFzr7UKEnK+SwuHHLI5GfCKQrRDiVd+xAsX52zRq/QsLouMP1WiGb2f5Ph913+1qJw4VUp3TgBYOsw4nd1IarCwf5nzY4Y7FkaHt1gDRL248SWpwTI0/hYMRR/lFgF/9Z54ce30Ba/uys2wemcAnUCsweNZ8NoJHBBhAeZmr+H9cYq5K+9oVx1qRWFc/KiPWiRIHGk4oUXE/imS7lqltQ1c6CQfXJS2jPPfTeavnphtKasnB/pDTSJYYNN75OTnF4ILJ3F2vtwEnEkmNwCgSxGjcg7u2u3pbD6ld+n9Z63Mndjjd3OzzFkmk+LLrs40/C8CB2msc07v3WLIXf/bmQXHlK7StwAtZ9d6a3AFJKNcwVpcbx36FU9PPWxRqvuGrFlDhdsl35VKJQn00EjVThUn7HxAi
 lAxRozKj
 ayOSetlqIBRkNw9cDXE/5bw4ZThIorCZnxAYgGxrZX4tp+079MDYRy5sbbgDJabcc/l4TyjDVDu0SM7kvgl0Dpla3+pCbINiJ9XY6WTkY8J4zA7Sc9gw0oIRqlJ1iccneS993WFQXz/VnA5PDw0Xcrqkgyb9CwttHI+Sp6D0ACm7jAg12/f9ufKLXvRCf8dzMEuqKQiB8b6t9GxkvW3exqM0m0lGIul+8xy9QLEo7t6ya7DdqItXI19OyY50/TMNZmllm447eb5UoSniQzOEpa2Q+X3lorfBNzyHJc0ZHyBi5/N6GHwhDToioXj2J4nN/rDKKTTFOVpONFQS7RO445O7z4GEUELN7ZcXePV1Dt6GMn184M4FHLScb7tk6EgA+xM9NybvnPM+MDW8YHzj7qGgMalnNmD8cE/gXcZ7XmSSy+Z/7vZcImGL2n1mk3NBCV1p26CocoEydH9ZzhWBVfPjE5Wlp13RvHZXn4fTsnSuYgvGZZun+OcVmxZUrFaoC/Mmk49t+j55/qDXHI3sa8JuzUQRqCaRN/4aY5nnLsYGD7USumo1K00nI9UowtzrWM2j3f5L6FePFCYl3mdg+kppHlkhbxrIXWDb6+9YZFPVRf21vwqqcJ8mES07aBFmG1NqKsZXW91Tnt3FMADoPTnS0G+vWFGQc1y9jOvXdrJUNwnH7Mfc+ddj+KNwUhKkKV92hLpRGWp9rwa8VBHjMW1uh/bnMPwJhuM+pmF8wUWwme7mo6/3dCP5HJHCZYdoZ48Hy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a reproducer for a race where a failing UFFDIO_COPY into a
MAP_SHARED | MAP_NORESERVE hugetlb mapping drops the reservation taken
by a concurrent mmap(MAP_SHARED) of the same file.

One thread issues UFFDIO_COPY from a PROT_NONE source, so both copy
attempts fail with -EFAULT. Another thread mmap()s the same file. If the
mmap()'s reservation is lost, HugePages_Rsvd stays at its starting value
instead of rising by one while the mapping exists and the page is
unpopulated. The test checks for that over many iterations.

It needs at least two free hugepages and skips if userfaultfd or
hugetlb support for it is missing.

Signed-off-by: tom <tom.fw8687@gmail.com>
---
 tools/testing/selftests/mm/Makefile           |   1 +
 .../selftests/mm/hugetlb_uffd_resv_race.c     | 188 ++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh     |   1 +
 3 files changed, 190 insertions(+)
 create mode 100644 tools/testing/selftests/mm/hugetlb_uffd_resv_race.c

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 675ec57d47de..b44c8e738c1d 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -100,6 +100,7 @@ TEST_GEN_FILES += ksm_functional_tests
 TEST_GEN_FILES += mdwe_test
 TEST_GEN_FILES += hugetlb_fault_after_madv
 TEST_GEN_FILES += hugetlb_madv_vs_map
+TEST_GEN_FILES += hugetlb_uffd_resv_race
 TEST_GEN_FILES += hugetlb_dio
 TEST_GEN_FILES += droppable
 TEST_GEN_FILES += guard-regions
diff --git a/tools/testing/selftests/mm/hugetlb_uffd_resv_race.c b/tools/testing/selftests/mm/hugetlb_uffd_resv_race.c
new file mode 100644
index 000000000000..175d4cdfaa8b
--- /dev/null
+++ b/tools/testing/selftests/mm/hugetlb_uffd_resv_race.c
@@ -0,0 +1,188 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Reproducer for: mm/hugetlb: race with hugetlb_reserve_pages() drops
+ * reservation.
+ *
+ * Thread A: UFFDIO_COPY into a MAP_SHARED | MAP_NORESERVE hugetlbfs mapping
+ *           from a PROT_NONE source. copy_folio_from_user() fails under the
+ *           fault mutex, so alloc_hugetlb_folio() has already added idx 0 to
+ *           the inode's resv_map and restore_reserve_on_error() then calls
+ *           vma_del_reservation(). The slow-path copy fails as well, so the
+ *           ioctl returns -EFAULT and idx 0 is never populated.
+ * Thread B: mmap(MAP_SHARED) of the same file, which runs
+ *           hugetlb_reserve_pages() under inode_lock() only.
+ *
+ * Detection: if B's region_chg() sees A's temporary resv_map entry, B takes
+ * no reservation, and A then deletes the entry. B's mapping is left without a
+ * reservation for idx 0. So while B's mapping exists and idx 0 has no page,
+ * HugePages_Rsvd must be exactly one above its starting value.
+ *
+ * Needs: free hugepages (>= 2), and permission for userfaultfd
+ * (UFFD_USER_MODE_ONLY is used, so vm.unprivileged_userfaultfd=0 is fine).
+ *
+ * Run: ./hugetlb_uffd_resv_race [iterations]
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/userfaultfd.h>
+#include <pthread.h>
+#include <sched.h>
+#include <stdatomic.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+#include "kselftest.h"
+
+#define TEST_NAME "hugetlb reservation kept across UFFDIO_COPY vs mmap race"
+
+#ifndef MFD_HUGETLB
+#define MFD_HUGETLB 0x0004U
+#endif
+#ifndef UFFD_USER_MODE_ONLY
+#define UFFD_USER_MODE_ONLY 1
+#endif
+
+static size_t hpsz;
+static int memfd;
+static atomic_int go;
+static atomic_int done;
+static void *map_b;
+static unsigned int spin_b;
+
+static long read_meminfo(const char *key)
+{
+	char line[256];
+	long val = -1;
+	size_t klen = strlen(key);
+	FILE *f = fopen("/proc/meminfo", "r");
+
+	if (!f)
+		return -1;
+	while (fgets(line, sizeof(line), f)) {
+		if (!strncmp(line, key, klen) && line[klen] == ':') {
+			val = atol(line + klen + 1);
+			break;
+		}
+	}
+	fclose(f);
+	return val;
+}
+
+/* Thread B: the racing mmap(MAP_SHARED) that reserves idx 0. */
+static void *thread_b(void *arg)
+{
+	(void)arg;
+	while (!atomic_load_explicit(&go, memory_order_acquire))
+		;
+	for (unsigned int i = 0; i < spin_b; i++)
+		asm volatile("" ::: "memory");
+	map_b = mmap(NULL, hpsz, PROT_READ | PROT_WRITE, MAP_SHARED, memfd, 0);
+	atomic_store_explicit(&done, 1, memory_order_release);
+	return NULL;
+}
+
+/*
+ * Exits through ksft_exit_*() on setup errors. Returns false if B's
+ * mapping ended up without its reservation.
+ */
+static bool one_iteration(long base_rsvd, long *rsvd)
+{
+	struct uffdio_api api = { .api = UFFD_API };
+	struct uffdio_register reg = { .mode = UFFDIO_REGISTER_MODE_MISSING };
+	struct uffdio_copy copy = { 0 };
+	pthread_t tid;
+	bool ok = true;
+	void *dst, *src;
+	int uffd;
+
+	memfd = memfd_create("resv_race", MFD_HUGETLB);
+	if (memfd < 0)
+		ksft_exit_fail_perror("memfd_create(MFD_HUGETLB)");
+
+	dst = mmap(NULL, hpsz, PROT_READ | PROT_WRITE,
+		   MAP_SHARED | MAP_NORESERVE, memfd, 0);
+	/* PROT_NONE, so both copy_folio_from_user() attempts fail. */
+	src = mmap(NULL, hpsz, PROT_NONE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (dst == MAP_FAILED || src == MAP_FAILED)
+		ksft_exit_fail_perror("mmap");
+
+	uffd = syscall(SYS_userfaultfd, O_CLOEXEC | UFFD_USER_MODE_ONLY);
+	if (uffd < 0)
+		ksft_exit_skip("userfaultfd not available: %s\n",
+			       strerror(errno));
+	if (ioctl(uffd, UFFDIO_API, &api))
+		ksft_exit_fail_perror("UFFDIO_API");
+	reg.range.start = (unsigned long)dst;
+	reg.range.len = hpsz;
+	if (ioctl(uffd, UFFDIO_REGISTER, &reg)) {
+		if (errno == EINVAL)
+			ksft_exit_skip("userfaultfd does not support hugetlb\n");
+		ksft_exit_fail_perror("UFFDIO_REGISTER");
+	}
+
+	atomic_store(&go, 0);
+	atomic_store(&done, 0);
+	map_b = MAP_FAILED;
+	spin_b = rand() % 4000;
+	if (pthread_create(&tid, NULL, thread_b, NULL))
+		ksft_exit_fail_msg("pthread_create failed\n");
+
+	copy.dst = (unsigned long)dst;
+	copy.src = (unsigned long)src;
+	copy.len = hpsz;
+	atomic_store_explicit(&go, 1, memory_order_release);
+	if (!ioctl(uffd, UFFDIO_COPY, &copy))
+		ksft_exit_fail_msg("UFFDIO_COPY from PROT_NONE source succeeded\n");
+	if (errno != EFAULT)
+		ksft_exit_fail_perror("UFFDIO_COPY");
+
+	pthread_join(tid, NULL);
+
+	if (map_b != MAP_FAILED) {
+		*rsvd = read_meminfo("HugePages_Rsvd");
+		ok = *rsvd == base_rsvd + 1;
+		munmap(map_b, hpsz);
+	}
+	close(uffd);
+	munmap(dst, hpsz);
+	munmap(src, hpsz);
+	close(memfd);
+	return ok;
+}
+
+int main(int argc, char **argv)
+{
+	long iters = argc > 1 ? atol(argv[1]) : 100000;
+	long base_rsvd, rsvd, free_pages;
+
+	ksft_print_header();
+
+	hpsz = read_meminfo("Hugepagesize") * 1024;
+	free_pages = read_meminfo("HugePages_Free");
+	base_rsvd = read_meminfo("HugePages_Rsvd");
+	if (!hpsz || free_pages < 2)
+		ksft_exit_skip("need >= 2 free hugepages (Hugepagesize=%zu, free=%ld)\n",
+			       hpsz, free_pages);
+
+	ksft_set_plan(1);
+	srand(getpid());
+
+	for (long i = 0; i < iters; i++) {
+		if (!one_iteration(base_rsvd, &rsvd)) {
+			ksft_print_msg("iteration %ld: HugePages_Rsvd %ld, expected %ld\n",
+				       i, rsvd, base_rsvd + 1);
+			ksft_test_result_fail("%s\n", TEST_NAME);
+			ksft_finished();
+		}
+	}
+
+	ksft_print_msg("reservation kept in all %ld iterations\n", iters);
+	ksft_test_result_pass("%s\n", TEST_NAME);
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
index 973cb715b326..e458b254e622 100755
--- a/tools/testing/selftests/mm/run_vmtests.sh
+++ b/tools/testing/selftests/mm/run_vmtests.sh
@@ -275,6 +275,7 @@ CATEGORY="hugetlb" run_test ./hugetlb-madvise
 CATEGORY="hugetlb" run_test ./hugetlb_dio
 CATEGORY="hugetlb" run_test ./hugetlb_fault_after_madv
 CATEGORY="hugetlb" run_test ./hugetlb_madv_vs_map
+CATEGORY="hugetlb" run_test ./hugetlb_uffd_resv_race
 
 if test_selected "hugetlb"; then
 	echo "NOTE: These hugetlb tests provide minimal coverage.  Use"	  | tap_prefix
-- 
2.34.1


