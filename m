Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53432606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6KoKQR0
Received: by kanga.kvack.org (Postfix)
	id B679C6B05D5; Thu,  3 Dec 2026 12:03:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3F976B05D7; Thu,  3 Dec 2026 12:03:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E0B26B05D6; Thu,  3 Dec 2026 12:03:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6FF456B05D4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:51 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F3B19A0691
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:50 +0000 (UTC)
X-FDA: 85503293820.29.7C075A7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id C5A40C0018
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:48 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M6KoKQR0;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317428;
	b=71ufaCG6akv4oCG+9OOWL98ha1S2OAWotckzjXWcQvUglvjF9e+jI6IlSK5t0hg4wBkPLB
	AovTyTPKSHflH/MLvIxVbPzNimxCJBmmi4FtCyrbSZWlPgq4YFwVkT/+o6Fy5pMhcki3TH
	RsCEOs/OIOf1mQgXb/Ew/tsfAxAomRY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317428;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uwexFwTLuNXGQYNUq2Pv92U6BqrPHg+uZ2VOpNSjcGk=;
	b=ghI+W/ovHH9Eug3TJfmsFIqw/UvjKwuB0RKxMIwNxhK9T57c9l6vOT1rSlIRvLHbIOvKW5
	jDTQY2UVoMnv7Ck31H1f6aFGnRuE06l96niEMRqd4SECouerCrjTQXynQrDLQ/afWbpMpv
	uQ/jTEfFMfC74LAA0l4zi1ZOqb9eXLY=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M6KoKQR0;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 483E262C0B;
	Thu,  3 Dec 2026 17:03:48 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317427;
	b=0JHf/ODJ4fS39HR1vbcgsdxGIMLX1XN4feXMdGLgPLtdjBtFfSURESsqP6zkKnffEU5R
	 LHci3oly54TFeISTsfOSYh+RoEl7bJPZzviUYc4ZU1pPPx7bTFoHxQ31knswjr6MPrzNU
	 zHaYad7UPOtNdxOUqOU5PeXFZtuqeDWgqTmvtIcYpg1LjhOJPbmMAPfQRJOepqtfh3JlT
	 YCMF9u+gW24j6rqTKbxldRrWh2HSnXUWVooJdRMebImjoEuSiWRFEc+0DrNd2e2fAhRNe
	 0/WEdJF2Cpb+gHv0d3RHZSS9609Yf2XtKDFeXZPW4jibOBtrSF2AXM0Ci0bGISqTdVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317427;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uwexFwTLuNXGQYNUq2Pv92U6BqrPHg+uZ2VOpNSjcGk=;
	b=FgYjfYfRpULTxV2TLqzbTW9/37Y/K9OxjCsK2KI22w0iDb9w7scQkmynFXo+6B+56CNc
	 +Ed41dwOkfFRLntzoBiEy5hidtzF+jmAye6cUEZ2EpUe+RO9L8mQM90C2fFk8fXYHJVJk
	 rYVQPbXTqDps5Y64XllcLrpMl9YnZxL8DNq6PLwm4NaIiNUR2dG4CX0PfzlNKOGyJFnn0
	 0LjTGiY1DVqiW55dvOYs00BGg2mBxrEWF+8JPtvzRbzIRU2zuLvYhSDyQ4qEueNVge+kD
	 MsH/2Zd4vHLI5RRJP8D1XlO+QV2YlAr8dsnkF7U+qK54cZyhA7NjZanRzQo4DE/p7tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 27BD11F00935;
	Thu,  3 Dec 2026 17:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317427;
	bh=uwexFwTLuNXGQYNUq2Pv92U6BqrPHg+uZ2VOpNSjcGk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M6KoKQR0RXNUahDPNvk5IMw/AuDFBO2JvkL6hp4Mb4mG4o+adgedONmDI6hI5bTGZ
	 GpdTbTUX0JnOztOrnp5mi4P6Abab8X273wYwtvsKbHpyrqLWicB2dXatISg92MJeNN
	 EXHx/tgrnyJ+J/ui9vZ7yRMO+iOKWMbJq4V5TbWhJ7mmDm1qVIZGl5JZO0KC9Eo+TI
	 PakXlJ5M5bDaSZQVLgQsko4I7wNsJTkmUnMcZ5jazhiVJE45TcKYCFoQ9NXRV3yWhz
	 iC0OPaQh2UUD+9NCNcfKImZCi47zsmTZtf4mEXlW/74MsYU/jIraJQMFwCtpr4tGg7
	 n9JcziDp8pxNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C026C4FA77;
	Thu,  3 Dec 2026 17:02:52 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:47 +0800
