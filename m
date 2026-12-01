Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9255D606A331
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h9L0D/Ss
Received: by kanga.kvack.org (Postfix)
	id 50ACF6B05F9; Tue,  1 Dec 2026 10:08:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4E1F96B05FA; Tue,  1 Dec 2026 10:08:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3AA1A6B05FB; Tue,  1 Dec 2026 10:08:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ED92F6B05F9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:26 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 544EB80EB6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:26 +0000 (UTC)
X-FDA: 85495745412.28.7D2D8B3
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by imf13.hostedemail.com (Postfix) with ESMTP id 7497F20014
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:24 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="h9L0D/Ss";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 35uIOawoKCEcs2qx3pq2xwpxxpun.lxvurw36-vvt4jlt.x0p@flex--jthoughton.bounces.google.com designates 209.85.210.197 as permitted sender) smtp.mailfrom=35uIOawoKCEcs2qx3pq2xwpxxpun.lxvurw36-vvt4jlt.x0p@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137704;
	b=vHFQDPFHknGurhrziw4LplDv5QLmNzu34wcLlp9OUXoXFWuCY0s2Bsnl1v2UXwxfYQbzDJ
	aUThjvrFXhmgEOQMiDpLU8TTG6koFtabpmD86EwPP0BZmjS4GRqX9bRRT/EncuD0+j1p8O
	Mco5ltwS0SdvdryuAFFGSk81VdpN02k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137704;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZrCJGZFxbXU9jvLFVeACOYLkv/eU1ESZCXNIzm92cUw=;
	b=piAmXSQ/TTD69ZQK+Y1ANqRt4I/wNdzZHlxsKlEn+s+SEAl2xnsONNY7oshgY2WEA+NcEL
	7qdNnhZFFUPDPgpHY6IBJlBzzVL3SESj2Q0Acbupg63GlXxmudr3125gRMETEwOL73SfbJ
	ZhjMcE1eJSykSIRDc6KF+qEAsSRl+SU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="h9L0D/Ss";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 35uIOawoKCEcs2qx3pq2xwpxxpun.lxvurw36-vvt4jlt.x0p@flex--jthoughton.bounces.google.com designates 209.85.210.197 as permitted sender) smtp.mailfrom=35uIOawoKCEcs2qx3pq2xwpxxpun.lxvurw36-vvt4jlt.x0p@flex--jthoughton.bounces.google.com
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b647bbf8a9so10615161b3a.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137703; x=1796742503; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZrCJGZFxbXU9jvLFVeACOYLkv/eU1ESZCXNIzm92cUw=;
        b=h9L0D/Sss9WiftoXegajHXg7UbMd03Lu5bNkXOMdvcttTZyQ3y7yy0PwcXsjwS/5cA
         iBY2as5ndBmv4QDwqDlE8PPKXmsBrHTjUnsPayWfyh7S1sOqMEmbD5dWUTS+cYuCBC2C
         RzRUTBk98sqN1ikdXlkDrJXUeq7+/GGSz//K+500BXwZq9PFOKTRrkpyDXITuBaBFRGn
         Pc/DAK/9p7h51GAu1iykwD7qMVnabDNbc4gN7yvaPaWNG6wfIyzpULktyA4s3adeG1XT
         supPS7NHAtvXFEty8d2ko03qkKBZN4v1ljG+zZ2X8zfGUEZRbP4a8bqq+HYhdklzsVFW
         +FDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137703; x=1796742503;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrCJGZFxbXU9jvLFVeACOYLkv/eU1ESZCXNIzm92cUw=;
        b=0/fwnTMCoDqeTBqu2cefPJGjDIcNw09VPkm9nuo+Uai87VI7tXW4CFqrQislI+vCxA
         41iCBrG7aSvCNJOq35H7SNmsDYDaKAIuEPtmw/xNnSMM/c588npSajlF/VxMV95+Fc/y
         h3INtt0dso/h8doo4AveQapfH6asW2B93uIEYD976vNOPtcQkTija3P5Ybme5SeergBo
         rF3Phdnz3ywbZ5/Ne2AoDA7jVu0gPrLz70CsGSUPQrUsULZPOpcyYkzJdMmti4kCCw//
         L47dNXfj4PsdtQcpRRnVn9NQC7ktF2y98EFK4DhlDa3xpVvJ7rKCZRc1STlGN/Jo6QOi
         aGow==
