Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0D78606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcpCTbTh
Received: by kanga.kvack.org (Postfix)
	id 532B36B05E4; Tue,  8 Dec 2026 10:16:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 509D76B05E8; Tue,  8 Dec 2026 10:16:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 446916B05EA; Tue,  8 Dec 2026 10:16:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0C12B6B05E4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:16:11 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 92F76120C84
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:16:10 +0000 (UTC)
X-FDA: 85521166500.04.AB0637D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id E2CB1140015
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:16:08 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gcpCTbTh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796742969;
	b=he+m/fzEBtp0Hxm5Qu1f1xJj19H9W+6PNksqcov+YOuFs+DLk4endvs4OhPX+t+AbJMBph
	TqjhS5kVxqLhcdIL9nQVqno1eBbqiq9Z0mniGMEFdWxQt5hLIiiAVNese110KRho6iUwGk
	aIzR4j1eCrnNAxSBnpR2/aBO415FCtU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796742969;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CRRF0sBN+VLfMUAj3Om/SYrq1EkEb32gbdtRJDAiSDU=;
	b=NzVn0kaxkwhd9GSPFc2R/YE5l3swf3mp+HnVlFucdLcj9fLpwZxQJvzxZQTnmcCCb+Wr+L
	I9F6HGHVMfRJ4PKUSDjOvpsjSiptxXUNveSsLeGTEq5bZb+PZw3/EWIkFLZdnEV9eyW5lH
	ro2ibVCC3KsrXnKHC+rdu9VrkPj0TDQ=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gcpCTbTh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 767A5625F8;
	Tue,  8 Dec 2026 15:16:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0319F1F00A12;
	Tue,  8 Dec 2026 15:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742968;
	bh=CRRF0sBN+VLfMUAj3Om/SYrq1EkEb32gbdtRJDAiSDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gcpCTbThwSFOGqL0AkLULM21H562jYThZ5OqmcKXXLUPyqphu68rdiSBtqutQjRjJ
	 4pzDm84Yef9x1YY1yvMxbpPYRxLpeLZT/0fxK9iBBsFnrpDCOIJitG4AND+78MoXtG
	 y6VlN22LQdA80M4rwCjx0pAaFhd6JIc3Av/3XO/mmkoFHgNLeQlaeBApoBHAtjHltE
	 bWD6nEGMj6TNeJ7ppQpY1qjVIu1L9cxxwvKJqCn7ZauOtSsHwrtPVhG53DTpLceEYT
	 ga8M6HhsTSE5D3DE7dIMuhb7l763txUqOfU3sTgc7p3SURnsbG0XwtMbfw3v9ILL6D
	 9C4+0YAUEryiw==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH mm-hotfixes-unstable v3 1/2] mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
Date: Tue,  8 Dec 2026 07:15:51 -0800
Message-ID: <20261208151554.96430-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208151554.96430-1-sj@kernel.org>
References: <20261208151554.96430-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xifymwre6hwmncaoha9ca3cqb196hiwc
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: E2CB1140015
X-HE-Tag: 1796742968-510521
X-HE-Meta: U2FsdGVkX1/m7tPI70pCtww6C181ux9Oo3SeO3IWCIjf+/bGUtQzrEIehPfx/iRH+FS6HGDapwPq0JGWqr+0L0e00bdtl5urk05NJVi21D2B34zM3CflOWBMLDuenPVUJOYmuUM9rv0feu1mQz6qAGFX5/pcr9xCHTNreieHoDRaS6znaSiwLVNDl+hmc5gExcwOZ7wsx0/L5yaPj3u58Wv/7kroL792HG9O5u+ad97H4onKxIdrq99nV1Wnq18t4RCqO3VVikBTTZgyYC0eAFMntNkNWyJ4K28j4NBRNga7Dqo+209DFLjc+ASZKUL8RIZRbbWXLGyNlGiYqvfU934G+cacmGIyWapqYjIbyPSM1JgFnrjJ9d80YABqTO+Y11bF3R4Tf3PVUk7ZqARQNEGCaF2Dh9P8sd6qSHCdrb9fHEeAn2KV0iYnZaS3Rosf3tfZdRY8jBL8wdOP/dgybtDp0bqcRywBfvoAbw9aLOG+1IGZx8zDnsKA2pAqLlcL0g1E+MxiLRuq35ONthXQl577lidx4lHx+sIF7rGUCtbt4IYOl0nDf8SAr0pJaU/ppZDECHZWovxTbCvnXhAcEWke8lyuhJKAAQSSH5eVj5m4pfaMAzYLG/+xH88KrQdAB4O85SnTX6kbrt3KYT231zqlHdtnXHxvM1CjeZWTvkDm/raAC0Bpq1doWc+suK4HmO2BoubJACAxUXZiOgGFqmt61bpUbqUKdtH/ighwtPuHyXGAQABeqkXABKcdwUeuymq4OzEgQ3oM6GCPzDAcvqZACaXJqQGGtzJgCIkGIfD6gO1Z1BYujVSIqbR8KJX/kCpv+mIR6EHsX9yBvR7jxrOVhMfd6+rOUdTrVu5RjEn0hUIanfy69i27LV0sH2ddXNTJLui9sgOfk64ZOcL/ZyH6u8HlHDFIIT6qEh3fU2L754Ce760CsTPjdEuK2/OqDIGi16FRkZRfwrZjMdu
 mgZ6NSAD
 A+8KHA/5GtmLoY/X0/2XqzFOX/Qd2iyKWhy8E3fMqxyKXgFW8oEe+u3R2j3lkdIaZ0r9KlgYwPq2vbnaYIzjDAhGs0jbbP7iT8T7hN3TSCPC4D1Plog4YfvcmaGO5ZoeyEh2hWGJeev3ormzg7fF22gBqAKZp/5l/bKvVAAZNUAO92sSx6Vcj92M/F6mvB7SyyMcJJt/jHANrL/GLz+uJaCI1OIqh9CWdhfDQ6/HJlR/434vVVTcSbVprzIYSvi/UL3P6PXUELxv9A9JPNxOoYpfAgtKSR3wrT8UrDfFkAGzt7XnqxslCtZZabuCFyetzh/hTjY5fboAiBbdGiWbt4iKNKAQ779hKDH3vWP38Bxew5gn8Mf3NoIPuSQf4Q2LbNGsB9O/B5hM1eGq0czYfO0yL+GY6lWYx1/Xp4EJ+oqkh36yKoxSpsiGu7jt7Jqgmr+kTx8w+RTL8cgfggWmyqtmIOtCIvVoHn8QgRMtubGNk0LrSxGaejz5onp8isIiC6ntW1T6bJSHjCsCjNlVOmOGNY/sVlVsmlcynYib5XLc8PA6o4URPi1G9V5vQ+XtxCXpYOuXe/VLM5/iclGgG90ttU0d4W1Pl8dXCKFzubEBxzVQ15QUdHiJsJ/Xumor7w+dz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP, damos_calc_eligible_bytes() walks
folios of each region.  The walk start and end addresses are calculated
entirely in the phys_addr_t.  To retrieve the folio in the loop, it
converts the current walking address to pfn.  To advance to the next
folio, the pfn is again converted to the physical address.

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
index a1ac9cd65c33..c512e2affb95 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -3085,6 +3085,17 @@ static unsigned long damos_get_node_memcg_used_bp(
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
@@ -3116,8 +3127,8 @@ static phys_addr_t damos_calc_eligible_bytes(struct damon_ctx *c,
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