Subject: [PATCH v8 16/19] mm/huge_memory: mark folio as accessed more
 accurately on split
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-mglru-fg-v8-16-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
In-Reply-To: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
 Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
 Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
 SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
 Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
 Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
 Kairui Song <ryncsn@gmail.com>, Xiang Liu <liuxiang.277@bytedance.com>, 
 Ehab Ababneh <ehab.ababneh@intel.com>, 
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 Aveline Noir <jm5905938@gmail.com>, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=2344;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=i/gmt9EcEqxHEK7ewYzdubOFG1TOjrAvbiPZYuGGc+E=;
 b=9OBJEMugtHoakiOmwZ+k7bT7wsJ1LtTrA9mj57XCFs9mD/XwJKSUbnQDvX2vZCG61L8L3auBd
 47YHYyo+9/DARi5O8XKSLOwbW7WW7tMbHFwZJ+iHhaWNkWc9drF58D2
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: uun7g314xberighcggo5ezci5i77n7uf
X-Rspam-User:
X-Rspamd-Queue-Id: C5A40C0018
X-HE-Tag: 1796317428-951892
X-HE-Meta: U2FsdGVkX1+8+ZUxWXdGPVwmcj9pygoFIjH/nIgW/qDZ++lmdnPeXA4SIcucofK+EhKip2NRrta8Px4vi8nEeext1L1swCDkQKxNX7LLBxrMRLFgJ8kxn6CIIBiSlEtlF0p96hihacJd4+zmbhqQwF2hW++vkexX0qBuPQ05grhy6yvrCGPncWRTb1sJtEvWxh22MYFoV02KkBrk2hHIYRV3QVDb6lXIFXPiJ8wJMlljjUEMHcfWt9qwSdceCPIIcPjibHkaPcqFrMWktuOidVoOrLqp72ADyi3dyV7DB5xhm+g3nENfyGMyDdEe+1HIfRirSXqX/sHW8EFhbsuuTryBeU6lzkLKpyp3n/ydNA3kqA9niSP1bicLPDTKG0bJYETB4oPkM9S7kLTEEErr0dmXjKV1c/tRuEUmBnbrc637aBNsW0jxMvxmgc1v0qX+sFfTMnddVHzLbY3MH2TvE2Ch8/OdSviOkAzTt1OhRnC+5BeUpEaSCLfRz1kYZMhydoC6nE6SLYjY8e120OZ8qkjPzVcfD+ztNE6xpOb/2KZFDyVizs66M3AV0RFa7BwdRJV2tUxb0Z98esGiQYKQJh7e/dUKXXeemu2Hy3kfmcF0k7X//2pGOGmPJtJLr+kuRAfl0v6PoaXRMM6dh0GWtjE9I8Z8pTIi5ZX/Z5q77kbEwKykYQpJUC3UY2fLUAqmuBvImlyzKRoxN6W3OQeV+xitAbr+MTNEHQfqqZY2s4PChZYVxWpLLxTwV6mL0S9tp/3yfukCNqf+J9xLBMOXyR37rvinpifF4ZHuqYPv3d45L4JLLomiw4RqHpL4GjYlk8Xy1pY2b2nDaQh007pKYiwVYmanV9CC88c77x6tVM2uR5tXrE8p1OOTaVjgyy6sba9kH0hCsaVNOoCGHBMOT+4gc0h1Vzvvo1ALXpiHHNGifJLPyMgLk8vq1K5khcJrHqjbTevwRYSXhg2xlC3
 GX5CRNEz
 Hokl8/nn/2CKb8MhtnBAohIYnOzCKrZO+uyxR+08Pu4OJyr074CUBSyccCjoCT88a1Zz2HJ+f/AYXqoo+jxqeSzY64B2KNSKirezJJnw3s7RD1ktMnrbbpZbSIDaaeuFRe170CnaYYBsCOHdXNtGGOZoazME2UQdDjblZj0wNjuc7zF78s89uxte9UXGYcp3zKMgbhNFpPE7P4SgiyY3SQM0kknwmv/sYGGikCKGDSoj3nU8dWdhXFjv4PSarFtfxwgTyvUe5YWXb+EbWAbjxGQnsQoPnyzz/fUp11xrYXmW26aPJHTew50pRs/wVGEbbdnMspfEFlAXtpGfW8ZQSiVaB4bhUB7tam3sFTo6Rx5U6jOY/pjlenZ/SoLgz1BV4vrjwBRZaix5EGESvdXGFvZmiiw9KXGnGJl2yMc3t4MaNkYMdNfKMDdKtwUiV0aqaFZ8Yk7MwmPAtVjQFXm3uwwH1RZdnWBCNwkeLkIIZxPmSw5EAiWZMPy4oPFjJjH2cFkE4dtYWIfpjX+xh52TnO1qaoWfxqlkFqfQAOn/DawflJ049VpTGhmtNoBDdxYyHOQhB/Yabeoue4U6w1MMehRUIKCVMB4nnY+58zkYuuKSQJ8BnKHEbbvwPsfW9f3Hj1lpNPfv/g7QpZb5kWaqsuRg9Vm9bYvibdPvDpbt8sTiRrny+TyCj80tO7qqEQh+WvZpchoVM1zaVJJZnNhQjMBmJN2705OShQHUqxBOiWmKV3oy7nhtfn7fttMY+s1haHM2IykIU91pPWoBFir96cvaqWoQOCknbxFmYTvoOP4zXLjxyx56E/ETzRVi3oFPZjPnmu3Efl5li+UHeUxMOEhreBOv+G4CnqMQw2PnsZ9/7SX+JRpaVoTCqALRpNZuN6piPGQNX3AI+cDsa3uL2zVdS3h8m0KuqJUJX3yeFS2Fknlyiu7zC1ZOxOnXdfnd7onyP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