X-Forwarded-Encrypted: i=1; AL+hErGqFk1cxeM9cZ3DBUyWYu2Kybqv1pmlaWJU+eciIkRqavb5u1lCUDM6GEDmqPFGZUtrsQ9aGm1qIw==@kvack.org
X-Gm-Message-State: APuU4Z+Sgt5Xyoa6iMA2+8jhLzzyjZqXCuRMt+vIwhnJusE9FzqiP9x2
	nSxFSfTCrZkOV58x6ogPn6r2HSRcGZLTdsDJltRBkc97tLWimD9JuJsAVShomk6kfkkZGqEtVYF
	ePPha1dNRFLY+KePAmAvj/w==
X-Received: from pfbmy11-n2.prod.google.com ([2002:a05:6a00:6d4b:20b0:8be:87fe:7950])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:1a8b:b0:8a0:3072:ee9 with SMTP id d2e1a72fcca58-8c87b4f01e1mr39422296b3a.13.1796137702764;
 Tue, 01 Dec 2026 07:08:22 -0800 (PST)
Date: Tue,  1 Dec 2026 15:08:00 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-19-jthoughton@google.com>
Subject: [RFC PATCH v4 18/18] selftests/mm: Add HVO pmd-split fault injection tests
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 7497F20014
X-Stat-Signature: bitiwuf45c7kcpxn38in4dunh9homqix
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796137704-46798
X-HE-Meta: U2FsdGVkX1+WWZLlkEgSaoKls5eysKYFTStYUt1NBgjn/zTV4fDm0CVV4yU6wycjflvKZBlfvGK0Alga8abLPRp1CZB+Ri5L7KiNn6tOWOvVFvIBYkTGCO8RscFsN1Ebl58VtfI7ORKdY7arSNzYkeiF3sZrgfH8IM2+ia8KG+UKy2DZUB7I4ucv8ZGnpoYLYA+JwYCzC6RYaxE1P28v2H+i+WQl7rRR//e3/b/vucHO81+SM0i0d5/xPoQ5RbyTRGsLRz0Xn/hzYb+Krrblw73Ctb4PkdU23el8kqCmlpG2yzthzqNXXrNeSOLlQFMWE88P9vSMDKx+U906gztD+njNlcT9ZwEYMx2uuBynDYDAsGwi+RDNdCsfXU+Vp20bJANy86Ub4lnqbFNErmcp/m+BAC3XULcnhTBQG0pmb8/6OfElt+PU14ObP+WrT7aJFnq5e0ydncegcPNcia4NDJ+yuPPpNiyoEBxCPSPg7N4qQJSTvFkF4XpO03jIw0BEKCaAKu7aiI4+6IkPyAdWgDO91sZuof1791R5+kvhBWu74WhZuFwApfaG4zD85+B13ll+ejhIfbMJotH5waZmwDSPnsqZf37S60bRnpSeM4ZaO6xd8Mb8nmQRSXyMssqPGaj3NvS6Wp4D8hhgitXjpXxXtTYUC6kCKzyeP059gTSVXQtjNZkSLpMimvVyrdEO+zw46mB7hbjQT5XoiRFJHfNVtfvmk4vNRdayX5bc1ojjPiTZNxVx/6e0SaCYCdi6wi19F9GvaoVqieuOfen35nl5tjMnXHsmQI53Mzlp7ZdUUzCndjkkB+yEtFfdbiFCFDOg8+mdFBz0Ad/VDTILCildNSV49Ep2JpkA5UbG6+qzMZZue+03XoDIOnYCy92+ZK4QCy++xUbw721b3U9yNd61QZn896o0mfPy4I6lX+lZejYb6JzlekzpiRObP8SyRz30449FdDLoHcmp/8G
 m1OpaGoK
 drKzMIySVSRtcCzZ1hClX+werQMLE522d8fdeQlwH+nC38F/o6tL//jdYCamA85OOGWAeOp3UcIVLpYAes9VyWcmBYCYvyjmfXg9tZ7Tjt4jz9Hs/tWvYslUgJkK7tifttXZRMynPyuyRHrqdsZ997uX3NwSv7bhPkcyY+8hTH3UM8HFeDDVy2ABBbHg+vIlXXZoGGmf+YGidzdpPjVHOWa+BzWuLGI296zD4CG5GkVAu2oR3WFEyCErX/6olQ5omlOCA4vU/95WVObAi+f5d0TIomwxtvZROylueFN53J5XVRrY3mWaGMoFUJhGkGfhpDyzhxpCXo3XDsSfT4L6dKDrxttj75gn95bmhVOCUAkwH8EbQSKDKxGES8ivPVt1aAeDWkh8XjKZblCC5fdowfB04Vfw1sBq8BYtk1H/of/DuFugv0FA8a25uaZTGyQhheVxlOVXVBQ7qSUbYSaTnkS5cI6Jm/4CQoxlN3HUqD6Gu8gHe0VxN0GWRs95j4gxRmkg6MP5T+SjWetTYxAutwSuc+X3A17U8PSVQZk0TeZjI8o6d3zhQPBzlcW0D2RvCr1/gCapQkxy2cxneRmfw6886UveiuJcAg5cwS5DzwABx1xZmnYDbWJZnrptm/NBQIpR/SyWhYUKyPQVEwpizyjWqenKaEpSWeTTCYe48ugFOeSUNkuqoWZCnxVYyz9+ze2ywgT5N8nmH31XoJLJkHyYGIdQa4sn0iz5v2WROCdoNwWDbFpSM8y3IdDARg9LT4UUWcmXB3uOHgJNooPuO5tS96Ooy/oaTvmz92hMTE8PgY48=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Run the stress test with PMD splitting failure injection enabled (if
