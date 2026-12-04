Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52443606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 22:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gcGTcvE7
Received: by kanga.kvack.org (Postfix)
	id 551E96B05B3; Fri,  4 Dec 2026 17:26:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DB926B05B4; Fri,  4 Dec 2026 17:26:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A3AC6B05B5; Fri,  4 Dec 2026 17:26:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EDBC76B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:26:39 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 73FE2A0609
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:26:39 +0000 (UTC)
X-FDA: 85507736118.08.ED3AB5B
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	by imf17.hostedemail.com (Postfix) with ESMTP id B3EA140007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:26:37 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gcGTcvE7;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of daspreetam4@gmail.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=daspreetam4@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796423197;
	b=jPREgAdvss9IyBr3XZN7w9ZlFwadNuFHymKrkcM7jsteMX48fyaafWwXFuBXALvjkVL8YB
	obbhrQzQ8URg1ujLI6ak8KzAjTrsV8FSA4QiBJv1Rw8/AWu0qqkQjj082teH2rtGsiMMju
	RGxt6F0I6Uq+n8O380Rbx/oOXmrktxQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796423197;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=vf6Hzp2TuOG3n4n79grZLa87qDpW+EbOoLSggNcJa0c=;
	b=R7YeFPpr5qItb6AiF6p8y0mJUrtcAt9XvjP3SBGrzNwpHEYxjxIKjqv9to2zdlpADAUhmw
	CTtLIZNa3y7bnVE3xapt6k2OUgi5LtfMT/NnWO8Nlk81Nsrm4zmBG7/3/ALhze25VQIA1W
	D2BwZ8Wi98Jf8e/nUldFiqoMZ3xWCPQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gcGTcvE7;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of daspreetam4@gmail.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=daspreetam4@gmail.com
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f05b465cd1so10712365ad.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 14:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423196; x=1797027996; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vf6Hzp2TuOG3n4n79grZLa87qDpW+EbOoLSggNcJa0c=;
        b=gcGTcvE7aSjYfLbvOpMMgZW1ChhUpd+ghv3IYm6c10LZpe0f1g/rrZaJDr3XorA/I/
         +fZ5IIqwV70jpryGzncf0G0NgywmCoZT5IeeMfHhf8CJPNEVfcoFwWsQ0kj9kT1k8lez
         uQPkOQ79R0Iq950x8tu0TSKPKfkWmb2oerckfQyFgVlTJsCsKu796sT4xYyeI/OwRWtU
         wNqoCIEoZL2b2V3cx+pHjOUdG1ugw7wmfBNvt8KWTj6/cYZB7MibA2Z51mrW0zLGdmNa
         HIDl83t2U5ZUN42YasnjuyYPBiG4V0WBCPCN7QJLT4kikCalizlXOHsvpGLuyGHnFZ8q
         D15A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423196; x=1797027996;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vf6Hzp2TuOG3n4n79grZLa87qDpW+EbOoLSggNcJa0c=;
        b=nV9E/BvVBhaxJErSaxbwvclXk+z8RP71rcQmEeSFnjA5UvhJ5jdFY4uKh8iQmL5XH3
         FeQZoWGbxZaViuhQUKQzdhXAbwoi4uF/PTpiKOI27eCiB5nl+UjTtJhiWrHEMpQv/j1l
         HiEviUuQgLbmdjkrKJ3tkMyDjPZvhnfPTw/S+WFnwyMX+Vt/dv+InmonGqOBw6xwJYNu
         6KIlFOz0vYccILmw8odpURHKMJCPx2dZaByhzSnkdgnYKnLLVxFer6EH3DTIjxOWTZTv
         //GU9GZ3sRbtk4/rbt3fmn8bxylrnEjPI6mWmNFBMHyBlooHX/NKFAK3xOm54JpHU+g8
         3lPQ==
X-Forwarded-Encrypted: i=1; AL+hErEYXfSJOzy1IL15VfPkPSrz+DCJDCxRSzA37DBCFJF6nesweYyQPSZhMEqOcnwByMowwwCorO5ArQ==@kvack.org
X-Gm-Message-State: AB4q+uGGtKVmn5+Y2lHEDSEWFGK44lu2UUBBVBuBvjL+agYxI8LGhMxV
	ybr8HwhqEHWbxJ6O1EjMCRVnXWAiVtw40hbWh4FFGOcqLS4CwcuYd2sX
