Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F27FB606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dW7P9fIG
Received: by kanga.kvack.org (Postfix)
	id 519F56B05BA; Sun, 29 Nov 2026 14:14:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47A0B6B05BB; Sun, 29 Nov 2026 14:14:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 341AD6B05BA; Sun, 29 Nov 2026 14:14:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 179E36B05B7
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:14:28 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A822CA85DD
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:27 +0000 (UTC)
X-FDA: 85489107774.12.083CA88
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 1CAB9A000B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:25 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dW7P9fIG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795979666;
	b=47HmTrs/05qZD0rwhyrugk7KU+JAp68tI26Izzhd7oC6O483gynynO5FgFMJeQqx7UD0cu
	NGyQxLr0vbbu5DtcAHrkYhvMmwjMWI0WnsR+j/LYVqXO/KTNY5LBJnaM45aD74tCnoUngO
	05XvrY3zfScNjab2PDZwuHwVojvVmao=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795979666;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xt6jbwvMmnzd4PDkuhQOhh9HypkUzxH1QoDbZvnxx80=;
	b=tL31l9NiUF3JCHlc73r0eSqME2cDq9QTt+RxgmtV2iMB8ruCRWZSrXDzfeikhCi7vO8Ydh
	9vRZIbUTOp1yU0Cpg+DM5J+0lRcbGbl7RJKSvqwzkO0g7CvBDYfCJRJQzHgWPP6vjPtwoA
	pK+oGQY4Wyk4Bv6BqDEDGkoX/qi1cGE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dW7P9fIG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 63B4740856;
	Sun, 29 Nov 2026 19:14:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2559A1F0089B;
	Sun, 29 Nov 2026 19:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979665;
	bh=Xt6jbwvMmnzd4PDkuhQOhh9HypkUzxH1QoDbZvnxx80=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dW7P9fIGOPjxmXaqw6/nt3wRfcwO9A/P85ShFqbsKEJhSLC1z95wwWZtkE5O+Akxd
	 ys0VW9/27+Fv9QoHOFORw0EI1xb7gM+3isrM5eRHBZb0ae39sqV0RvLtl/gXIg/pMC
	 CiOE7n2+dONSbryMunwB7+qsKQFr1hqv6x1jzMRHVIwFHaWOoe2JS+j8an8gnyk5k1
	 UIQDaY9abb9D2LNCmx7Ss80GVjqbhwP9PpEL+425gse8jYJbM+g3WCc9AsUfixjR1z
	 EsjN5xQJxJZZ84IiFrNaX1/K7jQhkOfs5hJ7oCAHZngrE6cnVSN2zLm5e9a5NE+oe5
	 mz0+m2f2R/1gA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 2/7] mm/damon/vaddr: use damos->last_applied for migrate action
