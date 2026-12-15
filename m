Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2251A606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrwKaAp/
Received: by kanga.kvack.org (Postfix)
	id 19AAE6B05C6; Tue, 15 Dec 2026 09:24:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 172A66B05C7; Tue, 15 Dec 2026 09:24:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B0486B05C8; Tue, 15 Dec 2026 09:24:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D9E036B05C6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:24:28 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 768B5A073B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:24:28 +0000 (UTC)
X-FDA: 85546437816.24.EAF1D5A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id A8C1D1C0017
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:24:26 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="FrwKaAp/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797344666;
	b=6OqRdn8T2IOhruXrxkaJuyg9JM/gNDqlJlV2P3lwj1w67iI24oZ4ZcOL0UCyoOJ/15A8GS
	pAY37B4PAq+Pr+o0rxpfHDY+TqixkNPc1xuo6Vwi9ZYAk0Qb9gsSA4pAG3ENoGMuiQNYDb
	tv19Td2xlH/bTIP8s/G/zwHHjZUJyec=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797344666;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e9E8ain0sPTmbn4V9ZctaCPVpGfmxpW/vtq4B61cSMc=;
	b=Rp9o/409Lp81kOPthxeLCDbNDULqHz+AN9lCCam4zfy1mrHQ52G4jvANO+s9uoXEd4E+LP
	6y+3SQOxLV6nFbLiAGyfVg+O3DTH00ojAjHdYCeh/6qbCiSYFsi1KGmo23n6UahEA/4idJ
	Hx9mEWVQ48EEcEHE3AMQsbna5AfTWBI=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="FrwKaAp/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 003AE442C9;
	Tue, 15 Dec 2026 14:24:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A5E11F01564;
	Tue, 15 Dec 2026 14:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344665;
	bh=e9E8ain0sPTmbn4V9ZctaCPVpGfmxpW/vtq4B61cSMc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FrwKaAp/gZEqrLq0Wu0xvAY6GviWigP5P715mVPPt46hXGaHjkO7Ms53sV2NxX5oe
	 LU2QyWHnsbxknWvyJci4vP8/LrlHuUTrwCm9wrumfulOG5Pg0njrp20oUpqcB03lvX
	 z1i8dAwd+nJ+ijDiYdMtvXaP7JCQGMhfQFhY4HCrNwD8kyV03OtPO5ShlQbpY/aA6I
	 uNyFuOYQ0O02T5gaGYhB/sBD73ffN6RCx7RpRllLJvoVXnvsWSx1CtkkrZuNeK7wMe
	 CCHj1nstA7A9ZSiIQdj/+5nC06dduNnmN5t5brMXKUPpLL5Zb6YctjEhJzE6fMxJ3t
	 piIOQ9UNrCEgA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 15 Dec 2026 14:22:50 +0000
Subject: [PATCH 4/4] fs/proc/task_mmu: do not read young/dirty bits of
 non-present PMDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-sashiko-bug-fixups-v1-4-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
In-Reply-To: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1834; i=ljs@kernel.org;
 h=from:subject:message-id; bh=B6eJL5R+V6ENO8zOXGR3QCpiBUeu3/zK4mTxGYqesAo=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVfUuXv02Z9qLJtMxFtHKr/BuR/GevFxf92fhI5p+Kj
 duNqiK1jlIWBjEuBlkxRZbnX8T3B4mEzeu84O8GM4eVCWQIAxenAEyk5A3D/7hA5ybfw/dmFx1e
 umln+c1ZRg47Pp4uqrzLfXBGY/jFqMmMDJ9+7xdt8n97tLvBa1bSlfcSU3bP3iw1oc/x+/8T7V2
 M5qwA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 9uik4q8stqu5socajsif7uymxbhm5fz1
