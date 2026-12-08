Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B98E5606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVcd054r
Received: by kanga.kvack.org (Postfix)
	id 421866B05E8; Tue,  8 Dec 2026 10:16:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3834C6B05EA; Tue,  8 Dec 2026 10:16:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C03F6B05EC; Tue,  8 Dec 2026 10:16:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9C0F06B05E8
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:16:12 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 19E95120C84
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:16:12 +0000 (UTC)
X-FDA: 85521166584.26.DDD269B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 371A7C000D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:16:09 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aVcd054r;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796742969;
	b=on8+yPR4GUOsQGn+jAdAiI8joKpbQigTDEH6UcnphOZATvzsi5XifT18OSJ+YY1KaC70/P
	7AGeeCPrtiJLejs4+NLk3AUhE2joxYYv+y2wsqUG616wcYONG6yWw5PISj/cxGElhujisn
	6/jZ1EypY1VDrW1h4tojNW+XeST5AGs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796742969;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mt70Aeh1+sePyODNA/lDG6etoMcCpm2bAuN2HCP+9qk=;
	b=mtdCJpKCGr9JQHLZllolBvrVvQugILh2RecFizOTQGwLKxnXYwVlv2sxHck4aO6o08j35I
	CVoGU1+DeAW061STiwGkN7bGl8LqR8cnyFPjVcMiToU2iFrqTvIvv2bOEwEMEpb/2JTed9
	OIOqpORBqcqFP7+YG1RgfrNlOc6B7mk=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aVcd054r;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C2D2A62614;
	Tue,  8 Dec 2026 15:16:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5621A1F00A13;
	Tue,  8 Dec 2026 15:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742968;
	bh=Mt70Aeh1+sePyODNA/lDG6etoMcCpm2bAuN2HCP+9qk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aVcd054rtJq+ZNjM07BWmGcv2PGo/DceWm2o8yPiE00v9m7Rb1KKVBbUWaE87rYUK
	 LVPr2x1gKHr9Ds7437jnw5DQYLuFbMCkZVPMLGFdZBSGrFXPRZmuLFaXMNf7r1KA14
	 zu6QqRvzQWGqyGZSrjWa0GosR8M8IiHUeSSrsT8r5I4zzTQCDt39IMYrHWmQIyIZo4
	 HMgiY4xRIYEllnYM89HgT0cHVRQDe9vvexWLsx8yLnfL00JWDkMHNFq0VmvORs+sg3
	 hpUDoq45pILgwc2kZO+JCJHG2/z1MS/mgQsg9ROMUphgwt9AYJ2JI9bgDobxoaF49M
	 qpDC2TOSkTIww==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH mm-hotfixes-unstable v3 2/2] mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
Date: Tue,  8 Dec 2026 07:15:52 -0800
Message-ID: <20261208151554.96430-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208151554.96430-1-sj@kernel.org>
References: <20261208151554.96430-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: yra8obesejznoz6cphq6ofukrdatfotk
X-Rspam-User:
X-Rspamd-Queue-Id: 371A7C000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796742969-324615
X-HE-Meta: U2FsdGVkX1+8hRSZNsOklwAvKK1XAYoWvHsjQvy793hXXpBg0RfYv9eQ1X2YZjInur6Oc/jlRsE2JmbGZxXz7vYLUkcAPuoiCGWnDgqeRYfNn/mFJi7r2quvTJMp2qu6FisqDQOusHWPWlMoSC6f+XWCmjXkkMyJf9il1EEiRRUC9/tJgi0wHA1SBXUpCYjQuIQNeYlAqfvh/QSwZGk7NuiXttJY+znu+YOgS0CtvL+q8eU/dhVXJmA0uK3ePPUcEoLQ1pChR7iFuzc/yIPFCa/HTg6cjydLqc85n7Iqhb8wUG0OK9OS7xRIhdjaY9cM58W/lu/hHyF3ZpnTPOm/YZCn64TkD9OBy5H3c5t5PL7PTiSG36ZuoUMeWmEzRS+YAlFVyq2jSsKtI2J5Ex/mV05RQE9KVDOfoPNfMFuVgtxiAyGK7N2/eLhI5kJ7+ZpRbqr4QLnRZKgHsQJS4K4RB1NLHKNUvOblXZnGvFk9hoGlY50W80wP1DZhr2c0R/GcwDt5nmqXDA01lcj8nzYKVn9F4ObbehOxsT48dVNnC89rlz0btMVB/4D4YiqJ1n3g1XgghJd+WuvKv3TRcCG24bX/jVXwgK+p5eDBsMJBVAL59Q7Z44ZqostcgBIa1+gu6x/JsBlzaeaYjvuIRZ2zByznvBWUuUCyxJaZH9wC3a+tcBeFTXF4KJxvp3pnJIx+P6kSyeOP4BIrCz25CvE+7zvIfGEUB7EpoajwfdN8AUlvsr8sDcZINUhY7ABdtbPbO13hRgxRIzGlfNw1FEnM0z6g4rq6Y2YEFQq2c5j723KCG1qKEj2Q7KP51XNSO+iuR7HGfnFH7xkLhe00a7iS0fkjVRQJdT2aow9ut9J7pxkiwY6y8VLDPnmghdssVRklsid43yWHSOQNKQYB/B2QRlivLpKydsGb1DifDdy/h8ZF6OmYkDDlF2K2auJMwl5pFW5lZkCtejebG+MmuDo
 UXBbr7+g
 pwfOeiWRt5xOc94nXZQbisaBbrPaqQQpH4Zp0f/NkjKPqhKpXJDp7Qe58zZxrc+JZ4is2V+ziR8m0pmKpt+a2IhlRvD6Leeg4c1fhZpT08Ar4dsYQtv6MyjQA6SaWRSse232Tp/V9s74fiCLz6dx8orLIhV5ykqlpDW1K+LMWoF8Us4xd0t0omHXAVFbnn9b0U96zhrmOGaDKnmlMBjn0v6vZZvUkS77uYJ624hPNBl8Lc5WlqyXy0aEXj0mgJtTRnOWd1em6D7BIzBFwwkWAD1qTJxzpffIwdlrqcTj0giOuPgxUdDaNYpTMrHHbXUyWp7XmqB88R56DfDiE2N8Q1RUhZuBrmObngXqLu64y6s49gN7sCat27p9eJQxz8aRAF3mEjN5GS3sFY/GgzrulmDkLzplNEdzncEmhBvA+FQ4nXpoHMx2zn2FClFQHs1Bl0Tzg7fZBuqFdDjkJSA/nVQeWa7w0+NlYOk4wqRcKg/wfhpaTdKb99k0lgqm4SLfH1ZSQ/GyeRIud74+oQyhBOjhaSjbB76ZuSwOb4fKy8Uy5/j5hY8Sp4Ze9xg==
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

