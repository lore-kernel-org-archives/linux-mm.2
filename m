Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 023D5606A68B
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 18:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQdx0klB
Received: by kanga.kvack.org (Postfix)
	id F2A766B00EF; Tue, 29 Dec 2026 13:01:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F01FE6B05B0; Tue, 29 Dec 2026 13:01:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E18876B05B2; Tue, 29 Dec 2026 13:01:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A9A226B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:01:16 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 226F41409F9
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:01:14 +0000 (UTC)
X-FDA: 85597787268.25.6008099
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	by imf14.hostedemail.com (Postfix) with ESMTP id 32CE7100003
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:01:12 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CQdx0klB;
	spf=pass (imf14.hostedemail.com: domain of skinsburskii@gmail.com designates 209.85.214.170 as permitted sender) smtp.mailfrom=skinsburskii@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798567272;
	b=xOaBqszE0/8IxYadyiscUQOORehfGQwrHdNucUXDWYL39o06DlIvs91GCbYeUxw8Hsqc8F
	umNj2cot4jAtpf5O8f9PyMY34i/uujhJzNCxhwd5ti0wljJLQnFjvBFwT6XEmzm/tDADKc
	FsNcuf3SBezOKW4CbIqrTKntLmSfvDI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798567272;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=n/rYejdlsN1HuuU0PYKsI+hNQutHQWfjm1lddRBKeKs=;
	b=6BdCcwk5xphj7w7Nt8+kc8wSOrQPU8BMRpKZRkCvcsNUxAUTfhuKUgqJEobBboHMLq4YW/
	whcqaJJTmmgSWsb19vOkvls8hfccutyeUjyYpAIjjnaAIhiuE45iNa7+F6N/NnN+KhxYPP
	a+IuZgOpyJ7FWoHgxJL9pQzI10Ulkj0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CQdx0klB;
	spf=pass (imf14.hostedemail.com: domain of skinsburskii@gmail.com designates 209.85.214.170 as permitted sender) smtp.mailfrom=skinsburskii@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f721f49a7eso35793265ad.1
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 10:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798567271; x=1799172071; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n/rYejdlsN1HuuU0PYKsI+hNQutHQWfjm1lddRBKeKs=;
        b=CQdx0klBxJQEfsaXCiWaz4A20dzkauCiW2yTi5FbHsxurAohUxHyzMTVNl4jWYy9XK
         3DxkeexLWCbx3WA0LO+CAfuBtC3+eNyTMd6qbA2cDnxmqBkqjIjIs0DxkSRPH6Ew/HiW
         ugs/Aq6X/5ZEIx32wBXhY2CDRI35z+ScrIgwyJLpp5mvYZP6QEK+w77WlDCLvMT86B44
         F8KK4JwlSLe8X3/Cmp58Vb+2wTrXg+8frYNevQMz9TK0LtG6XXQ72ixs9TQujWr+0w2R
         SV6ZLdzMfzUDfwDLzcJUcEX7/EXT+0gYWPrjxSBMPJ/2fud4H6cV0Kl9F/HDWBxRCEZI
         02Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567271; x=1799172071;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=n/rYejdlsN1HuuU0PYKsI+hNQutHQWfjm1lddRBKeKs=;
        b=cnHpV6yiLf4/SPFJOdmh0601acxvtPVZo24k6bRF3T4Z0AC/8s3nhoAqFi5n82cks/
         G2w2QLFlYGfRLwPmsoaoB0rqFUv24oWyPczR+Wtmnsv5X76MZYbqfUGVmGbMCsiUHyq3
         Ym+aYpidyYbPSETRdfDo2rtIoor3kiOKOqdlL8uB0lgfhrtWZC8SIKxbIA+Ci5G5sxBH
         AWoEuD6axSxdAoSYc3XdDDxCvq+lYHdJIZGaTtE9mbZV/gfChEFjHGwfEQ7q8u2+wkTS
         AWYUV/MUkY3/Ydtc23ya1ovEZ3kYHLXB8K6kWj5l0/CZvvz+qH+Nn9VN87ajXhV4wBfg
         3jWw==
