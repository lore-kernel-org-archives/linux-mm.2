Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92260606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZambDvYC
Received: by kanga.kvack.org (Postfix)
	id 634A16B05B9; Sat, 28 Nov 2026 18:02:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 60D906B05B8; Sat, 28 Nov 2026 18:02:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4809D6B05B8; Sat, 28 Nov 2026 18:02:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2944F6B05B9
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:02:04 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A0D46A07CE
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:02:03 +0000 (UTC)
X-FDA: 85486052526.05.8990E78
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 020F14000F
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:02:01 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZambDvYC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795906922;
	b=OO53pkfdWct8lKYnEZB0nOsoCD8WoZRVS8k+fzAJHgErgZ2irUwGjibz33cfT3TmA1cJ9v
	kvKSeA5gowyzyACx5IpEJLnnaK0o7z95IW0mWK7J6TEv4Ic7ONHdYEd3N5Iy7l9fIe4n2L
	sr9gDWdUxdbMLuukUPG39APutEuMVKU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795906922;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5M1RUkI/ahMv7vKGcm5MrT5TEYEOPNZt4PA90gwmmeY=;
	b=xkCndDiEmM329nurE1LpwZzdXQscSeHT9mqgwcdpW3+UFx210NBtb9wCdNrf+DtGxIZtGp
	pkM48Moqa9IGee6tVFqc3AsapVi8v8sr1Iw7iXOUBdjCzwHCfpzw7edyM9q+q092bjnAYz
	fowzs5uU2PBPf8D0Wgx7U2oCS2awAFw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZambDvYC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 91AEC6116B;
	Sat, 28 Nov 2026 23:02:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075531F00898;
	Sat, 28 Nov 2026 23:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795906921;
	bh=5M1RUkI/ahMv7vKGcm5MrT5TEYEOPNZt4PA90gwmmeY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZambDvYCcdmcjnA+Y0Z4GUtEBsYI0YdDYljgFMAJIa+dtMUPXi54o3DaEkDr+W5PO
	 vA5MfdXfSl/3EYLhXwBIlP2t8LSQfh7FiR018ACsT+FjZADhapm4IGUj9eR/f7osjz
	 qp59EAjRRlSGdaNhcDTqkDF1kIOBbDBDyMFo6LvIOCq0dDd/WDYSJjZSvwrqCpkQ91
	 o4A9wRe9w13UDiA8qCpp9WjSnyW795U7IrVZunWxqCowfA1X8yk7zGi7m8N32WCLcy
	 WpqlfLbl7F24KbQ6muxCZsenX8g9w5dGTYXbp9Ls6g8XwTmQ432OchkVvCrNe3ne6l
	 w48EczQENAk9A==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH 2/2] mm/damon/Kconfig: clarify kunit scope of kunit configs
Date: Sat, 28 Nov 2026 15:01:52 -0800
Message-ID: <20261128230153.590355-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128230153.590355-1-sj@kernel.org>
References: <20261128230153.590355-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: tmt4gew3cqtdn7bwoz79tt133ir8n9q8
X-Rspamd-Queue-Id: 020F14000F
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795906921-681541
X-HE-Meta: U2FsdGVkX1/sJC4J/s8hmGoIIhXqHlL8ZHwjTTcUyaYj8rWRRP7jcEfyU0o5dPAU/nCW01sdIlbDllKi+QgysmEhFj2sB/+gwdqK7j7MecYH99jIMlUiQbNhYa9tVphWMZU0rvF3nGXeJAPLOfSgCBBmoyz9k0ExcCVTbO9qes7770p2BBWkgp3UvnULwTSUCh6UvZMUQi8ZSG1dXfN7W+y8WnC0fEf+KhbR/QbClHj4IX5s9MXULmY2MxUTVU26afVmnGAq9H7XKZip/Byz2cJlJh/UHFLi+n+/3skj8i6Y8oDAcKxMiL4YRyvj/uRdaJs7aiNo5CizGQ6yEahL5240O8HVmk9OxrZs2zgWJeNIDYrQIAw86LYf1tLqwHuePSS1M0B5f3GwaQ2vQ2edcNGPnVzzFHxuLi0nroCe6xltU7nQePJd9f+9mW0hJyI9LusT+XwTc9uotryTljhu0739vyEsQYYV03uKNRjX9pfItJTf8qtLP1KGnAR2VMLqlIsjakCjxYSWTz2pYvkUO0Jpx1SmWNOIjrK4NdFhmvErHRsLebC/DzGssdg10PHYkeJ9eKM5/hGYfPlPQrfq/e2HUgDeMY5ejU2/JJpFQ6qyq4KAgmvdvAN0hRrIXy5bQwqhUIUtyjZgDRQY/RD6ztTGvTTVGTky6p4UtEbTGjBMKa+diQfGSi/TWSmNWs/EByM3Pxuk/3vihAQfzbb52TyNWweMNWYmeaKAFdc4BU0iPkVAIvvzJUyxOz+LPJQcJfmc0lYVWA3eIFXuQ6F7vo7fP7SdqmdiVyONcBtoflvl5E8KUCre2apuTiuWvkoqB4g4xTTbwvmgZImQM2QGkpCXNpiInnTSnVjnK7/KTkKJqZUuyDb96oR9ukfeintbiy7joN0hMNYzbEfaI0nGOAOonAAUBFK2q11laicNEYMUujUmvpMNc27Een7vvhCwZnfohaVDPkYW59yOkA+
 vP+NcdKq
 /mRmskpMenaUIi34dw928nCuPYX0E8tNoG+tpZU6GJMzGvnEw/FfqWcoU0Bs0TME46fZhp98jvMw9nPeCbLML2byrWNw6dcVTarlNaClGcAdbdhsg1B6W8Upc5DuDl6x9DUlh95CTnxyDvKk1qPENZK8TmOCvD7rpdaSd3e/+89Qpi3ES0m3HvgHW/Tz6aEAElLJJ7UNlQDiOoXHsoCFwUO/AHG3fYFCJn2mWF55gG0IZx4eBtOUaCASVq5jH13fb/lfTfgtu/LKXh+iJQrCqlCEuFCPv6+saWl3CMwAROAPfuEOv4qRUzRPxsJtgDsdeEQMfxb5BcfUoSnYafkGkkB8xTNRNMaB8tvDBES9CQCIg+v7g2jpifIO4bxDfUN8akB7T0nrvVqzdpt/hcwZdYVOvA9zAVpwWwVq7pCg2t7vha+oTIDGrYEliNHq6DzpmNR+pl7MG0ap9efQ=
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

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/Kconfig | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/mm/damon/Kconfig b/mm/damon/Kconfig
index 651b4fd1a844..7054fc8f3196 100644
--- a/mm/damon/Kconfig
+++ b/mm/damon/Kconfig
@@ -23,11 +23,11 @@ config DAMON_DEBUG_SANITY
 	  If unsure, say N.
 
 config DAMON_KUNIT_TEST
-	bool "Test for damon" if !KUNIT_ALL_TESTS
+	bool "Kunit tests for DAMON core" if !KUNIT_ALL_TESTS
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

