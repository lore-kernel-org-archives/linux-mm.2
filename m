Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 275FA606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RuzgBR6P
Received: by kanga.kvack.org (Postfix)
	id 27A3E6B05C9; Fri,  4 Dec 2026 07:54:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 251986B05CA; Fri,  4 Dec 2026 07:54:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1409E6B05CB; Fri,  4 Dec 2026 07:54:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E99CD6B05C9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:54:46 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 72E25C03C7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:54:46 +0000 (UTC)
X-FDA: 85506294972.23.9F52D8E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id AB8B040009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:54:44 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RuzgBR6P;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388884;
	b=voWcz0eBkxWeguwuzK1pDHBXdP6AB9SSPBwCpKsEj7Y5vyKDWZIDYyFaTNn06DqqWZZYAM
	eQrWGAlPi7Jiwt60yPni+wXeyy9OQdEn/8OYxEvUzX7gJ2wJB8/BTcQU1tYWfvsfdjZPgv
	7GGNCWSHABxJedLrJ/9fzMq1kq68g9c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388884;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eCdUlJ3CS7vL0Nxhr1B7+3I3ZjPUh1fXlRpdFaSVMBA=;
	b=5fYqq8YClZ1OM67Gcnhu5PTjYNDdtWSSXX3dhqBV5PzGGHRj4FxMAIc2q7TdoHQHbjWkCZ
	hG2VRqTaLgt3r96VQ8GpbSlmalUquSrNIGhVQeLyNOHK2yaNdvJn72A8DIx/xWo2tL/QDK
	7iIVjVXeAOWjYHhjWeFok/43F/J4Yb4=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RuzgBR6P;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 43164633A9;
	Fri,  4 Dec 2026 12:54:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38BA1F0093B;
	Fri,  4 Dec 2026 12:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388883;
	bh=eCdUlJ3CS7vL0Nxhr1B7+3I3ZjPUh1fXlRpdFaSVMBA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RuzgBR6PJwoX8RdMfEjmz7uvMsE6mnx0njdQTGGotvxsjX3zkSqcZoXFmPaYA1fw9
	 dJLFTLBfab2AOuAWbEe52/s3emQqIXB+kzMoDZs3zVBpQdz0yxdj7b5vUTbm8clPqO
	 uCOiErGICrDtejRT7vPhpabFKOZ268I1Pt5zMJAJgMZ51dppbXIjTWL5I7t4g9e5uc
	 c/TeRSRH7yqsSiUwkJy+ca0UQFZc4/FXVS109EsEp/Xy8dnjLNDhlVAd8d6Vk8Bn73
	 CBMgXv1HORoxcRGxIIIuDPzk63z2ylSSo5QOgkBnQgI6UL1D1TKS+y3azIT8XmpYv8
	 s3GMK4yptTt1Q==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:05 +0100
Subject: [PATCH v2 14/31] mm/huge_memory: split huge zero PMDs on unshare
 faults
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-14-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2139; i=david@kernel.org;
 h=from:subject:message-id; bh=Q944h70YqqPBRGrduZeJbEDTw1RDMOtXuoPHtR+TSvE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv3fXhi7iNvamZF38UuhjywPFK/qXeOudRFKj3uu7
 +q1/eKjjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACby5AwjwyyhpNr9ez92m+//
 LGEtp9HzxJktYXugfl5wht+37ID2rYwM75WuuOux2PZEiGSkV26sYlp8N7haYvmHo1azz++6nZr
 LBwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Queue-Id: AB8B040009