supported). Keep in mind that vmemmap PMDs are only ever split, never
collapsed back to PMDs, so run this step first, before the main stress
test.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh b/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
index 61b7fecb1141..0bb8c264c25a 100755
--- a/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
+++ b/tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
@@ -4,13 +4,16 @@
 # Stress test for HugeTLB vmemmap optimization (HVO).
 #
 # Phases:
-#   1. accounting: allocate N hugepages, check that nr_memmap_pages +
+#   1. pmd-inject: churn the pool with fail_hugetlb_vmemmap_pmd enabled.
+#      Runs first because vmemmap PMDs are only split once, so later phases
+#      would leave few PMD splits to fail.
+#   2. accounting: allocate N hugepages, check that nr_memmap_pages +
 #      nr_memmap_boot_pages drops by exactly N * (vmemmap pages per folio - 1),
 #      then free them and check it returns to the baseline.
-#   2. stress: churn the pool (optimize/restore) while concurrently reading
+#   3. stress: churn the pool (optimize/restore) while concurrently reading
 #      struct pages (/proc/kpageflags, /proc/kpagecount), compacting memory,
 #      and optionally reading page_owner and offlining/onlining memory.
-#   3. pte-inject: like 2, with fail_hugetlb_vmemmap_pte enabled; this hits
+#   4. pte-inject: like 2, with fail_hugetlb_vmemmap_pte enabled; this hits
 #      both the optimize rollback and the restore (partial HVO) paths.
 #
 # After each phase the pool is drained back to its original size, memmap
@@ -296,7 +299,7 @@ cleanup() {
 	local t
 
 	stop_workers
-	for t in fail_hugetlb_vmemmap_pte; do
+	for t in fail_hugetlb_vmemmap_pte fail_hugetlb_vmemmap_pmd; do
 		[ -d "$(fa_dir $t)" ] && fa_disable $t > /dev/null
 	done
 	reonline_blocks
@@ -374,6 +377,7 @@ accounting_phase() {
 
 echo "$marker" > /dev/kmsg
 
+stress_phase pmd-inject fail_hugetlb_vmemmap_pmd
 accounting_phase
 stress_phase stress ""
 stress_phase pte-inject fail_hugetlb_vmemmap_pte
-- 
2.56.1.839.g22a8290db9-goog