X-Gm-Message-State: AB4q+uEV1/mGEqHx8G3bzrd5Qd8ykj43hxZgCAXn/XDWz9hVv4PNFB6J
	twx7pYySDgI4PVTDC4PZ5OO5kVyxZoWkFEHIjN2EY80LqfkJxX3pLGom
X-Gm-Gg: AZFdTZet9GAQ1EQK4BDUUrqaWEBD20bWZw3BcD2sJ4Gr2Df2DSYhTxuqRld6VxU0wV0
	GOIPr68O0Z6Tne2dW0RIo0dDsqjxNVP9DExhx/ArWuiNHOaUgZvPsY2aQ7CKCdgwk1Wygutce05
	9mPYkbT4RJrOY4FTeg1IHpwjdSLKawCG8fxrCC2Sd8zovQ63J/XRVRVCaz77u+RxEvg2mCOWzt5
	kdRDrKzL/s/AyQSUIvdrxFhhXvN65QEfs9iRhjvkF3tEY6W67LofBICKjIQvuQLN9fNcbXZrLza
	dS3C6QyShP/UIdJv+svQQEKqZTnLXrhB7B7XRiq89QYMHTNVnL9GaGKosDPBcdflg0UdBJvvf6v
	+ylhV/JBfXxW1F6UheXRHg7xjz6/XCIGd1PtGEbapr7VgUpo/bDfEqBQwOnTCpKavHtCPb8RL2q
	8fAPqXW2oN/doV20H+dxGumgDoiIikum6abZKNFv8saOLb3NSMRmNNglj/zBopXDxuNqqKVPC0Y
	R2sqOft5cleF27l5O8sxau2Qv47y9dpFCPOACBN5IBD5DKztbb0+0qnlgVQlIwaBR9pJsqPVYxD
	oAsiQpR23uVZGZNMzc9lt+bRRQKCbDlC9a8d7iV4vb4XhyOpjXHPZzXYDA==
X-Received: by 2002:a17:902:f790:b0:2f7:6f9a:34fc with SMTP id d9443c01a7336-2f7723f22b1mr173195915ad.69.1798567270791;
        Tue, 29 Dec 2026 10:01:10 -0800 (PST)
