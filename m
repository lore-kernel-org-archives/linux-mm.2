Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55912606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=wotnItNg;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=cFHEnT5U
Received: by kanga.kvack.org (Postfix)
	id 3455D6B05C3; Fri,  4 Dec 2026 01:37:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2CE1E6B05C4; Fri,  4 Dec 2026 01:37:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FA806B05C6; Fri,  4 Dec 2026 01:37:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8EA816B05C3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:37:09 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B67F91601D5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:37:08 +0000 (UTC)
X-FDA: 85505343336.24.30F0716
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	by imf11.hostedemail.com (Postfix) with ESMTP id A95B140009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:37:05 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=wotnItNg;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=cFHEnT5U;
	spf=pass (imf11.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.78 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796366227;
	b=m7tWoClBDtaUhfe1KpuVFpLRaDfIjEEqYoTWyEGLOPK3+aDHGtybqBzHYFV/lJ+OlG62NT
	K8dvdasp76SeU4MfOHH246jwWENJH6kzKWR8JbEQIxCxr88IieJl7l5CTjzUC9zkg+12nO
	Hg1zu5wZLw3gA+Wb82I3pvf5pq5fGEg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796366227;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aSjOL8rulGE5u4mdEFrvOKkZ3dR5vzdl6SYRSoy/R3Y=;
	b=zfDopZu77H1PC+jGBLZ3zOh9SkhcRAEnCeK2pUmhdByHHqY8ecUOdNu4TCe9e5IVJhxjZA
	eDNo4DS54kn1/LdmGF9MhpRbeMlI2LwccvUvSw6MCTV/sGWPchqgL4F/m9VOZo+yWBVjwK
	irs4F4khIByLGa8inD2N6LT+MOeihE4=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=wotnItNg;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=cFHEnT5U;
	spf=pass (imf11.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.78 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366222;
	bh=Kmt/WwGrHccstnjFisiNCXoISR/Phj13MVV0pnja8aE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=wotnItNgFIAXiS98dZR8WSV1cgPp/J1nnRSNofLh+UDrP+DqRF2honOYJ6zS0PrtI
	 iKwN9TldePQaAB4zojm4epTE3pzTdZDAbXY2UgwTbVIi0PlTfLeDDLKiFnkRVwv/WG
	 uKAjQc5Tuk2wV1CcSTS3XGlJ8t88lX1Mmw2SSwriwrZidsNljdyqg0uFPd4WajqztQ
	 dR8ZaBhin07W4m8zlwVNBJhHRaUlXeYyDUpeNLS0Qi+fi9fur2Ld3Ls5cSMWe9Glrk
	 UBeTDb1O4gvjXXEX6sRjhLJxpCCVEpoAU16uAMGlIFeBBgr+g3ZzbIREdzz66LtjMw
	 nRsyrPw2H6qTQ==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id f6Fvcm4MRpqxLN6pwKdjGg
  for <linux-mm@kvack.org>;
  Fri, 04 Dec 2026 06:37:02 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366222; bh=Kmt/WwGrHccstnjFisiNCXoISR/Phj13MVV0pnja8aE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=cFHEnT5Uek1TSmFNqUstS+UnM+0xmnHft4IWPAbyXxZz9xffmc52qwogSjf0z6A0o
	 ltbARSmf4Z3UlkVhiqnTuCdMGYwgky9Xni4T5NK5oSj16OcBBkk2buhg5XOKNMT1AF
	 v3K/uJ36AIGnbrQ1oBTe6DABjQPZZTGlgYpv0hZl6Bgr6BdxA7dy5jQfNQvXj2HoPK
	 mWFzVpnso+AOHlRWvjAiiFgyoXn80fhoKWyXrcn33m1ldy7XAi1g+Jfm5zQ5qzVoB+
	 VEou3b526wGn9NrGXjjnJc4wrP1OCfH/jL5UwP0f95vOO7ApeBmuYGByLSeIqbev4W
	 FrscLPGMgrpqQ==
X-Session-ID: pfD4QeYyTmCEhxxcVs5y+w
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eZnqKqMlFqJZ+HmwKo2q+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id pfD4QeYyTmCEhxxcVs5y+w
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:37:01 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v2 3/4] mm/damon/paddr: prevent address wrap in migration walks
Date: Fri,  4 Dec 2026 15:36:58 +0900
Message-ID: <179636379461.1106205.15590955676206233502@skku.edu>
In-Reply-To: <179636379461.1106205.17118044826561378975@skku.edu>
References: <179636379461.1106205.17118044826561378975@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: k3xc76eo5oassku948ezw39wcrf6wquc
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A95B140009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796366225-257638
X-HE-Meta: U2FsdGVkX19e2lW+YJA9qT73mCkEYTwwCxlLNpHln31IkfcBXxRuf1YJhybOzxpEM5KRjpaE13YMB+Dm5rZjnBfcqN4A7BOKK7uH6+Dq3x6X8XNJJ335ytMI5bzkX59Jk1BHkvVosDDrZlVnihzN9dtvPbVmPQsG5E2/A+wzS8/eTjrfXUSmmPyu4jlQE8+NSt49A3fDUGFQkRL3Xnu/WhFqsEXp/4RXqUGx+LITMj1ay7efqNzmJ5Bf6tWttl/ARhlbsxAQTBvB4S7uvd/0BMMNJFTY3la3ONsqCCTOHFQ6JrNs88LxQiQxWENaTBwWNfS4VOs337rtBJSKzIVrZa5xhpwU6/oT3Ei5XxmZloSUUFKQ8Tf5Y5qrjaGm200KL2cepGTZFqJqAWQIXHTFWhgmA1hff3azZIDTGcKqCtA4UGCTfKa9h/LUHW8q4foQytK8EtAQb42Q6WBDUhPVwpKjO0vpmK4lOHiswfw8HQXSLfj4NFHGKjhu2Xk19bXAaEjnLrxOV17MGrAZmME12VCWDCdEuRZ/IYYEM1PfJNichU1C/ekRTL+VoWYwMKXnGbnTJ9lgAvy0887PL6GYh4QMhNVBOu7T8EmQxsEU9iY8UBtrPUarU1QGVFtcUKRCyPJgKJzZlh9afi8O+Q+VfdbgGufcJl77uMwJSisCGCQokOH+75UGSl36oZqzcdzHrDshnoYyOM9Rz7HZfScH6FAgUs5anz+uGPYhJzBPjaaHMMIy/iS/7lgnwMbSCTNnPGmEaIwbqrzD8E79MrP1pF85Ne6PO7ULgPe+YETrN+72woRl7DGkY9LUPYKBaW9nQ3mS6IO8seeG1AYuA76zcBeGNLzYWinBwbj1cWIR9Os2ixEcHU7gab7qHf4/blEdkYf9omJdH9WklQE0AvYsaMtxwGLNbvHnGiviClXvKQwbVG3RNaYkD/anxUhweUS/dipEx3n9R9HecbC0CdQ
 reYmDsHm
 Y4FryosH3oSFFUmoLtrT540Ls9IbixB49AdzsThrII1eWP64J7wrXNiVdLNusR+0spYupo3s7BQz8+DLW1JotRqnCuE+gZnkMogrEnjeMB06+u4Dww1wRrXnLWwcQUdzjEHduRvtHXIw/t9FPyntIOlYzY5vvGxyRY8Vhrs2Kj5SdQDJurRzkG68NSS0BtCb1Vf1pBUIyJnX0nCwx3nvYiAhMuY4wXiG2TzKjgQsAnQPRO/cpSGXmg/f46H6mn6/xDM7bmqL0NYLxP6vc4Ivot3Gfd6v+hmewhevDEnetTDu82WN5rP5XIZtPpDAsLr5KnuumhczS3FdJ6mhqpUJwOWtqdId84FFDKC8iWDK7iZT4KIrLoFPpgMpbyD0CPCjRX7f4j8MfHebLOWW/QqzQhsuNRSxaSTrquAw2hfPViwaTUhllXcX+NDyMbV3ru39kwX4ffRVNTksZ8FCV1fwhOarn6N1u5id3AWHFSs8kuj4789LZ/1Tv2S55SbcU0BR5lnY3jZg6SbbSMuBS64ug+Atz+ETTYPOuiJYa5yphub8L69TmiOeGt74P0LCCbT8kBNUzK+p1oQdShG9DAoLHnKXUwI37tAw5yjKmlgWz9ut+LbYn0ZMieUYkkNyu0wddcjV9Y7oFr8arbww=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damon_pa_migrate() advances its cursor by PAGE_SIZE or the current folio
size. If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero and make the migration action walk
almost the entire physical address space.

Saturate each advance at the converted region end. Calculate the end in
the loop for now so this stable fix does not depend on the separate change
that hoists the conversion out of the loop.

Fixes: ec1d5bab0689 ("mm/damon/paddr: support addr_unit for MIGRATE_{HOT,COLD}")
Cc: stable@vger.kernel.org
Suggested-by: SJ Park <sj@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 mm/damon/paddr.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index ad6a6651ee77..9b57f5e9cf63 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -437,15 +437,18 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
+	unsigned long size;
 	LIST_HEAD(folio_list);
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
 	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+		end = damon_pa_phys_addr(r->ar.end, addr_unit);
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			size = PAGE_SIZE;
+			addr = size < end - addr ? addr + size : end;
 			continue;
 		}
 
@@ -462,7 +465,9 @@ static unsigned long damon_pa_migrate(struct damon_region *r,
 				folio_is_file_lru(folio));
 		list_add(&folio->lru, &folio_list);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	applied = damon_migrate_pages(&folio_list, s->target_nid);
-- 
2.43.0


