Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31386606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQLdoiYP
Received: by kanga.kvack.org (Postfix)
	id 1365A6B05C5; Thu, 17 Dec 2026 13:14:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E6886B05C6; Thu, 17 Dec 2026 13:14:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF0996B05C7; Thu, 17 Dec 2026 13:14:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C66366B05C5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:14:46 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 596711C28AB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:14:46 +0000 (UTC)
X-FDA: 85554275772.02.14B3437
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 8B0DB2000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:14:44 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jQLdoiYP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797531284;
	b=ShLDEym8Qdw7OiUg/sVfJweh+JfN/JkaCkpNw4ue5x7Xv9v5E4RrdoKkZfIZmOkrrpguAI
	2To8rZLMz06XfmliJDznc2TeODkZ6MQ+wv3YqcONQOYeJiNToJS2neH1T2qDPk2rTCVnaC
	nUCjJhG4w/tErEH8I1vAu3e4PUH6Sh8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797531284;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uu7nSqJmJRY1qrSO3b2eYLiT/xTPIsg0h1JonsWG9N0=;
	b=FHDJfDbkY/VyMugxnxjsjZ1U5KXqG1omYRJbbxBfjWwbHqi7XUwKkrXd2X4zJfcItgX6Lq
	x6nJ29X4cudO4HJFsVBK2DJsWmNqMxwsPJnNdwPm92YPWSiZ/4WrFGeJML/RrnFxrBhX0v
	7lMnSsDw7ZQKGKVwEeskb0H6il7HgYY=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jQLdoiYP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C88994455D;
	Thu, 17 Dec 2026 18:14:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F3311F000DB;
	Thu, 17 Dec 2026 18:14:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531283;
	bh=uu7nSqJmJRY1qrSO3b2eYLiT/xTPIsg0h1JonsWG9N0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jQLdoiYPXS/LoDxDjn/48pxMCeyRWMGcNlpobWZhBWCCeC2wWfI4GnmkXAM099mrc
	 qIpXNKng19MdwobHx0ZSZw2K3FgtoanWxA/OMrQEQnTM8aGr/K4Zs+ICE6NR59IAbE
	 wRZNR8kvMqDRMytGRscM0Cg9zqxUnruE5wJ8cvAXCZD2QSC0Vtu/YkJh47YtvlN9uZ
	 OhOYXojYuSlIvZWp9ggYfU+jr5iLTx69ajFQCHjCLQHWUen//C0gTS4fu4+043a4z3
	 o8/bbVBf7We6xHz9GunardWwqTIP0B6QN/PJOEMghvlz3s7czyZNc7f1EJjwDUn9tG
	 1lHWnIlK+4v5w==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Thu, 17 Dec 2026 18:14:17 +0000
Subject: [PATCH v2 4/4] fs/proc/task_mmu: do not read young/dirty bits of
 non-present PMDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sashiko-bug-fixups-v2-4-87011d1a841f@kernel.org>
References: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
In-Reply-To: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1942; i=ljs@kernel.org;
 h=from:subject:message-id; bh=r/vLhK7NkzY1arn6+SKFWxbueX/wx4fKtQV9vRAGUh0=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLJV1GrvdzUuspDe8vBibe4Dy9+CyX75ct/mT9d/zSKur
 dr0edK6jlIWBjEuBlkxRZbnX8T3B4mEzeu84O8GM4eVCWQIAxenAExk6X6Gf1bKOpEH7Gb51v0v
 v6/aJBHw7VJneXjxWoPT25zeWYkZLWH47znhCUNme67X995VX9cFNX+6o/ltdsOjOUzO599G7G5
 hYAcA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ozkj6jsg7zg67o88q81cmaaffbajzjff
