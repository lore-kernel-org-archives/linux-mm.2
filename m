Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3D14606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 18:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T19xO75D
Received: by kanga.kvack.org (Postfix)
	id 9A6CF6B05B6; Sun,  6 Dec 2026 13:12:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 97E006B05B7; Sun,  6 Dec 2026 13:12:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 846516B05B8; Sun,  6 Dec 2026 13:12:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 61F926B05B6
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 13:12:28 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BDB14C03CB
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:12:27 +0000 (UTC)
X-FDA: 85514353134.17.E186B7E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 187C6140006
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:12:25 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T19xO75D;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796580746;
	b=Mu+G5TEfGmVUZRDPxcFmgLpxrv5UxoBTRjBb4Mb97LYonclbho9eMA7ZN1uUkHohnulKRu
	2Y9HYOxASb+eklrE4Pl4ID2YRvqtsszPD6klI17PpwTtS1g0wSL+rotNkF0UPwpRBmBYbH
	QHIjt9fI5TafANLZn9Jlji2bQhrSur0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796580746;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jhRy1T0AJkUyUI4JG2QRBo9vuSgAGnUftWAxDCl4Gjw=;
	b=wWWWhn59fSboN+UmBkA7319KjHb1sYSXdk6+JRv0NAMKCjfxuSB73O54aSQymTlkgEmWu9
	y71EkLX2KQhc3s+9k1AiO3ZMK6+OeXPf/A1P9K4K373ytDV1k0mDPoHG7gGjkIDKbpGtQU
	TguiH9zn5hqh8gkkSdtRfQSwVvOFHYw=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T19xO75D;
	spf=pass (imf26.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C63244E0A;
	Sun,  6 Dec 2026 18:12:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD9A21F00A10;
	Sun,  6 Dec 2026 18:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580744;
	bh=jhRy1T0AJkUyUI4JG2QRBo9vuSgAGnUftWAxDCl4Gjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T19xO75D+AOhyvonskhbXbXOZAvBma7MMuhE1PKIclbKE6N1K1KXigMM087w/8DHB
	 uGz6hcLSt8h0seGrwYjzuazrnaVzS7OVMWJP9co9a21fj+QF08YtCZ2qljSE4PwhdC
	 aNPOsbHf3i8TPyIetU60cPqpXHxAeu37TfhyvAtEayGWGw1FfnVJyHLw5+gck8igqK
	 emxKIMyFRpT+NBtVmkv+/rqkgp/Bf26FWXbnYLWqDSRtcr+J+P/EKKnyHTZEdkTmw2
	 qzB3V4I6G76fNtvKWQdV1NG50yddqsEI9YMDRtQvzvuM1ewykIJRaZOzRIl+LmRcS1
	 r+e+1kkgP0SZQ==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Enze Li <lienze@kylinos.cn>,
	SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 3/3] selftests/damon/access_memory: disable THP for deterministic access pattern