X-Rspamd-Queue-Id: A8C1D1C0017
X-HE-Tag: 1797344666-81556
X-HE-Meta: U2FsdGVkX19CddtB1J9FnE9rv6OskPfPCXxccsIizwL28+SBXQxRsk6DsEOoK86D6KYCUx/vHc2YlOIZ1D4lqyUoQq93sxBtNj/Nvn0a2dexx5dJaq3Gc0ylOl8csMcqaS3sEWa6zQLwVu7zXCRd5hwb/xG61mUAW6h2rqvkLpWIjTvpUipF2bTpXpAW7KvqWvhmbEgzP3FHmrh6GF1BEixd0s2dsci2QjYn8ELKyUsgojZ6Nrto4QZCpWsebKVXir87vsfLTA1URB1BYee0dnbaepZH8aatQJ2MWPtTWES6NkNk/uGOjpogdVnaafmsfTKuHaSqn4Mdwerqt4H9RB9bD2wefuk5YfURFQdLjId32H25CiGAq4MKnrrerxrBez1/iWk81pWs8f8hdCuKufcntArnWkrEmSYLg2yjxUGlty+aTbsQ5kL02/7UUs2pQUzxGuUxXYWhMoqzoCLnlRWConoxRDfdG626W7VnTsMcxg9T0sXwFU1Y5xMhB6YzoIHyqlXsDRFBzixcly8QVfDoSx8jMxUxQUDbyFYHwiFK540FNj9LcIvkQ83igfIFUNJp6rXRdFvuVta70L0CebqM9KvE3RS3Ig8StVqDIRdbe6wvWidQRCQ+9ZBQR//Si8wIW7HCc3kDZu7/A6psc+WJBhk6F+PEMtmAIlQYY9rDhgsAKL8v0DK8BqMpbSzeLiL977OnhUwZgu/4mPg9pgOvePnhfeX5XhYO9zPMyvjzrwdzgIRdomjUKz1YnBJZsJpNXBQUVZBoY2M5P/iU8Ai9A5obSuqKwA4zvlHiKMCddt6sNIU99IqLOKZU28TJGzmURtV+IAJtGcjveDfY1rAdNyMML+dGgF4tQSEmAWW5rqzPVK7By18dpa0QCLIqvN9a3nTUT/g6l4+qGJ0oVcHRlEGVMuLDgM1QLR6OgfMWeq5QR5oEszMfQSnjG6aJwaEPQS5PbQR8y67Wxqz
 d91mkmxP
 N43Js7diC5+2GmFzyGRdAkJKMdVNFyM4IlReTTfALqN2reAAmNu6e3V0GPMqaWtKygVE85bTW564HZuo+cZyBxp/HV2qFGd+00KIsj+Ekf1cfjwC2IuhqLPyE4EUcRIesbGNtBOqAYQWop0fbEhVEhR8HNkTPOkkMuCg9dPr2xicTyOkOLqRNw2G0O1O1D8mSZW8Lr51P3vvG8SFllUh0uxIBwwu4s2/HYfhG9XLK2zDYRDs4ApqU/DwKBKpkcM09yTdbXKQTWxJx+RQe5J46UUczessf1l0eRSGa0bWex3gECtfxHvGlzHoqoiN2b39sBar/zwvXWfauvD4p0p5InEbbcCpSPAIIoaL786I9F+ViIXq5yQ0LskV44Qy82jSA1LaER/tQ9V+pGCCUniQyn5tTI2ts9lw+jpkxpbNG4YbbtCPvlXMJYFBT5GwSIJ6yP7vq4UcONxj9M1EfSDy8oy1ujJzxTHp4x+OFg1/B4rKO8W+poPEjGZYxdzQ+rJMBgEtRA5Dn9owtsv94po5Xjb7i1nw985RiXT636H/neialz+HLgCKPIwJj9rr1uIbbwDAt27fKykzZFBmZUk04PwMcBQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

smaps_pmd_entry() handles both present huge PMD entries and non-present
ones such as migration entries, but invokes pmd_young() and pmd_dirty()
unconditionally.

For a non-present entry these bits are not meaningful, so the referenced,
dirty and lazyfree statistics reported in /proc/$pid/smaps[_rollup] may be
incorrect.

Fix this by only reading these bits if the entry is present, as
smaps_pte_entry() already does.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: c94b6923fa0a ("/proc/PID/smaps: Add PMD migration entry parsing")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 fs/proc/task_mmu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 4fb8f26985d2..5aa0f757c812 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -1014,13 +1014,15 @@ static void smaps_pmd_entry(pmd_t *pmd, unsigned long addr,
 	struct vm_area_struct *vma = walk->vma;
 	bool locked = !!(vma->vm_flags & VM_LOCKED);
 	struct page *page = NULL;
-	bool present = false;
+	bool present = false, young = false, dirty = false;
 	struct folio *folio;
 
 	if (pmd_none(*pmd))
 		return;
 	if (pmd_present(*pmd)) {
 		page = vm_normal_page_pmd(vma, addr, *pmd);
+		young = pmd_young(*pmd);
+		dirty = pmd_dirty(*pmd);
 		present = true;
 	} else if (unlikely(thp_migration_supported())) {
 		const softleaf_t entry = softleaf_from_pmd(*pmd);
@@ -1040,8 +1042,7 @@ static void smaps_pmd_entry(pmd_t *pmd, unsigned long addr,
 	else
 		mss->file_thp += HPAGE_PMD_SIZE;
 
-	smaps_account(mss, page, true, pmd_young(*pmd), pmd_dirty(*pmd),
-		      locked, present);
+	smaps_account(mss, page, true, young, dirty, locked, present);
 }
 #else
 static void smaps_pmd_entry(pmd_t *pmd, unsigned long addr,

-- 
2.56.1