The behavior of updating the folio's access info isn't consistent for
huge mapping splitting or ordinary unmapping. The page table's young
flag has to be translated into folio's access info.

Right now it only checks and sets the folio's referenced flag, which isn't
enough since folio flag updates on access have their own rules. Ordinary
unmapping (zapping) calls folio_mark_accessed(), but only for a VMA with
recency: vma_has_recency() is false for VM_SEQ_READ, VM_RAND_READ and
FMODE_NOREUSE areas, where an access carries no recency info by
definition, so a split must not promote such a folio either.

So use folio_mark_accessed_vma() here too, like the zapping paths. Keep
accounting the young PTE as a cache access, sticking to the current
behavior.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 mm/huge_memory.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 415df65c14bd..e9f9b924e08b 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3112,8 +3112,8 @@ static void __split_huge_pud_locked(struct vm_area_struct *vma, pud_t *pud,
 
 	if (!folio_test_dirty(folio) && pud_dirty(old_pud))
 		folio_mark_dirty(folio);
-	if (!folio_test_referenced(folio) && pud_young(old_pud))
-		folio_set_referenced(folio);
+	if (pud_young(old_pud))
+		folio_mark_accessed_vma(folio, vma);
 	folio_remove_rmap_pud(folio, page, vma);
 	add_mm_counter(vma->vm_mm, mm_counter_file(folio),
 		-HPAGE_PUD_NR);
@@ -3235,8 +3235,8 @@ static void __split_huge_pmd_locked(struct vm_area_struct *vma, pmd_t *pmd,
 			folio = page_folio(page);
 			if (!folio_test_dirty(folio) && pmd_dirty(old_pmd))
 				folio_mark_dirty(folio);
-			if (!folio_test_referenced(folio) && pmd_young(old_pmd))
-				folio_set_referenced(folio);
+			if (pmd_young(old_pmd))
+				folio_mark_accessed_vma(folio, vma);
 			folio_remove_rmap_pmd(folio, page, vma);
 			add_mm_counter(mm, mm_counter_file(folio), -HPAGE_PMD_NR);
 			folio_put(folio);

-- 
2.56.1



