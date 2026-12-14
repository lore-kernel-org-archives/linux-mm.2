Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1381606A33A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Xbr9hveU
Received: by kanga.kvack.org (Postfix)
	id 52B276B05BC; Mon, 14 Dec 2026 05:43:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 501926B05BD; Mon, 14 Dec 2026 05:43:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4410B6B05BE; Mon, 14 Dec 2026 05:43:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0B5356B05BC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:43:03 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 871CD802EB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:43:03 +0000 (UTC)
X-FDA: 85542251046.22.E00FD27
Received: from mta1.migadu.com (out-220.mta1.migadu.com [95.215.58.220])
	by imf10.hostedemail.com (Postfix) with ESMTP id 7EA60C0002
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:43:01 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Xbr9hveU;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.220 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797244981;
	b=F0TSU52zsHhCMQygbyORvZv6crbjnBy8Kj97igiuFGTGEmtLsT4M8LJSHijMnjP3HYhfUV
	+m0zGXvFNROdIQ9ig4UOzL+zFTGIiZo2n977ReBs3qj9WWNGp8f8He/OV4XvKbF0zs/dfB
	FeWzwnOyDIiaPzyuK+l37Z6RDsFJlK8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797244981;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jyvVS2z1BDBXw3vwEGSHhly6/5M8m2x++WMQmsPc0rI=;
	b=0PNLFlQO5JAXT+GkKrLiqvqhtkbCdbV6Vojn6K54OUFg06zPZ47fE19hzzAf+cpUwSyFky
	hZxJsoXDrttans6MJxFZqLwlTj/tYIkQa7EltlrfMhI4qBq33bFtaNhSHP7HQTiyXtxFD2
	RnPU40dGdwBihmdh35UhlthUHOpybPc=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Xbr9hveU;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.220 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=pGojXbyrUtF+uNgbWJP2VTmEr/E4HlOrcaTAYxCbUOQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244979; v=1; x=1797849779;
 b=Xbr9hveUba92o9g3Yrausf+Adgo3LZzPw3874iWoRT8OAboQZQXjt0RQoRVoGcyLUeqMCZFN
 uaAVCtbe50RpOs5XBszrtLlALniIDj5bVuW/aVf7GQG11p4iCARPTCUgb74GX0P8Tt2DUieUJ+c
 LvWGoWG+0aZ7IqLXd45NvoQg=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id eb39892432482547;
	Mon, 14 Dec 2026 10:42:59 +0000
X-Mizu-Trace-ID: eb39892432482547
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: chengming.zhou@linux.dev,
	david@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH v3 5/6] selftests/ksm: consolidate ksm_stat readers into ksm_get_self_stat()
