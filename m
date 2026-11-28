Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CF16606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 19:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZypFNHP8
Received: by kanga.kvack.org (Postfix)
	id 0621C6B05BB; Sat, 28 Nov 2026 14:00:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F061F6B05BC; Sat, 28 Nov 2026 14:00:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D59E16B05BD; Sat, 28 Nov 2026 14:00:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8BA676B05BB
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:00:51 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 114691C3E0F
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:46 +0000 (UTC)
X-FDA: 85485444492.05.B547EF4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 5B1A8180006
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:44 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZypFNHP8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795892444;
	b=yS+sE5loNvGcqEN54PoFLCBnmhYH2HBUx+RzBteZ/eNFfG85M9AdEZUpiED74r9GOysMMI
	DalBOFCkVdGrGaQ4qJpsXCk1tyrnkxv2+iVmnUPPHt1R7dAKWiTm7piQL2ATRWaqImpKXH
	kjtTy1eEA3ZeAQbgM6bkIWA1YRoRiZc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795892444;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9U9C62lmOkyzoqlQRfq1910+hM/DPzph/zq/GHK+ls0=;
	b=PggT50QhLWmRSKxCK4IdEewe8cqzGvuOwrh7AYc1zhPGjyFahDJeCz0LurCd00TyDsbaHZ
	yhY+eYVCZndOkmXnfiop6CzucKjCt7igJWdREsH3cM1QOnDSECJooP7LD35128TilN07jy
	cXuUSMLCA4EPmm1pwdWbUZ9YM/ikDZM=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZypFNHP8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EFB0144EB4;
	Sat, 28 Nov 2026 19:00:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8C071F00897;
	Sat, 28 Nov 2026 19:00:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795892442;
	bh=9U9C62lmOkyzoqlQRfq1910+hM/DPzph/zq/GHK+ls0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZypFNHP8baaBWJLByYKfEiC2xPS9489ZxO2ss64YtRBk+rvDFGKvuE4zx9l/fMN/E
	 LtxUPZL+Wjx74NMJc9FGrTGllX43zlJJNReCFcH4JG/gLOF3P05hLgyv0eqKXraxis
	 FVi+o1N4OA78Tr5QUPVDPqRPTqexqNCt1SLuvNmR4Ij8tvHAk6qNMTTgXv8LU1WOQN
	 NE3CDRhHLR/vYxjqVXnBnnJNDAjC6fO4+jrrzxARzy+u+6pIhw9z+wycVMRavI9yd5
	 d0UGYL/EhVYGFEMEbKQtqskJwipTL3oLIhztGUUqsEjp6FqOWNEWJtnDqtjZdVuJ3i
	 eaYEkULYS/SDg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v4 7/7] mm/damon: update file intro comments to call DAMON just DAMON
Date: Sat, 28 Nov 2026 11:00:32 -0800
Message-ID: <20261128190033.164440-8-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128190033.164440-1-sj@kernel.org>
References: <20261128190033.164440-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7curpieipo93odohuammyuxwfmxwrqn5
X-Rspamd-Queue-Id: 5B1A8180006
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795892444-531341
X-HE-Meta: U2FsdGVkX19ioI+uNO6RDGehe2Jxx4MxAnNfpYPJFrz/UrpLeKdH4wUcncHLadXOwNaw5yE61HXNLmQR881HMdtQjjC4oQW3ThkVQX74Q4WVSOnkEIayaPdpEmrJeQbgzmSI1/qa5pV/1ZrT1PfR6Cv9U3j5ESbYurTunQWXtmx4CfX0Y7rqqPy7N27nYxwBPsscWojzaEIHsRlbk8fkXKw/I2dKhZNRd5o3CG12bXB9SLoyjKKGAqnGPfzZQvaEPzh2gO0bjC7S/dV+E7QCrDSMwzIEG+C1TTCLmkdV5YmOIL58YT8f0N5QEn23BiVk6BgFCb5Q9GUmJVYr1dvf2wo7lBoaZ7B65AtbdIHkI5QU5QAMdPEVtaRBbM2k7gnabZkzIPzWOQ9EoIAB3z8Th3vmpnPwabvjCxl07xy2GeJkoxyEdfhBPcDipDpPx7/DBbihWrj2mX9YceG7SNjOvK7P719+t3ycF5RUOE0hSSay/FmUIQfciuYy7sq9UZuy7rHkXBSz6G2D+bQbRMhqJNB7jgFF1KS732DgLhC1jlfUSrtF4VyY6yKIsCWABKe4ix7iqery5QH1V4Gv0iOgs7vSQ9s8/t2LKfJ9hfBDSZ+djj+MZI4xbQhBSBTCB7XIDOcqQj8IiD7AvSpw3umYj525B+Hto8ERFSM8yeIaXUw/pd9t0TCs8sppa5QSttXYN1n+sPyeHEYWiUmHJ6TUWxW0N1lJ1uGhdlpqqPcTDawRh/NnxgvPdjsPAy9tvqfAoWu2Jcih2jO4cgRggjXATwRHFvdODfjePTJ54BewR3ct0QqfkVDSojjHdFtAln7VIFyDN/klpQ1qYEtr1XanuVxLWKBhz4nbcWnd94xvPUo6JSMZ/mFzRd7hFHz3gG3dShFT9ShjGKDNYOra0aOhsazz62hfouInNz9RaHNSFRBYCTqhSv4iouX+aw4hh2GH+VQ0cU+v9WdI2XNhdBk
 wOiRAvm0
 dizh3t//9jWHCkiO7dkZ/xPysitj2pVyonfefm1zWTJfKNIdcadEkrCIa8iRY0HU/NMj5aj1Nr7f/9DoUZmJS82ayfsT7d4RWDUEFgdhPPjCjhr/RoNTmbSGzx9lvKPrqnGef6hlWGrFDadcKfPq0UpADqjx1PLiohr1iKvEJLZNNh07nPNaimfdwRtHxEOGLtk15SYCrWocIRW7lztZwP0MEKjIxs7lwJazyHt1mJUQIJgQ0hjOvyqDOuCtQAQezpAnHLevIugkPLGUSDOqoYTMa6UhSVUOx+JwIQGg0qVTCP6+ORIsdbd65vukmBr+XxmDKngayBURiADdmNjqFihCmjWg7esHtLjPIC4tgprSBg2dRJSq2O2YJxTX/664OeoN1cLITXRRnt62Z0RVAd4OdNQITw61aUFPkaDzzhUlS6zcPuXf2w6y02o/5zrFD7YpSa5GhWk1qX6rGKnMQfbKq0w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMON source file intro comments call DAMON as Data Access Monitor.
