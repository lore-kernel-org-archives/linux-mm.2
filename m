Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D47FF606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SK2VP/Tb
Received: by kanga.kvack.org (Postfix)
	id C0C996B0661; Wed,  2 Dec 2026 13:20:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBD7C6B0663; Wed,  2 Dec 2026 13:20:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD2B46B0665; Wed,  2 Dec 2026 13:20:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 86F926B0661
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:20:24 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CD4D980410
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:20:23 +0000 (UTC)
X-FDA: 85499857926.06.83606CD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 337392001A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:20:22 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="SK2VP/Tb";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796235622;
	b=7ZIywwsQDnAK7WFkWl+ayUsQub3gmzkkLajl+IG3q0yHBPaqYmHnzRRiFyMl61JwVBMcg8
	qSrYW54LcLeqV/qsDO4LqFg6ZvuZxBgFpXunMWWzZFwYw1w+5nJwoTa0jSCrWmwsz/c2fC
	H0Zc4xaqbZjptzkAhtD8kGQW6y7M2NM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796235622;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gnBZmVP4AYBgfqc783mfAfmsBc8BR0b81uuVKyhYMGs=;
	b=v2yaYy5VMDJ6fmzar9C9J4ntyz9gJ2SCeVFKWdBJ/I0b+wkAZjxbG84KBLc/YK7OXiyze4
	HJ69VobS5ligCIj/cy/tUthDsIveIF1W7rDJOyN1gaQdO6fPDo9v1KhecVgujwG4pvqJmJ
	3pB7YgKDLzETQHS8nT37GSuMMYMYmbM=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="SK2VP/Tb";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B84F6612B5;
	Wed,  2 Dec 2026 18:20:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 581201F00925;
	Wed,  2 Dec 2026 18:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235621;
	bh=gnBZmVP4AYBgfqc783mfAfmsBc8BR0b81uuVKyhYMGs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SK2VP/Tbm5/9v8Jr/BCW2gjPfds4iteX2Md4vjWoRZvqh+X1fdn8hfXyjxkbFFlC0
	 pObWMeVijUc9GUIuQ+A5N93K3LsfLOmkJrH5wdy8iTg8tK8g7X1CQ/9tJAn5LkVpcg
	 nv+MNzKXkijj1BwiYt3iAfj6UxCb53JFRxF5mt6UnILm3QPQPrrCShxzbQtz9T8bkT
	 3v0jFjHG5o1saXJHJ9FVcEbyGavEhjNUiI2L7COKCuG31qj23pgRThqL4Q5O20Z58W
	 J80XquMC3Vqz/Smt8ulnLwx3ESlvPHSTdhgdhhQEXo+MCGmUg1qcmQFEFHtn/iYBxV
	 dWbGD93uVft6Q==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 02 Dec 2026 20:20:09 +0200
Subject: [PATCH 4/4] selftests/mm: free the test context when
 uffd_test_ctx_init() fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-fixes-uffd-sashiko-v1-4-a6f5a874334a@kernel.org>
