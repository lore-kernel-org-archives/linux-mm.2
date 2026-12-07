Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 076ED606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljdtEKga
Received: by kanga.kvack.org (Postfix)
	id B19B36B05EF; Mon,  7 Dec 2026 10:38:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A45B26B05F2; Mon,  7 Dec 2026 10:38:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 934AF6B05F3; Mon,  7 Dec 2026 10:38:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D91526B05EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:38:46 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7B7B0A09EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:38:46 +0000 (UTC)
X-FDA: 85517594652.15.7D751DA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id DAC5840011
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:38:44 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ljdtEKga;
	spf=pass (imf01.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796657925;
	b=qAYPtn8kdh+cAIT1GneLW1O3AauqOAYVEGkDckSQIuMEaTZhk1stCnXH+gTlZWtDZHVTWi
	PIBuQ+Xnc0phHATSbKRIrUI0YeyzRqMwEpjONWSLRmqUu83MMGKW6IV5742eJBTTlGNjr2
	VNYCDKK/9k1m5OcDEoZzxdweAvwruQ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796657925;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y8bdGcj2g9AXDprmZD8ist/bbjiHQCwJHGUZ2DZLJHQ=;
	b=3LeUT4k+6LV/I5p50Z9bi0VZyKMJHZQRstZcd8pnDWy8PWQiT4dIHDH/Ca5BjBAF6k3a7M
	G3/2Q7QOxKIwxFHIxLWNHO3ENsq7gyL8U5cfrRz8dPsWwt2uQ7LM8gwAnPuRf0S3dHaDQU
	dZpXc6DTwCJSDXI0CI20bFaD/zgt294=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ljdtEKga;
	spf=pass (imf01.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7186B6228E;
	Mon,  7 Dec 2026 15:38:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F280A1F00A07;
	Mon,  7 Dec 2026 15:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657924;
	bh=y8bdGcj2g9AXDprmZD8ist/bbjiHQCwJHGUZ2DZLJHQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ljdtEKgatU4Pp8ApKYPzm2TrWHQUwcUdubDRYH+Piow2uElU9OePk33eVEuiG7EI+
	 ktSkxa3UzW6az/CgKEaPKdRZrdj6cUQQ0KGiqjAPJzT06sQgaKLpkC+93J7ublTHMu
	 GVqNf3HyZbrsemRlgHAo7OTPiSzXybbJ4E/POfFmFP0TIfFbA2d10pY3bMn/JrFIF9
	 w5GjWNomCoWInWagAw//ZRA4n+4wawPtqguqwntnCU7ueihPbJWJYEKaqXBQMba7DH
	 TlUGzzYyLhTSkcHjxKqUK3KzUYa8C27YhBmyVMAm3Rh9cPete8aR8dpDtttoyAfoZT
	 Woa+Pa7hyRoyg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH mm-new v2 1/2] mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
Date: Mon,  7 Dec 2026 07:38:27 -0800
Message-ID: <20261207153830.92070-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207153830.92070-1-sj@kernel.org>
References: <20261207153830.92070-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: a9ikwhzrqxpmorh9ww99k69pguzkae9m
X-Rspam-User:
X-Rspamd-Queue-Id: DAC5840011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796657924-564953
X-HE-Meta: U2FsdGVkX1/wgDHoSPhzxmT29A2iIkrObYPlxJrolPLJxB1Y+kVEk1dpNVDmmA3Sucwy00Ta0UVoh2P3twr/pnNJ7MkNyy/3fEgFPDo0JpbAnH10APDZ9QlpfC4oejFEGHMglknCQM3MMJXnQARhs96E4WxHX11einTW7Bhrg1QX1H127KmMVyMU42ttXNVIRdxYazUp+pRmdUhLq9UCEO4Q3tY1Ysb9anjjin+GeWQ/ZaGiqD/nOVWwNxReYieMVdjtEzxSXdxzZ3hHvuE0IjuD9ppo+rZvZJJaJwTDWsYLbvPW34uqPA4beNlf4RxkYsBE+gplUXPkKbMSdUSFDuacyHQUcyfsfzHkHLG4LQDz1FNI8K5g7edPyApv80g1+pgMhxVQDNcSSlc0SoHURbVkoY4aGte0Dq3872D3aTrAHsUrk8oOhZdGMf4vzl5RAxvwjTVzuCi0YjTTj9ltxohvIIzqAA+OJKcBeVev4nGQc57cXStfJcmN0I768Lszq28TTX7QdPFsmly+c2ywBQmBmmioCTecOvU8NQgImpRWyAhHk5RQfELVSskv9G9c2kzwhbftgrNSjlWjrGqal2TGmG98NKK4JP7TZB1ScMNTSORDRPPCw3/UlyYs3kUSKjgtZ3rUeWqei1Tai206eRdXZE8GCUMEWBs+YyhXeusacEUSsSUzSrerNxlJD/13eCho4WVrl0V0n77Pni8QfX+5s50DhUrndx3vtjhyJle+0s6CeiCrT9wdMAvJ7HMDZsufjKi3n40ywFx1aUV9CZGJEMtfGNDCyywMF0GWDxvYC/7p2AytlrTdB3pcE0gtyMKXZ/MArDZYJ2u09pDnqLOf9zl08Rpp2R7/QcDCo5iZ9hyH0AOWPuJR2mjdd1TuBwm/ETmSmqxcLboxC3dnmQGaH6Rzrbc9drkcP7zfTdS3HQsnh36K7LrRVy8Hyj8rdTYO2aioPrQy2vxSFSA
 ITRtVkcJ
 dbCmK0ULIkqq++O+/MbWEjSCPdWChqgWVPJisYZz/QChWH2SGP8ir25fokdWB7OiFdA482NCNKXK7h92wHEwUgTJrVZg9stQVcg44ADADKYIDmbE7Ohkug+U5uXnpFzcP7FWxtMumhXZXSBbosZbEisBDHx0UEAgib9txyFox7AnulGbRa4T48cVfdblpe2fF3xTvmXCQn2D28Our2W+gcNqnV4GokJBKq7Ftucp2i6tynTWiYPEqpcvgPP2kOiYBtEFCNZwFWj/TWx49EERVl9Iphq8Z5dkgH/TaJvm/GherFXdiehqwO3BDTuc7xeHelCGSo98+6CrPKbV8AJAOpx/482yyLF/XXDFlP5LD9bBvSuio8MhfbUhnttanQQBooS73IW1+l8KZS3nzsUB+UQ6fzL+yYxX9hsEuaCj8D1hon93jso0jsOuo2CcvOy8KDfePdNlw5m35ktPqXfaU1E2ri+rY8ykEHwxJAGZJg5F7w+3bfuOcyuM0KPdwlvW7aO0TgB7JQiRwWNwCMdmf7dvyt2v/WNjOl6RtQUBAUof8Dn4EKW+3nYlA+ozTyTvYye0nnu8jUjJZFdKMH9GlNYx+Gqn4igOGK75mcLJ/FZqemD73XChdJGmtnt+hbBrcAYge
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For DAMOS_ELIGIBLE_MEM_BP DAMOS quota goal type,
damos_calc_eligible_bytes() walks folios of each region.  The walk start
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
Fixes: 9138e27a3bc3 ("mm/damon: add node_eligible_mem_bp goal metric")
Cc: <stable@vger.kernel.org> # 7.2.x
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/core.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index 6dfa31cd2207..9995df4d9a61 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3200,6 +3200,17 @@ static unsigned long damos_get_node_memcg_used_bp(
 }
 
 #ifdef CONFIG_DAMON_PADDR
+
+static phys_addr_t damon_phys_addr(unsigned long addr, unsigned long addr_unit)
+{
+	phys_addr_t pa;
+
+	pa = (phys_addr_t)addr * addr_unit;
+	if (sizeof(phys_addr_t) != sizeof(unsigned long))
+		pa = min(pa, PFN_PHYS(ULONG_MAX) - 1 + PAGE_SIZE);
+	return pa;
+}
+
 /*
  * damos_calc_eligible_bytes() - Calculate raw eligible bytes per node.
  * @c:		The DAMON context.
@@ -3231,8 +3242,8 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
 				continue;
 
 			/* Convert from core address units to physical bytes */
-			addr = (phys_addr_t)r->ar.start * c->addr_unit;
-			end_addr = (phys_addr_t)r->ar.end * c->addr_unit;
+			addr = damon_phys_addr(r->ar.start, c->addr_unit);
+			end_addr = damon_phys_addr(r->ar.end, c->addr_unit);
 			while (addr < end_addr) {
 				struct folio *folio;
 				phys_addr_t folio_start, folio_end;
-- 
2.47.3

