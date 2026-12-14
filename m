Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1B29606A68D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lnMb6gRo
Received: by kanga.kvack.org (Postfix)
	id E51996B05BE; Mon, 14 Dec 2026 05:43:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E29E96B05BF; Mon, 14 Dec 2026 05:43:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D65A46B05C0; Mon, 14 Dec 2026 05:43:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B2C5A6B05BE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:43:18 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0DA18C0302
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:43:18 +0000 (UTC)
X-FDA: 85542251676.28.4619E43
Received: from mta0.migadu.com (out-191.mta0.migadu.com [91.218.175.191])
	by imf22.hostedemail.com (Postfix) with ESMTP id 1733CC000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:43:15 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=lnMb6gRo;
	spf=pass (imf22.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.191 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797244996;
	b=hOv42HGVKOlThyB67GlJ4/klDZw2u6X8jO/pYR+sH9klczVKpi9JhItCxElWHzdfPeaJB/
	1jHCT0XZZddPRkhV9ftB2de3p8P2pdhiXrWnXkqHyNrKMgn6d+SXRrwkO2mIqJLAbzdghV
	iIqh7it1uDA+f0UtPM5+odBF80loXV4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797244996;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OCGs1sPeJMBDQSVKs5NvAhsj6nQjDmXCAggUxOrG3lw=;
	b=jo4S703LN8C9tvfZMUnZsQq5JZVeu3KQn18ReaIZwJJ2OKhNXi9sJRCyqNtzsLYgBhQZHb
	JtitOPrTe2ZJn5NlkR5B9ciWvdfeoTSFML4pS+S724yBLIIUgAhC+CYRtwX0/6G8H9FrH0
	KbefFPaR5PghkNNCTOsnmdCoR2s2Btc=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=lnMb6gRo;
	spf=pass (imf22.hostedemail.com: domain of xu.xin@linux.dev designates 91.218.175.191 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=eCAaedC68y0eg84T75+oO5HU1eiAAVywQlddZdkF7+4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244994; v=1; x=1797849794;
 b=lnMb6gRon5GNLl1i6dp4jYUqgvjtqULTSg+iyJeJnJFf34XSWjMC1ko6i9iDInlVJqKdQoBd
 xgppkIY319YKE5SrMfHP/dd+EkoYtoLH2qt+OQoiAxn1jnzpGQSPOLGoBrKCgm5qN3Jioq3DiB0
 0jUJ5aQXAmnSlyFO8uAzC1XM=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 2c9a850e2f39a90c;
	Mon, 14 Dec 2026 10:43:14 +0000
X-Mizu-Trace-ID: 2c9a850e2f39a90c
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: chengming.zhou@linux.dev,
	david@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH v3 6/6] selftests/ksm: add test for only_merge_zero_pages
Date: Mon, 14 Dec 2026 18:43:06 +0800
Message-Id: <20261214104306.403988-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214103817.402352-1-xu.xin@linux.dev>
References: <20261214103817.402352-1-xu.xin@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1733CC000B
X-Stat-Signature: pwznu1h4rmqgeinkhfiqrzigyaydbr4o
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797244995-918527
X-HE-Meta: U2FsdGVkX1/6cEKz72fLY/ElQpU1iwaphiJ1eIlV/1r+riwYOFK3wN+mkitbHdIinxvK5AwQvc0Ey5d/wp6+MUFc5AX576dby2g22eBpKV56P2Pxrs6y8GjWAROfl1XIW4vabhNUc/EX9JebC2EbM7/E2zuvuAFQVwJuUSx9agxM7M6AQA7STXQfzfvkw/VmIngB5g+IaUlEzlkhEPtM0KQv1hoomPCQegM9gqBpp5A5noLE7hXM3VfAVK4kPHYfHEUadWcYVkxDiPBjdsnUXBvN9W67gRw4VpV4ibfl5vJIi7c92X6AcMCgeNbV/821MjO2Syx6129umRZFrd3a9Htw9c/OxnX9VWFIOz+o5VyHdp2IXzxGdlLY7adfy8Sc84NrdtPVvijAAi5auUTun9wFq1wKnsC6c9NZevTRCjko0spXJISt7wGpNB20YD6jQ6bVwjJTmJv6Iazl8BCg5quJGuyr4dLCzRyZtSabhCly4ZhOdc8PvBkY6q8PTnEJV9uTQEDHnTAYMKt4G3JLTFY0Ooq6Rd14OulNOiuZFU7stRYdwhMR3d6WUo0FHEwYx3bhPbShiYmO1zyMTg2DRv0Qpjcet/KnrYjC9d+WVWIond0pe3iAL6khgm4K2Q1ODzP9SsrFwaJUYNMNO5JVch5rynkzUq3qPEik+7pTWOBGRdMAaCSC8fqrW1FjfFjmMcCCgnrPHFF6fYFQGKsbS5CD73pGQ5+K3Ywjkg9CC7bS9jm/oclEav215WZpiCKldMiPvLAX19Bo1ppjJX8rHLStjpx+H2VTc6SLVlm3Piv3MRuRLICGZENwmW2l1oXEuq2MzLAZ1o8UXVVUNzV4ZLtpOpGJUTlKhMSw9rxe1o3Fxale7mm7kARNujA79/+jrmZR8mN+xxWpw/VzO1r8IL6S0y8Qx/mMkkqBmjSbNrybnIbgqQtClW2Jrou/juWRZ/utksmqU0Vyuw9btw8
 Hq7q0Zz8
 Vtm9VvooayU4bW9DqRK44ixoa/IarK23UR8AD851gk5D1hdXLxqQ8XLYFxkSBhlHHu4fcd3G4ikrwULWK7I5kF4pxfdBx6YeMaqQN8nk4VwsQ4c5H1TgPDBVr1rMKGypKTZ47hEK+0FtovmpHxa0yijIkR4Ykt1dxJTxvwDHNZEZ4wOMjMY6iJ6MAlcR6glQsyDUwJA6abg9QlJlTp6mhncY0UzvoU1e/lKbhKnqm8et0Attn57nb+EOFKrN+WRt5kswB3EPJZR+dsiVurG/euhmqElXh0BVFM/KlKw/jRAjVC8+E6t6vLxtfv77PYA1mnApBtO8QHvClNGQuAcDogqBHVXJ5mol+glooV1/EEn2QBmyEInnf2KKr4cX0fR3RIgEQ2C4T97Q94trfdRkYCQwtNtfCjzk8OTCaKYfZ7wHJy0xwzLsb+fMP0aqb/tOBTuxuqyPaDLyJlMJuGRDLt4HqGMbYcj3hCZk1i5SA98vglCc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

Add a test that enables only_merge_zero_pages (with use_zero_pages) and
verifies that ksmd merges only the zeroed pages with the kernel zero
page, leaving the data-bearing pages untouched.

The test maps 2 MiB, zeroes the whole range, then overwrites the first
half so that only the second half is a merge candidate. After a scan it
checks that ksm_zero_pages equals the number of zeroed pages while
ksm_merging_pages and ksm_rmap_items both stay at zero, confirming that
no rmap_item is allocated and no data page is merged.

Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
---
 .../selftests/mm/ksm_functional_tests.c       | 77 ++++++++++++++++++-
 1 file changed, 76 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index 1a4489972ce9..104405b369fd 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -816,6 +816,80 @@ static void test_merge_aged_pairs(void)
 		ksft_print_msg("Restoring smart_scan failed\n");
 }
 