References: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
In-Reply-To: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: wragx6joj7uo19cebsnisbgohm3wm9cp
X-Rspamd-Queue-Id: 337392001A
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796235622-189015
X-HE-Meta: U2FsdGVkX18jSwYqgjBlr7V9B0he+AFZD/+iXG3Y/BX3fdfphGLms29ySA3d5qj2yjMxXzShf5GxZbgL5GHmm7CvOwXtF++1wLZjbf32MRYPCzcXfofFbMN4byKk7aCxe8r+JYXOc0ZM34zzF7h4QOH4D7xn6atzF3bfaJWOK4iOSPPT1R2hrcsTnkY7eQZzQ8K3ktZZUmQ3ompniKaNN2vKVF37mrvASzRQdHDrq5pNHWo6gRlZ6Nz///l3U3WSAGqj6Uufv84ndG6qCxrO1TL7G3olTzs7zhoIYFjs4FWsGnQJZvV0Q0/gyAF2uqszEc6Lp91MeDj+A1Pi05YOPFK0/qIaPJOf/CwfXDPfEy7vaPxM74wAdqTWonyoUsLmugiEjo6oTC2l+9gwnCrlVzyIaIyKWwoJ5ToF23363SZGnSm5T5uLZuFaLMhM+YOjGuWgpow8OgLGoHRt6JLHp+595aLp3m//xrSKabcnoSIgH5Okf52HOxmneH/XSvyo+m45m/YYBLylHNt8bhEGN04D26YWL6LWf5FNzZzC1HbC13NCJMI1I5PmLPtuXPJp0mU57pXjiiQw0PVmyKgcpzGlyLtClqy7d5Fg5Sw3XpgsZ025zpfB/ZObYoK3LSDIM7jECY3EbfGFODaegxB85ahHnw4M+EbfOTmmFIET1MCYI1u4thZnfwsCkSeIa/EWQZrNfyUIOlWfwr3cImWrIqFijMg1Dv6RRNJgz5zvNVtTbLDkd2+jGErGG93LTGuW+2QA4toFbahafNFJzNpOjiOm6coOToX1/qFTG1caeB0au1updmx2P7VzTvZYjWlKRyngaTsr2oK68DC1sErxxLGmQSgTkR9JamOM8oYKFjmeOQHTEcwhrkN97OCOz85wPvDtROQE9eIcN03Rsflp3KLDRqn561frX2Z7TIO/t0Np8ZBRuFL/5EU0kj8VHtMpCeEJldvZuNmEdleGuIx
 tZdnSCAl
 wuh3GoIQp8DOkPtJ50tlqf9rJROhC++qzI0Qad1x7ik3IJd5bLW1ZegNpm7UBumXe9DyVbTAagQucTBThvxhIt/2oG8cFyJWvO84W+cblGM5ub6ibjpRmAWtdERDSdA+8u3dzhiO6hnevYycSS+FdS6Vp/SkdSijAq/3H1/ocd/56i3CT8zmJJOwXqRCzdyJJ8G2e38+UDO1brdmy0AP5Lgl6AWB9N6WQQS03bYFfrh+F/liUB+y3nXR80AWwE8EGlErKi1PGcopEOwIWdHtbpQKs4oOtgLwPBM/+eXt501FMOwryzCsR4w76260Pn+3jNcv8vtg68PyZttK2pFnGG3FIRHOvh/Gj1N6BWY7LMnESuCMPJ42G9G3+h2LXiERYQq/fApsRC+UuD3B5wf2mAbnyb7S30f/Y2AGXBp4+7w1jiAE8oJZdV6ebHKO3jxkqm97w1rA6MCfpA///c3BpPeKgUTOCxycdovHBKDlcDCzVjbMWkNcFqFqxt6vvQNODCwOf37i9wIMFzXOIzCgG1RLhkd6LUryZaLbNgIRopO7Qk4QVaTlPqZPYRJmGfkOAnJ/fdKP8hhhChCk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

uffd_test_ctx_init() returns on errors without unmapping the test areas
it has already allocated or closing the userfaultfd. uffd-unit-tests
then skips the test and goes on to the next one in the same process, so
everything allocated for the failed test stays around until the end of
the run.

For hugetlb, the leaked areas keep their huge pages reserved, and the
following hugetlb tests can fail to allocate their areas and get skipped
with a misleading "memory allocation failed".

Call uffd_test_ctx_clear() when uffd_test_ctx_init() fails, and
initialize gopts->uffd to -1 so that uffd_test_ctx_clear() doesn't close
fd 0 when the userfaultfd is not opened yet.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-3a91f55a-ede8-4950-bbda-cd0b03f9076a
Fixes: 1c8d39fa7b63 ("selftests/mm: call uffd_test_ctx_clear at the end of the test")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 tools/testing/selftests/mm/uffd-common.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/mm/uffd-common.c b/tools/testing/selftests/mm/uffd-common.c
index a76851aced4d0..284cd8a9150d5 100644
--- a/tools/testing/selftests/mm/uffd-common.c
+++ b/tools/testing/selftests/mm/uffd-common.c
@@ -325,6 +325,7 @@ int uffd_test_ctx_init(uffd_global_test_opts_t *gopts, uint64_t features, const
 	gopts->area_src_alias = NULL;
 	gopts->area_dst_alias = NULL;
 	gopts->area_remap = NULL;
+	gopts->uffd = -1;
 
 	if (uffd_test_case_ops && uffd_test_case_ops->pre_alloc) {
 		ret = uffd_test_case_ops->pre_alloc(gopts, errmsg);
@@ -337,20 +338,20 @@ int uffd_test_ctx_init(uffd_global_test_opts_t *gopts, uint64_t features, const
 	if (ret) {
 		if (errmsg)
 			*errmsg = "memory allocation failed";
-		return ret;
+		goto err_clear;
 	}
 
 	if (uffd_test_case_ops && uffd_test_case_ops->post_alloc) {
 		ret = uffd_test_case_ops->post_alloc(gopts, errmsg);
 		if (ret)
-			return ret;
+			goto err_clear;
 	}
 
 	ret = userfaultfd_open(gopts, &features);
 	if (ret) {
 		if (errmsg)
 			*errmsg = "possible lack of privilege";
-		return ret;
+		goto err_clear;
 	}
 
 	gopts->count_verify = malloc(gopts->nr_pages * sizeof(unsigned long long));
@@ -399,6 +400,10 @@ int uffd_test_ctx_init(uffd_global_test_opts_t *gopts, uint64_t features, const
 			err("pipe");
 
 	return 0;
+
+err_clear:
+	uffd_test_ctx_clear(gopts);
+	return ret;
 }
 
 void wp_range(int ufd, __u64 start, __u64 len, bool wp)

-- 
2.53.0


