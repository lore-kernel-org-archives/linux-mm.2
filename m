Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E522606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQxQf2sE
Received: by kanga.kvack.org (Postfix)
	id 69EC66B05B7; Sun, 29 Nov 2026 14:14:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5DA8D6B05BC; Sun, 29 Nov 2026 14:14:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 516306B05B9; Sun, 29 Nov 2026 14:14:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 22E946B05B8
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:14:28 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B3F931608E1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:27 +0000 (UTC)
X-FDA: 85489107774.14.3E8F0DE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 1FA09120009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:25 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oQxQf2sE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795979666;
	b=d1fd7sAfYKAQe+ddmRgKuy9DwZd9aQ4iTnER2PDM1DOK4AQ03mXgKaeR5oUIxx9qZ9OaRP
	Da7xCc5QFcJTLefxLYiHnmiiWsIujHJC/1n2PdBmDPhuR+N07vkbyBS809LQWEh6pYQ0kb
	AJzik1IlDuz6PN+sYZyPdaTP9kTroA8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795979666;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bdRKRFKagh7ahfwk2gV4n/6foyOOG7uiXbJX19kNPyY=;
	b=GDIGpmayxl6xM4lCp2tePMAJdQBgWGwgtVduMxqISeKLMcZI9boVVW5OhT3PxhITC0faW/
	EIW9WAmVkqrE4sN7j9gEv6bJiBhonJcj78VDhQp5wYA3CA0or0NZFfelgCW42YXNDZyByC
	AhKPBom4UHme56jL/ae8VVQ0rmRjA3A=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oQxQf2sE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 13ACE429FA;
	Sun, 29 Nov 2026 19:14:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6C711F00899;
	Sun, 29 Nov 2026 19:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979664;
	bh=bdRKRFKagh7ahfwk2gV4n/6foyOOG7uiXbJX19kNPyY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oQxQf2sEWnxp/1iKVlesAZC9ELuRV7zk0sjzdbfYgST0fKdwErGvlPwoWs36b8lLv
	 xT10lgOXyl5lKWSYH11H3HTufbgTAbegtcTlmQhZTfl/gSZ0GaDhEcyUMHrMNWDons
	 rPBQZcQeznxE2+EOGR1XPBU0gIGYXfLvHNN/Jth5MZnH9zvWwf9gfV+aEyhbUj10DA
	 5lDIDm/zYgMupSk0KS14GYBptiRzdMNltQ6BFThL9fQ+iU2zjtF5z9GcEKD9dv86Xu
	 IBmCKQtf4/gxu2Ips49eny7xq1u8gM3WKsn1xMlXcNzQPCbLxpqZghnGrLs9LyReBS
	 6t5bKyr6bkMww==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 1/7] mm/damon/vaddr: advance migration attempt in folio level for filter out
