Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3094606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3WS1K9s
Received: by kanga.kvack.org (Postfix)
	id E360F6B05B1; Wed,  9 Dec 2026 09:26:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE6A36B05B6; Wed,  9 Dec 2026 09:26:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD51A6B05B7; Wed,  9 Dec 2026 09:26:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5CF366B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:51 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E2567803F3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:26:50 +0000 (UTC)
X-FDA: 85524670980.06.ACF991F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 51AF81A001B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:26:49 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i3WS1K9s;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796826409;
	b=3wC4oy5BYHAxUlb0JUfI/cT8yTczEE6CaA9x0gUsWpMVFehXyoUarPg4sm3eoY6SOscwt7
	nlRjzdw16nHEpNSR8D6/wvhVXc8QeXwkFQMa/cJ3dmroKDbPcZl58C8nQhlkZoGU+j/mXf
	mRqmLQ0rNsnaT1VKFAEv2UQpREqWuAQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796826409;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mt70Aeh1+sePyODNA/lDG6etoMcCpm2bAuN2HCP+9qk=;
	b=XbmMf74CZBGHesirK3S3c9ywLy8oprQDDV4u4LD68imeYDm/Y8peoYtLWKOLJLyUxU+v9F
	d4xqmOrxXRoT6dfIpJpj16XQtCL1Z5w8hrVqaV6UbAYbbypqrINvcnLPOzz5LRJl7yZpht
	jhiQ4Dd3U6vC7SehUxYp6GommeU0uq0=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i3WS1K9s;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E8A2F61D25;
	Wed,  9 Dec 2026 14:26:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77EBA1F00A11;
	Wed,  9 Dec 2026 14:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826408;
	bh=Mt70Aeh1+sePyODNA/lDG6etoMcCpm2bAuN2HCP+9qk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i3WS1K9sKt3vzlOVlovl+d6FukNzFEaCrTckHylVBxskAdlGQDtn0u5CC5ch1zxdL
	 vRdkCj91LQWD/j5PBT/jRv/EMkk24WXJk33NPjpIRnSbRtXWA8FUCUHh34r/h4CUqU
	 JVXrXpPTrOjHaIU6bvug57bgR30KPv08n79qf6JQtJ2qHC7rIrPuPMPd8UyKSn8ax7
	 pb5kdaSBddLOSvoZ3eVMG+0kQ9bfO/mQn0aSMSB5D9lFggGVZPOehXXYIr4V5kaiot
	 yhqV+Ve1Af38AKTWFsFl4y5qeEVW7nrW9faNvZumcsBzqbc4/JKCgxXDekXp4s8teX
	 hXUqUmplChJxQ==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH mm-hotfixes-unstable 2/2] mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
Date: Wed,  9 Dec 2026 06:26:38 -0800
Message-ID: <20261209142639.87202-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209142639.87202-1-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 55nuir4fa189zsmiicbktf6dmipwnm4d
X-Rspamd-Queue-Id: 51AF81A001B
X-HE-Tag: 1796826409-723456
X-HE-Meta: U2FsdGVkX1/mgOnTLMIx7+DNPGqTkgE32xO+sK3LNMjr0jReHIhfh/JhvGPXSFBJE1hjXh+rGvKdi/T0rXrl8v1MC5icihstADeCIaDLHj+RmYqp9J+/4z4OCKr7uFluoDflUmCYtolbWiHXV/wOvagHACXDOSbeDyC+2RiuaukEbazlH92YeKxdY5Yin/3ZWNZ+bYYvlPyeqdpzVeBNK+kPDtwKxLudPgoohtQb5gunw3S3b1shGhUxeu78Erk5AOvi3TnumyfdApdaH+V6n0h/qnViKDagqSj+zFXk4J7yAj1i8OFGX8GhHPDYdMTTDU/80JgleoaiOmFMwV+ynR2o9iSs0pkVpESkMJXsgJZLTQokzZ3k1Qqmbnwt6X9+pTTVLiqIP8Z0AlGLaZPClFoOznanz98WY8Sh+i7WJo3Z7zLUORNrgIYyzKfteAEH5Hx3gzA/PODGgkB4C1OrG6A9suILGKeZmJHHH4mZHQGix+SA/mnEb22fkMxYAAnQFQ7A87YpfoyI6y/wa+c3W6jk3aenEtbEAuYbMeD1dalG5Y47nPuskahzUzwb630/9CrkX8xgMGspb4YbyCZVQdiJ2a9wvoyLM+y10Bc41XYoYIdryQL9mKUeyTZ6cZ3DRBLuBH3YxsKVxNkK/bidIIpdGFCTXODny88jT/Sk7s7cPqLr5mXFUGkuybiSLJuS6JglPdKS7m2SOaSU8pASEC8cSs9NRrsAUOKlkB0FHr3rSyIGrmOYIHzC9zf1+PTcUx1CYj8+147QHIsvdTWKKV78ApqXqc3EAm2DzU5RpKHScv7ViyxTgKsfps4sNrzEgAujDsIRXJFdboraVIm3lhZ9WFGYaRbDXlkF6sFu1qiGGvajSEw2bdWksHv1fP8REFjZhR0L2cuwExFV4cq4tNSWF5NOpPNGhoLV1LC/fBRpFjEUyulIZgauXdFD0TYpyR+H/RmKpCvMjB9pX4p
 NA4KgRdi
 rNNUFg4l6Aba9Ca1buBiSK+McgGD/WlY2ptYEazRzeDuza2FWYfdVWI9g5OPrd7f+fqVjCniNpvZqmzq2ffeYjOWNRLvhip1M2jMIoKbGXKWqUGb5YUP+HGj0jmsETw76fxe4SLKtrOlQKTnMixigtzeTGfSJm88erovcW9S1VKNHBc+jCE92PMSqEJ1eg5o5RdRLxqMN+1SUdEJkl1QUv/l9vArgyYxzAIsTtJ5bGHB3SpnjXqFdsWgZXBsJHmkzGoBI0zjEtKCG90hzRETr3ATvJwzqU4VI9jqFsuzqaw45gvVv8hdrEMy4MCWTNWuUbOvIRCwAR+AKes1/QT/KM29Sma8DOGkqojEoguHoABoaHqaRC1es3UzlyH7buDivO6mbcW8ioTanym/digzOAz22+bHa1mjMfeqHnU4jIBw9rid6A38n58MgFpqD3u54GWssz+7XK16y81TpO3kyMuuEmPAeMtUV8/rxC++B6nDgLIjOo1G9kZuh7RGg/2NbujfloACt3kd4P7vyBiST8LeLmCjZr+9y5YR6nxrR6RC6+PkkMOKM/Sulow==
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
Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions except STAT")
Cc: <stable@vger.kernel.org> # 7.4.x
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/paddr.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 1ef4ed1d86af..b18a2bf897ec 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -19,7 +19,12 @@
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
-- 
2.47.3

