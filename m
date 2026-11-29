Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95A56606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Stsj3xmL
Received: by kanga.kvack.org (Postfix)
	id 271D26B05B1; Sun, 29 Nov 2026 14:08:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 24A496B05B2; Sun, 29 Nov 2026 14:08:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15FD86B05B3; Sun, 29 Nov 2026 14:08:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9B4FC6B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:08:32 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2E9424088F
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:08:32 +0000 (UTC)
X-FDA: 85489092864.28.F25E5A0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 6B213C0008
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:08:30 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Stsj3xmL;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795979310;
	b=XY/VBnegCR7JFjWSZhaDufzZj6hA1xU7u7NrDuU0bCZ5I4hA2ftLzITGhhIqOqnuWh3xZA
	JZvk2FUPL3Q/53o0e/8pzeXCB/Syp1ir/RGPI1tdgzNwxfe95PZNFU3ECyaNApZqnflGGk
	E66XQ7TlHGQ3PhynmKCKY0J2BzCJJw4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795979310;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FnDDxU1E3nklqqo2c9VW8sMkwEVtTu7MQBfepN+5xxQ=;
	b=4ybGaC1Z8aCRMHEVhdBUdEN4iZj7ey5vKAT9yS0NIcLsMmvVbmYtiYo9ejnqCdRag8pDny
	AtwJ41tIgLoU7YAPg4i7dSfsKVHtvpyjjoOzRNO+OjQlDr08K5JqaFtglu7InYpPEm/Cng
	geFzOjThIX8o8jFLmfWKRaANoFrL6Zw=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Stsj3xmL;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BA7EF40DE6;
	Sun, 29 Nov 2026 19:08:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F41A1F00898;
	Sun, 29 Nov 2026 19:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979309;
	bh=FnDDxU1E3nklqqo2c9VW8sMkwEVtTu7MQBfepN+5xxQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Stsj3xmLTgvGhUvmQY+CRhasaQgG1dlA8Uqcbjk1yeUhIJBEgGnHSqkt/pGr4/DMR
	 hCdIVJJdK7ti0FB6JkFkt8w7JLvcyo4PVeh5UERI3s+iVvF0TmTRGUgzDSds27PboB
	 AN/uUOj1AlANg2/jBGPQA5bYIBXXFRj7uMpUDveOaE0THAXYrcokrErDg7J7DGa5ss
	 6mlmWorzFreudEftoEZOOgTrGu+7PjyfQXq8kI6gWEfJWkT1Yfiv9xfyjXxY9qBe7N
	 oBY3gsE+xDLn2CWFVBnOP0NirfOr8/WXzo8zccP5jH4Bpt65FCNlz4AicxVC1PWose
	 fj2dT7nh6xUlw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Aveline Noir <jm5905938@gmail.com>,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 1/2] mm/damon/Kconfig: update for features other than access monitoring