Since the introduction of DAMOS, DAMON has been somewhat more than a
Data Access Monitor.  Update the comments to call it just DAMON.  Also
some of the comments are not appropriate.  Update those together.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/core.c              | 2 +-
 mm/damon/ops-common.c        | 2 +-
 mm/damon/ops-common.h        | 2 +-
 mm/damon/tests/core-kunit.h  | 2 +-
 mm/damon/tests/paddr-kunit.h | 2 +-
 mm/damon/tests/sysfs-kunit.h | 2 +-
 mm/damon/tests/vaddr-kunit.h | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index b791a2621bd6..fa32ebf7ad09 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * Data Access Monitor
+ * DAMON Core
  */
 
 #define pr_fmt(fmt) "damon: " fmt
diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index 2216a0023154..38720794c9fc 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * Common Code for Data Access Monitoring
+ * Common Code for DAMON Operation Set
  */
 
 #include <linux/hugetlb.h>
diff --git a/mm/damon/ops-common.h b/mm/damon/ops-common.h
index ee2705825100..aabcf09ff501 100644
--- a/mm/damon/ops-common.h
+++ b/mm/damon/ops-common.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Common Code for Data Access Monitoring
+ * Common Code for DAMON Operation Set
  */
 
 #include <linux/damon.h>
diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
index 4446574a3565..73c3bd6a9612 100644
--- a/mm/damon/tests/core-kunit.h
+++ b/mm/damon/tests/core-kunit.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Data Access Monitor Unit Tests
+ * DAMON Core Unit Tests
  */
 
 #ifdef CONFIG_DAMON_KUNIT_TEST
diff --git a/mm/damon/tests/paddr-kunit.h b/mm/damon/tests/paddr-kunit.h
index 2b11f0e67a12..547e1b3c989f 100644
--- a/mm/damon/tests/paddr-kunit.h
+++ b/mm/damon/tests/paddr-kunit.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Data Access Monitor Unit Tests
+ * DAMON Physical Address Space Operation Set Unit Tests
  */
 
 #ifdef CONFIG_DAMON_PADDR_KUNIT_TEST
diff --git a/mm/damon/tests/sysfs-kunit.h b/mm/damon/tests/sysfs-kunit.h
index 16373ba751db..c2bba2e01301 100644
--- a/mm/damon/tests/sysfs-kunit.h
+++ b/mm/damon/tests/sysfs-kunit.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Data Access Monitor Unit Tests
+ * DAMON sysfs Interface Unit Tests
  */
 
 #ifdef CONFIG_DAMON_SYSFS_KUNIT_TEST
diff --git a/mm/damon/tests/vaddr-kunit.h b/mm/damon/tests/vaddr-kunit.h
index d61b503e319a..979e459327bf 100644
--- a/mm/damon/tests/vaddr-kunit.h
+++ b/mm/damon/tests/vaddr-kunit.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Data Access Monitor Unit Tests
+ * DAMON Virtual Address Space Operation Set Unit Tests
  */
 
 #ifdef CONFIG_DAMON_VADDR_KUNIT_TEST
-- 
2.47.3