Date: Mon, 14 Dec 2026 18:42:49 +0800
Message-Id: <20261214104249.403873-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214103817.402352-1-xu.xin@linux.dev>
References: <20261214103817.402352-1-xu.xin@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ddx6trj6wyowjp147bf7gdny4ssfspax
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7EA60C0002
X-HE-Tag: 1797244981-457404
X-HE-Meta: U2FsdGVkX1/tfLGyjp4IaBYWaxSVyD342l2jTDR5QjKLUxaK190RfezW4RGa3LK4chBlb81TQavkghyHp8X2WEpl2lMtAIu/JG6NhAWm3lz6ePpj078IRofySLXc2nKpS3M1DzuTUPSf5SmwSZo1s+WCw3M2c445WQpLC0SGELaXFzxOQqa+KYiZAiy4XH2kt4CWqH0MouaOY7FsxfQfqc4Y6LvCSbKkkknwNLrHAxDQtAfqUjAlu0lw3vWfZarH03gjHClCBSVZqw18hYEsabk4F/HVc8Zr/mQbSUourbCwFsK72X6WmZuUN6UmeUChUlASmaTL6yInmwOM+KxG7aUGR274aZfPByBuyXICvr/c5mzCH9TZ7jbncAsRBqQWOTNeY5D6SFm8G2gXL9vsXIxe2exl5VVC2AdH92o3qJWhqs1cGjaL/g5P0C7osm6xjx+BFGSkDojW8gF4aqTLB8enOBO6Ono7ziATG7b9H7m74vYdqLy6dx8EKZ44MNWduaQoJ9p26sQiNLJFSYF4HZi0NXPJoWM1Ys7R5dfFjf2ZNULA/oEFh2t0rNrpjL/KiwpQzWXudbwsoWTKscowhAjuTYsDg98EAmbrJ+KjFST4W08CrdcfGKqWQtZkDUl4ciuZk6yljRmu3U8n126cHWA7RSdtH80GFi/0RB8gDKmfBlmTMCYhDNSGWueXK4HwK4kHBw+lU2SlmGEV7STUvnrh11XdaPmBZpEIWeY5oyeXxPRC0w7Wsk2uC37hTvZ3B8wYkIh3gHH56TI9bWqKFWVLzqUwqRO9POCkeO5IbBOJ23M2JJSEH7DzY0rvEYcaKz5VIgy7nh73IcWcBE13hiZ5D31qXdiKtDYCUoDxm60KXMwYJ4yW4Va179ePGp7oc5mzaTaqwf5ehk0w7MqUlp8ma/11lQBVR/42fv6G4Qaya2iNQa423jKm7laXvYIpQyia0Y2kfSTullxgDoj
 1sDI3/jq
 cITDU6yTSOB7NKr8LHfAZutYWNTbf8wUQQ/akoZ3RXb5QggzyDHjAQXx26lY/G0jgh48XDokQuB6ZVnwNHSebt432xmfBVXpNlh5QmBmzIgVhnD5n2gMDO5Eq7uDObanjPNta2JlZMFVqvcDxr+yp39/NS1OzERvTO7qttwiNcZm9Y119RUT+7iAvT0Jbt80xz+7sqzPAGSUN6hXzGOhHN5BKo9fHJdEUFjI5Iw9taUzNMrUzqN4NlB3fTAsWX8ZyxrMGN35P6yOnNxMzCAQ7wCYaieP4eDYjep5V4mHN/vj12WI1GAPQP9LFN71B5s3YoS7TQp+bE0iJHzCp+ze9inA89GgzeunTMEKsliB5/U4IXU3xMHw7I7nSWQntzlbcZm3MPD6tdiKzdBYPaldcf9DRyUPKFHx/gjokU9ymY+sQ3oJJ4y+j4IyWREmDmER5nSIMLqAt6gBWe2FCOIbi7/W3sl8oF57lwVuCjuvc1TilKdE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

ksm_get_self_zero_pages() and ksm_get_self_merging_pages() both read
per-mm KSM counters, but from two different places: the former parses
/proc/self/ksm_stat while the latter reads the separate
/proc/self/ksm_merging_pages file. All three counters (ksm_zero_pages,
ksm_merging_pages and ksm_rmap_items) are already reported together in
/proc/self/ksm_stat, so consolidate the two readers into a single
ksm_get_self_stat(key) that parses that one file.

The key is validated against the set of counters the selftest actually
uses, so a typo cannot silently read the wrong line.

No functional change intended.

Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
---
 .../selftests/mm/ksm_functional_tests.c       | 26 +++++-----
 tools/testing/selftests/mm/vm_util.c          | 48 ++++++++-----------
 tools/testing/selftests/mm/vm_util.h          |  3 +-
 3 files changed, 34 insertions(+), 43 deletions(-)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index b60b9af82959..1a4489972ce9 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -85,7 +85,7 @@ static char *__mmap_and_merge_range(char val, unsigned long size, int prot,
 		return err_map;
 	}
 
