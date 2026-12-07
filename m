Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F77E606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZ5yzZmq
Received: by kanga.kvack.org (Postfix)
	id A1CA46B05F1; Mon,  7 Dec 2026 10:38:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95C5B6B05EF; Mon,  7 Dec 2026 10:38:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7AE486B05F2; Mon,  7 Dec 2026 10:38:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 604676B05F0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:38:47 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F3F9FA09EB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:38:46 +0000 (UTC)
X-FDA: 85517594652.16.FE1264C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 5E0E718000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:38:45 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nZ5yzZmq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796657925;
	b=D+ymEDGrAwQNb8/4wFCnlp6hsPEmiwM0P2JrOoRdD+wNQOWVOaH8Z6kmWQgMpll/EVpgRO
	87eZ67itiH2Yn5exJDMSEiyPQuS7lKlG/hnIYMLMNxpGOxQoejlYmBdQ93rD4mXwUv5o9l
	aphozXQoeOf7FzAN/BUeBtLQ778TT8Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796657925;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2uhJOFtz6eQRobMg9ZvsSCZWWy3kKVGOEMQ0tds38Mc=;
	b=ibKe9EbnHDkh6YgzSfvnR+igom0hOWxPd2Eu0l+OZWkMs2XxSoNSttCOyGNTpksZ0prSTv
	CKaRY7X7PiYu+wU1ZLjEJQHRRNJOfTpA3cz3HkYLy+5CngJ/H29OJRQw4n8fXtA7IwbY3M
	RLJkjYhfW++jJucc2LdwkhIbQ/5oQYI=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nZ5yzZmq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9055940BDF;
	Mon,  7 Dec 2026 15:38:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5050A1F00A11;
	Mon,  7 Dec 2026 15:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657924;
	bh=2uhJOFtz6eQRobMg9ZvsSCZWWy3kKVGOEMQ0tds38Mc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nZ5yzZmqBsYpw13XwvGQ7wkxSV+As6G5pmKPntE/si9Eq0Cd4KD/ZbGi7b5AhKxrf
	 jb6dmsk+vido4oKp6DV3o3+rZVVSd4e0jC4TyAdCd3x7ENnCSPHFYfQkVMjzgGeOM/
	 QS0YDaXhkhIqKuO2N3fLq4/010NoHoiEjwwif+dDTjPAG3F/OWmO7bnD/YIglx21GP
	 uTOsRNjzNdumw3ZGXIMeb70E5OSIZbrlyn40Q/RKluFNPIHV0ZPTdLidblgPyNkPsF
	 OltL8vGGEKCJQErzezxN9pe7UbuYvAEk7V4S0aQ6iEAG25sdmFAq00zWrJ8Bn+MZMv
	 dWb4JLvu9mtYg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH mm-new v2 2/2] mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
Date: Mon,  7 Dec 2026 07:38:28 -0800
Message-ID: <20261207153830.92070-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207153830.92070-1-sj@kernel.org>
References: <20261207153830.92070-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mmtcr1de1pargs6bb3nuwpnwrguiq3p7
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5E0E718000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1796657925-306095
X-HE-Meta: U2FsdGVkX1/jvQJouI1nObYfCtZRsW23ZTViwoOix6tGHeTut5lmft/IEy4m2CDDZo+DsFnEVzNr5Ekipeq9TLOR+NQDBSzmAcdDqxgUwtF6w29DWtnaIMF8C9Wr7u6vZP1Ux1f9dg5qIzipzuktjmKWB71dBVZzqt+Z+e7As8aATObDZ7LVftbgTTcaVF2FGro4Ko0yY0cem/5HyFopTmudqCg82MeI8tFP7WCsXjrqHex67blqCULq6D04OZ4x1fQM7S4DcQJzz4dN/of/oVvTn1SaI12uh5zb91Qc6MkJK3YVG6w1sjn/vrVlSNpJYVoe75iNQ1RYHqWe+2hjyyBvubuviBT1y7j5wN8JmSHktXe4IdCvndQ0fxhLGC66i1UN51hd8XYYvOPMNfeMqRfIs/wZC50zi0XnoZGMYZ4xb9kL9ZSyL4CyrWD8pt64aKebHJ+D2JynMk/vwfVsx8G7TM5g+Ol6kal8u67VKFxh0u6FE8uA8v5ZZJJPgGn9Ik8wlWlL9x1Zq2pYXkIVvXYs8c6np1AP/X14my8XgFSSEtDRYrRpn2sCuqg8i5d3MHlA69AXIyqe7pIIlelpjSaPzmoY5UzG1ERgN3oRM6QRMIH9bu/0ZcHs9yv0q2nBJ/z1pRRC9RMOq43iID9x1C3w4PepjoDt7brdNqwf/2tgYkneGhoalGcxnaCqQaglWspDd0I8yDJ9BG9H5OdCqeT0dmRPZ65FEioXNf7Oe/lwYlAU6zPnGiqBc2jRKPbmSKajtucarNzvuV+xoxH+NKEXkZ2wa+wDhFLg8e9Lv+dyEjW+ZGKybiIctUqYfRYXFhXSR5Yvsa02NIG2WiEblB/3cuq+uXZSptT1KlFMKZQrhYv00VxCTmPqpALiKNlWZlm1N+9Mi1Mvstnx9jlzYvqVSOSJP1sTIWG1en+EdsHB0aZ8kQ6BTzFKH3E5BTF4XtoK1ZixbUrUCesQZ67
 6EeAu+8Y
 eW9/45929liIxdLoqfh0NcZBsVNOfZ7bN82yXh6cVEaAt+WD8Fxj/H2ACtVy3AKVo8ccrFtSQjBVl0qHPVeU9sa+5/GKv06UN5Dx1Pls3Jm0dvHlELGVXoNZpSVN84T2nsonrnUJ+U1MG//P5jMIKNqUA4nK/lfd3dJOentaYjye2gC57FlBTUZSZZZma2s5fFCkQ6SkAIy9UWIFyFeG7ksKEXpvSYN4u8Wh4+F3ZJpgpWV2Q9oqNilzU2tsD084IxOX1fMnae+lL2I88o/fNlfGFBZrXcdcPlTM57W1wmQDBo4imRAu/9uCzDqukcaCBSzpnhAjSLO7iUJ7D0JoU8yhhHnHiRQ6Qgplf9uQxIGPGfZ2+ccT2Jbf2aZ7p0bH2tBpNyXH4Kr/hzSRyWlsbEHSD9tkkrOS2s7PZ3/2IKZtwoXd8MiKCTTlJ0MJTVekk3pvZabrS1laLVQ/Jv3h3xuexCGkxkce5RfYWuQDQRXSkgxORKFDgIdvYHyWtZvoU17NJjN46O9wy1vhl8cEPZzGJ7cTq/0x0xqCcCMZqKWpL0JYfu/vAuBaucQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS action handling functions for the physical address space, such as