X-Gm-Gg: AZFdTZddpL7KWDecg4p3FpzwaP66KWUkG6FJHnzL9UE+VNsJlPwdQSk2Tx50rqJw2bk
	9+80VIi6svSGm+tGXKUJ6UGanZZqK/tFowwJsd1DPV2VY3Wu9JB06+1gfejuKgmk77P0NBQuMQM
	baGtdlmRxaEnOqo5rAykLEx8yzKSx7UeV7WhmVx6HDpVvqD4xZu1lD/gm0kSqrYltl6avmjXyel
	62lWd8/ZmD1EX3pqOv9kfOwFXE3wN0FKGyfNul4e2WRmsWaq1X82XiPBU6vVTNpvFM4FAjr3jpk
	w2lxR4CY1+xGJ9qQFmfSlw8j8OPWCWV08xhQsVW5Dpa5lZryZaQIhPGtr/eazJ7Oq4p/La9JY1c
	yvukKyM26FpoTuXTEVDc+pUdpRJKydPD6NckiPEPPbrMzs52zR3rc2vZgcqgHNds1zESX4xgCm9
	3r1kejFowCp0RT5RKhEdW1QsKcHQffPpWT2xBVwRz6RLc6+aSHDPi6Pm38vOC9UTaLKUodXvLX+
	Pk37LcgJjz/9HwBcZSbZK+Ifl+OmXKwjO+CZ4km0hGm7FxDkInSUXs150HzuHTnOzs+HNEtDrU9
	J2HUHIgw6xUJSl9wlNxJhexsLKWRKZg+gtZZeBHBN2x1m2MA1FCWVIdcgJZt3JDH+k5z8OwwH61
	qvzaZMfkV+KwZ7mpEvw==
X-Received: by 2002:a17:903:468c:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f1ba16ba99mr30351375ad.14.1796423196271;
        Fri, 04 Dec 2026 14:26:36 -0800 (PST)
Received: from jets-psd-laptop ([2401:4900:ab99:318a:7328:f8e2:460d:b383])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da70sm18858125ad.5.2026.12.04.14.26.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:26:35 -0800 (PST)
From: Preetam Sundar Das <daspreetam4@gmail.com>
To: nphamcs@gmail.com
Cc: hannes@cmpxchg.org,
	shuah@kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Preetam Sundar Das <daspreetam4@gmail.com>