-	if (ksm_get_self_merging_pages() > 0) {
+	if (ksm_get_self_stat("ksm_merging_pages") > 0) {
 		ksft_print_msg("Still pages merged\n");
 		return err_map;
 	}
@@ -144,7 +144,7 @@ static char *__mmap_and_merge_range(char val, unsigned long size, int prot,
 	 * Check if anything was merged at all. Ignore the zero page that is
 	 * accounted differently (depending on kernel support).
 	 */
-	if (val && !ksm_get_self_merging_pages()) {
+	if (val && !ksm_get_self_stat("ksm_merging_pages")) {
 		ksft_print_msg("No pages got merged\n");
 		goto unmap;
 	}
@@ -204,7 +204,7 @@ static void test_unmerge_zero_pages(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
-	if (ksm_get_self_zero_pages() < 0) {
+	if (ksm_get_self_stat("ksm_zero_pages") < 0) {
 		ksft_test_result_skip("accessing \"/proc/self/ksm_stat\" failed\n");
 		return;
 	}
@@ -221,7 +221,7 @@ static void test_unmerge_zero_pages(void)
 
 	/* Check if ksm_zero_pages is updated correctly after KSM merging */
 	pages_expected = size / pagesize;
-	if (pages_expected != ksm_get_self_zero_pages()) {
+	if (pages_expected != ksm_get_self_stat("ksm_zero_pages")) {
 		ksft_test_result_fail("'ksm_zero_pages' updated after merging\n");
 		goto unmap;
 	}
@@ -234,7 +234,7 @@ static void test_unmerge_zero_pages(void)
 
 	/* Check if ksm_zero_pages is updated correctly after unmerging */
 	pages_expected /= 2;
-	if (pages_expected != ksm_get_self_zero_pages()) {
+	if (pages_expected != ksm_get_self_stat("ksm_zero_pages")) {
 		ksft_test_result_fail("'ksm_zero_pages' updated after unmerging\n");
 		goto unmap;
 	}
@@ -244,7 +244,7 @@ static void test_unmerge_zero_pages(void)
 		*((unsigned int *)&map[offs]) = offs;
 
 	/* Now we should have no zeropages remaining. */
-	if (ksm_get_self_zero_pages()) {
+	if (ksm_get_self_stat("ksm_zero_pages")) {
 		ksft_test_result_fail("'ksm_zero_pages' updated after write fault\n");
 		goto unmap;
 	}
@@ -683,8 +683,8 @@ static void test_fork_ksm_counters(void)
 	if (zero_map == MAP_FAILED)
 		goto unmap;
 
-	merging_pages = ksm_get_self_merging_pages();
-	zero_pages = ksm_get_self_zero_pages();
+	merging_pages = ksm_get_self_stat("ksm_merging_pages");
+	zero_pages = ksm_get_self_stat("ksm_zero_pages");
 	if (merging_pages < 0 || zero_pages < 0) {
 		ksft_test_result_skip("Reading KSM counters failed\n");
 		goto unmap;
@@ -702,8 +702,8 @@ static void test_fork_ksm_counters(void)
 
 	child_pid = fork();
 	if (!child_pid) {
-		merging_pages = ksm_get_self_merging_pages();
-		zero_pages = ksm_get_self_zero_pages();
+		merging_pages = ksm_get_self_stat("ksm_merging_pages");
+		zero_pages = ksm_get_self_stat("ksm_zero_pages");
 		exit(merging_pages != 0 || zero_pages != 0);
 	} else if (child_pid < 0) {
 		ksft_test_result_fail("fork() failed\n");
@@ -806,7 +806,7 @@ static void test_merge_aged_pairs(void)
 		goto unmap;
 	}
 
-	ksft_test_result(ksm_get_self_merging_pages() == 2 * pairs,
+	ksft_test_result(ksm_get_self_stat("ksm_merging_pages") == 2 * pairs,
 			 "Pages aged by smart scan got merged\n");
 unmap:
 	ksm_stop();
@@ -828,8 +828,8 @@ static void init_global_file_handles(void)
 	pagemap_fd = open("/proc/self/pagemap", O_RDONLY);
 	if (pagemap_fd < 0)
 		ksft_exit_skip("open(\"/proc/self/pagemap\") failed\n");
-	if (ksm_get_self_merging_pages() < 0)
-		ksft_exit_skip("accessing \"/proc/self/ksm_merging_pages\") failed\n");
+	if (ksm_get_self_stat("ksm_merging_pages") < 0)
+		ksft_exit_skip("accessing \"/proc/self/ksm_stat\" failed\n");
 
 	pages_to_scan_fd = open("/sys/kernel/mm/ksm/pages_to_scan", O_RDWR);
 	if (pages_to_scan_fd < 0)
diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 8b245fb65780..daf831e3b75f 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -961,13 +961,27 @@ bool detect_huge_zeropage(void)
 	return enabled;
 }
 
-long ksm_get_self_zero_pages(void)
+static const char * const ksm_stat_keys[] = {
+	"ksm_zero_pages",
+	"ksm_merging_pages",
+	"ksm_rmap_items",
+};
+
+long ksm_get_self_stat(const char *key)
 {
 	int proc_self_ksm_stat_fd;
 	char buf[200];
-	char *substr_ksm_zero;
+	char *substr;
 	size_t value_pos;
 	ssize_t read_size;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(ksm_stat_keys); i++) {
+		if (!strcmp(key, ksm_stat_keys[i]))
+			break;
+	}
+	if (i == ARRAY_SIZE(ksm_stat_keys))
+		return -EINVAL;
 
 	proc_self_ksm_stat_fd = open("/proc/self/ksm_stat", O_RDONLY);
 	if (proc_self_ksm_stat_fd < 0)
@@ -982,34 +996,12 @@ long ksm_get_self_zero_pages(void)
 
 	buf[read_size] = 0;
 
-	substr_ksm_zero = strstr(buf, "ksm_zero_pages");
-	if (!substr_ksm_zero)
+	substr = strstr(buf, key);
+	if (!substr)
 		return 0;
 
-	value_pos = strcspn(substr_ksm_zero, "0123456789");
-	return strtol(substr_ksm_zero + value_pos, NULL, 10);
-}
-
-long ksm_get_self_merging_pages(void)
-{
-	int proc_self_ksm_merging_pages_fd;
-	char buf[10];
-	ssize_t ret;
-
-	proc_self_ksm_merging_pages_fd = open("/proc/self/ksm_merging_pages",
-						O_RDONLY);
-	if (proc_self_ksm_merging_pages_fd < 0)
-		return -errno;
-
-	ret = pread(proc_self_ksm_merging_pages_fd, buf, sizeof(buf) - 1, 0);
-	close(proc_self_ksm_merging_pages_fd);
-	if (ret < 0)
-		return -errno;
-	if (!ret)
-		return -EIO;
-	buf[ret] = 0;
-
-	return strtol(buf, NULL, 10);
+	value_pos = strcspn(substr, "0123456789");
+	return strtol(substr + value_pos, NULL, 10);
 }
 
 long ksm_get_full_scans(void)
diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
index 3c30188fccc4..8cd78a8cc7c1 100644
--- a/tools/testing/selftests/mm/vm_util.h
+++ b/tools/testing/selftests/mm/vm_util.h
@@ -195,8 +195,7 @@ static inline uint64_t size_to_shift(uint64_t size)
 void *sys_mremap(void *old_address, unsigned long old_size,
 		 unsigned long new_size, int flags, void *new_address);
 
-long ksm_get_self_zero_pages(void);
-long ksm_get_self_merging_pages(void);
+long ksm_get_self_stat(const char *key);
 long ksm_get_full_scans(void);
 int ksm_wait_full_scans(long nr);
 int ksm_get_smart_scan(void);
-- 
2.34.1


