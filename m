Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D612A606A6A3
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c0GxVQO9
Received: by kanga.kvack.org (Postfix)
	id 7F82F6B05B6; Wed,  9 Dec 2026 13:33:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CF7F6B05B7; Wed,  9 Dec 2026 13:33:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6BDA86B05B8; Wed,  9 Dec 2026 13:33:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 30BE36B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:33:03 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C1EFB1604D3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:02 +0000 (UTC)
X-FDA: 85525291404.28.7B36C40
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf18.hostedemail.com (Postfix) with ESMTP id D91091C000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:33:00 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=c0GxVQO9;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf18.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796841181;
	b=X6fzd5qsaPUyHuBIOcLXNKTK+LN9qW1E4SjP1SD/1W1RUFmqL2oA4IFGUxwi2LSh4OStVn
	NpqmtMzrfCleEyCFXtduzHn/gEbPlAkSkjv2ZhSFNabBqMNIOI8407yUI2JiVWRs2LYUCS
	xWmjzIi5YUM+IUmwah0ZfdPM8h9zb1E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796841181;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nfWRaT8scukiz+jdOtMuWYF1ybCpUqndd/wXi0Mwce4=;
	b=JfrQlnGCCVbO8QPUM8iSGzEstRCuci+VEdHzHztvJO3L+4nW7kCethKuT6B02nnnMcPHTC
	rgjeXS3faNWoi23A0lDTmIbQ2myF7PzXQ8XorqpWll0/559a5uQNTLhewwOqJnBejflHtB
	ouUk74b9xlJ2YdvxnMI9deNCjyueT28=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=c0GxVQO9;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf18.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=nfWRaT8scukiz+jdOtMuWYF1ybCpUqndd/wXi0Mwce4=; b=c0GxVQO9FEUV4/g/FvP3CMhQmO
	F6eg8uQe622xpvcmc/AVLVoi2G6wMYWJO4lkCcrLjufO+WKKxTrxAq1/LjYwj/Bh0gQoZTF6Xiwzw
	5TbLgQ8ASYYOxXs+opOR8hleklQwC+Zpjf/AOzxliQ1WVFqoXJrGNgE/eJRhdxHFx16zFih7kO5+n
	zJNwgk7OimqRoYIJ04jel5EqcT91mM3PyhMT5YpV2r9Ih9nEiMWDUD7SwdMtg5LOvTjfOO3FIm1o6
	kuGa+etV8Cv28uQLEnFj5ANWnmKWm0mKOu8Y3P2g/G5gdGFAarqgl1jS1I6eTrPku6RdK0u/s4Y8Q
	sKDNByAA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMTI-0000000CyJk-1nF9;
	Wed, 09 Dec 2026 18:32:56 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Hirotaka Yamagata <hiro@pisnp.net>
Cc: ljs@kernel.org,
	david@kernel.org,
	akpm@linux-foundation.org,
	linux-api@vger.kernel.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	arnd@arndb.de,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	cgroups@vger.kernel.org,
	jstultz@google.com,
	minchan@kernel.org,
	raging@google.com,
	ishitatsuyuki@google.com,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [RFC PATCH 2/5] selftests/mm: add a test for MADV_UNFREE
