Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 506CE606A321
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 19:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceLKB0qf
Received: by kanga.kvack.org (Postfix)
	id CD0C06B05B2; Sat, 28 Nov 2026 14:00:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C208A6B05B9; Sat, 28 Nov 2026 14:00:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B0ED86B05B7; Sat, 28 Nov 2026 14:00:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 793B16B05B5
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:00:44 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D6045405D0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:43 +0000 (UTC)
X-FDA: 85485444366.25.E4816B4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 3BC5640003
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:42 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ceLKB0qf;
	spf=pass (imf01.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795892442;
	b=OagE70e09Md9c/78wz5l+Jd+DeEo4AnDyaaGcEZ5iBFzLts3nueif4AqU7h/EFXTSRafye
	BqBHxDiRk0AT4IutcfTnEuiNfTLRtZeDIE7WeJYpKNXn4BV+/xL1ZutgZObM6jAciibg5h
	DDZY0pW7HNQ6OW1Ur5MxrE/o4Tj2tjM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795892442;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xt6jbwvMmnzd4PDkuhQOhh9HypkUzxH1QoDbZvnxx80=;
	b=AhJ+N5Hlvs/JdFlSLtitSp8Oo2aGLzBuReDF6dujiF+HWzInaLjDkzZ0Agi85zYZqjNEu+
	4Y2oU/eOgKAzfqGi8rLjlUiUPBnKyiEJ0Z8PdY6jLc5bQHZ9REHzcMn/IyaiV8aEWovr48
	li30n0AbL0r3Vp8UdVTN22MBrItLKdU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ceLKB0qf;
	spf=pass (imf01.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7CDDD423C9;
	Sat, 28 Nov 2026 19:00:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46D141F0089B;
	Sat, 28 Nov 2026 19:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795892441;
	bh=Xt6jbwvMmnzd4PDkuhQOhh9HypkUzxH1QoDbZvnxx80=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ceLKB0qfWrwqJ37UUE+cHFR2X+PiUbhYHw2O3vEUJw8PhwRCnhjp+ANvCp74m34sj
	 kOjLVSjgBUZE7v5bRzpq9qwWv4qjvAGXpC28q7rQNyMyV5DyzrmFu0lsUVBdK1iMef
	 6mDpFpVQb/m1RbDHoeCV/twUxID6YpqTygtOdAaYdk6+yyclT6wTN84/brFz1ESNrQ
	 fFHGDFCjg39QK4B2/eGua6LDZBsN4bczfyv4zOMAZSF43UXX2bgJEohGfwCxd0pdST
	 f7Kr9lmAdMLX0doKBzgskRWd/f2D2yQcQKby9GlMIamPo4sxuUBCuo13Q49dlNyU2l
	 2Qv9R2OA6rdPQ==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v4 2/7] mm/damon/vaddr: use damos->last_applied for migrate action
Date: Sat, 28 Nov 2026 11:00:27 -0800
Message-ID: <20261128190033.164440-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128190033.164440-1-sj@kernel.org>
References: <20261128190033.164440-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 3BC5640003
X-Stat-Signature: 7h8tdip5mn1rnfcccezt7767m8o4dk8h
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795892442-881467
X-HE-Meta: U2FsdGVkX1/qwYCW70ud8ROUVX2wmg7libMRzr0uP0cfs1ee1jATFB9O6DOOKyA/dp1aXItp+I8cDeHhxBxK+h8SHjvRrM85W72EDivZlGM5zDErZW6TcCLfbb0LfHT2NaQPST4TKJIgI6/DrKbCWyPVAy0sN3zc2vEy7ikZBFxxS/eZA0Mx6pS/rkXiERLYm22MXYGaVdUJbyJbear/VZSJpJaWrmfClalhRYINlX0AtpBdND4u2WgAYx7rOW+4SeyRTwM3SmESd8AWb0xnHyRisDMbLkqxtuHTFxwlWr69u+BGjNETkaron6SIhkZWA7NVrH/1lzNPIO7IdlNJswhGbYRCAKvnZUGoyTe4huY0m/k2+qlCZtJqPBAKlDOWtEFgGr3HAcrRGF+Rj2cqRgKGS0tNEDOv4npSwLTanRJg8Wi3ep339URIR8OMqk2mvs9DqUd9MXjUiO9OkXPvaFGgZNaNfI7Gsiw26sToe9K5uYpIYggCOjm6IiQ0qH8qz7E04Yi3SglHpe7GbCZx3lFHWIXl2W1xd0U1wx0nCWhyapY3TRX8vYYkXh7khcTfiylRFD6m8QDyZg5muiy44J0ohmhcXgG3RvyRQlw0nvsrUG0P+R2cX03mCMi9G5su7VHlYu1Dv0W2SvmM+CSQn/5OYUCyzW7mpW5iQwB9+sAypSO4bDLrLnvoZfgyuLXVvZ3F8WZrSzh5pwc6b7/dprj5tkhawtaQ3uzdKSnAb2CU5ty8eb3RYlue9B93vdw2tMfq3zYPYPQrElz+uTSaLF7Dk5md2jn4bdRQyxvuvvSOqfUvcT9Xi7We10ZmCrjsUqAly3+yi9AFo0p8yY2hyM/LNE0ip71aMD9KALlqilAzO+K6GKPlV9rc1PLtRKf3vb8FD7sWQSmWftzE3vgDCflTZfPq0A/IwLrp18WArWlqHi8/Mu1P6qwPEWzv2G6+6jqmtUVACN4IAr3OhJI
 J6Ik8lww
 ws67y54hxjC2H3pGDxJIEIXA3iqvjN30hZBczh65uMrwNROImBkPnMLfUwC/bmH+ABmEwYDVKbdXwGlQLVnmbG4G78jqp/jvt/dVpygyDXjQwW5L4YzhrUMr6SU75eZfQrazw52od7DsQwDV8IQYZaXS3stmStt/9b5GvvPcoox/3oVxAqV/YFJuC0QEsPmlpU0iap+Ui0vQvdmsdZjbCF+/1O+xu95x22qagdMAeSJ3Iz2g+dNV3HKQm86dF1k5CVW6WW8MXEEPnnHaQVRHRBMKEi2lOCaRDZeIbmxz2YUgVoBb6EaoVo56rJ5uaHlfHnpbDC80V6ZTWXTvfBUYCTbyXuYqfNaLFC+r2rQ4YTnygzTvCLZUyMdnmdNKwkYAWoPa/IjSVq4Owte25NprKQh3NqJ6abOqp/qUlbWgAoPFP7Cp5L7owVycvPYvYie8QhyotJWZNWAOur13za5zGui255gvixx6/w4leVAqYh1GqYHM392U9cKfNi4WxEQ+0VZdF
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

