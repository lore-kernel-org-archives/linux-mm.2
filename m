Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16579606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 14:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdpEIs6X
Received: by kanga.kvack.org (Postfix)
	id 339746B05B6; Wed,  9 Dec 2026 09:26:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 227646B05B7; Wed,  9 Dec 2026 09:26:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 13CFE6B05B8; Wed,  9 Dec 2026 09:26:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D96EA6B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:52 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E41F11C3BB9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:26:50 +0000 (UTC)
X-FDA: 85524670980.08.F39277A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 52293180014
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:26:49 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fdpEIs6X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796826409;
	b=6Y60TvhDyVNxq0bhQaTElIOsv/yI/z1yHIeAZijXhCXjsA591KGhWvXtZlbVedaK8Z8xYG
	fBbaIQVciAsYUQdtgkF5r1yLf0EgS67r565sa9bsw/CWep19lNjfLAIaB4JAfCGIzLUvtZ
	VgEQ/61fg93F9uctigYcytok1pipw3Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796826409;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CRRF0sBN+VLfMUAj3Om/SYrq1EkEb32gbdtRJDAiSDU=;
	b=wr35vlDT59Nlsoy7CispTQgQiUCEb6kmq+UAKQIIm/VQGkZNnVfa6sJibwvQPDKGFwOzRS
	/ofcrB8fEj6XWmgsn91F1x90nRKOhMCOtzheBQpRPOP5MS0HudCaCx7b6CsK8z96x++Npe
	DdSZ2GL5ZoqHdc3dx80zUVY3yUFD5ek=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fdpEIs6X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 97890615AA;
	Wed,  9 Dec 2026 14:26:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 222A01F00A07;
	Wed,  9 Dec 2026 14:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826408;
	bh=CRRF0sBN+VLfMUAj3Om/SYrq1EkEb32gbdtRJDAiSDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fdpEIs6XsYItoKaIDp9VCqyEkiLsXWlsVLiYS9a6W6VnC3+GKS/QQDDF0tdObbdQT
	 NvT5JM6osyZX7j0iIWNBpZ1DMrncVBg1pEeiCxIGmZJ2MUudwWhqIYz5JqJuA2kASN
	 o1EgBFmoloC5K/EOeZacaDAbOksLDT2JynHmDIOCM5QKB7pUC7ByItwiSWDsg52mxe
	 xCqLftiVtXivC9+PXqWHM9b7pB6qs8VaOr3xKe8djk0MDdsY8n1SGMvESFWtPyNuxG
	 LPxiifGNC530kyRG8uvGmxBsWtatsmBB4FflvVxZCxmCQikFB8CVt0L2NWyrdJDQG4
	 eK2yxLoKMXRug==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH mm-hotfixes-unstable 1/2] mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
Date: Wed,  9 Dec 2026 06:26:37 -0800
Message-ID: <20261209142639.87202-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209142639.87202-1-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: akrif4b9oh5j94z99a88jmkxwgb5m76c
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 52293180014
X-HE-Tag: 1796826409-556223
X-HE-Meta: U2FsdGVkX1/SxbuSy/nD/6YONSRtujRYSf46QoY8lofNIfoWciNC1jHs/1YsV9I42Qgj+qWvwTVdG0UU8PqPvPkEJ8uZRPoi5+vXMlL9TDtQjx+kmGI5so4OuG79II/HsIbUru1ORTFlzJ2n6Kc3GEmRVcwQR3M3QWDf+vANaHKxZ3x784XDO68hcncSxCaOodV/TTUNHW/N3zpn+TGXj1sgyez9lphn1Jy57B6jswyeVfNFSDFPBd0JebPvYRGbe4SwJk7GwzW/Qc7lfkFOy4UKZhydGy+T1CCJURnJd0WFtzefNybDbWSJW2oWLwK4cnwebR3HJKozkqBZ6Lvdewbt7RG7eh/aCDe5J7GeY3Xxa24s36AQBwhYHAJiI3+fG34kxyE16WJA61V1NWiG6jG14MhqU1cZmUIyF/cKGysOKvK29+T/52A99x/lPhyynMnLr7fTtNtt8w58OQ9ZqlzOL3LhXU2t7UV0tCV43DRPhpw9xLOM/IooueQKbwLWk+J3pkyMZ1B311OlYzxiJktyXzMkFwKtAug1KOufiG0uF/f3a6PQPCyPvW6vNZscre9ZdY0vA4XEZlqrAjTWQ3QG+UEcKu9QvQn5fNQ6p8mDqbFu0CmDEvPQR6Y9TBGHeDTSuWW9Unl5dR7pwj5n890mzuguAl+V6j8gzE4e2r7Aln3oM5MaHoYFq9uMuceRvzaLr4PyZL3EfDTTxYXxlyaTFqcOR2N3YwNq6Rh+FtcUlmkkAFJ1ZKeGILCBBODbMjXQ/DoVnxP701k1oNRBRJjwsGrTt3HfNfZAi8Qe7QXrl9ue3AXN++MhswnFB6ysRhS42VDJJOoPhflm53pMseXNmU8x2pmdoTK3TkPns2MkmZetNB/rUh6JRy4/af8tkmyP04KFrKZmatopP1nL4RFvd07p7HRlalRLrwdN+kqpV+myu/rOQySmLdDZ++N1ZlZQ+Zlm8jVgrRHXjI3
 2zCE23em
 nmizSbFmpDtgA3q2YKH+3jabuJHj5CR8hLJHkGjEXGTbDpQjcAH2JFNZcMwI6CFVtvZiz7uxzYZ6x/ukUS/UREVicWKKIZJEbt5dy9ueQqCRyeB96aYgV26KD8rx/Uj77uHzCWAxsxnoBn3C0Gn3Sjvw8txomQpX4xuxvnMFrux1P+LuFcrvwvHhY02e+AlbDFvyQ8RWiIOsxstV0QfBIx/Ykrwm/a8D3uc4hIIzn5x+R0ILkKmbw0Pl/0BOYSr72+AXrYQJVHMMWvHeMbPI7W5tAfQCdZUVuZ2krd5WPl6INRMeZ8FdBHzYmfGw9xVSFgXs9DvmcQXh33fkWHFVxhvrPT6jkWlIXGsrdUAG6jiFioWLdfqgn2nPsjp9u2X5LaRdEWxBHd+EL42PNMxKbuzKdjl22smbEiFzt68D0yfC8qdWZrK/yC0bK+cLXql7d2DKb1fP+jCmVRMBYUHE8r+aIm7NMC6UVEv3Htjt1Kr9omrDBl+zbJkoYdfp1YplTFWPqK0HTDmLSTsO1M7deEfajD52OfAZAxLqJBX9wVzycbsvjT06wWndqhcRKqn60o/sGaoZ2nVapnRvzj14az3yobti+6JWsKyxNxBIkhfha/LUrT019JSNiStH9Giv7yGm9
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

