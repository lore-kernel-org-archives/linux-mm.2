Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16AD9606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDtNFgcO
Received: by kanga.kvack.org (Postfix)
	id 936876B05B8; Sun, 29 Nov 2026 14:14:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 90E1C6B05B9; Sun, 29 Nov 2026 14:14:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 789436B05BB; Sun, 29 Nov 2026 14:14:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4E7596B05B8
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:14:28 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DEE411C2B4C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:27 +0000 (UTC)
X-FDA: 85489107774.18.AE749BC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 4EFBB10000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:26 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UDtNFgcO;
	spf=pass (imf14.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795979666;
	b=DePt46XQ1ZdgCzvsMSCm8h+cxjvGgbZe7+nVwowLg7DsMoPIajeMyGGR5Re4cmFmmj71w8
	ikZMPgKWthA7Pq5tUsv9OLOg34Uis2KK4Ir3qQLSQok8wy3SDgmuEREX4UoCoSznjRvlIs
	QrukjM3YIV5nhrNpmbTqi9tjOL72peo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795979666;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IxWeI1AnBPXcFCHBx5zggfRRWwnTXk9JMFJgB2yNHlM=;
	b=KqCup6zkDudqe57Y/hBcPfwdjpAaM6vcgJ9MzzsQq1vh8bEpsoYgHkqH/bE9rRmqDbv/To
	09lAJ/bTiwUj4u9zKvBRAxCjRVo/8CvYrjXZ7OhXhLqMBpoRNWyGBEyttAU5LhGwPISgYZ
	cF+Dn2At5h1Fe9c5nW7ExNWz6zhKeVg=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UDtNFgcO;
	spf=pass (imf14.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A334743342;
	Sun, 29 Nov 2026 19:14:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3C41F00896;
	Sun, 29 Nov 2026 19:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979665;
	bh=IxWeI1AnBPXcFCHBx5zggfRRWwnTXk9JMFJgB2yNHlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UDtNFgcO5P46CpFhkDjkdZ7cs3iCXrTvmiFnH8dYhjuFSMlWL35N2iPpU/ohapnMV
	 QI55HrgeOJEk7FvvAhK1cI+B4iRLWOXmv68Lu6VEka3Vs8mm53AOkHMWs4heezBmaG
	 ItkvNdt6DtHykaHv4qhpgswPo0ocqnhyLEGKvVycYeYZB6mqZGliQYRsVLlX7fIICH
	 KcM5lbK/4kBxB7ERK9Smtfv9VIe9Nh2GtZt1g2tP3xykr4TAAh6ssNTIOgWhl7nzfa
	 +qJLaWolY3xqJkdKR/FYluW7U5DMBiI7nGqf6WbVWUXNZX0o9jqWqG2P5T/aWkKpgW
	 Nru6Ebd9tTGQg==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 3/7] mm/damon/vaddr: implement sz_filter_passed for migrate_{hot,cold} action
Date: Sun, 29 Nov 2026 11:14:11 -0800
Message-ID: <20261129191416.92575-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129191416.92575-1-sj@kernel.org>
References: <20261129191416.92575-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 4EFBB10000C
X-Rspam-User:
X-Stat-Signature: b7arkizd585re37szskr4dqtaozrttid
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795979666-909847
X-HE-Meta: U2FsdGVkX1+TqE/EIQ7fc7FlV7CxgRfq/xudU3P8w4bRrK7oSNG7/DWDPwJLi4nGqYZ2nAWWtE4y53k6hyzWXhffGOyb2qTilBrSOIpQyCoBLoXM4nCQMcsVnv+fcdhGs3wsCRNmKeDRvtjRmwEKECaUipuQrg+11VdiyeO4P990ZGp32+TCbRKlmtMvzRZDMPEkMeV1d20sZGv8Sl8X9hI3gGLwA5bMm1ZCI5ROaNCp8MosWqA7+qWnRKCz9dtVCdObK433ibuxiDh4CwZdgqgYdBagW+56BcOG137+F6+oynFznffzDFoTXnwxFdFRX0QVq6V3SvJwXvYu1OHlE/dz5MBNrd7EnuTnvvw/UlUtqFqMpX9MochR7B0H2KBHinBZ0vzuxVOpsEbMZNzIZVmAzXr60LTEGOAHmZJ7wZdxkQuWglQCIh9+XdTy8a5NzDuTi8Pxj+N//LDpcQ5M7TyOBvv0NatVq3xUHc66pGRmwz/XRr1G62HOya/0nSQHGOWiKnjgq7CpHZKXdHFo2YODFTyB0xETtIsHCinc42QecxjMcI7HEjO5RH+DXVwbu5laM7gZ0T0WK3C3355cCqV4IIMIj+NX6T92V/GgtZhuulZChsyhNTX7UUPyYOKEqRhHEtz6f6Qm6seEB/wjzzHG6a6qqMDk6MaIl6718v4kRB9K73EzLqvcN42GG0LkXvjbQA6QdaA8Vil1oR+5Ib15viEhDdu9zImkR0hAv1k5xuFcoiDdxoWCXt9qsxwoNFfQmaP6GAXRGQGby6jP/AfTyeL7YF7HoI6Lyn/Mxou3unxY4l6Emgvj9VhbMYIztTj1aYZY39vyCcbiHw+WhoCegeJbSZ6MaSvVrXfql3wca4P7XoebFB4WRJcfcgI9SFzW/iZhRJGO4CVuVJ0qLJnHe+gp7RyZn1x7foZRxoEFaVXD9/JWpygzXIUzYe40h/T3LRAMOR7c6QBeOQq
 8/viL64U
 hWcz7O50W5rvgAFiyeuKZMCqgRWdB5oWoAVq8oDKBV/J6hA0Dd3nLIYEbPNQzd1Mrk+JN3B8GeQhCk6F75DLAfndF/bXi5TPHLXsmQVWhi01RhulRxlZsMK/I6/LMXkbu2Y47KD8AOm+Ws58PgOFyKVuxbKGdY2NgJDT3zhZK3NqeS9Z0BGm23fUJNrHwZEAomC43xIgVIigX+NyTu2dX/Yuag41PoQBVYkl3COFGh4d0iBY+P3LfRmqL4lKyoBJGzYsFbLNd4iPybBfcNrzkL6nvl81SWWz8UWAXeYjFLWI49G3qVVRCHKrJRIIjbUxVw+P9zWMdpdKPDHZCiYYnYwj8nsAdjfjIwHI43/uhZIbX3MNWN7t32pe3IdxJgrB16FWXbkA47a5McNKBj+aike/mXrMID0pvinwVfo+keRuglNF2vG45Z38ErNY9ih7sGcM0U5kbujnbQYXPtWLDqv8cqY4jnIRxiA+43A+P/kdQsn0abNsVWNq7YxDstwk+kN3fa9xOLphZQ+DQKBgyOb2XhjGZLH56oJNfv9hUw+UYC9vgJqWGtosnRWeZSqo4HKs6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Support of DAMOS ops filter and sz_filter_passed support is up to each
operation set.  DAMON_VADDR supports both for only damos_stat action.
It intentionally does not support those for madvise-based actions
because applying filters could make it unnecessarily complicated and
expensive.  The vaddr implementation of migrate_{hot,cold} action does
support DAMOS ops filters but sz_filter_passed.  There is no real reason
to not support sz_filter_passed.  Add the support.

Pass the sz_filter_passed pointer to the filter applying logic and
accumulate the number.

Closes: https://sashiko.dev/#/bug/linux-986e8b64-8e65-4e32-970f-4d3ebdf8206e
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/vaddr.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/damon/vaddr.c b/mm/damon/vaddr.c
index fd649cd335c9..170f77f74e84 100644
--- a/mm/damon/vaddr.c
+++ b/mm/damon/vaddr.c
@@ -776,6 +776,7 @@ static bool damos_va_filter_out(struct damos *scheme, struct folio *folio,
 struct damos_va_migrate_private {
 	struct list_head *migration_lists;
 	struct damos *scheme;
+	unsigned long *sz_filter_passed;
 };
 
 /*
@@ -849,6 +850,7 @@ static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 	struct damos_va_migrate_private *priv = walk->private;
 	struct list_head *migration_lists = priv->migration_lists;
 	struct damos *s = priv->scheme;
+	unsigned long *sz_filter_passed = priv->sz_filter_passed;
 	struct folio *folio;
 	spinlock_t *ptl;
 	pte_t *start_pte, *pte, ptent;
@@ -867,6 +869,7 @@ static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 		s->last_applied = folio;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, NULL, pmd))
 			goto huge_out;
+		*sz_filter_passed += folio_size(folio);
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
 				migration_lists);
 huge_out:
@@ -897,6 +900,7 @@ static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 		s->last_applied = folio;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, pte, NULL))
 			continue;
+		*sz_filter_passed += folio_size(folio);
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
 				migration_lists);
 	}
@@ -975,6 +979,7 @@ static unsigned long damos_va_migrate(struct damon_target *target,
 	priv.migration_lists = kmalloc_objs(*priv.migration_lists, nr_dests);
 	if (!priv.migration_lists)
 		return 0;
+	priv.sz_filter_passed = sz_filter_passed;
 
 	for (int i = 0; i < nr_dests; i++)
 		INIT_LIST_HEAD(&priv.migration_lists[i]);
-- 
2.47.3

