Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D447606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlU9EUZK
Received: by kanga.kvack.org (Postfix)
	id CD2476B05B2; Sun, 29 Nov 2026 14:08:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C82876B05B3; Sun, 29 Nov 2026 14:08:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD5AA6B05B4; Sun, 29 Nov 2026 14:08:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 888E56B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:08:34 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1E59580638
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:08:34 +0000 (UTC)
X-FDA: 85489092948.28.0217F10
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 19A8C2000A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:08:30 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BlU9EUZK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795979311;
	b=cdV0XvOg852UXQZuS7WJq1s+IOw8I67NH9Zt/B4u7PZSofOr+OH9gmI47qqKN+RyYM6XV8
	oVKZhgUKU89AU8TKVic5rjoeoX7eZulJTNLrX7vtPBrLYfEs0wzN+6QEjRwwHSt5u2i2rq
	/QqO+gbH+PtnWhhfFDZn8b5pFdnSZW8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795979311;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wiugPSpBet7k0OKorZlmdNTgz7x6gI7zV9nxg7Xj408=;
	b=DLbBD/sZxoSyQh4Suz3/eMQgs1el0GrkE1Ij8IypC1dUZh1J/75nyqmp/dN8PNyD5s7XLX
	o60BvWM8ucmM8haY/aZr26ymgAKVrmwmMZEEUltLbMPE2ul4FiUv6xZOTZlNu+jhdk3zT4
	tn2zt2+JXW6tuQsyy++rRIvp+Noe6Sw=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BlU9EUZK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8CBEE601C8;
	Sun, 29 Nov 2026 19:08:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0D781F000C1;
	Sun, 29 Nov 2026 19:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979310;
	bh=wiugPSpBet7k0OKorZlmdNTgz7x6gI7zV9nxg7Xj408=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BlU9EUZKs3XOBvd3WWDDE9AKHi/wI23u+kSLuJmlXE9sMYa/tnA5vCpo/t9ZWpwR/
	 HN2z7bLOpmWDSQGaDa6BmHbMoAv1ZnMadEWT8Qbr7g7pjRe3JMGceEVh6jzT5p2lig
	 1LcJdBFmFE6gycUsDNWVYDmZr5aM3dm/UprTzbyzxHaXotXDD1flwH9wY2ylDcy5F1
	 3XJ5RBIExulspoSARidwRYv1SzrUM77BPlXo1QopN5vSGwO+E9sFyAGnHGn2JeF9xc
	 25095Ec6U8KOFNsCE0BZTHrRoXouwT3ZhOX+I6F72QDX9bywi3tv1uhT8hxSi7TUSO
	 ntL8PLzrETefA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	David Gow <david@davidgow.net>,
	Aveline Noir <jm5905938@gmail.com>,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH 2/2] mm/damon/Kconfig: clarify kunit scope of kunit configs