Subject: [PATCH] selftests/cachestat: test unaligned and zero-length ranges
Date: Sat,  5 Dec 2026 03:56:23 +0530
Message-ID: <20261204222623.50735-1-daspreetam4@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kuob9idwbg8447i5sfynff5wgemmkno1
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B3EA140007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796423197-832947
X-HE-Meta: U2FsdGVkX1+1kQVSkDMghfpSBIRn6HibULbBTvAnx/H9lhaJA2YMBe/H2/lzxRdgFWo0VsD/fAqUl5jPwPEwTfrJ0YKhyveTQEt93zzszYCy6vY8ro5djYJCKvx+sqJfw4VceVgW4Bwb5YQmOlG39JEM2djzh0LxnQ50+ndpbYMUZ7nEpewwoYnNB4W1qjhjjqBbRHtnqmkPA/3dVgZvfTzlG0IzqBEu+RaDwmP8clsFMINVIqJwjpjh4h0pVjPZVbOj8zbA0NCBiHRQVwZ2ddLoMMEKHX7uhtDJMEFyIGfOhskRmBFwZ8Zbxbz1L/f9YOhe2dJEEBVNBXPJtPdFHvrzzHI5FQYkV+BS50TW9pub2ZnO2FO3CRh28PoTm0wUoPJgRy2qwdRi3ii3Kdry/Q0RftBmOQyynGwVf/DDq8A94edfasBCgAjffnZSt2WiPHUD8UUaycDAwitTOrVDIHbjHJ8MdiFATHr2WoKxKTanM3p+0VhfCGpPoYsFgpVygc4QYTRewQyjcp1cy12rd4TeBMMAwBU0VuyKXOcjI3E9tbFWInEdgajP8k5TCU0n5gRh2CJ64NrTBv66BREu/r/DREWgC0r3RucIpOQPsSwjL5AtU+qrEpPjjsdBhmsI3OSMKI2LlzRuDcV7ivn+O3KTT7ClKEhvko818dQjeIwi8tNrgYg3GJJQVCnILqp3msSURlamt9W8AcWIjG0hRdGjzCNMDkKELzgrqYUdbitb7CwVzGusGkbN/C21BEANciUGuAR6Y60tRHbP5MuiHfdr/fxg0hoZXe0smlNj2EVZ/6861P6uRQmxARp4lahoe0MV1TDqr+SNqVrkm/PUDeWbOAbzFA+jwSP5icRogxGMMPIQ1VPW3BDFXuGdkIU/RK2r5MUf5c77ohAHNgUaoZ1br1zNcHu4ZVfPRUN3zyiPomkMLBECUQUjLHDrV35Y9TGTBizRLi2a8vKYRKc
 R5KLu5nd
 j8BDXeQbXIoViZjsO/ZvizdVnMswAePGdjy95Jx4DCc+tqF+ouE+5rZhSajeLGoBgDysztPu6kx6ZSByODUe9ZL1zJ5ZnRdipxX5aJGZolO2U9j2JsyYc7xQDFdnTIivnc2g2uN/UZASeDZym3FA6s8lWKyrHIjnDZmko6vmzXCRgfCj5zmrCLKfcIn6j2o6mpF4hGqR5HqRNkygm9WpWfEM2BYo4b9W3DN3nHJLk2AMP4hNV/Y+Vzkyhxfx4fEvNIeH+A9Wvjndm6N/GhnDfOasPh0dMerFNzxFXaax9YhgAx2XgHMc+8z3fO1S7+HXbRFtsHQfkUSnY0JxzmM8bU5Iq0pQN2qIWKOK/UP3T0UW7b/qVx80MqwSNi/XKpGxSvbI1ABWigCGujG7uAOQdJEoGb/Vd8embIHH3lqOM7gSF8SHBkhL4wcpAYWrfXozGzFejwd4dAjhQeKzwk4lnoxlQvijQbewHGVu4WmaIle48kpmCpWBypgTwHuiB5R/cbJV1FrpANEQulzvywZwqijnvEcjPvT1QrqB3wYi5oqyj3sTXhF6GDCocJD9rpeBB+gpar+hPGK+isWYKmPKPVCTLbwf9xhtrj58LevuOjsd5tEHFlXIeaGrsaNMzucl+RScl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Preetam Sundar Das <daspreetam4@gmail.com>
---
 .../selftests/cachestat/test_cachestat.c      | 101 +++++++++++++++---
 1 file changed, 89 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/cachestat/test_cachestat.c b/tools/testing/selftests/cachestat/test_cachestat.c
index 542cd09cb443..c7aa58bdcf7a 100644
--- a/tools/testing/selftests/cachestat/test_cachestat.c
+++ b/tools/testing/selftests/cachestat/test_cachestat.c
@@ -18,7 +18,7 @@
 
 #include "kselftest.h"
 