X-Rspamd-Server: rspam03
X-Stat-Signature: yn3zuqg7r9tnn5fgo966byyfdg66ekwf
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796388884-165027
X-HE-Meta: U2FsdGVkX1/f4IUFhkIhZx7K6/yeWrADTH7ePdOCKNqVbSZ/r5H8cjsI0DqHhAIa7D9HnMQ03PUNnaufDlg9rWeDW9Z+DXZzZLKfcitlCNL5JTxmODMrt3X8/HflfbWdwf1OFG2S9LHIqGQ4tel44tGjxqKoIup5WWTZVuNu+wdE+b60nOXUyS3Ln+VrhIeth8qg3Ur6IIXCmCmwrTy8TF1wAw/Se1WqIn+3FfCEBZ41zyp2oDKGqRo169Cjn9PS3aVBE53qdoRqGFD7BpiWc1saL891SSWr1T8Rbrm5q9Kz0Maci3rQdqHTlXFXejYeWaYVZ740rqsz+CH/3yrLLAeX27/mDB/87H+RCy+62AD+dkJKzKLDwRIQp1VaTraFegZVaGOWdO5pw2sFFgj4M87BDWhFmaF9aMw/SyK58iXjbLHRWgC9+1o7fjHx3fjrHGYIKMntfji5KzXdqKOnIreRp+vb+bMamaUG3sFtprm3/+L8u6wXS7vrLGLosnwFvjIJFzQ1e2V1Fpm7X/MEizVHRsTnnM74xVii2J9rlCmKJaMmqK5C4VGm4YUOv1FVlFlrywC+5l4V4Cx55OVAx82MkeCwI4TdoA7TMGZEz7y746OPavFWCMYXulX9fNJz9y1I3QEbY1svJxN3oWOhI2kS7AXWp8ljehp7V5cqZHbxGwcGZw9q0DRjgD+aBO/8qP1hWEq0GMlFfWppVdlkNyPB1ar1jKr2hPuin00a6W3sv5ZLNbrSd8LibieVF1XpsvR1edPbV8zAGTslSKcqdQ0DBrR0nCXHF8c9JzSNzcI5AC98kWhvkE5YdmAitNbY3W4wgoSVOK08HncXlIQ1PIcRN/0VkcG5ebB8WqgsfJj6+pV+GKjx/5lUeYjbRKxLNFoqdhir1pNRORkjDQQvMv2+Npk/QqpM5S0txrAuUA2OOvndPySLLcwqhtYjjIV53n8wdMqiEErNyZ8AaeP
 XBwAhrJX
 Kk5ZhZGZp9BYxfdWQ55Le++r1IDNiBx5qhHQF1DO3i5GGxHBfPErMt33yAOrk0X5+8mmMpnfSjSJhsErdli/CylYf6ZqsW112xClodn83+V9a9o5FwpxCJMtQq1GhN+XH3QwdACBjo0zDU4W0uQxxtChf0pTxIEcXRIXrnqoVKnv4peoOi1wyCAmnuVtQA2n5RUY+dU/lhx8wcV+t7YC63DrCJgf3/nU/YljcfkSZugUY/6ECQ9QyW9xU2CJ/cOKDNWSRu1QEuyrcwxEwXjlFhuvL5XV1in+jc8aViKf5fKTSSOq33Kr3+TM8pBKipHJT9slSdoJ/a2a31yjCCX8nMk4/MnonjQ+L1W0s0refvEMUKYZ8fVZSMd8GcNnjyydFOrbyV6kT77ID/JZ97D7xF7m4onKTyGkB2Y4VobfivAT9fASX2Pa5dvzhwP+Ov1F1qJuEflF84TBkQVM7Wq3r625P70Z1NVTWbgxsckf9GyGHEkY7vPNttgvTWq4NqAz7IlPvrxnz4upF1TnJYklGRXzPS/80G3pSqcAkGEMtU+oRvBbOmmBUsYa9j3/UTeiUsqH1e32d72Sedu3JOX/0N7fNv6SOMYWTaEa/1pRlQaO6/9Ub7JxfNymwDyQ5QkQMDImLC+wRbmNTjCfHkMjPCNGiNikccgoiZ9jTJ5Qe0mprTh+K+Oijg8zpb1LSNsL5waRq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FAULT_FLAG_UNSHARE breaks COW without making the mapping writable.
Unlike FAULT_FLAG_WRITE, it must leave write protection in place so
that a later write still faults.

A read-only long-term pin can trigger an unshare fault on a huge zero
PMD. do_huge_zero_wp_pmd() treats it as a write fault: it marks the
replacement THP dirty, makes it writable if the VMA allows writes, and
drops any UFFD write protection.

Consequently, a later write no longer faults, which, for example,
bypasses UFFD write protection.

Let's fix it by returning VM_FAULT_FALLBACK for unshare faults, so the
caller splits the PMD. The PTE fault path already handles unsharing
while keeping the mapping read-only and preserving UFFD write protection
and soft-dirty state.

This has low urgency, as it requires a read-only long-term pin of a huge
zero PMD. No need to CC stable.

Fixes: 1ced09e0331f ("mm: allocate THP on hugezeropage wp-fault")
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/huge_memory.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index f40875208b193..2c6dea7ac8354 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2186,6 +2186,10 @@ static vm_fault_t do_huge_zero_wp_pmd(struct vm_fault *vmf)
 	struct folio *folio;
 	vm_fault_t ret = 0;
 
+	/* map_anon_folio_pmd_pf() does not handle unsharing correctly yet. */
+	if (vmf->flags & FAULT_FLAG_UNSHARE)
+		return VM_FAULT_FALLBACK;
+
 	folio = vma_alloc_anon_folio_pmd(vma, vmf->address);
 	if (unlikely(!folio))
 		return VM_FAULT_FALLBACK;
@@ -2228,7 +2232,7 @@ vm_fault_t do_huge_pmd_wp_page(struct vm_fault *vmf)
 		if (!(ret & VM_FAULT_FALLBACK))
 			return ret;
 
-		/* Fallback to splitting PMD if THP cannot be allocated */
+		/* Fall back to PTE level. */
 		goto fallback;
 	}
 

-- 
2.56.1