Date: Wed,  9 Dec 2026 13:32:25 -0500
Message-ID: <20261209183228.1312235-3-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209183228.1312235-1-liam@infradead.org>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 3n1yubddhaofr8rod9uqaz51doutsiwu
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D91091C000F
X-HE-Tag: 1796841180-136257
X-HE-Meta: U2FsdGVkX1+GypmktC7jh9ttI9Sz3ofH24yeYV0wx4WVLDtL989miPiB3dVMtPtGzf6KQ4vYCfQaJiDi9dDhPMLnadD0jlHdlvSGVplbu0ZEWbZn5l1gLSUWuEtRzw/DvpBa48olC0cvLkXOMH9Kd7cHWxyuYjP1fzyVXNwmpA6LRV9qqVb7ED3Phq/19S4muP6J/UH0LENuPVDkKrRR2jTEACvTulYJdlThvUxnk9NXIPoD8O080q8rue5XxUp9ks2L/3g/H8sJ1bUT4aqHye77sH1cPXMZVhSP0nAHT6ncaRaiWA66p0VFP5l1SVM3L7ELhLf0mzVBlMyERbu/cozdu2QFNF/qRCTwH2hr2Q+ejvb9JGyWkRbbxmbD9aqm9n6az/gaW+RR04JItS7kxRPAk232Ud0FUOYDXLdOE3OyP6l2ZTpIJbIxsE5QeXOitoBVI9b1DcwvAUk/8nE4h3yeCz5Ul0a1+oMk4QnOybjsTtBlqtg/1A3PX5BiElTjbDqL5bx15JdePY3Hr/G2CXeSylZ/kpQHRP8Xe2ZWQsSnTUTB1CIyKHphXMSjLwXTWGkJCiZYZlRr5Lttea/TMDWih5T0ki0OrBckhSyc+btBqkQybD7+LSw6gEXvqj0Y49uRQ5lcBHZafjJgHVhkR6HIYzLPmHyg0QkcTsuyqYoBLPBc9W/pUrCRt2uJNSqvKsMe1OpNAtcVrxe887FXfa23G9pNRYEyoeB6Ra0ATQjF6E0LF1QB+DnE3gZbon+9QkaB2q22aNocYYVInACuzp9LVLpZF33K2QbLqXfZjCx/x7GTcrqAwG97CIQBbE2OBysLXv3NGvqQzCVifRakS83RhqL/lW+QlM17gdcjwTuK7zhmfwaDCOiaSd+FusnguJMcS7shW/JUkdlH5aGQIZpn+2mKk+ZWzBYlB0lEISIie5kO683AAQvQr/xZgrIjFAazuBU9FSZInDEGvoh
 RhX2XdAH
 U0/IeLdiLdlUok/oHx7Ff6XPnKpjjXFy2jdgiMXmbS5/Jw4sNWqMyQUg6Pkkmn91LkAzKwjpriDdOjMdG73tgLu1pxn+xVF6hFyTqc59mubWNWxOjg/Y0/OSJrjfLwn58ka4/x/K7ll6Gu9Wxq1GrwYzpCTBQBz+bDzBYnPuxRsAWD98ot0QIy4k1It7J+pL5JJXiURWuRkn6Lz65Kr5cAhyPrKAVbAuUaktlNWkCt/hrnkLYa3ThPQs/0NlQKHCe/yit/0Bj6HS9N+lHIRqbYmCzQ/90ZzcieWaY3x8oFxpxOv6MorcZwCGswVHfNeW6ydYQU3u2FlCDBCTm2Z6cJSovWaCFtbW+im3U9CeQCv+LY1BywDBAkKMg8jaq2kR2Huyrn6Nh3nK09KwHh2QFTKsLZFxJhD7ecgTvdqijIi0FOOx7jCKIQIUcFJ1dnNGVVJDNXWXWuEg6fZYjWsWAyfI8QLuTgfTfJQ0tbtvP/nsQawQiyFBChpThNw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test that MADV_UNFREE keeps pages through MADV_PAGEOUT for small pages
and PMD mapped huge pages, that pages already freed stay freed, and that
shmem and droppable vmas are refused.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/selftests/mm/Makefile           |   2 +
 .../testing/selftests/mm/ksft_madv_unfree.sh  |   4 +
 tools/testing/selftests/mm/madv_unfree.c      | 303 ++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh     |   5 +
 4 files changed, 314 insertions(+)
 create mode 100755 tools/testing/selftests/mm/ksft_madv_unfree.sh
 create mode 100644 tools/testing/selftests/mm/madv_unfree.c

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 675ec57d47dec..383b15a14d440 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -70,6 +70,7 @@ TEST_GEN_FILES += hugetlb-soft-offline
 TEST_GEN_FILES += khugepaged
 TEST_GEN_FILES += madv_cold_pageout
 TEST_GEN_FILES += madv_populate
+TEST_GEN_FILES += madv_unfree
 TEST_GEN_FILES += map_fixed_noreplace
 TEST_GEN_FILES += map_populate
 ifneq (,$(filter $(ARCH),arm64 riscv riscv64 x86 x86_64 loongarch32 loongarch64))
@@ -158,6 +159,7 @@ TEST_PROGS += ksft_ksm_numa.sh
 TEST_PROGS += ksft_madv_cold_pageout.sh
 TEST_PROGS += ksft_madv_guard.sh
 TEST_PROGS += ksft_madv_populate.sh