Received: from [192.168.0.160] ([76.135.114.51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm22965400b3a.49.2026.12.29.10.01.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:01:10 -0800 (PST)
From: Stanislav Kinsburskii <skinsburskii@gmail.com>
Date: Tue, 29 Dec 2026 10:00:41 -0800
Subject: [PATCH] mm/hmm: preserve range walk progress across mmap lock
 drops
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-hmm-resume-walk-v1-1-affdf780d8cf@gmail.com>
X-B4-Tracking: v=1; b=H4sIAEj1M2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNL3YzcXN2i1OLS3FTd8sScbN3UlLQ0Q2PLJFNjI2MloK6CotS0zAq
 widGxtbUAGVcXw2EAAAA=
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 David Melikidze <mezigore@gmail.com>, stable@vger.kernel.org, 
 Stanislav Kinsburskii <skinsburskii@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798567269; l=7677;
 i=skinsburskii@gmail.com; s=20260722; h=from:subject:message-id;
 bh=mJnFcCqNUr/kWbjvUi0uivkMemmMLYo5MTLiX33sMTg=;
 b=rSDPJ4tvfHPAo1Ns4k6cierQXZrFvz7EYwOBHH0eNNURwBswYEfrchq2QjKi5EpKpGlEjwA/Q
 sCmvfGafOLZAfQySDqqWi/kkykwrub7jrzoEEs1iJbBiCFSDZn76fa0
X-Developer-Key: i=skinsburskii@gmail.com; a=ed25519;
 pk=bDpriHBYgeTdkIDweZDCemxsU93neJBOCn3YLIuJpnE=
X-Stat-Signature: 8ieuibqnmah7fmyqok6t978yxbfa7yjs
X-Rspam-User:
X-Rspamd-Queue-Id: 32CE7100003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798567272-822113
X-HE-Meta: U2FsdGVkX1/K44Hh05oM98R5U7gnVugca6meay8r40sPiOCL7ZXUJxJj6qakuddtBEdBZf+7J3Vz741DcidEmp6WoXHpJRN2J29wHlCd6GfAr9WtmSwOjMmKD7L3ApPkcc6koKQbWtDz14WwAiVB/W3CMk9vGsfSepHXs2auRWjURFym3I0lDknJ2GTvR9YxsNjNbTmyuq01hX0eLKKeDX427Bd4Q8xh7hJSi3nkgNXOyPN4UkxKt2hAH4ujfkKWch2qhAcrwWnT54uwueQN2iCDolznHMqK/ShJAlJS6etWPLuw5EDOI7lz0n5zMC9dlpDyPYD7EPp5gyvLsBOdeg8L25h4vlu+EULdSu33/tDYYa6qHvS5ZLmylk+ByHekYDFa5GWg1RREJZwPrDDQ94tbp3obi8p5S7A9HxCDPjVWCSnLVpcnboaI45QVEvRZLEGqet1oSsrnrwGOTrRtvk5v06z5F/nvXWtLdDVsvk5O0fKjOJD2mRwv+pegMBIRJ9mHzR4tUXYIF9+l/AkBDZ+unmEmcKWaX+636JsdlPcS+BKrZOFquNjY5FpL59S/jCwvHKD+ecm0Bu1P+wsU01BBjnYA6Y0h9kg0qqwffEcQySXJO8hJMt6mknrWjupXpj39RYp/S89B1DxZF8feCD9WkJ7rAXBz6qypNhpEbSTtYVjE4RL6K11oNsrMWKDehqa+uddvKYVAotoHs4cQp91L4wxK4rAU0IbcMQ7sHveY6BXqwbtzRazNgV+6GCYXKEZUfbk0gypPG4rScTNld/lWBJaKnerl7x9axw055W9MIOtD2wbcbsB95zxdaiYjz4co/4AqMMtFG9l2sOJwibqny+MLKTSIQgtWVit1VA++UmNYcfMtlkNLlSCXLOZulJo+/sD6ZDkTj8AoAK2E4thn8H4DiwrZt5NGCHDMaL1z3bzFgKkd6ZXD9ORBn22g5q44bemRIpNwZpu/wqG
 7g4zl5yp
 GdFUhNnPzdfQXv390LZUYIQwRSfEDqsQazVPYzWI8EEJt7mfRcF6S2O7YTF86z+PWNVgfE3oCH0KhUtCvjEBJzWTGac5sSNttXP4z4AksvUz5RI2FrEP0I8WW5KK0takk9ePNiCZm0KkhRAZgB1Uc0uX1hKgWiHbBbE/ksYfKlnVmXcFBlsk7VQsfQs6A1ZpyWTQWBiHpEz4f28nBq1gzjNWfYFEj+H0VgszB2emQsVLQQWMepfthXMXqUqn20R4XxpTy43KqvoqGkTBpacqVzfGYTazRPLwHpfIhg2UghBJD92UYdndV4KObPj5B0dYhN3M3tT5HRX4awMR7i5nqvtuovMyMBeveKJUkDiAKl8eoAufX132ZIos+bLjzeYlwEko5FvASqM85FGKjXxLpIhTiKKYEF/uVWsgv5JpQjsio5au5ePlGijYIXWBCdQx1/hDZG0gjKSrBrxFmAR9Yw/hJLAEBx/Q9DMBxEHwmxB2kVFENqL+XWGsO3XTSI5j1ZR9Ra1jHTgJszUxXsvNaja0WyZVhGJAoh5ikcFb15pmXJ+SmHLsvJ2s92rtI5muyKqH5PnZCeO3nfXwJ5zSsjQtPFV2DDFenHv2qYmb358JnhJ9BASiUBpNUo5AS9nS5Fk+dFEiKdO6fup2D7NklodC8nZy8TiVdkSiPfvBOgGm+vnQHbcdEaSI63Mfs4jyllI4p
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Faulting a large, previously untouched shared shmem mapping through Xe
userptr causes quadratic page table walking. A reported 172 MiB mapping
takes about five seconds to import, whereas prefaulting the same range
reduces the import time to about two milliseconds.

A shared write fault can drop mmap_lock in fault_dirty_shared_page()
after installing the PTE. hmm_range_fault_unlocked_timeout() then retries
hmm_range_fault_locked(), which initializes its walk cursor to the start
of the range on every call. Each such fault causes HMM to walk all the
previously collected PFNs again.

Keep the walk state across retries. Resume at the first uncollected PFN
as long as the notifier sequence is unchanged. If the sequence changes,
restart from the beginning so that previously collected PFNs are never
reused under a new sequence. The caller still validates the sequence
under its update lock before consuming the PFNs.

A modified test_hmm ioctl requests write access to an entire shared
memfd mapping in one call to hmm_range_fault_unlocked_timeout().
The first call faults in the pages (fresh). The second walks the same
mapping with the pages present (warm). Times in milliseconds:

             Fresh              Warm
  MiB     Before     After    Before    After
   16     39.971     3.477     0.024    0.023
   32    145.195     5.863     0.034    0.044
   64    410.411    12.071     0.058    0.087
  128   1648.053    23.640     0.110    0.161

Doubling the fresh mapping from 64 to 128 MiB now doubles the fault
time instead of quadrupling it.

Codex assisted in preparing the fix and commit message from the report.

Fixes: 121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap lock-drop support")
Reported-by: David Melikidze <mezigore@gmail.com>
Closes: https://lore.kernel.org/r/20261229142605.32508-1-mezigore@gmail.com
Closes: https://github.com/droogie/bbhost/issues/242
Cc: stable@vger.kernel.org # 7.3+
Signed-off-by: Stanislav Kinsburskii <skinsburskii@gmail.com>
---
 Documentation/mm/hmm.rst |  7 ++++---
 mm/hmm.c                 | 43 ++++++++++++++++++++++++++++---------------
 2 files changed, 32 insertions(+), 18 deletions(-)

diff --git a/Documentation/mm/hmm.rst b/Documentation/mm/hmm.rst
index fc1b8dc19825..089859825a03 100644
--- a/Documentation/mm/hmm.rst
+++ b/Documentation/mm/hmm.rst
@@ -173,9 +173,10 @@ for VMAs whose fault handlers may release the mmap lock, for example regions
 managed by ``userfaultfd``.
 
 If the mmap lock is dropped or the range is invalidated, the function refreshes
-``range->notifier_seq`` and restarts the walk internally. ``-EINTR`` is returned
-if mmap lock acquisition is interrupted or a fatal signal is pending during
-retry handling.
+``range->notifier_seq`` and resumes the walk internally, restarting from the
+beginning of the range if the notifier sequence has changed. ``-EINTR`` is
+returned if mmap lock acquisition is interrupted or a fatal signal is pending
+during retry handling.
 
 The timeout is specified in jiffies; passing ``0`` means retry indefinitely. The
 timeout exists to preserve caller policy for repeated mmu-notifier invalidation
diff --git a/mm/hmm.c b/mm/hmm.c
index 4d4d176253d7..d0ab315e634f 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -698,13 +698,9 @@ static int hmm_do_fault(struct mm_struct *mm,
 	return -EBUSY;
 }
 
-static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
+static int hmm_range_fault_locked(struct hmm_vma_walk *hmm_vma_walk)
 {
-	struct hmm_vma_walk hmm_vma_walk = {
-		.range = range,
-		.locked = locked,
-		.last = range->start,
-	};
+	struct hmm_range *range = hmm_vma_walk->range;
 	struct mm_struct *mm = range->notifier->mm;
 	int ret;
 
@@ -715,8 +711,8 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 		if (mmu_interval_check_retry(range->notifier,
 					     range->notifier_seq))
 			return -EBUSY;
-		ret = walk_page_range(mm, hmm_vma_walk.last, range->end,
-				      &hmm_walk_ops, &hmm_vma_walk);
+		ret = walk_page_range(mm, hmm_vma_walk->last, range->end,
+				      &hmm_walk_ops, hmm_vma_walk);
 		/*
 		 * When HMM_FAULT_PENDING is returned a walk callback
 		 * recorded a range that needs handle_mm_fault();
@@ -726,7 +722,7 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 		 * now-present entries.
 		 */
 		if (ret == HMM_FAULT_PENDING) {
-			ret = hmm_do_fault(mm, &hmm_vma_walk);
+			ret = hmm_do_fault(mm, hmm_vma_walk);
 			if (ret == HMM_FAULT_UNLOCKED) {
 				if (fatal_signal_pending(current))
 					return -EINTR;
@@ -735,7 +731,7 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 		}
 		/*
 		 * When -EBUSY is returned the loop restarts with
-		 * hmm_vma_walk.last set to an address that has not been stored
+		 * hmm_vma_walk->last set to an address that has not been stored
 		 * in pfns. All entries < last in the pfn array are set to their
 		 * output, and all >= are still at their input values.
 		 */
@@ -769,7 +765,12 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
  */
 int hmm_range_fault(struct hmm_range *range)
 {
-	return hmm_range_fault_locked(range, NULL);
+	struct hmm_vma_walk hmm_vma_walk = {
+		.range = range,
+		.last = range->start,
+	};
+
+	return hmm_range_fault_locked(&hmm_vma_walk);
 }
 EXPORT_SYMBOL(hmm_range_fault);
 
@@ -782,7 +783,8 @@ EXPORT_SYMBOL(hmm_range_fault);
  * The caller must not hold the mmap lock. The function takes the mmap read
  * lock internally and allows handle_mm_fault() to drop it during faults. If
  * the mmap lock is dropped or the range is invalidated, the function refreshes
- * range->notifier_seq and restarts the walk internally.
+ * range->notifier_seq and resumes the walk internally, restarting from the
+ * beginning of the range if the notifier sequence has changed.
  *
  * Passing 0 for @timeout retries indefinitely. A non-zero @timeout is a caller
  * policy limit for repeated mmu-notifier invalidation retries. HMM does not
@@ -799,9 +801,17 @@ int hmm_range_fault_unlocked_timeout(struct hmm_range *range,
 	struct mm_struct *mm = range->notifier->mm;
 	unsigned long deadline = 0;
 	bool locked = false;
+	struct hmm_vma_walk hmm_vma_walk = {
+		.range = range,
+		.locked = &locked,
+		.last = range->start,
+	};
 	int ret;
 
+	range->notifier_seq = 0;
 	do {
+		unsigned long seq;
+
 		/*
 		 * If the previous fault dropped mmap_lock, then the fault
 		 * handler made progress. Restart the retry timeout in that
@@ -811,8 +821,11 @@ int hmm_range_fault_unlocked_timeout(struct hmm_range *range,
 		if (timeout && !locked)
 			deadline = jiffies + timeout;
 
-		range->notifier_seq =
-			mmu_interval_read_begin(range->notifier);
+		seq = mmu_interval_read_begin(range->notifier);
+		/* Retain collected PFNs only within the same notifier sequence. */
+		if (seq != range->notifier_seq)
+			hmm_vma_walk.last = range->start;
+		range->notifier_seq = seq;
 
 		ret = mmap_read_lock_killable(mm);
 		if (ret)
@@ -824,7 +837,7 @@ int hmm_range_fault_unlocked_timeout(struct hmm_range *range,
 		}
 
 		locked = true;
-		ret = hmm_range_fault_locked(range, &locked);
+		ret = hmm_range_fault_locked(&hmm_vma_walk);
 		if (locked) {
 			mmap_read_unlock(mm);
 			/* Only act on an expired deadline after an invalidation collision */

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261229-hmm-resume-walk-edff139b5323

Best regards,
-- 
Stanislav Kinsburskii <skinsburskii@gmail.com>