damon_pa_pageout(), walks folios of the given region.  The walk start
and end addresses are calculated entirely in the phys_addr_t.  To
retrieve the folio in the loop, it converts the current walking address
to pfn.  To advance to the next folio, the pfn is again converted to the
physical address.

In some systems, phys_addr_t and pfn may have different types.  For
example, in 32bit systems having Physical Address Extension, phys_addr_t
is 64 bits while pfns use 32bits (unsigned long).  In such systems,
converting a high physical address to pfn may lose some information. The
physical address that is converted back from the information-loss pfn
could be lower than the original address.

As a result, the walk loop can continue infinitely.  The user impact is
bad.  From the user's perspective, DAMON stops doing the expected work.
The kdamond fully consumes the assigned CPU.  The kdamond does not
respond to any user request.  Users cannot stop the infinite loop, until
the system is rebooted.  The issue is not likely to happen on real
usages. The real users would not set such extremely high address
regions, and test their setup before deploying to the production.

Fix the issue by setting an upper limit of the physical addresses.  The
limit is set to the highest address that pfn-based conversion can be
done without the information loss.

Closes: https://sashiko.dev/#/bug/linux-05c97aa2-c84c-453e-936d-ddab87da4f5b
Fixes: ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
Cc: <stable@vger.kernel.org> # 7.4.x
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/paddr.c             | 8 +++++++-
 mm/damon/tests/paddr-kunit.h | 3 ++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 4104b8eb76f6..26d29b6c8207 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -5,6 +5,7 @@
 
 #define pr_fmt(fmt) "damon-pa: " fmt
 
+#include <linux/memblock.h>
 #include <linux/mmu_notifier.h>
 #include <linux/page_idle.h>
 #include <linux/pagemap.h>
@@ -19,7 +20,12 @@
 static phys_addr_t damon_pa_phys_addr(
 		unsigned long addr, unsigned long addr_unit)
 {
-	return (phys_addr_t)addr * addr_unit;
+	phys_addr_t pa;
+
+	pa = (phys_addr_t)addr * addr_unit;
+	if (sizeof(phys_addr_t) != sizeof(unsigned long))
+		pa = min(pa, PFN_PHYS(ULONG_MAX) - 1 + PAGE_SIZE);
+	return pa;
 }
 
 static unsigned long damon_pa_core_addr(
diff --git a/mm/damon/tests/paddr-kunit.h b/mm/damon/tests/paddr-kunit.h
index 547e1b3c989f..4ebb89660854 100644
--- a/mm/damon/tests/paddr-kunit.h
+++ b/mm/damon/tests/paddr-kunit.h
@@ -13,7 +13,7 @@
 static void damon_test_pa_phys_addr(struct kunit *test)
 {
 	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x1000, 1), 0x1000);
-	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x40000, 0x1000), 0x40000000);
+	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x40000, 0x100), 0x4000000);
 }
 
 static void damon_test_pa_core_addr(struct kunit *test)
@@ -33,6 +33,7 @@ static void damon_test_pa_addr_over_4g(struct kunit *test)
 
 	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(addr, addr_unit), pa);
 	KUNIT_EXPECT_EQ(test, damon_pa_core_addr(pa, addr_unit), addr);
+
 #else
 	kunit_skip(test, "phys_addr_t is 32-bit");
 #endif
-- 
2.47.3