+TEST_PROGS += ksft_madv_unfree.sh
 TEST_PROGS += ksft_memfd_secret.sh
 TEST_PROGS += ksft_memory_failure.sh
 TEST_PROGS += ksft_migration.sh
diff --git a/tools/testing/selftests/mm/ksft_madv_unfree.sh b/tools/testing/selftests/mm/ksft_madv_unfree.sh
new file mode 100755
index 0000000000000..64f8648ea0406
--- /dev/null
+++ b/tools/testing/selftests/mm/ksft_madv_unfree.sh
@@ -0,0 +1,4 @@
+#!/bin/sh -e
+# SPDX-License-Identifier: GPL-2.0
+
+./run_vmtests.sh -t madv_unfree
diff --git a/tools/testing/selftests/mm/madv_unfree.c b/tools/testing/selftests/mm/madv_unfree.c
new file mode 100644
index 0000000000000..a9aa2cbd0235e
--- /dev/null
+++ b/tools/testing/selftests/mm/madv_unfree.c
@@ -0,0 +1,303 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MADV_UNFREE: keep what is left of a range given up with MADV_FREE.
+ *
+ * MADV_PAGEOUT stands in for memory pressure: it has reclaim look at exactly
+ * the pages of the range, and reclaim frees a lazyfree page where it would
+ * write any other anonymous page to swap.
+ */
+
+#define _GNU_SOURCE
+#include "kselftest_harness.h"
+#include <asm-generic/mman.h> /* Force the import of the tools version. */
+#include <errno.h>
+#include <sched.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <linux/mman.h>
+#include <unistd.h>
+#include "vm_util.h"
+
+#ifndef MADV_UNFREE
+#define MADV_UNFREE 7
+#endif
+
+#define FILL 0xa5
+
+static size_t page_size;
+
+static void fill(char *p, size_t len)
+{
+	size_t i;
+
+	memset(p, FILL, len);
+	for (i = 0; i < len / page_size; i++)
+		*(uint64_t *)(p + i * page_size) = i + 1;
+}
+
+static bool page_intact(const char *p, size_t i)
+{
+	const char *page = p + i * page_size;
+
+	return *(const uint64_t *)page == i + 1 &&
+	       (unsigned char)page[page_size - 1] == FILL;
+}
+
+static bool page_zero(const char *p, size_t i)
+{
+	const char *page = p + i * page_size;
+
+	return *(const uint64_t *)page == 0 && page[page_size - 1] == 0;
+}
+
+static size_t count_intact(const char *p, size_t len)
+{
+	size_t i, n = 0;
+
+	for (i = 0; i < len / page_size; i++)
+		n += page_intact(p, i);
+	return n;
+}
+
+static size_t count_zero(const char *p, size_t len)
+{
+	size_t i, n = 0;
+
+	for (i = 0; i < len / page_size; i++)
+		n += page_zero(p, i);
+	return n;
+}
+
+/*
+ * A speculative reference can keep a page from being freed for a moment, so
+ * try for a while, as droppable.c does.
+ */
+static bool pageout_until_zero(char *p, size_t len)
+{
+	int tries;
+
+	for (tries = 0; tries < 10; tries++) {
+		if (madvise(p, len, MADV_PAGEOUT))
+			return false;
+		if (count_zero(p, len) == len / page_size)
+			return true;
+		sleep(1);
+	}
+	return false;
+}
+
+static unsigned long lazyfree_kb(void)
+{
+	unsigned long kb = 0;
+	char line[128];
+	FILE *f;
+
+	f = fopen("/proc/self/smaps_rollup", "r");
+	if (!f)
+		return 0;
+	while (fgets(line, sizeof(line), f))
+		if (sscanf(line, "LazyFree: %lu kB", &kb) == 1)
+			break;
+	fclose(f);
+	return kb;
+}
+
+FIXTURE(unfree)
+{
+	char *area;	/* what was mapped */
+	size_t area_len;
+	char *p;	/* the part the tests use, aligned to its own size */
+	size_t len;
+};
+
+FIXTURE_VARIANT(unfree)
+{
+	bool thp;
+};
+
+FIXTURE_VARIANT_ADD(unfree, small_pages)
+{
+	.thp = false,
+};
+
+FIXTURE_VARIANT_ADD(unfree, huge_pmd)
+{
+	.thp = true,
+};
+
+FIXTURE_SETUP(unfree)
+{
+	cpu_set_t one;
+	int cpu;
+
+	page_size = getpagesize();
+
+	/*
+	 * MADV_FREE moves pages to the lazyfree state through a per-CPU batch
+	 * that later calls drain on the CPU they run on. Stay on one CPU so
+	 * that the tests know which state they are looking at.
+	 */
+	cpu = sched_getcpu();
+	if (cpu >= 0) {
+		CPU_ZERO(&one);
+		CPU_SET(cpu, &one);
+		sched_setaffinity(0, sizeof(one), &one);
+	}
+
+	self->len = read_pmd_pagesize();
+	if (!self->len)
+		self->len = 2UL << 20;
+	self->area_len = 2 * self->len;
+	self->area = mmap(NULL, self->area_len, PROT_READ | PROT_WRITE,
+			  MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	ASSERT_NE(self->area, MAP_FAILED);
+	self->p = (char *)(((uintptr_t)self->area + self->len - 1) &
+			   ~(self->len - 1));
+
+	if (madvise(self->p, self->len, MADV_UNFREE)) {
+		ASSERT_EQ(errno, EINVAL);
+		SKIP(return, "MADV_UNFREE is not supported");
+	}
+
+	if (variant->thp) {
+		if (madvise(self->p, self->len, MADV_HUGEPAGE))
+			SKIP(return, "MADV_HUGEPAGE is not supported");
+		fill(self->p, self->len);
+		if (!check_huge_anon(self->p, self->len, 1, self->len))
+			SKIP(return, "no huge page was given");
+	} else {
+		madvise(self->p, self->len, MADV_NOHUGEPAGE);
+		fill(self->p, self->len);
+	}
+
+	/* Does MADV_PAGEOUT free lazyfree pages here at all? */
+	ASSERT_EQ(madvise(self->p, self->len, MADV_FREE), 0);
+	if (!pageout_until_zero(self->p, self->len))
+		SKIP(return, "MADV_PAGEOUT does not free MADV_FREE pages here");
+
+	/*
+	 * Looking at the freed pages mapped the zero page. Unmap it, so that
+	 * filling the range again can be given a huge page again.
+	 */
+	ASSERT_EQ(madvise(self->p, self->len, MADV_DONTNEED), 0);
+	fill(self->p, self->len);
+	if (variant->thp && !check_huge_anon(self->p, self->len, 1, self->len))
+		SKIP(return, "no huge page was given the second time");
+}
+
+FIXTURE_TEARDOWN(unfree)
+{
+	munmap(self->area, self->area_len);
+}
+
+/* The pages were only queued for the lazyfree state when MADV_UNFREE ran. */
+TEST_F(unfree, kept_when_free_was_still_queued)
+{
+	int i;
+
+	ASSERT_EQ(madvise(self->p, self->len, MADV_FREE), 0);
+	ASSERT_EQ(madvise(self->p, self->len, MADV_UNFREE), 0);
+
+	for (i = 0; i < 3; i++)
+		ASSERT_EQ(madvise(self->p, self->len, MADV_PAGEOUT), 0);
+
+	ASSERT_EQ(count_intact(self->p, self->len), self->len / page_size);
+}
+
+/* The pages were lazyfree already: smaps says so before, and not after. */
+TEST_F(unfree, kept_when_already_lazyfree)
+{
+	unsigned long before, freed;
+	int i;
+
+	before = lazyfree_kb();
+	ASSERT_EQ(madvise(self->p, self->len, MADV_FREE), 0);
+	/* The second call starts by draining what the first one queued. */
+	ASSERT_EQ(madvise(self->p, self->len, MADV_FREE), 0);
+	freed = lazyfree_kb();
+	if (freed != before + self->len / 1024)
+		SKIP(return, "the pages did not all turn lazyfree (%lu kB of %zu)",
+		     freed - before, self->len / 1024);
+
+	ASSERT_EQ(madvise(self->p, self->len, MADV_UNFREE), 0);
+	ASSERT_EQ(lazyfree_kb(), before);
+
+	for (i = 0; i < 3; i++)
+		ASSERT_EQ(madvise(self->p, self->len, MADV_PAGEOUT), 0);
+
+	ASSERT_EQ(count_intact(self->p, self->len), self->len / page_size);
+
+	/* And it can be given up again. */
+	ASSERT_EQ(madvise(self->p, self->len, MADV_FREE), 0);
+	ASSERT_TRUE(pageout_until_zero(self->p, self->len));
+}
+
+/* Only the half that was taken back is kept. */
+TEST_F(unfree, half)
+{
+	size_t half = self->len / 2;
+
+	if (variant->thp)
+		SKIP(return, "one huge page is kept or freed as a whole");
+
+	ASSERT_EQ(madvise(self->p, self->len, MADV_FREE), 0);
+	ASSERT_EQ(madvise(self->p, half, MADV_UNFREE), 0);
+
+	ASSERT_TRUE(pageout_until_zero(self->p + half, half));
+	ASSERT_EQ(count_intact(self->p, half), half / page_size);
+}
+
+/* What reclaim already freed is not brought back, and is usable again. */
+TEST_F(unfree, freed_pages_stay_freed)
+{
+	ASSERT_EQ(madvise(self->p, self->len, MADV_FREE), 0);
+	ASSERT_TRUE(pageout_until_zero(self->p, self->len));
+
+	ASSERT_EQ(madvise(self->p, self->len, MADV_UNFREE), 0);
+	ASSERT_EQ(count_zero(self->p, self->len), self->len / page_size);
+
+	fill(self->p, self->len);
+	ASSERT_EQ(count_intact(self->p, self->len), self->len / page_size);
+}
+
+TEST(refused)
+{
+	size_t len = 16 * getpagesize();
+	char *p;
+
+	p = mmap(NULL, len, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS,
+		 -1, 0);
+	ASSERT_NE(p, MAP_FAILED);
+	if (madvise(p, len, MADV_UNFREE)) {
+		ASSERT_EQ(errno, EINVAL);
+		SKIP(return, "MADV_UNFREE is not supported");
+	}
+
+	/* Nothing mapped. */
+	ASSERT_EQ(munmap(p, len), 0);
+	ASSERT_EQ(madvise(p, len, MADV_UNFREE), -1);
+	ASSERT_EQ(errno, ENOMEM);
+
+	/* Not anonymous memory in the kernel's sense: it is shmem. */
+	p = mmap(NULL, len, PROT_READ | PROT_WRITE, MAP_SHARED | MAP_ANONYMOUS,
+		 -1, 0);
+	ASSERT_NE(p, MAP_FAILED);
+	ASSERT_EQ(madvise(p, len, MADV_UNFREE), -1);
+	ASSERT_EQ(errno, EINVAL);
+	ASSERT_EQ(munmap(p, len), 0);
+
+	/* Droppable memory is freed whatever was written to it. */
+	p = mmap(NULL, len, PROT_READ | PROT_WRITE, MAP_ANONYMOUS | MAP_DROPPABLE,
+		 -1, 0);
+	if (p != MAP_FAILED) {
+		ASSERT_EQ(madvise(p, len, MADV_UNFREE), -1);
+		ASSERT_EQ(errno, EINVAL);
+		ASSERT_EQ(munmap(p, len), 0);
+	}
+}
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
index 973cb715b3266..46d5defbed229 100755
--- a/tools/testing/selftests/mm/run_vmtests.sh
+++ b/tools/testing/selftests/mm/run_vmtests.sh
@@ -53,6 +53,8 @@ separated by spaces:
 	test madvise(2) MADV_GUARD_INSTALL and MADV_GUARD_REMOVE options
 - madv_populate
 	test memadvise(2) MADV_POPULATE_{READ,WRITE} options
+- madv_unfree
+	test madvise(2) MADV_UNFREE
 - madv_cold_pageout
 	test madvise(2) MADV_COLD and MADV_PAGEOUT
 - memfd_secret
@@ -345,6 +347,9 @@ CATEGORY="madv_guard" run_test ./guard-regions
 # MADV_POPULATE_READ and MADV_POPULATE_WRITE tests
 CATEGORY="madv_populate" run_test ./madv_populate
 
+# MADV_UNFREE tests
+CATEGORY="madv_unfree" run_test ./madv_unfree
+
 # MADV_COLD and MADV_PAGEOUT tests
 CATEGORY="madv_cold_pageout" run_test ./madv_cold_pageout
 
-- 
2.47.3