-#define NR_TESTS	9
+#define NR_TESTS	12
 
 static const char * const dev_files[] = {
 	"/dev/zero", "/dev/null", "/dev/urandom",
@@ -121,8 +121,8 @@ static bool is_on_tmpfs(int fd)
  * pages.
  */
 static int test_cachestat(const char *filename, bool write_random, bool create,
-			  bool test_fsync, unsigned long num_pages,
-			  int open_flags, mode_t open_mode)
+			  bool test_fsync, bool allow_eperm,
+			  unsigned long num_pages, int open_flags, mode_t open_mode)
 {
 	size_t PS = sysconf(_SC_PAGESIZE);
 	int filesize = num_pages * PS;
@@ -154,10 +154,14 @@ static int test_cachestat(const char *filename, bool write_random, bool create,
 	ksft_print_msg("Cachestat call returned %ld\n", syscall_ret);
 
 	if (syscall_ret) {
-		ksft_print_msg("Cachestat returned non-zero.\n");
-		ret = KSFT_FAIL;
-		goto out1;
-
+		if (allow_eperm && errno == EPERM) {
+			ksft_print_msg("Cachestat denied by permission check.\n");
+		} else {
+			ksft_print_msg("Cachestat returned non-zero: %s.\n",
+				       strerror(errno));
+			ret = KSFT_FAIL;
+			goto out1;
+		}
 	} else {
 		print_cachestat(&cs);
 
@@ -206,6 +210,60 @@ static int test_cachestat(const char *filename, bool write_random, bool create,
 out:
 	return ret;
 }
+
+/*
+ * Check that cachestat() accounts for the pages intersecting a byte range.
+ */
+static bool check_cachestat_range(int fd, size_t off, size_t len,
+				  unsigned long expected_pages)
+{
+	struct cachestat_range range = { off, len };
+	struct cachestat cs;
+
+	if (syscall(__NR_cachestat, fd, &range, &cs, 0)) {
+		ksft_print_msg("Cachestat range query failed: %s.\n",
+			       strerror(errno));
+		return false;
+	}
+
+	if (cs.nr_cache + cs.nr_evicted != expected_pages) {
+		ksft_print_msg("Expected %lu pages, got %llu cached and %llu evicted.\n",
+			       expected_pages, cs.nr_cache, cs.nr_evicted);
+		return false;
+	}
+
+	return true;
+}
+
+static int test_cachestat_ranges(void)
+{
+	size_t ps = sysconf(_SC_PAGESIZE);
+	int fd, ret = 0;
+
+	fd = open("tmpfilecachestat-range",
+		  O_CREAT | O_RDWR | O_TRUNC, 0600);
+	if (fd < 0) {
+		ksft_print_msg("Unable to create range test file.\n");
+		return 0;
+	}
+
+	if (!write_exactly(fd, 4 * ps)) {
+		ksft_print_msg("Unable to populate range test file.\n");
+		goto out;
+	}
+
+	if (check_cachestat_range(fd, ps - 1, 2, 2))
+		ret |= 1;
+
+	if (check_cachestat_range(fd, ps, 0, 3))
+		ret |= 2;
+
+out:
+	close(fd);
+	unlink("tmpfilecachestat-range");
+	return ret;
+}
+
 const char *file_type_str(enum file_type type)
 {
 	switch (type) {
@@ -317,9 +375,9 @@ int main(void)
 	for (int i = 0; i < 5; i++) {
 		const char *dev_filename = dev_files[i];
 
-		if (test_cachestat(dev_filename, false, false, false,
-			4, O_RDONLY, 0400) == KSFT_PASS)
-			ksft_test_result_pass("cachestat works with %s\n", dev_filename);
+		if (test_cachestat(dev_filename, false, false, false, i >= 3,
+				   4, O_RDONLY, 0400) == KSFT_PASS)
+			ksft_test_result_pass("cachestat handles %s\n", dev_filename);
 		else {
 			ksft_test_result_fail("cachestat fails with %s\n", dev_filename);
 			ret = 1;
@@ -327,7 +385,7 @@ int main(void)
 	}
 
 	if (test_cachestat("tmpfilecachestat", true, true,
-		false, 4, O_CREAT | O_RDWR, 0600) == KSFT_PASS)
+		false, false, 4, O_CREAT | O_RDWR, 0600) == KSFT_PASS)
 		ksft_test_result_pass("cachestat works with a normal file\n");
 	else {
 		ksft_test_result_fail("cachestat fails with normal file\n");
@@ -335,7 +393,7 @@ int main(void)
 	}
 
 	switch (test_cachestat("tmpfilecachestat", true, true,
-		true, 4, O_CREAT | O_RDWR, 0600)) {
+		true, false, 4, O_CREAT | O_RDWR, 0600)) {
 	case KSFT_FAIL:
 		ksft_test_result_fail("cachestat fsync fails with normal file\n");
 		ret = KSFT_FAIL;
@@ -361,5 +419,24 @@ int main(void)
 		ksft_test_result_fail("cachestat fails with a mmap file\n");
 		ret = 1;
 	}
+
+	{
+		int range_results = test_cachestat_ranges();
+
+		if (range_results & 1) {
+			ksft_test_result_pass("cachestat handles an unaligned range\n");
+		} else {
+			ksft_test_result_fail("cachestat handles an unaligned range\n");
+			ret = 1;
+		}
+
+		if (range_results & 2) {
+			ksft_test_result_pass("cachestat handles a zero-length range\n");
+		} else {
+			ksft_test_result_fail("cachestat handles a zero-length range\n");
+			ret = 1;
+		}
+	}
+
 	return ret;
 }
-- 
2.53.0


