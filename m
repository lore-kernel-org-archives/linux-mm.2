Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5272F606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvdqWo8+
Received: by kanga.kvack.org (Postfix)
	id 196486B05C3; Thu,  3 Dec 2026 12:15:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D1BC6B05C4; Thu,  3 Dec 2026 12:15:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F2B4A6B05C5; Thu,  3 Dec 2026 12:15:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D72B46B05C3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:15:41 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 592C9160704
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:15:41 +0000 (UTC)
X-FDA: 85503323682.09.CA55EDD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 7861C1C000A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:15:39 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AvdqWo8+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796318139;
	b=GtBN59kBeKCpQwNvAVs8OsdaJjYpxgKwVfrfLNdGtB88+ByPD3FSKRCbI8nTs3p7bSgGIR
	a5F8q3IHltSA8SSh6NCXb80MxeFc1P0h4KgS1fVoIPDZTfdHeLxSmZFJnB7+jMriGp8XBb
	yBg2ymk4ghmPT0EXdFq+1CjW1QD+WXg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796318139;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q+Q/nu2uw2ms0oOiZUeD4KfaNAj0b1YISAS62drZMRo=;
	b=J3jo5NUQTbeyCQwYLIK2YhvHXiHIrmRxqCxAWP5RnP654N9eFTtsasQCTh6yIDiRbd9k/F
	geXvjqZcqKnNgrJ+luOt+VMxWIfkYArezr4t4o+ft/9hHl9drUmAAFZLmbMMMEXC7yAHlZ
	48YMAPSzso1sSwPfkKkgP5OXs/8ynW4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AvdqWo8+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C0F6D41497;
	Thu,  3 Dec 2026 17:15:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5A41F0093B;
	Thu,  3 Dec 2026 17:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318138;
	bh=Q+Q/nu2uw2ms0oOiZUeD4KfaNAj0b1YISAS62drZMRo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AvdqWo8+5gyjtC7XYwNSiuByF/WmeahC/m5ePn/HgpVMKvqeFZwAFAMJXtmzeOrYa
	 /6FpBoHGR1OjyQdedHmFELrZlg2g0eJoYMqXDy33KoxMR7102EVvK7siYHKR6IyOWT
	 SU71xViw9uj8HT7cN8oFSWDnWWKjVgrUfXUxI8VS0zveOHlwb9Kyy1pETea0SEii6N
	 wVStt/2m/OymTpH35cDxuOBY++/w5/9QDy6AyWiAvIhedG0Xi8GFRsYpSl2FuwVNR3
	 JgXU9ikmE61w7qe9W6HG0iOY/WIrfpjlypg9hyTm1obq2yVWKcIUzWWPUmEvx+fRlq
	 ExcPE237kieYQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Thu, 03 Dec 2026 19:15:24 +0200
Subject: [PATCH v2 4/4] selftests/mm: free the test context when
 uffd_test_ctx_init() fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev
X-Rspamd-Queue-Id: 7861C1C000A
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 6yxwe1q1dkg5y69fat3x58yyofkf6s9o
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796318139-185857
X-HE-Meta: U2FsdGVkX19TLXLDgcAsUaiORrWv95LRmFoeS7zo7F5tjyn4RXnvsLBbr8hfPnHr2sWtK3ShPxTeelGD+qgr6FUbSuTDxSZFFMYzOtQCLYIv5ahifA7/wIs1IbYEpeHi5A5FnZehnHsr/F8jbWN7PfOhLBczJY79Zn1Lv4TxYArzD4NR7pCkYCm/onALKEy3NxkwBvpIVutecUi6IoyoGJTIabS/Pf66gpw88htUx2w1yTXrKmzVl+ZceorlJqatOsjj20HE+EQntO3LoWoLNLlk6d/q9dBPTutQ6jF2VFAyI17fw+X/6YyZX3N2gCbfFLHHblC+O6z1dw8vFUsFbo2Mm0zk7Axr4d0+x9cTaou2O35dSEf9tqTbQEZJziUDcaRDux2CCS05owqN3xDTX4+SM4RniSEvJZ6v7n6WNkJ94wp+/hj3fXj5dl8n6cM64eJYbzccrrjrphBD5D8CD0ySVRhUVkiym0bhBMT0w6hDH//esTfk1VB/jZERfD8k/C4ewJO10vrtzgBpEjZ5t7S+tKLpgyYADOUw3Qs/2JBe8jZa03ub41AWbtZMH2EWKxBpmkKdcPcUU0a53hQQOpWbJtN2iW6K0sCNEz0CZuJRTgYdJ6OsOS8ldkKbs7j/x15+pbAYEenhtX1ByM1q48fMC5Pfp+eq6FUELetoebVoPXC9LciyDlb+paePnY+Ba/CeC2Ab2y9SpRO1cZBwE6TRgqLT7rcfjss56cXXR2OAcRAjR/rpTO7PG8Uu4nm3+GkdnPit8oA5dSyFxBQASM07iwjHssGCM+Lpoxk03d07yUjSAtHtdMxlFpgnJvTvfzlnnUpPmHpnpWTUzyxImZfZ1p3rNc0EBGZXqIYftGscAyQQN4AxXwrAIbPLrGkeULIt0YI/RXlUigdZPIQCUhbAs0oZcLy7TW26GBOQOBjzGpkY3L1nvuCsT9L+eIQZCgw22zsVSIgl9MKeEzP
 mp8Trv2p
 2BnVfu54gkEmOiR4CH56UyzpGhSVIY/1vxzxG6aPkMTgLjq/cimptEFbfo8f+3w+8Fm2FDD/FhB4p0d15JbL455qNdhTPH9ATxYNCToRimSMzd0iwY5b7McrlqfzT/kOBq9c35FEgMEqOYhoXTSrSSk7qG+zzD5Rn8wLs/GZKrpyDS2eKxGYLGjhEn6C1YbpC/Riewt3iBXiuDD1fZLT2q01CcN3k6Un4+i4c3xKiW5+J8ZKDiGcS/rpelDtrRH0x7FmdWm5onF9FqgbaNH2d/Kug6qdjR1SrsbVhexs6q/8+MfoY+koXvlAx23YGSy0VUjwCTdTpwSW8WVUJQrcQiISG/raCaS4vncwRK2Kef3eWjeVcG8pS/Wlb4IaXiemjcOV71iUXn1vWkn02kJCccU5QQwXVFkfM6aJdcUJ72IygaXfStCnUI/DBPxcElrwBsurML6EM0z02x/xVFLvSpEwBQq5vZE0Lw+qA0xqqA5Q6tlcf7qopPfp80Q4ZUd8b6QCxkKPBYNKR9gPcAisKZ05S40e3jYXU5RuMu77qjEppt3QAbYLCN/TsO+FkgexO9QEFBbHWWFppZsU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