Date: Sun, 29 Nov 2026 11:14:09 -0800
Message-ID: <20261129191416.92575-2-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129191416.92575-1-sj@kernel.org>
References: <20261129191416.92575-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pzkifm7jzdmhrrqbmpxqi1n6fe5w1p5c
X-Rspamd-Queue-Id: 1FA09120009
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795979665-363953
X-HE-Meta: U2FsdGVkX18Xt3nMpBASDWxSrqjNrVOUUHd8lISPYIj/NB72RxNBMfaahPD7ixy+nlN3vh8JYoNOdtsMEew5yFdKsNeS1HX8JU6lbEOOFIp4kWY7Y2ir5BsCf0+szWr1kaPoaU5X+vKkIXd/rG5XgG32dNKSSKT7bNmkCHsJfCSebbH1AN3N/xuvQbmaQcm3RkEZodscfMeNEPZv6/R77Qi9JnJYMI9J2ZhW7yjWx/oUhLhlS0ErNfolIdaBdRD0RSz2M+8FuAenjcGk7svXfa22r75IkO5ykxFBlHf7GAdWV4HZxhht+NdyyPOAIQEDCFFTSKhx4z7SJ4/l5jtG6EzDtuzanxKXe9xOBB8fha3rSjVLCKZXh2v2f3KkeYR1Vr+aS+Rkn/kj4J0ma0tuQTfnQFOW0vcoOaTNP1FQqP893xtYPNc0/ESZRAeHHxH3NEX3tvSAgwr+b0u5Vjw1eIV3lXn8a9YEvYfLo6EFe3yBhvLTqGQg64BC+Pz4LL2icwa9SB/G16Nr4JbexlpM+FFbpEmYFvrG8d6MWhNUpsHLjVfXGk9UPd9uWwQHegFq0jg/oNI8S1PKaepkRjCVMqKct5v9zL0S8xJ8YkxMg6MalSL3MTLHKrGNJyyFcyT9qZ+ZLMMU7GiNxAfmwwbYrsUzRmXDPjek0Dz9LfWyfDhcj9CXnmWUGExOhXgJsZ6jxrRwNsR+SP/Y45qE0d3ZWMtcax6K8WcSd4K0yXJkc5xeSJ5r+x0d7gkUM57P+uVT8a7CEvmp5W17YK5RozZ76CAr6nfMWlM4TXUo1KuI4patMHJbhcRZ1kOCfdM9WgghFassuBlqu0prE5ua28iLQ0KvJyWV+l9yTozhVgd8lHZeBlaoMdJGyV+fxKsYgmOKU5QJxEHlnmlk/wgyqAzRO5pBmxHztKHOqlNpVVs7OYZNy+1LB8TiI9FYA9xLGs7iwcoN6vx5yfrOAcvWoyq
 ot65pdd2
 JY9gydptlq/H1Ljc5ViQh7Kyw6m42DWEUNMTpTzN3eqHjRwFhYYkCER9vih/lfb01AEhQlHo0j4GcoB5n+j4/bqCCTWZAEqwHTG2vmz8968xwnc1P4f8n1IHHONZmO5TMXuxLNAMOQs5/HeUFyxXkZpxx6CpP0HvlWB6tXXVKxILTBS4IhUgqzeZx/RwBU/rOuAcedTLJxrBauUrgSw7SsRP7ptImBbHiPFWkAibwCOIIj2EbvJlx9ZRaQ+eylsrQd6owl0wOH67/HS7K8jowpl7/NuTAG/5576RuQzxtPhU9vBwbI4h+SacDGICnEafi6trNIXujb6sE/CZQQcOF0jcRqkfLUYlF7AFSyISCRRUmk8sGSbIDSNxCCaxsSJNG2+R1j7h+GI6FSB/94arGCfXbC0oMH8+ha+s+FnBmxf+2SdxGZeyMCFG9vM0yoJ2V6qr/wa+xPE+1fw23CSuFpWok8J1+QJWihvir6MEgmo8NigtzGRJrYL/eV2qMGYvwEHEivKN7Me8j7P8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

damos_va_migrate_pmd_entry() finds folios to migrate under the given
pmd, using a loop for the pmd address range.  The loop advances in page
size if a given folio is excluded by DAMOS ops filters.  DAMOS ops
filters work in folio granularity.  Hence it is more efficient and makes
sense to advance in the folio size.

Advance the loop in folio size for the ops filter out decision.  For
that, do the folio size based loop advancement offset update before
applying DAMOS ops filters.

Closes: https://sashiko.dev/#/bug/linux-67c34df7-6dfb-4e18-9ce0-0d26915e5785
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/vaddr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/damon/vaddr.c b/mm/damon/vaddr.c
index 750e643e020f..ca7ce9bd96e7 100644
--- a/mm/damon/vaddr.c
+++ b/mm/damon/vaddr.c
@@ -883,12 +883,12 @@ static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 		folio = vm_normal_folio(walk->vma, addr, ptent);
 		if (!folio)
 			continue;
+		page_idx = folio_page_idx(folio, pte_page(ptent));
+		nr = folio_nr_pages(folio) - page_idx;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, pte, NULL))
 			continue;
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
 				migration_lists);
-		page_idx = folio_page_idx(folio, pte_page(ptent));
-		nr = folio_nr_pages(folio) - page_idx;
 	}
 	pte_unmap_unlock(start_pte, ptl);
 	return 0;
-- 
2.47.3

