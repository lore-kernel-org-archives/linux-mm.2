Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79824606A684
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 07:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SIHLymRa
Received: by kanga.kvack.org (Postfix)
	id 9BA9D6B05B5; Tue,  1 Dec 2026 02:48:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 96AD56B05B6; Tue,  1 Dec 2026 02:48:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 882CC6B05B7; Tue,  1 Dec 2026 02:48:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6C6926B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:48:50 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6B4EFA0D9E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:48:49 +0000 (UTC)
X-FDA: 85494637578.07.B775EB1
Received: from mta1.migadu.com (out-6.mta1.migadu.com [95.215.58.6])
	by imf03.hostedemail.com (Postfix) with ESMTP id 615FA2000B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:48:47 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SIHLymRa;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.6 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796111327;
	b=ey5r1r1q7mZ+3w3rT44BqfIR1axAlT+9FwqcCgGrqPCGk7NEHNwbNG/L6O84mxS9g7lCm5
	3tMiS5fOZoqdhyZhGzX0gL/VtSknUpVgtwmHCZMTep6Ol+6UJzef76T5WWMKG9GXXZJl9E
	LJwJfzackRdtlCILjkbSQHVjj1WUpf4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796111327;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GJQUKZ0KsUAMn81FgR5SdcjPuYB5Uete1XWuNgb+EMg=;
	b=KYIfzg8KX3ZnBgL6QU7232m8+OYjdnhcLxdCkjs5CHVivvzc9m4dsIW4eAhRKb0s23xwQU
	N3pLkPSLhzO4P7udxThzjtJ14ShLZwY8I+rLMLngxDWj1HIHqVuLxO2GNK+e/U/uOTNFt3
	+vZg/pzyY7HD0w/LYmYhei7IJkj/XVc=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=SIHLymRa;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf03.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.6 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=IBoXhLZLou5CXbSLSRUStwGZbKAr5A3j5W6DqHnnLKo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796111326; v=1; x=1796716126;
 b=SIHLymRaPyg/JfIlMb7/KHvIDZbJF9udfLP6clrreVhNv9uT9CZGWGar/wDAyIGSBMpqhKYL
 UESmsJn9zL6rBpWzYlnB8n8KgncvFXY7LHRqGRTsc5VtYwwriABjld9+PgBEo5wJEMDDXLLj24q
 +aOkHR5xipIjHBAymyQRmleQ=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 5b8d99fe04647a5b;
	Tue, 01 Dec 2026 07:48:46 +0000
X-Mizu-Trace-ID: 5b8d99fe04647a5b
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: akpm@linux-foundation.org,
	chengming.zhou@linux.dev,
	david@kernel.org,
	kmehltretter@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v5 3/3] selftests/mm: verify ksm_zero_pages is not inherited on fork
Date: Tue,  1 Dec 2026 15:48:31 +0800
Message-Id: <20261201074831.541094-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201074524.539495-1-xu.xin@linux.dev>
References: <20261201074524.539495-1-xu.xin@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: whp574u161posoisbsjyjo6f375eq4yy
X-Rspamd-Queue-Id: 615FA2000B
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796111327-800980
X-HE-Meta: U2FsdGVkX19Dv5SkPLjNJQ8sdugeU0iagZuU9Jch0F5qgybcrLFchrfkBB4C2SSNI7fqlTFA7OoPyUwxIdU3sTMKEIHgjzRp7ZeMw3rl+RnKRdRF+ub+zzjbzgKwW7u7oAQFhlZ1bRyNGKF6gYL7C6c9Ahs2YJ+/Daggm8xbSw4YemVTV8uuji5KLyQ9EctzvKr5LuDrGISevGlu8+CIH7VWkKrMFAhS/dVp0/L5Vrf7xW8q//vjW5gqyC2ArH13KWxh2Jcinz+Ue0v0CbsbRgIVM66ISTx6SxQli1mncApfQaPxSq3t+Hx7G8mNMiM2/LbU6oD24GxLKAbZeE4+lPnoQDKv6GeWhnyCXMZN+dMmIfcKbPYQftoJJ8CQG0ypAi7+mQ9MYp3/0co4v6F97VgGj4FGPyIp4CyVknuPA0jRbK+GW2fRurjjqNfB8+BvhmwwcbHfqgvI995pzUFbLtCMQvdu+cUwX0SimWDoXCpewBXauSnXztRQdCqUA/pUlpqDau9kliC+PVFqGNrsNQuqOKwQM66CniEluZyRHbagkD0rBzUrR2wNxyNNIfVJ73udTYf0iR3cHU9xGZ6SlcnZfLyIUo1zva8+IiPM7UUIvecEmglr0AAx3I9C/fqFvvJBY4YqXoStQaPtEB4zM/1ePSyFqESau/HglSWbpebdwpFAHsFDWKecYG+XNIQzjwLzlBw/lb/MXqY+YWSkrscsHL2DWQ4logFUCb7A2azNef49SQ9fxOZA0mpKgnAiljM9S16u+SMu1b27t9Rc4a0FgWhYOzB6ObOo/V9KazYkJz5l0nbZn8F70vTy/xljsWzkL21tR5Q+y4FK5TqELYdQOhJOQYbVT37F2FNBBvhwKheIFl5N2CRdrm+2Fyan4b72WRtS4DXkhYaq/EUYhIZo9WB9sBXYc55GupjbUyG33+ahLd6dAswORTH358Qbx62PEYDQfxLTiWpsI8V
 1Oao5aXo
 q+kFrG8WQD0nfSQJjcFyfj5/Q40t9mM6AAE+q5xdwt8Nx5UhAhRLzeQ0jAno8FPq+TxS6T+nHPTS+ljnU7Cq0va8WJ+Q99EPW+ecLBe9Hr6TuPBWVvsHIdrW+01YAc6yrZjdTQ9DzYun+upGjewCggKbpugnsD23SnNi6COzIdSLkH2MXxyfGluN8bE6rEgjo9z5UC8R6B3eUI+3jtSY8Lqi8uB95jJ3DFBgbucjDamCzLe9+nUWKyJoKLjhT1vsBV04aLmXEcQRFY90pWB8tN1IW8litF35yjPX14QFPnkiewN9h/uN+4Sik84e4knmBSwLlIyWzqsd8MLA+7K36gcn4/DBMaS5lMb8nsSJ4fx1E1Z90lvcAXVo4Ch52H33Ho40klf/bYsrw9WWeYMdTC392VD5zdri5gmwWokRwkpbmmUI2w29ScDEjkVI6IwxwIODwe5FcSsrCDDbVHbeAMzWtXls5DXvqhUCHMyZZNksMvbUoAhLy3sQjMGMO+eCf2XyeIpN1hjNprpHWo5CFKe6GEQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