Date: Sun, 29 Nov 2026 11:08:15 -0800
Message-ID: <20261129190821.91390-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129190821.91390-1-sj@kernel.org>
References: <20261129190821.91390-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 6B213C0008
X-Rspam-User:
X-Stat-Signature: s78bgqiufsnhoya7jfqcs1eskwk4qc4p
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795979310-718455
X-HE-Meta: U2FsdGVkX1/9QlbWxDDNWOBQ8Pw2wFdssuCnujr1+up5i/AvUoQrFxPGKEpdP3YG7zGvigaTL75+GfBSISOWpxgJ7hkYDOH3Y+eNyHtiGpQ6EFpymVaVKih7rSISOYW6FVSkb+fRDcfBCJ8CPXqszO8lCyMzm3IpJSofjVMqoK2sUt4E4NmN0ATtz9K1yB/yOLKabpSGNFFC74QLzdOGSi/I+RxKY/3029wlSCPxygHPLKoHdlQMOX5O1tp0aLoO6wpt5ol0IuOxbbwXAwiC4aSZXNsymISGhMqswxZ4t1gbXoIJcncy8tfqFXGmnKKf1d/sQmwoOunnh6U8z11qyScWfOP0wTSOdaFJ7342+XBdeH0bngLc/1ZAdH47ks2AkKgfOqmFYKO79lz7pMa8+g01V0fDZgtwRket9jeUAG7kIVP9jxkTxaUsBuFWth52RPmmsldQywRpPVmmUkEiC6pRKxIh6dgrj9EgFMd6gn5tefJVRHQUqZUXtvymI7T6jsgLN96+jKkhc0GdAvEN9qwN5DL/YrJo0g45N+AeIZ9D02wVpCvWqfBlywHZkC29/yCs0A8OAzR+pyp5QjrpmVeoKQ3B+REePfH30RtWV+8sym0d+0VTa5Tag4BoxXdwJ+rXbI5GO/9DekWRQTu5bFyzCZwtlzRa/93cgt7hfGGDTVBFoh6XYXThjxLQ5sZOJjC2kpKLS8Vg2qaCsW4OlU2/QbJIzM3k7mXaqsRg+IT5l0PX3WYqiwR+RLQeJzxop/3m5bPTnP0SYEJECLpmAeZOOEqBTEr90q9HpgqdwOKCWEO4ej4yl5PTEfFW52IrghDQSQrKU7lagXlMlwqnriIWtaQoYU4M0zYtpKjn2XMSjp+texrBR6MWpaggi2gIso+FRZllkBTDBK0taZ5S06qQ5OttjJNjiPzj9LGJu+JlmktvH1j0yKaoTg4AysbUbUDovMMhRrNYhJb8hZk
 +JJpZ9Ph
 8udfGJS5gChFrCd6lm68x40pd8qFeWNYGwMZIz2izHNuhYO2Ca+IoqcNSd2GQQQ//DOh8LfFoQrcafn3fN04+rTaAd+rVxFhtL5yEdWnYHsoaQehWazEq+pw3XewQiWVY4CjNm7WHNV+oSbSb5IwKcrMcFeD1iw8Nr/R14vAYfRCRS2n5jjpS+J1xbeIZqXkQYTkYp+NxKeFhuZ8bGev36UH7Ucz71MU6F76yUpY4W1xpsdOO83RP1ervXwDnMUr0EmuGUYdgf0ZDfiwFnCU/qlDi7s2EvocVWmvC6Ci6OA7xsUT4MzqaCrrNGjKUodKG6yJM0hkkLbFCBq3aTUmRFgwY0c5HaeekwV3T3FZXtgUKKefZmNNTWDZVSmenKrlM0CCMY+Zn7ERNQ2HMva75qv2CaOVMG6lLeUUgfUwwkK5XabHyLD7MFT8FLqIMlRnIocFQcz608XKc9iTWPS3Xv+7QZbtZKm84+inK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMON was initially introduced as a data access monitoring tool.  It has
been extended for access-aware system operations with DAMOS.  Recently
it has further extended for general data attributes monitoring and
attributes aware operations.  The Kconfig documentation is still
introducing DAMON as a data access monitoring framework.  Update the
documentation.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/Kconfig | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/mm/damon/Kconfig b/mm/damon/Kconfig
index a33f21c56347..651b4fd1a844 100644
--- a/mm/damon/Kconfig
+++ b/mm/damon/Kconfig
@@ -1,13 +1,12 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
-menu "Data Access Monitoring"
+menu "Data access/attribute monitoring and operation"
 
 config DAMON
-	bool "DAMON: Data Access Monitoring Framework"
+	bool "Build DAMON core"
 	help
-	  This builds a framework that allows kernel subsystems to monitor
-	  access frequency of each memory region. The information can be useful
-	  for performance-centric DRAM level memory management.
+	  This builds the core of DAMON, which allows efficient data
+	  access/attribute monitoring and operations.
 
 	  See https://www.kernel.org/doc/html/latest/mm/damon/index.html for
 	  more information.
@@ -36,22 +35,22 @@ config DAMON_KUNIT_TEST
 	  If unsure, say N.
 
 config DAMON_VADDR
-	bool "Data access monitoring operations for virtual address spaces"
+	bool "DAMON operation set for virtual address spaces"
 	depends on DAMON && MMU
 	select PAGE_IDLE_FLAG
 	default DAMON
 	help
-	  This builds the default data access monitoring operations for DAMON
-	  that work for virtual address spaces.
+	  This builds the default DAMON operation set that works for virtual
+	  address spaces.
 
 config DAMON_PADDR
-	bool "Data access monitoring operations for the physical address space"
+	bool "DAMON operation set for the physical address space"
 	depends on DAMON && MMU
 	select PAGE_IDLE_FLAG
 	default DAMON
 	help
-	  This builds the default data access monitoring operations for DAMON
-	  that works for the physical address space.
+	  This builds the default DAMON operation set that works for the
+	  physical address space.
 
 config DAMON_VADDR_KUNIT_TEST
 	bool "Test for DAMON operations" if !KUNIT_ALL_TESTS
@@ -83,7 +82,7 @@ config DAMON_SYSFS
 	default DAMON
 	help
 	  This builds the sysfs interface for DAMON.  The user space can use
-	  the interface for arbitrary data access monitoring.
+	  the interface for data access/attribute monitoring and operations.
 
 config DAMON_SYSFS_KUNIT_TEST
 	bool "Test for damon sysfs interface" if !KUNIT_ALL_TESTS
-- 
2.47.3