X-Rspamd-Queue-Id: 8B0DB2000A
X-HE-Tag: 1797531284-61591
X-HE-Meta: U2FsdGVkX1/Bxg5BPU8jCBW3VXcvxBJEMC6e7spShHG5av7cmj1i72IyddafykPTFsbIaQytLGfQkvKamanwID+/cppXqJTphUcoh8D0h5RodUKD/LwWddBHj6cptqrEOUz2zkBlpUezkM9gr1d6W1NMiIw+HTs7+xeUJItFgnkLPvCNfzC/NvSLIfHZe0i5Raxrt5DW7Ium4zdO92XxmoreX/9dWTEPKsJr0NrLRv1ZnC/76Rd8jfy7m76NLTs6iVxGumPgTFcMLXhrllysZV2XYZ/BcEotYsOUD342OHvVoWm6kmBgL09yxgRO4rikVNyEDhG3WTRUGSnBd1UbrwVm0dRJAOsfZQnqcaD1foT+LlSx2GSt/1MVFq/F7tMfGniv6BPACgtnlWoVlQpJajLtK3ibtGzmEoDqN6NF2RrhgFCrAkKUaZo3AKjph4pUJ85bqxCtggFVI6NiAOG8f5ImRcw6kHh/6HWgu8oca/q5luPTKwKIzOWlL9xjhvd0cBKgLU2gkLKJ6itg4YZmsxgqG2pxhAg75y/iL5ldyS3YicDfvq71uLiuYfkwMaiHv9R0JsjfjNEjy+Zi950dCVlK2Ugji8BRNo4IdsHsxpMK12vCJ5/tVl/2um7tQ8PDXOPtzrZAn3nli5yRrO5MydOwjN+osmjg+iajQT94TDTiufa/Vm2kTM6eNEIOQ0pm53KHAF21ZdybmwTozppqyKH2Qzo4EQODywNUxNaocqx+hMnY12HNu2cTOLfpulAy3YWO6iwPb2Ed5r56Xq0npu5LJQDHbW2hBg8V6oidw+WWGsncIt/ndP/XsTPVohUvnOxb2VQreYdtlTqOuFbO332CI0Ua4RnNeV1CeZ3wzgJkw20iNszCZCmrdgmToMF7435icXX25TDm8UEWsZAZpPALsbU6YQtqzktl7HgHJa7/HMbmv7ErQy4d72t+DFp4KHCnG7nHENqdUI5wWa5
 tXfSx8GO
 5X4Jk3XJX7w/VjUPsQ7QGYYFRqcPaL50s4KDxBa/kBinBGw+MGl2kJKWiC355MihIMEv8MX9G5ngZq7YPgmgW0R8V3AkSFVtOgAwb/DKNYOvXeob8RnqAV9ObDviBuMvodtIkeKztYsW1KUa+n3MeVVP5qDSJukbo3sR9XOaAJQ9CUVHEJfj9cPoH4WwMrAwhnLpjnnkwjIF4FAMsXf7l77CCQfFs9w6ar/QX0JkxpAta01nSpJag/rEZTKdtmWHGadGObmNT+AE1Um2rxt/PPIyxJv4Z5jl+f2VuEVRjbkYfK4IPnl521fxt/rBkJvAsiAexHRBU23pM0w1q7X8eFihlxPHt+OtlcDx65dBuhxGvgxxPkAevbE1e+hOY2d+k3xtDayAVd8Qka/QRSDbZcks+TABiZTx+AD3DtuXbXSrkBD1qTKRsUAyrmJSZQq6OXHF8Shg3kQ9oabL4irtYC1/IUzIP/w1w2nx2JbhahjYcoZw3wBfJNWpioS478Bp7I3z+ByNOK2xbzVcv7ikdrZIPMiKv2OUT7pXu+RBHv9STPYNGno+gxN5QWomNq4cAjKR05NOlWE0uhaa+aujnd2erjA21ubEQ3RbHmo5uHT5vbPeQ0vw09Yr4tL2V5hkj3yOUTlocrfBUNAbAAaw8BViEsw==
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
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 fs/proc/task_mmu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 3c44997b0644..0e883a835f41 100644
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