Date: Sun, 29 Nov 2026 11:08:16 -0800
Message-ID: <20261129190821.91390-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129190821.91390-1-sj@kernel.org>
References: <20261129190821.91390-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 19A8C2000A
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: x649unqq7knzn1i3xk7s3rnhfeo8wh8u
X-HE-Tag: 1795979310-611522
X-HE-Meta: U2FsdGVkX19bqy64LSlaMyF3VubUjiv3LYqudtFBnem+01YvJdI4+g9p79WgonlhsPrTiLjjDtHzELLHR7/roJajhU3dMXsveha0uXB9p2vR2g4gb8YFObLtXid+0FOl5n2FlZSzGp+zwTHk4155N46LoSCgwV9wNXsS3io/kkdmXknTBEi0qX+Bu8dP6vHcWWuTKsLGrO9fiXDgHd89M93Y+9aFPaWsCzamuaWkwCO96oJ1V4oPFbMkyXi29KMbOrlouWKnC/AL2vbzDz2qUMfEYST4gJJNB1sdmCU/9IbjQl32fpH6DJ8e49cCfOrlcoufXSZsq6mGXTdcLo5hU3NOh/Dx/7V0i3YpccHYBo3oo2Ek1T20iQ0I3eR5UYmZfQ1zze5zkeZjzxMv5lXldxQ49Gdpza4deFaopWJS1KOFQwuDchmrHsU7ZVbt2a27QaNtDp6kvdfSf47gPwk64aYpJHqW+MD9wXDsOi1JhUVbi3E6iS7mEc9y1SR+82o1vD/YBzfdlbABtVPKQEfrHgYhgyHNErEihcyvBAHwPvYqZ2P7mIHyIwBcwjqHHQxuDEHkIJZtOgkOE/Apuug2CLhekUys9UWAQpccgD8dxDeU/G6B6i6IkRjVgnL460TVLJ3k7iTAWOMk+q0UzGzG/Khsx1rBskO9dj6VkjT4glngufR9wogW3ma+M3bJWa4GIsds6hRzWtmpWMT3jg5fyHtbsmE85Zey7tndjd6sHJDbmrtCmdxPB0jsaWP2nRbqOvFd7XKH46dP7rXqSe6eHg/Mkp/SuHU5VMiEALa9jEkDjpYrmBSmcy88kDpltzUtMlf+FcuqbJfqEhv8q6cxA00ugpjnSxL0kIkQ858jwcr/9VSAJGf752CP6ntzPv7fpHNKpFBPfnLHYJcrBvNRGTC7Ip5eCDZAJvG+D3ttP/tAzLjPteZvL9zERb8D0BX4mWKbnPZRtMrGpra0IFD
 sfoiVAjA
 hVevsB7ACt/Q+3Syt1RcoWan0E7TxWdlA3peSnfYJaz7YaMXUfY+K/JfK3tEFbb0g82fAwxNO17RQJFeSoFk94MGg7ZORpPacpXiOnz9qS4w1PnMmMV5w7amiT2A1Z1L3fKaIjkgxC4ITsg/lvgFFYneoN/0kFYc9T13CnX8ULBYZ5sBS1qDEuxQio97B+4v57BL+9TRjMeGXnc1Wr+dmAmNg3lBznaOFUIikUkAKZ0PTvTEQ1WqmF6tMcBEEB9vMOpdXHQmptsgV+3AYfGk0LmRb9TOsIWB+BdotAdmFNPNmbnmdwgKHex6POByDmDzMlPsxY/krSd+ttjPy5F6o8xfHqrjGxhgogUw76415aFgVwBPgwrjXkg7vtCphIQXSNOKNqYp37ewsKIxUV/6Cx+ha9iSSYFG6r2RTvBEdB1IiTc5Z/OZy0nj6VA+luC+7EmVArmZKEYq9Vd2UP6N6IWpSaguxikeB+D7QsPi4w8WzHWONU0thKpUtLKm1en4NMk3g7NxtJCJeNxU3aZIYDSoUbuh4xv5c0yTM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The prompts for DAMON kunit configs are not clearly saying it is for
kunit tests.  DAMON_KUNIT_TEST is only for the core layer, but the help
message is not clarifying that.  Clarify those.

Acked-by: David Gow <david@davidgow.net>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/Kconfig | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/damon/Kconfig b/mm/damon/Kconfig
index 651b4fd1a844..4c32a6242d51 100644
--- a/mm/damon/Kconfig
+++ b/mm/damon/Kconfig
@@ -23,11 +23,11 @@ config DAMON_DEBUG_SANITY
 	  If unsure, say N.
 
 config DAMON_KUNIT_TEST
-	bool "Test for damon" if !KUNIT_ALL_TESTS
+	bool "KUnit tests for DAMON core" if !KUNIT_ALL_TESTS
 	depends on DAMON && KUNIT=y
 	default KUNIT_ALL_TESTS
 	help
-	  This builds the DAMON Kunit test suite.
+	  This builds the DAMON Kunit test suite for DAMON core.
 
 	  For more information on KUnit and unit tests in general, please refer
 	  to the KUnit documentation.
@@ -53,7 +53,7 @@ config DAMON_PADDR
 	  physical address space.
 
 config DAMON_VADDR_KUNIT_TEST
-	bool "Test for DAMON operations" if !KUNIT_ALL_TESTS
+	bool "KUnit tests for DAMON virtual address operations" if !KUNIT_ALL_TESTS
 	depends on DAMON_VADDR && KUNIT=y
 	default KUNIT_ALL_TESTS
 	help
@@ -65,7 +65,7 @@ config DAMON_VADDR_KUNIT_TEST
 	  If unsure, say N.
 
 config DAMON_PADDR_KUNIT_TEST
-	bool "Tets for DAMON physical address operations" if !KUNIT_ALL_TESTS
+	bool "KUnit tests for DAMON physical address operations" if !KUNIT_ALL_TESTS
 	depends on DAMON_PADDR && KUNIT=y
 	default KUNIT_ALL_TESTS
 	help
@@ -85,7 +85,7 @@ config DAMON_SYSFS
 	  the interface for data access/attribute monitoring and operations.
 
 config DAMON_SYSFS_KUNIT_TEST
-	bool "Test for damon sysfs interface" if !KUNIT_ALL_TESTS
+	bool "KUnit tests for DAMON sysfs interface" if !KUNIT_ALL_TESTS
 	depends on DAMON_SYSFS && KUNIT=y
 	default KUNIT_ALL_TESTS
 	help
-- 
2.47.3