Date: Sun,  6 Dec 2026 10:12:14 -0800
Message-ID: <20261206181216.85373-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206181216.85373-1-sj@kernel.org>
References: <20261206181216.85373-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 187C6140006
X-Rspam-User:
X-Stat-Signature: cbupchfdo5tt3kdifmybkz34m65zhzc4
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796580745-288039
X-HE-Meta: U2FsdGVkX1/SY8Z1kchwA5+elEiu3+7ciPMLVQqWmXb2os9NtbPjYt2SJfurY7eT0zjA/DFlteeZ8j7gSy8h9n1GazDOH0b7/6wkbH+PlzkAM2tFty4QMHwnKlggEA1J4Htg1ViiYnS2jxjvimJbrCOh/YwQvBSq6VP3QFeB22Hrt70BuyYB5bXBCNXX29RbPjcGpdOlOSRSW7JU7di5VDLarVis+TfyCW6PZ//Xn6cjhF9DUlpMqjfcNEjUm/HKgP727KeWm+QzCU+koCM/A6ob+Qj8lNcmWjAV+EdK3MX5U1VVlNZvJEcoCKVYW432TEegXD90TjFOn+0fUG8eogC91Qsx/o/YESk6x2xCv9ChXlkBH0H7O7ya9NVw8pcHjU3wtK+jF8R+WK/Fh7Ibb6NqxZ++6121GCEMmicHKLWLGzI0UPESsHsKqOMTQfUL1+5G7DoM+ilwzL9tUzIsljp5y46X+v9P2IbeEk7Q7TiYQwPoIdwi9j3rfojmwj+VCs9Nbz4c2hcrwfCiCy5WuGg3ErDcAK4A+lEo1QuOay8MFLpTEZOTzHwHwMtflmh/qln4rLaiSBGzlA/3bseELlJm7A2eeDiGFswFexy+jrlFn/f+owVwwbven52Q4g5OfT3MYBlth8yXcPFu0BpTSkHAxQKQvcksDKqjlW1n0AUzj5NL2NZjN7NmKoJcXjNusnwtxK5zxEj/2s5LRohSL1PgdtRGRZXM86n1deZqrR4d/KMDxamCo71OCadUBtuXX73JkE5LbpTBDuFPnYGeNxqKIUcDI7Q9IT0Gj+puHhWE+TV+inScmNcdTGlnVx7yRt2Mdd3I1VIoracIa0IT5oUYkhT+O6hSpLzv4nwy2pr5pZ/C8BOl8wOAju2EQS4UYcXOFjCPk4q2RX1noWp19uoYbHvN8s97CJJEX7he8AveUB0Jtf7UXhawlqzibwOsMKt2IA2wihNwoS56Rv/
 eKVfHwtg
 y/Ql4mZLbwqbe5v87s59CYOhW34VzKeyYU1gRVHb/g7T9O51iEGQn+OEhYP4N7+1XYprAdq7sun+MpYTUhbqnG4wLNZ7LsnXz0VMQvWAfDeBm6yxElfpjzh40jZOs/SlyXbiq5D6iOzkrTmM9bVXmke9zvX3cRtxGVl1g+wPowhDBkw/3rddloP0kdG6vr1M8AboiO6PFEYR+wqyREUHxmj8YFs1mURK9wpqgXNU2nk3RWGDntjIQHVDgWiC3GKCgrYtSc/VXfITSwxrDgDk/5GvQwxCWEtWCsdAfcf2kXZIVm7jXf7W0JO3ETDZxgQoKh42G4++W7ag3zHkX4XBWN9b64E5kn8j0rLbQh6u/p22IwS9T67jRJLtwGKQWaDZjvTKdfh5/Mdz8LNMWBnnsw+/ya6/h5FnwAxvbJK+xnMjyvcleJfxNu/aNx+gvhuJrb+jhEO7D+lmEMs0Pg9rOoJB4NOrbxdHxiG9Lwhag2N8yZvOYCIwQtUrC+Qr+qTBWHmeq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Enze Li <lienze@kylinos.cn>

The WSS estimation selftest always reports zero with a 100% error when
the system runs with THP='always'.  The reason is that DAMON clears the
page table Accessed bits but does not flush the TLB.  If the TLB still
covers the whole workload, the CPU never walks the page table again, so
DAMON sees no accesses at all.

Commit 891d206e27dc ("selftests/damon/wss_estimation: test for up to 160
MiB working set size") tried to fix this by making the workload bigger.
That only works with base pages, though.  With THP='always', khugepage
turns the workload into 2MB pages, so even a big working set fits in
just a few TLB entries.  TLB sizes also differ a lot between CPUs, so
there is no single working set size that works everywhere.

On a 4 vCPU / 8 GB x86_64 VM, the test fails with THP='always':

    50-th percentile error 1.000000 (expect 10485760, result 0)

Setting THP to 'never' makes it pass at 20MB:

    50-th percentile error 0.001758 (expect 20971520, result 20934656)
    75-th percentile error 0.002734 (expect 20971520, result 21028864)

So make the workload itself predictable: turn off THP for access_memory
with prctl(PR_SET_THP_DISABLE).  Then it only uses base pages and DAMON
can see the accesses no matter how the system is configured.  It is a
process-wide setting, so one call before the allocations is enough.

Signed-off-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: SJ Park <sj@kernel.org>
Signed-off-by: SJ Park <sj@kernel.org>
---
Changes from v1
- v1: https://lore.kernel.org/20261205145917.875356-1-lienze@kylinos.cn
- Collect R-b: from SJ.
- Rebase to the latest mm-new.

 tools/testing/selftests/damon/access_memory.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/damon/access_memory.c b/tools/testing/selftests/damon/access_memory.c
index 567793b11107..9bdd6244b3ba 100644
--- a/tools/testing/selftests/damon/access_memory.c
+++ b/tools/testing/selftests/damon/access_memory.c
@@ -7,6 +7,7 @@
 #include <stdlib.h>
 #include <string.h>
 #include <time.h>
+#include <sys/prctl.h>
 
 enum access_mode {
 	ACCESS_MODE_ONCE,
@@ -37,6 +38,11 @@ int main(int argc, char *argv[])
 	if (argc > 4 && !strcmp(argv[4], "repeat"))
 		mode = ACCESS_MODE_REPEAT;
 
+	if (prctl(PR_SET_THP_DISABLE, 1, 0, 0, 0)) {
+		printf("prctl(PR_SET_THP_DISABLE) failed.\n");
+		return -1;
+	}
+
 	regions = malloc(sizeof(*regions) * nr_regions);
 	for (i = 0; i < nr_regions; i++)
 		regions[i] = malloc(sz_region);
-- 
2.47.3

