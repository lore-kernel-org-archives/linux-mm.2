Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C58C606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 19:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q50MVvmT
Received: by kanga.kvack.org (Postfix)
	id EE12D6B05B6; Sat, 28 Nov 2026 14:00:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E919A6B05B7; Sat, 28 Nov 2026 14:00:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD1986B05B8; Sat, 28 Nov 2026 14:00:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A08B46B05B6
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:00:44 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0CE2AA0760
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:44 +0000 (UTC)
X-FDA: 85485444408.10.9AEF533
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 700D340014
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:00:42 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q50MVvmT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795892442;
	b=gc5K6gzokUm2ysgkGz5DOvWFCnBnfY8YxzgPUYW564EpVX8Vm7h8xLVOX/lDrKtMc6lS1Z
	5AINZA4EDb6BcAxsNbp3MNgvdgvOhW9mqoiJKw51PFuqrGu+YyMhv9J7+yC0dT8PsCYCrn
	4DnESESIjg02nOAv26u3RotSoSroGzk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795892442;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IxWeI1AnBPXcFCHBx5zggfRRWwnTXk9JMFJgB2yNHlM=;
	b=WyqM7RVxjFI7gc10b84UQvEfbc0bxn7tDMAbVpG3BfLKsRGx16s+8kIZE9AcpHYMe8b4S7
	shNx5BaBiOegtKWQp1+c+3E3VydPK/1zKEEUJ0UowIGcjCkiMkHv5SK5hcTJLZKlggjXUH
	ath/pDL9wVmma3ENE/8cn1kFZ+jGSco=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q50MVvmT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C108444DFE;
	Sat, 28 Nov 2026 19:00:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 890D11F000C1;
	Sat, 28 Nov 2026 19:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795892441;
	bh=IxWeI1AnBPXcFCHBx5zggfRRWwnTXk9JMFJgB2yNHlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q50MVvmTJAlDrORmVSD1wqUJhBJN/I5m2GJARgQbWAsM0tgT+lwoEhqnhldfw9+F8
	 2+yI6L4MgYVfrHQomffw4WLxG2QfsIspdzi7+kIeYBIhBjgnkbFiRT4w6DL5aEInRc
	 BJ950miShVX+n0xzHytdtmp8CGwcf5j2FispoNUhMtZ0OnhAEN9YthFynmtLxlbUM+
	 gLFEvEULzm2yMPxigZicHBGzBZ0WdyuApcG9o96SiRh9dfabBLlyrIZNyAvjuIrRf4
	 lHADUt7YUO+hCb8K3AcpsazkMfOUxxUZGKQ+aS+IKpSm1Iu6WrNbJoDNyvBOkGw5IB
	 BG3lPf+h6pDvg==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v4 3/7] mm/damon/vaddr: implement sz_filter_passed for migrate_{hot,cold} action
Date: Sat, 28 Nov 2026 11:00:28 -0800
Message-ID: <20261128190033.164440-4-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128190033.164440-1-sj@kernel.org>
References: <20261128190033.164440-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: khd857fui46wsxkrf31o8b5oxgiurrr9
X-Rspamd-Queue-Id: 700D340014
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795892442-583836
X-HE-Meta: U2FsdGVkX1/Khyj5HrLG8iOHdEIICFfPO3ektXfZa6A67GGE2Ep6Zm+BWm/q4v8YLC74X8fgVqgYBxSG4441MmQ+dOcamV9Kiq5YErLEcJy0wbVPMfQyucWpE4Jrk9IiR6dmHByWkf24z5L65luImk3JZvvWQ+lMxeAQJpum+NPH+DNog6xRXMdHXJqfaMR4hHoMjnb7pfkF7Uj0wYTyl1+HJL8fwwRQ3agEZnjmNULCX9ru39TYkTXc0QUxqjskybT9+4QtmIWN7cGRmC6QKS5OL4BZ/YPO+TjJwluLZBgtARL+UQpxYnhkBnCRidSTWNCoiMwu8RjETGh6+fr63SUEpGWmvjbvbtIZn0CAju9lftiFByono2VJ234mUZ7jcd1+0SGWnLyf3MLI5gYvxFFyKpqFDVJpFq6Z5QYLXjGinbi5lpG8reDcmHectcCoUQoVUxOFejGXsNU34jUtO/+5ulNXCFJATIdZ1wRJ152vH0/G0icLIThJFuPkRHJlyOmcr7nwI9AGKOcD/SxWD4tHgr+X5HUATwUPml0TSU+SR/cbAFrQWIyKN8njU7HM/k98o8LjZg9Si/UBmfxxIwDTO62hOGqIE2pg/uUa2vmCfIjtGy82faK3IBg/U1rUIwjqqoyRD4F/t0BMQHdeyu1OsjOJt1QXPyI8UJkqeiaZYdrqgdLpONhhbG53AtpU2QwUglIebAsYmqR9VN4rZQ5ny1NpxvoxcWgUOj/5ILHBeahzn1ryrwzLbQ0ilVVj5TVlSRViB3aQiJIMb+UP50QdCz67rBjpID0BJs1J/q9Xnsbu0lbZCs98bl6eWGOw5TVnG0Q36cSPe0igEtMx3t2RqUxvHsmzIp6d4k8BbHEw6LCZ8kK/lCUrK2KVMCp6JrFsjjy9pPPxb4GC3nsHcVq3vDx5U1crz3CfA/L3LsspDYcy4C+6o0GZlFuzvkEG4KYBe7mKwCgs2hVT1Y8
 hY/1YqDo
 mT3BGE1LIqXDwHj8GHNV+pxpyIpHRW+x1NcyPyKeTNg4rPOy/7f16u5AXLilmqTcRAZof6y4J41ZA5cJEUY7LgeF7p2+RyJTVu6AZeVMFSmSi8senAnr1rjaJ/AKE6S82MvQIDN7poCTxyiO1pNk1y/Yk7aqI9nTlOfE+so1eHiwwNrLce2gpNmQGVa0IKXp53PDVgOLzGCTuq+nA9+r+d01OF0XIRNUMynCEF5XmgDbW6j0syBYv+bge7p+HIZO8eZQ63eLHwwCG8OtFr9XCvl9opr+Si7g0Co0W9H32FTV6wpDehf5qKnlMO/9p96NDPkRqVnNlCu0I+EGBy8btxlwAMFsey1e67Js0DOxnvAEWBmFjyhwnS9y5ZCFPdm+ixsFsKeJl9hcHl+Qhp6CMyadsgG7xHZciw/zOITQ8VRELXXDkjymokbCBeG3fDyBlZw4sH285SYFFPUHZqNg3Y44mwDjIZoEEER9brapXe4Fv1wvQsdnHelCEX8IwIM1Vh+N0bQusLr+NNodX00bGjDHwHaV8gzKUqmNKWRVjDBji4vLWdFmaY7cD6Q==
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