+static void test_only_merge_zero_pages(void)
+{
+	const unsigned int size = 2 * MiB;
+	char *map;
+	long zero_pages, merging_pages, rmap_items;
+
+	ksft_print_msg("[RUN] %s\n", __func__);
+
+	if (ksm_get_self_stat("ksm_zero_pages") < 0) {
+		ksft_test_result_skip("accessing \"/proc/self/ksm_stat\" failed\n");
+		return;
+	}
+
+	if (ksm_use_zero_pages() < 0) {
+		ksft_test_result_skip("write \"/sys/kernel/mm/ksm/use_zero_pages\" failed\n");
+		return;
+	}
+	if (write_sysfs("/sys/kernel/mm/ksm/only_merge_zero_pages", 1)) {
+		ksft_test_result_skip("write \"/sys/kernel/mm/ksm/only_merge_zero_pages\" failed\n");
+		return;
+	}
+
+	/* Stabilize accounting by disabling KSM completely. */
+	if (ksm_stop() < 0) {
+		ksft_test_result_fail("Disabling (unmerging) KSM failed\n");
+		goto restore;
+	}
+
+	map = mmap(NULL, size, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANON, -1, 0);
+	if (map == MAP_FAILED) {
+		ksft_test_result_fail("mmap() failed\n");
+		goto restore;
+	}
+
+	/* Don't use THP. Ignore if THP are not around on a kernel. */
+	if (madvise(map, size, MADV_NOHUGEPAGE) && errno != EINVAL) {
+		ksft_test_result_fail("MADV_NOHUGEPAGE failed\n");
+		goto unmap;
+	}
+
+	/*
+	 * Fault in all pages, then make the first half non-zero so that only
+	 * the second (zeroed) half is a merge candidate.
+	 */
+	memset(map, 0, size);
+	memset(map, 0xcf, size / 2);
+
+	if (madvise(map, size, MADV_MERGEABLE)) {
+		ksft_test_result_fail("MADV_MERGEABLE failed\n");
+		goto unmap;
+	}
+
+	if (ksm_start() < 0) {
+		ksft_test_result_fail("Running KSM failed\n");
+		goto unmap;
+	}
+
+	zero_pages = ksm_get_self_stat("ksm_zero_pages");
+	merging_pages = ksm_get_self_stat("ksm_merging_pages");
+	rmap_items = ksm_get_self_stat("ksm_rmap_items");
+
+	ksft_test_result(zero_pages == size / 2 / pagesize &&
+			 merging_pages == 0 &&
+			 rmap_items == 0,
+			 "only_merge_zero_pages merges only zero pages\n");
+
+unmap:
+	ksm_stop();
+	munmap(map, size);
+restore:
+	write_sysfs("/sys/kernel/mm/ksm/only_merge_zero_pages", 0);
+}
+
 static void init_global_file_handles(void)
 {
 	mem_fd = open("/proc/self/mem", O_RDWR);
@@ -841,7 +915,7 @@ static void init_global_file_handles(void)
 
 int main(int argc, char **argv)
 {
-	unsigned int tests = 10;
+	unsigned int tests = 11;
 	int err;
 
 	if (argc > 1 && !strcmp(argv[1], FORK_EXEC_CHILD_PRG_NAME)) {
@@ -875,6 +949,7 @@ int main(int argc, char **argv)
 	test_prctl_unmerge();
 	test_fork_ksm_counters();
 	test_merge_aged_pairs();
+	test_only_merge_zero_pages();
 
 	err = ksft_get_fail_cnt();
 	if (err)
-- 
2.34.1


