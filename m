Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74812606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcdYPolu
Received: by kanga.kvack.org (Postfix)
	id 406116B05BC; Sun, 29 Nov 2026 14:14:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B6946B05BF; Sun, 29 Nov 2026 14:14:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F3EA6B05C0; Sun, 29 Nov 2026 14:14:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9C6126B05BC
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:14:30 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2CEF3A85DD
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:30 +0000 (UTC)
X-FDA: 85489107900.09.1C6D8CF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 9029114000D
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:28 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hcdYPolu;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795979668;
	b=AcKlVDtreobSrTdepjzoP5oj+R5o9FJa43uS7Qh5sPKehprs1SFegC63PTgfgGmy2wq3zH
	lCWow5Rzrct3lXSWWt4gcAnRkX3hIfjWUI4nkzpy42idJhwQL0m96Uase6VXNVD0UKEhJt
	WxQJ4lsMbKBiYZHi/ADgbhb4b2MGvsc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795979668;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8lVKxz+joDnLLPhPNumm7n+A9qO/X3N0kzgx0OjgHtM=;
	b=C8GZyXv7B7tthVo06KNwtcJXwDlKPNaISPhy6mgdvACcmVGTyk8LPiYWxVzgUFeoYnPZPV
	+0xe7+45ITCZBkvNKe6QmqYvMVo7SWgrJt7Eb9oCa1w7ceZOoYS0EHhmY4T71SWeu1DwV3
	zkBsNrL2dfv4kEC2t/89lFyfxctWw/s=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hcdYPolu;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2B3B061885;
	Sun, 29 Nov 2026 19:14:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B19A11F0092B;
	Sun, 29 Nov 2026 19:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979667;
	bh=8lVKxz+joDnLLPhPNumm7n+A9qO/X3N0kzgx0OjgHtM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hcdYPoluOSoa1jtcP6INI6FlMAOMpYBI8GCpLuBmK4AYpu4TxnO1n5rHdqg1bKWpS
	 xBNYpcgDdS01Lhz9RJWlBQgsikRwXDLhksyCnWlsSTqR+4wGhxlRinGySpR/P4ZkKP
	 M2Az4IsTEaxAafePJ+HiIlXDg7Vcg4pqo525lcl0yANN2Ah0//aQ7nA1HQY71Jo6K0
	 HHdaAUQ1+5FAnwWrhvEH5nAH1J1iREUsa9pymKyEVBsEOTBaiXc9bYyAhe1COoEPP9
	 ngeNG34Dhcr/gRf7fUkP/sR2UTQ+FpFv1ykPphH24cb//ZZG5clug7rseNCXVkZ0qe
	 hjBSIcejMFa7Q==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 7/7] mm/damon: update file intro comments to call DAMON just DAMON
Date: Sun, 29 Nov 2026 11:14:15 -0800
Message-ID: <20261129191416.92575-8-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129191416.92575-1-sj@kernel.org>
References: <20261129191416.92575-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 9029114000D
X-Stat-Signature: co6bcumswu56d36qej6xmqgf4zaioj35
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795979668-597304
X-HE-Meta: U2FsdGVkX18otqVNskGmFd5lhsRLxspSm6XJVcLGSi7vcWW/Xmr/AtdpkKZx4GrzqMMLjFNWiqTMXWmDn81OSYg2uKY5LEAhwvffOfYlO8AgJp8nUfiongWDWhP53P6a1iJJQdiNF4GZBUEra+u/9IHmTmCou7mJpNqI6UpBO1Tg5fPvQz35gJo8BqHBGaVkcmHbEbuVD2BXQ6MfV7Gs2omhv+PIcQaMcvATPERb8PraiMyF0z7teSHVT3SfHvOJuW0oxnFPjv1tXuxp4ichWKRQ1IiyVapEQu258G9UG+OvyRxXVt+B8JhsYbsnKNNhA7OjCzl9Cpx32ohCWXSgtzmpJcmz6xZbTc5RmDNLXESnXpHiZ4keH/XIcStQU/HwqFDJtK6rC/RqCQve8V3TKrfnK02XnJHlBGHmcTRAxjPw0e7MvO0xVYZ/y0+gVsjWLVCpNx3JN5n4otkGsL1ZXGK54hz/1MUuKWISLohu+muYNGf0VcFJaVQuFRrVxzQRdtBoZKh5ZzEJAvVaRWEcs147EJDMHmPhhFC0Tt85d4F7Bf8O8K/oVlao9l/a1hPfFpjognE/KkAUOzXL73goQPKIX69pQKCjiGOIz6tPEiRP/JeT/en8uEUvGnZwQSxExLIdESlCNtIK2G7flqc8m8i31EbsIh2V4CE7MHfwDuZ+/PbeK1EkFfzN+l68UPsb0GzchAFIoeRKNzM/bblYCmTyHMy3IdCks52+Lqf2OG5tnqvyuKWxSPn6ePQDJh+Pk5dreZt4qjXmERWGuG1GwK3SKRbjyAUcnkF7xliZNm16VRRxwYIjIcnyLTuD/R8+8giBoXtcveuWHg+7gtGTjI/zAVfYjXVOYwYzlDu1DZk6E7GtKZJwLtS5nAyCMrjhiO7ltT7zYvKCSBiZBuyXFz8UW2VbNQI67KwtT74B4VhUqgY4YcBSmmswJhmhE6FQWumDN8/rXXkLGQJPwE6
 M8zfo0FD
 6tgirI4Kg6ZCFZPEpy2VSVOH9bj8w22Xrme9DjQw3v3GKw1cl9EfaPbdFECiyU6sUUSEy2GqBwXi3K0lkx4TfZYfcMEpv7mqWTow34crLbHm4h/TZKG7RcDP3t+mH3Du5TarhSHw5qRDLKZrnnzf431IE348zmOBg9/P2uy5NKxzEmFe+MX7h88/oAm4P++gUCPB4KyG5Vln9AvgF0oLCgypnxHH14bJKCUKaDDUMEfRaReQk1GgwJsJ4TSCAOQLefkcM9/ccDHwUlItfG/7u3XEccor6lai+wCouS2L1iGExWv74mo5qO2a+qMMMX4ZKPalITBfMSowA6GQK3KdlulJLreiGu5V5J/LcoifjUcL+xkrbIgtBpkSk6Bte0nfx5d4ZXzv0XfXVErc5aZfBvdYZTEKdZP3pt56+3UDd25HcSGgXdkJkQdQHwwBZjM5U+OV/cPTXs13Cy/g=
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
index 5eac19ed99b1..cccd9910a963 100644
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

