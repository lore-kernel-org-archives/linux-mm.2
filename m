Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DBE1606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 01:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=ogab0qnr;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=A9449PyH
Received: by kanga.kvack.org (Postfix)
	id 924696B05B1; Fri,  4 Dec 2026 20:52:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8FC816B05B3; Fri,  4 Dec 2026 20:52:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 838AD6B05B4; Fri,  4 Dec 2026 20:52:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0D8226B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:52:15 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 6E4731C3FD2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:52:14 +0000 (UTC)
X-FDA: 85508254188.07.454D848
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.46])
	by imf01.hostedemail.com (Postfix) with ESMTP id 650F740007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:52:10 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=ogab0qnr;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=A9449PyH;
	dmarc=pass (policy=none) header.from=skku.edu;
	spf=pass (imf01.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.46 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796435532;
	b=l3gonXntTM4ACrzbwlQNTIoQJoD6iG/2vRsbxEPFB7eCq53+IZsf9QnRzE0vQ7HZwecRQs
	OqPkdd89A0qEfWsiRF5V6+3gLydbSLNJ+8yfpx2m2fWxuqUZ3DOVUT0ALBu2JnNkyhBw6C
	N8buksseO1tNrQLVVkajvB5Ah/5AH0I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796435532;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Af78uOdRu38Q/IwFXPPNuSq+YrUkpRH6S+Fs/+6ivKY=;
	b=3BicJTDEh9csnq4TpJM2xEdqji6D9bIorEZY7NRuq26qtBcPFCBlrBeego38OgPqOVo6nx
	gso+h0yhJ2A5lTaGzwD+MyGS9kpTCUJKyN0Y6k4xF1eecFo1FUbzc54c6HnXH93UOBHS4t
	FsC61KAErkrYEPhksXY6f57JMjT+W+o=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=ogab0qnr;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=A9449PyH;
	dmarc=pass (policy=none) header.from=skku.edu;
	spf=pass (imf01.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.46 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435527;
	bh=Hr9iS68xs+9CQBWpifkljL7PGMk+4jKjEL0vZSEAptU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=ogab0qnrt2AnPArpFjxPnnK87T/xc54GI08MyuMNeoHe615wg4hnx+FmFrV27zb7B
	 3RKYBMWCnQaGGxEOXNjIpogZhrGHkhYiYCwcubEmfd73nk5jJO/2HKxhgRhYMnOa7i
	 v+wBQqnXoFWL1HNStu2zJWU4C5pUJpzPT/tb/IZcGhHUs32gK3IuvivOzEXOTVPMyG
	 WQi43wJ4fOhnsNHWYHXHp4wHTJnTkYzbP05vpKQnqN9XpuecI1AiUvCWH+tYWzG7qo
	 aLKKMPfo3u2lFVDpoxgj/8+4pPgAk1hg5hd3wFS8GKfVTauc0CuhwJFZEz/O94iwI3
	 REEVRnJGw/0Hg==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id oJcqsloXThaQI+we0BrVPw
  for <linux-mm@kvack.org>;
  Sat, 05 Dec 2026 01:52:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435527; bh=Hr9iS68xs+9CQBWpifkljL7PGMk+4jKjEL0vZSEAptU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=A9449PyHKaNMenubYEUZfLxYVTb0UEZTxZY8sJdnuU7THThndpUgfc/QmDhUnqttL
	 V6SiM4gjBAURKBKDw+4WoBlAuoJu8UPi+UkR3CqIG2l72RTAcrS0eV0FBJuHZxsMEs
	 ygELFryP5oTTIkBDX4NRKZpL76kLuGY4ZJ7nXoxwejm7CxUGErdBEKlLjpnz7fLIR6
	 Q1w3AJtoDYNcqxn6fQbMAjVDtJdRIvIutXJfcPRWVSNLM8RzO7f1Cb4R0sx7yD6T1O
	 LUQwAFGKOWYlNrVG8txOMsYtaAGnGz7F6UOwn1aoRPVf3RpMnKfU7ojk8SG2L3ZWnJ
	 Usvt143xenY1Q==
X-Session-ID: 9ZOaqG8cTraW7u7xFKBF+A
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: sZbmFAMlFqJZ+HmXKouq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id 9ZOaqG8cTraW7u7xFKBF+A
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:52:07 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v3 4/4] mm/damon/paddr: prevent address wrap in stat walks
Date: Sat,  5 Dec 2026 10:52:04 +0900
Message-ID: <3136b9259f618e1ac55385342ec076b39b0f67f9.1796405525.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1796405525.git.kyuwon.cho@skku.edu>
References: <cover.1796405525.git.kyuwon.cho@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: z4mngnb8da96jt89esgzd6kfecb79fdn
X-Rspamd-Queue-Id: 650F740007
X-HE-Tag: 1796435530-188091
X-HE-Meta: U2FsdGVkX1+dM3WyRDAihehFeT8boX9iwr9soPARnzSIBX+5HB9svud0/VqXaHCXN+h62nAXhtMSt+ZuTfUuuZgy1KelXObbWDJzEP8GAxDCrGn09ENM85C1+vkCUM4EJOTf7zqn2i3aAH7LUoJeKEGmNnG2UhoMJgYA1x8malCmhNhR4TRo+4o3wvzgX0oriNOUnoGn7o5j8xFm3LI8ujBNlc6EmUbcPLw8lnN9W3pwjG2/A/UbD3mIcN5rF8PTwhtVtR4S1CXOyyeam3zYQ/Uujct6+RBOM+112w6Xb0Dcz8+e+K/yib9nmwCwJArGrfODA+nJGV34Sh0+7NytPL3Ef9Gbq6cwCUmsY5+ihUzP2FoqP9euQHpvWTOlDqffrWBarqivokHNFriYBtkQ7xVc3z/ii6s3NKWYD0oZSKwMbk4H4b+0hYLm4g+p21btItHIe/zDbGIejrFIZguWzGa9dfPfTQoJHqiCdjfRpu6OAPAiKRNZa0l6KXGOt4ue60sospXTPU0NuXx1Km+7+hSd13DBX9oD2Kmsdc6s5JVa5dyGNYDUqNRvoCBXMycVdklbM4fsbMHuWN4GjbEjXYhN9ubHFrQ5q6el6xvL4BjO00XA0wFMH5iDpLsMKBIRaZqF1UU/Bi2lQBA1w2r5mFuuo9g27Ha8wzE7hqcMCLbI/MKlpp5rCT9PNSnXLtm1+Y26nh2KjLZV0/G/kmALabezUsrdBD4NM/L/OJtD0Xx22FpI/hArC0PLLbsm9SqJvxhnbYKsgHho/BUJ+R8wkaQ5ZpmR33nBLy2adStTBJikEzan2RKkbvDdrZ7DmQ3rSSy09a3bSMuHqHXOyOX1sSdTgxfc0etYrEkxLejSqzNYAZSjni9jX5Ib1G1LoAvATsvQmHmZd9tDpJdnzjc5QnrNfKiZR/36++z+M8NMseTqlPxwiGhemp7auaoG4oWl1BVkPfgilQD33T8PLHr
 XiQ9RoE7
 Qon8JEmBxytXlPThQAPfQCRm2l4wzb5ginuesTaHe2KBC5KaDj5RRIQWn50rEIc4gF4xnpKi/O43cQ7QMEnumPvHSX5SV/DsGkQsIrMXMbTTDCoUaCTjKZe9PybM5aBS80WE3oChldEwCjNXL1/1dPvANE/4O8EIy4wuhDKjJtKeAC2O5n1E7QKZgTM57saVoW3zrX6OouTD6bUSaeL8J7XWshvgoDUiqo8EtAp9Jf7CLNiwAKYYTuxu2qjly6VtPMNuUb62FwDSvN/OXTFHDRqzMuYS3woJvKmFrc0q0yan2vf8UKf9ffyvxLtQe5V5Mq7LCE+Bs7iOsBS3jIsdNa1Xws8bTCSUTmATYMEHaspiH1AW6c4boA1B6rrbH+fmOLe8dEcWDD/MOnnTBjEKMUkb1YiXCnmDWMxofNb0AQhbpB1lPeTObvpQhV/fzE/XM3iqi8ostM9NAoSLeh741+65lS472wZ553DgAih44Q4ujohAxv2Hn1iMh1TM1M4iQFaj9RQSpgU3PRc+ykS6UFJ97LdMS/67mpTsKwr4NjhMeLy4edoBiz1AH6C7frws5lRj6PMF+DIRejnjkfiow6YA9tmOQaOzIccYrlk4AKUHvwWWNprAi4H04sugtu5qkMG9hJxYekyQioSJ4spJ7/jjNhOFhEcHV471iLsFUY5EB5lFaNpogv83Ldg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damon_pa_stat() advances its cursor by PAGE_SIZE or the current folio
size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can consume CPU and system resources indefinitely
while accounting filter statistics.  Users cannot stop it because the
busy kdamond does not respond to DAMON sysfs input.  Regions ending near
PHYS_ADDR_MAX are rare in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Fixes: c0cb9d91bf29 ("mm/damon/paddr: report filter-passed bytes back for DAMOS_STAT action")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 0962a246cc2d..f18bbb808f3c 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -480,23 +480,28 @@ static unsigned long damon_pa_stat(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr;
+	phys_addr_t addr, end;
+	unsigned long size;
 	struct folio *folio = NULL;
 
 	if (!damos_ops_has_filter(s))
 		return 0;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			size = PAGE_SIZE;
+			addr = size < end - addr ? addr + size : end;
 			continue;
 		}
 
 		if (!damos_pa_filter_out(s, folio))
 			*sz_filter_passed += folio_size(folio) / addr_unit;
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	s->last_applied = folio;
-- 
2.43.0