uffd_test_ctx_init() returns on errors without unmapping the test areas
it has already allocated, and userfaultfd_open() leaves the userfaultfd
open when UFFDIO_API fails. uffd-unit-tests then skips the test and goes
on to the next one in the same process, so everything allocated for the
failed test stays around until the end of the run.

For hugetlb, the leaked areas keep their huge pages reserved, and the
following hugetlb tests can fail to allocate their areas and get skipped
with a misleading "memory allocation failed".

Unmap the areas allocated so far when uffd_test_ctx_init() fails and
close the userfaultfd when userfaultfd_open() fails.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-3a91f55a-ede8-4950-bbda-cd0b03f9076a
Fixes: 1c8d39fa7b63 ("selftests/mm: call uffd_test_ctx_clear at the end of the test")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 tools/testing/selftests/mm/uffd-common.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/mm/uffd-common.c b/tools/testing/selftests/mm/uffd-common.c
index a76851aced4d0..82af2b2964b23 100644
--- a/tools/testing/selftests/mm/uffd-common.c
+++ b/tools/testing/selftests/mm/uffd-common.c
@@ -269,12 +269,17 @@ int userfaultfd_open(uffd_global_test_opts_t *gopts, uint64_t *features)
 	uffdio_api.features = *features;
 	if (ioctl(gopts->uffd, UFFDIO_API, &uffdio_api))
 		/* Probably lack of CAP_PTRACE? */
-		return -1;
+		goto err_close;
 	if (uffdio_api.api != UFFD_API)
 		err("UFFDIO_API error: %" PRIu64, (uint64_t)uffdio_api.api);
 
 	*features = uffdio_api.features;
 	return 0;
+
+err_close:
+	close(gopts->uffd);
+	gopts->uffd = -1;
+	return -1;
 }
 
 static inline void munmap_area(uffd_global_test_opts_t *gopts, void **area)
@@ -333,24 +338,30 @@ int uffd_test_ctx_init(uffd_global_test_opts_t *gopts, uint64_t features, const
 	}
 
 	ret = uffd_test_ops->allocate_area(gopts, (void **) &gopts->area_src, true);
-	ret |= uffd_test_ops->allocate_area(gopts, (void **) &gopts->area_dst, false);
 	if (ret) {
 		if (errmsg)
 			*errmsg = "memory allocation failed";
 		return ret;
 	}
 
+	ret = uffd_test_ops->allocate_area(gopts, (void **) &gopts->area_dst, false);
+	if (ret) {
+		if (errmsg)
+			*errmsg = "memory allocation failed";
+		goto err_unmap_src;
+	}
+
 	if (uffd_test_case_ops && uffd_test_case_ops->post_alloc) {
 		ret = uffd_test_case_ops->post_alloc(gopts, errmsg);
 		if (ret)
-			return ret;
+			goto err_unmap_dst;
 	}
 
 	ret = userfaultfd_open(gopts, &features);
 	if (ret) {
 		if (errmsg)
 			*errmsg = "possible lack of privilege";
-		return ret;
+		goto err_unmap_dst;
 	}
 
 	gopts->count_verify = malloc(gopts->nr_pages * sizeof(unsigned long long));
@@ -399,6 +410,14 @@ int uffd_test_ctx_init(uffd_global_test_opts_t *gopts, uint64_t features, const
 			err("pipe");
 
 	return 0;
+
+err_unmap_dst:
+	munmap_area(gopts, (void **)&gopts->area_dst);
+	munmap_area(gopts, (void **)&gopts->area_dst_alias);
+err_unmap_src:
+	munmap_area(gopts, (void **)&gopts->area_src);
+	munmap_area(gopts, (void **)&gopts->area_src_alias);
+	return ret;
 }
 
 void wp_range(int ufd, __u64 start, __u64 len, bool wp)

-- 
2.53.0


