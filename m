Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 222A0606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pghHzC/Q
Received: by kanga.kvack.org (Postfix)
	id DA2A36B05C4; Thu, 17 Dec 2026 08:57:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D4D3F6B05C5; Thu, 17 Dec 2026 08:57:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C630D6B05C7; Thu, 17 Dec 2026 08:57:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 54A146B05C4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:57:11 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B8510140292
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:57:10 +0000 (UTC)
X-FDA: 85553626620.04.185BC4D
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf08.hostedemail.com (Postfix) with ESMTP id B98B116000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:57:08 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="pghHzC/Q";
	spf=pass (imf08.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797515829;
	b=pX+qm6a+tbhjK7KnBLD06jUG4sb76vPCFw2MzJltpdWPHch1jghmWdJvY9AtnM6EdwmgBA
	s7bWliN8jJix8mRY0ntXSiJsak1VFjKwwYGZgZ6snF7z8b7q13u/QmlFRulOt6Ph9c5m6F
	gvec31H8gcVm8PLxktQyfttVWRSgZOY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797515829;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=25+paW+tWT3ltybvf6UwDBI/abLM4Ty+OXi9aovYs5A=;
	b=TIsQcXT7q5LPMyXkizmrrk5PQHUUgPZpQsBy6xUqebBYa8InOL+rdXHMTk42xih4UaAAOl
	gcnoKzu+qQUitIiUgaRznWDdJm0ZmacTNv7lBEDVYUuLRhslaSIkETCqGOmbwuOHJFsVF2
	IOUPMoUEhNg/MN0N9YJ0JCJrMs/kr20=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="pghHzC/Q";
	spf=pass (imf08.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 527DA1A25;
	Thu, 17 Dec 2026 05:57:05 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B09553F632;
	Thu, 17 Dec 2026 05:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797515828; bh=rzNL5m/GngDCWO5kRQ+FQRnnZBFOTW+SfGYInVilcok=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=pghHzC/QNFeeeNs6rTioF9eLBz+OK6rbf8i8GIMEz+7bB1EYLIhRwux6e7DqICaIU
	 Bs/wpdtlMWyqz3CQj0lHKhZT8JroaQsKWoeSEm76W+ysl9eBOPImd7gBe2IcLvN7jk
	 GdB92+vvY5wEc16uhEKT1kNhp/uCyP4ndhgW/wNg=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Thu, 17 Dec 2026 13:56:45 +0000
Subject: [PATCH v3 4/5] mm: gup: move LRU draining out of
 __populate_vma_page_range()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-infinite_mm_populate-v3-4-240e400d76e4@arm.com>
References: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
In-Reply-To: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>, 
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Harrison Crosse <harrison@crosse.dev>, Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2109; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=rzNL5m/GngDCWO5kRQ+FQRnnZBFOTW+SfGYInVilcok=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrI+olpG7YI7RA7X81Dn6PsV2SFTWchL1w6EVjJ
 DMfVw3E/eWJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCayPqJQAKCRBt1cPRWsUx
 M21lC/9lx8wqVt1XUEbcBc/sHKpJtgpV9quWRtF5mMfm30TUCT1LfjBf438yzEXWdUilbD9WkK8
 ph6N8Z+R8MQaAB5m4V/My4TsomFCDbCRiEnPWLKK0Jf7VNszH7AMDYd8BJcCqc8s8JUEKBPniZN
 eAOdMLDMCCGSQvtxtLCdfcYUrU7ojY6DBzdt1a2GhSmQRZwP/PyNXmzlVOM2udQHELTwl/4ciit
 pUvqDuM200Zd0xMKMHI3L6NvXDMmB3KBgaSkrVsMJELfSjjV7DQmRtKVaR6HOnvwL9bEVhoG671
 omhVNyW9fIBAhLivE2fJttZZCJzKw25Hj616GD5QWeKS8fgWb2VsVL5mZ96qiQcsmiU/I1J7zg8
 IwWOAiXO3v7y7Ah2tgrb87tsv5GfO/IrveDB2MbPSKEQQG7YGMnq+IAlxHbMj62cFQQa4J32Hn8
 DsxnpSh75NDKb/6gBGKqQcxaw0RiGkOQ90Kb2Lw2u1w7lo5h0ZLQeXBVKXFKr5g1jYWq4=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspam-User:
X-Rspamd-Queue-Id: B98B116000F
X-Rspamd-Server: rspam03
X-Stat-Signature: aeoy36k6zxd7etcds968twmkwtrx9tgi
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797515828-560504
X-HE-Meta: U2FsdGVkX1+ah85iKFKPEOTxofsjUQTGSbX46LNmdphuDG9X50Af9igEqKWEpADr1gWQrENQ/C5yJvp3h+e80cU0TsN4hxL/ShHxF5iPOATe9dvcbcv3g5dzosETqo1RcNLhLNU9bdxI01l/UAO031oCMdRSSSkWKzMrfvW9BTubb9xc4/jbzO2gHdrMOc4ZQSqI+0NangkoJYkBOOv4jW9jR4OobmezqsyGyNM3Ig+SFpbr3USqqLfs6xYeThRnIY4dS70E8YIrru4QGsQKZaNexVKrGPDgfxBzWbB8LQ9ssu94STj58ORfsdN0jDIiPr2Mqt0Wsw9Ix+cfneEAlM5uZa1v04FJomWmmjKATLx8rTclODKS+La/Ud5xEgHYaB73QwaeNOog3U9XwGM77CtuLJVzeRX6zDL+ZassLqpTKIInlUnotg7MYYxHuLo0vXDZRgm1DG/n7FUgiFCjKUu3iMJDJtPQJiBzqXvudmiF99QnH+9XSFCUihxNNay/XH+R/77hkm4uU7fRryHHt54iP1F6xBdOzwsCXrn/zoaaKV6C3Kv32kIvAzTWhNCnTIC3DSA4wWMbIuTmEvbTsg9Jh4C0asugtzMggZ9paXA2lOQmiyeBSJ+o8PvbtaiKuQ0UoTemTqNv2WoxLPpB6sSuxpzquhKUn46CViut4AAkN3tyJMWakpe5eC87yBQngba9NSDGEGZKkT83pR1gnnhybt8UPOOp735p5azFG/OOCRuCPdUCI5dYvcHA59AspdJQxJnf66gS7C1ooKEzWEBxo8XDWHvru6EFVaJSibzyFN9X6LNkXL8oF5bE9cEhqQG65F1Nu+ZynS3Zi6mz1AjATN87wUzN7oQmFNLlYnE/SvZSzQ5peEyaQfXhg0NzcnarVIdpS/EcTTIYiSNUvmyhsupGSgLjlZPSIL+TKQYsi1ljyWTxgh5Eq5FlKDXuqjqjyxt3pgQFZ91CR2v
 XCM29eEk
 VEGjbWlcBqCJbg4jL5G+01em+oC824bDYF68wRXbqt4QTcsuIewIfSlezuv7m5Mu0YBnFIHjTqd2U4rL/d47/fb52EaHF7tUgtYVt2q7bSB69LZiLV51g6AnaM0bMlonpxoHS+yLrDcf2DSyUP+q3dv+Lz1ZL8D6mE2wH06InKqIN23GayjLxc7PaRB0v5JvNY0k9R9JZWfC4D9HWtDcAMyc1yOKr6qwKxKwM+L+ofdtp12k9Lzx52TTvhAingku3dbv4T0IHUwaqT3B59AtW2yTNUGgaTv2vryneYIOhm9R72fSpJDYvsKzy0GJUMwZL0ez5rvtbv5cqgxPecHpvPLZHuFR5brw5rR/z2W39r6CyUssN/RRKcCF9ZwwXeWNl8unOp/F1CgjfhajLYsWo9mIHZygHqVbyG3OMcpkaUZjSFujF8v9ew7v/K/552taI0DgohH+ES1mSBsy/XQ6BIoUH86aP1td5rXRKQMgmhvMhr/ivoogDf6GmDTvzjAjWFLejis0uxO/c24xBWhvM+56iyg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__populate_vma_page_range() calls lru_add_drain() after each GUP
invocation. When __mm_populate() retries a single page with FOLL_TRIED,
this can drain a batch containing only one folio, preventing batching
with subsequent pages.

There is no need to drain at each VMA boundary while mmap_lock remains
held. The batches hold folio references, and mlocked folios are marked
PG_mlocked before being queued.

Move lru_add_drain() out of __populate_vma_page_range(). In
__mm_populate(), drain before reacquiring mmap_lock after it has been
dropped and after releasing it on exit. This preserves batching across
successful single-page retries and VMA boundaries.

Keep a drain in populate_vma_page_range() to preserve the behavior for
its callers.

Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 mm/gup.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 331c0ece3a6c8..cf1388abbc114 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -1963,14 +1963,18 @@ static long __populate_vma_page_range(struct vm_area_struct *vma,
 	 */
 	ret = __get_user_pages(mm, start, nr_pages, gup_flags,
 			       NULL, locked ? locked : &local_locked);
-	lru_add_drain();
 	return ret;
 }
 
 long populate_vma_page_range(struct vm_area_struct *vma,
 		unsigned long start, unsigned long end)
 {
-	return __populate_vma_page_range(vma, start, end, NULL, false);
+	long nr_pages;
+
+	nr_pages = __populate_vma_page_range(vma, start, end, NULL, false);
+	lru_add_drain();
+
+	return nr_pages;
 }
 
 /*
@@ -2051,6 +2055,8 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
 		 * Find first corresponding VMA.
 		 */
 		if (!locked) {
+			if (vma)
+				lru_add_drain();
 			if (mmap_read_lock_killable(mm))
 				return -EINTR;
 			locked = 1;
@@ -2097,6 +2103,7 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
 	}
 	if (locked)
 		mmap_read_unlock(mm);
+	lru_add_drain();
 	return ret;	/* 0 or negative error code */
 }
 #else /* CONFIG_MMU */

-- 
2.43.0