Date: Sun, 29 Nov 2026 11:14:10 -0800
Message-ID: <20261129191416.92575-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129191416.92575-1-sj@kernel.org>
References: <20261129191416.92575-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1CAB9A000B
X-Rspam-User:
X-Stat-Signature: 3mgkxqdqykiejsxci99rh5yymp7xju46
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795979665-734725
X-HE-Meta: U2FsdGVkX1+n6CCsIpCzK3qrc/ph9sYJ6//WYm4WRj4j7y8dQXYaB5+px5GZWAZniqdn/zopljdBy7jn1M62kCUAbpYH7vsS88Qur5H7mpnl5m6O69NKhCyQH/KZQmQGNdVo62cng6JinQHL6qNlvhEw0iymbnjvx2p9tmrKBUvfWznDNuCP9u++L+DV0nEDfS4/kDjYyDMzEQSy9J42b5lykf8ZXFFta04CDmm3vKgVXp+ooQhIgBDzBBSq02obYLprY/pWeSHsa8tgqGjNM+VBMo1zc54QtU4aoLRyoOTQ8VbBVDCE5FjcQ0yzuf+qfFnFWCNIa455GQU+WsSzMhfttVwJulunLf/cbQ+jfwD4sNFiF/5p+6k8EpbQbGdLrrAt1j/CGyco7fHrcmeP3q1kVJplfvZ5qRht9UtVwRp4VejTv+w/f+4V/bkBIqBFoq7YpRZ28GKz/siPFNSR6wcsZILm9fG869La0r+hmYG1YDHuT8hcoOcu6Ie84dgtAEg/eG7uQmjU6YeOScJzl/5BKnnrDMSEPyYX/950pjwQO4IXW7+TTm85oz/WKMTNKicD3zopfKu8MY3+SnuQY3kTC9bgXo0AQB+9hUDJUWf7YJOu8sWQxCai2o0mMdwW4qqo1eaJPkUVY7cLzmfQ+jIZlxxTyyMpw6DnWJcIZgaRZ8oBIw/praebOD5+UVdx/yRhN6k4+i9Kq4DG9351mL02RdXTyYEaArUHnIkMeizAB8iDsOBMC4+FriLZSXZaeDsxIRR0ErX4Rxz673qDsmwQVD95MtRv2H6tfGriv2SULRYYaqFL4FePb+0HovKNf4M7+0fjYCMZUfO2f6HNGjSJSbPprDlvFr8O89GhMYaQu1DosKhZSbP1GK14cO9zi8Sf2DHMUOzj39AZ4aZnu6uoFkbyDLFoI0t8Jlcey7eD+xCmcEZcyAkZN3WWJ/Lgb75qCcNBIctYYSmUASG
 30MvTGWx
 BpmebyYV6B7QkklLcxixLkc/gDh6Pvb+PoFcrOxzZr+8FNbWNZbXLR/FCQErDUPeWrPicw/20MD9ao42WMDr/uU7BWEAxRrsfUCB5cQlWNo08zcbj2PlewKYwTGV/DRS7U7AoFhI2WEmQ9o2z3Ra7gK+YfOL4k9KGg/DmkuiuilyGolt6RYZfaq49oY0J1lmNo/9fAHUGG3LNORWSr3+fiJyKEypdoA4HAIF8xj/Grl+GXmmMnCOISVHkioAC1+PlR1SGuXwOJfThJZoJ6u1OPKe/pStFQzjZx6xWZLwDSoVRkJgu1I+UsTtqPeqkDoM/TmvULRlLrLnFfoIh9lTeRrSzHf0b63EcbBDXDL9p+VkNybxm6Yw69SCPuqGHlKUkDcEuhUW01Gzd392KB2CLELYTDsp8zLCTsFDf4CeZzXkPfgiSzZiPxjl2U9647JEVOJLplaNmKmp6D47kuU9rfKqsVzhCobyBXRpWbS/quQXnYwKbMDzPR/tWiIF28g01dkAw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To avoid applying the same DAMOS action multiple times to folios that
are located across adjacent regions, damos->last_applied was introduced.
DAMOS_MIGRATE_{HOT,COLD} action support in vaddr is not utilizing it.
Use it to avoid unnecessarily applying the same action to the same folio
multiple times.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/vaddr.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/mm/damon/vaddr.c b/mm/damon/vaddr.c
index ca7ce9bd96e7..fd649cd335c9 100644
--- a/mm/damon/vaddr.c
+++ b/mm/damon/vaddr.c
@@ -837,6 +837,12 @@ static void damos_va_migrate_dests_add(struct folio *folio,
 	list_add(&folio->lru, &migration_lists[i]);
 }
 
+static inline bool damos_va_invalid_folio(struct folio *folio,
+		struct damos *s)
+{
+	return !folio || folio == s->last_applied;
+}
+
 static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 		unsigned long next, struct mm_walk *walk)
 {
@@ -856,8 +862,9 @@ static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 		if (!pmd_present(pmde))
 			goto huge_out;
 		folio = vm_normal_folio_pmd(walk->vma, addr, pmde);
-		if (!folio)
+		if (damos_va_invalid_folio(folio, s))
 			goto huge_out;
+		s->last_applied = folio;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, NULL, pmd))
 			goto huge_out;
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
@@ -885,6 +892,9 @@ static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 			continue;
 		page_idx = folio_page_idx(folio, pte_page(ptent));
 		nr = folio_nr_pages(folio) - page_idx;
+		if (damos_va_invalid_folio(folio, s))
+			continue;
+		s->last_applied = folio;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, pte, NULL))
 			continue;
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
@@ -993,12 +1003,6 @@ struct damos_va_stat_private {
 	unsigned long *sz_filter_passed;
 };
 
-static inline bool damos_va_invalid_folio(struct folio *folio,
-		struct damos *s)
-{
-	return !folio || folio == s->last_applied;
-}
-
 static int damos_va_stat_pmd_entry(pmd_t *pmd, unsigned long addr,
 		unsigned long next, struct mm_walk *walk)
 {
-- 
2.47.3