Extend test_fork_ksm_merging_page_count() to enable use_zero_pages and
merge zero pages alongside non-zero pages before fork(), verifying that
neither ksm_merging_pages nor ksm_zero_pages is inherited by the child.

Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
---
 .../selftests/mm/ksm_functional_tests.c       | 44 +++++++++++++++----
 1 file changed, 35 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index b871d5656688..7aadce09e6c7 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -655,27 +655,51 @@ static void test_prot_none(void)
 	munmap(map, size);
 }
 
-static void test_fork_ksm_merging_page_count(void)
+static void test_fork_ksm_counters(void)
 {
+	char *zero_map = MAP_FAILED, *map = MAP_FAILED;
 	const unsigned int size = 2 * MiB;
-	char *map;
+	long merging_pages, zero_pages;
 	pid_t child_pid;
 	int status;
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (ksm_use_zero_pages() < 0) {
+		ksft_test_result_skip("Enabling use_zero_pages failed\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0xcf, size, PROT_READ | PROT_WRITE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		return;
 
+	zero_map = mmap_and_merge_range(0x00, size, PROT_READ | PROT_WRITE, KSM_MERGE_MADVISE);
+	if (zero_map == MAP_FAILED)
+		goto unmap;
+
+	merging_pages = ksm_get_self_merging_pages();
+	zero_pages = ksm_get_self_zero_pages();
+	if (merging_pages < 0 || zero_pages < 0) {
+		ksft_test_result_skip("Reading KSM counters failed\n");
+		goto unmap;
+	}
+
+	if (!merging_pages || !zero_pages) {
+		ksft_test_result_fail("KSM failed to merge pages before fork\n");
+		goto unmap;
+	}
+
 	if (ksm_pause() < 0) {
-		ksft_test_result_fail("Stop ksmd from running failed\n");
+		ksft_test_result_fail("Stopping ksmd from running failed\n");
 		goto unmap;
 	}
 
 	child_pid = fork();
 	if (!child_pid) {
-		exit(!!ksm_get_self_merging_pages());
+		merging_pages = ksm_get_self_merging_pages();
+		zero_pages = ksm_get_self_zero_pages();
+		exit(merging_pages != 0 || zero_pages != 0);
 	} else if (child_pid < 0) {
 		ksft_test_result_fail("fork() failed\n");
 		goto unmap;
@@ -688,15 +712,17 @@ static void test_fork_ksm_merging_page_count(void)
 
 	status = WEXITSTATUS(status);
 	if (status) {
-		ksft_test_result_fail("ksm_merging_page in child: %d\n", status);
+		ksft_test_result_fail("KSM counters are not zero in child\n");
 		goto unmap;
 	}
 
-	ksft_test_result_pass("ksm_merging_pages is not inherited after fork\n");
-
+	ksft_test_result_pass("ksm_merging_pages and ksm_zero_pages are reset after fork\n");
 unmap:
+	if (zero_map != MAP_FAILED)
+		munmap(zero_map, size);
+	if (map != MAP_FAILED)
+		munmap(map, size);
 	ksm_stop();
-	munmap(map, size);
 }
 
 static void test_merge_aged_pairs(void)
@@ -842,7 +868,7 @@ int main(int argc, char **argv)
 	test_prctl_fork();
 	test_prctl_fork_exec();
 	test_prctl_unmerge();
-	test_fork_ksm_merging_page_count();
+	test_fork_ksm_counters();
 	test_merge_aged_pairs();
 
 	err = ksft_get_fail_cnt();
-- 
2.34.1


