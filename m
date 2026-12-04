Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1557C606A333
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hODDByTA
Received: by kanga.kvack.org (Postfix)
	id 2327D6B05DC; Fri,  4 Dec 2026 07:58:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 20AE56B05DD; Fri,  4 Dec 2026 07:58:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1210E6B05DE; Fri,  4 Dec 2026 07:58:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E8CEB6B05DC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:58:24 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8357D1203BD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:58:24 +0000 (UTC)
X-FDA: 85506304128.15.999F402
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id A151DA0002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:58:22 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hODDByTA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796389102;
	b=QyLlIOEDWxpDwLHqt7T87hFjSLdxmPPFIWS/K5v4Rp0k/DKRY6ce85ODZg3+IgcVRzHhtK
	CMRd0P1wWCBFB3hLr77oduaNhmTvE7loI41j2T9bY5ShHxtugDO/Rj/Gijmxr98/a64mWt
	e2e9pVENIgyuzBFcSVsJ5Blvcsw3wyw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796389102;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PoAOGi+sD9zs1hZREX3JKS87RWrm5Q2k8d1oOc3SuUM=;
	b=LVG1A1RR0LVVBsu8KPaIongzJkglLuk4ui8ds6h85j29f/rkSnLA7u3D4cYommHiA6nPZh
	89t+ygKj4Krq9kSomPg0gFo4oRdfR8TL/0UQDSar/RBX5EjwfSqzYwecJsk96bWQuF55g0
	PtSCH2Hb70L0OE9oUDAsP0QM8PcaC04=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hODDByTA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE1BE43D99;
	Fri,  4 Dec 2026 12:58:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CD751F00A11;
	Fri,  4 Dec 2026 12:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389101;
	bh=PoAOGi+sD9zs1hZREX3JKS87RWrm5Q2k8d1oOc3SuUM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hODDByTAUZfcvBgnL3pxP3/dK2gyKeCKBUJ9Y9LTxUbA3Ph0/HPV4cLOTFjRY07hR
	 sFb1xaagSILy8F+CEif2UjYLVHaF7XLaBiadywtG1/nrAm1eX3Jub9EEwVXDlPIb04
	 hVSHfVkNBPRojuh+z854HyRcM9T5B17gmfTnoKLr/d3ZO5Sys7YZ0a+qpuAHppJ3uT
	 lERl0p4iRsz5kACVCeyX9Qp2EQa4+UgTHruSQah3HThH7eUtkGCosAf+sWZ0GUh+3B
	 TFOss+lN2EiU/yqATgnGbKTFqR/jVAd/eJ2p5I6JW45oYp7d0yu4ylJhRKNR0cOsf1
	 jbK2pSH0VBpgA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:17 +0100
Subject: [PATCH v2 26/31] mm/ksm: copy KSM folios at swap-in without
 VM_MERGEABLE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-26-9aad65727632@kernel.org>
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3068; i=david@kernel.org;
 h=from:subject:message-id; bh=ssf4RXLmG1C0Xl99sL7iuJb6mwurCB03ik5rfghLxUM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtjNy8TfUaSj++mWXIrFtt62fFX/WqfSNi8OPPn162
 n7x5GMpHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAExE5z7DP40X81Vez21pf8xw
 5nZ19gTHh689Vj27cOhuD+eupS+yLK8x/NN9tId/i23fzZmz9q7ZE2t83uh/wsz6trYjq+6Ihep
 vbeADAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ec74zty3wwmyekizu7snmar68sndmwz4
X-Rspamd-Queue-Id: A151DA0002
X-HE-Tag: 1796389102-337337
X-HE-Meta: U2FsdGVkX1+FDxC71IHa/hZPTQ+oQ9irwajB5vU5ZA1NEsbsl4CESn4Dn42lGlQRSJRRz00Rt5Rj1pf3IPUNL0SLksFUNb1nCrVkbqDpYncuPunlm+TFRihKXp5f55fb67pbhS+P9AoYiZo+wDhILdRtSUjiZHVCHiQq4dh8aaGCyw6j0EE4z010h9f/ZC6lujYqH5SrbDiIiHAsLwc+kEwxlhD4befTQIzeCyzcnw1z1VxtRmsbiHazYClpLAWEOImzsLytBivvJftZSIDCO8haHiiatl1GpBhlf6Mrm2iBdXkHkLU3nUFPo/tIjU0WqJYScgWgPIOKAV7OwoNY6I8TgyvF0Ox6RebPNuRbdv7cvECCcxC8PqVTzAW4HWQdBrEIxWfyGVXUGYW1FrLKVFGL04gpMtjc7XZaBPQ7hhwueT3sX+0xMcj/spJh1FQn3KvXJMCjtd4UnQMLXfr7CAkxurrONVHzZT0uLR8Yo7f9p2xtNfsDHi8tkOBYTPkZM12K7QaT1Phf6LehsJDnFXcjNkJ1acUsb5nuB+xdGpRRwFHBFkneufn0xmNzVnKG43wrPC1srx+D4/lGjeP40q6YLwxPWyGdwdEnVG5T35CPdGJ+88rTVbm1oEyCCvgaaljYXOpoAOulvlbPqzmFXeIAtUYtfQ5uYOdQ1FTjgnQN//HvumSYYazEdSiWCS2cOZMlWRu905WpAKn4RcmWtUh/IEUdlANLlmvlpi+6diXzHJ6F+YEbfv6f8lVg9/W2RckArxKHduQoUkKkqU8pzbPUP9WWzJ9EOSN3qw9Ye3z/8VTrdOKQlHAtZLSFn0HyYmB13DgYDHDbngCHcGjhDCI2hGvFSQ3Rsf2V8OU85+12DHJfTc0lGcsn39C9Dl1QUP1a1rxt2PFkNfT24Y+mXUA4zZru2cnJt4dPc81SSruJAZQzgO6dZguujbfwLG+lRtcMozd6R2B+MS2/wxh
 Qa54M6CQ
 GljoHQKNH6jJpFV9XgGGE1NzRt1fW3aZGXKns2v4o90haxZgIf6rq0qOO1hIfCopoPhfNz2PUtN+aKvCphD6jxWWxZkXfdEFSOcyJ91u+AeGKL/AtO9vWUpu42qvygjvDRvHdHjahvrmSxpNotof3NM7RJbD/JpHCTelIT53dZNE+mBwJBiDdQLMe+T98RaypdHOAkzmZN5bE+3fI/ogUqZfH6sogyvt5u5IilUhGPz1lPYDLkNfEPzyTIgKw2dVIQ1utMyPnrH4XVt25H/7CVoSfRRI5A6X9SEPirQh1PPz5zvFcnG1iXtWxnEoczMq3FykVumgPH/B8fe1H8GLc1h5nZiRI9tgFxLZsynBrjTbvkX2q7HqLi9bXfuGIky2vWPk/OMIGhUR3zIgac9+01bIdZEh6OdJpLYNBRj6J6nkvN2aReOaykt1T5gmA6IyW84dqddhxsLg0UpBm0RMGRNZH31RD1MM/C8Y1K6U0QfHc5hz+5tPGdYNnBLWPU5qzN1RrOdPOG68zUpGWHJfRI9dUZDpbEmRCoqXpLQFpPXPiiFSVYI3Id/ppUF6FaVWBYjPoR3w0HPd+hogTbDCOFx6fTHMQ+aefI2I7KX8B1KS/ylW7JCpWe7BBBPH3pngDa4PuzRUVyHeyEnNBRpnqJ7wLbQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

So far we were under the assumption that only VM_MERGEABLE VMAs may
contain KSM folios, because we unmerge when clearing VM_MERGEABLE, and
KSM only merges within VM_MERGEABLE VMAs. Various infrastructure (e.g.,
rmap walks) relies on related properties: for example that a KSM folio
is always mapped at rmap_item->address, also in child processes.

We ignored one scenario: when unmerging, break_ksm() skips swap entries.
If the KSM folio is still in the swap cache, swapping it in after
clearing VM_MERGEABLE will map the KSM folio in a VMA without
VM_MERGEABLE.

Consequently, rmap walks can miss such folio mappings, resulting in
the KSM folio no longer being reclaimable or migratable.

Worse, until ksmd notices that VM_MERGEABLE was cleared and drops the
rmap_item of the process, rmap walks still look for the KSM folio at the
old address. If the rmap_item belongs to the parent process instead,
that will never happen. If the process calls mremap() while the kernel
is migrating the KSM folio, mremap() moves the migration entry that
try_to_migrate() installed, and remove_migration_ptes() will not find it
at its new address. Once migration frees the source folio, the moved PTE
still holds a migration entry that refers to the freed, and possibly
already reused, folio: the next access through that PTE will hang, or
worse.

Let's fix it by copying KSM folios during swap-in if the VMA lacks
VM_MERGEABLE, like we already do while KSM_RUN_UNMERGE is set.

Note that mremap() in a VM_MERGEABLE VMA can similarly move a swap entry
of a KSM folio, as break_ksm() skips swap entries. But in that case,
rmap walks will find the KSM folio again once ksmd scanned the new
address, and we cannot end up with a stale migration entry, so we'll
leave that for another day.

This has medium urgency, as an unprivileged process can trigger a
use-after-free if KSM is enabled.

Fixes: 5ad6468801d2 ("ksm: let shared pages be swappable")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: code cleanups; clarify comment and description ]
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/ksm.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/ksm.c b/mm/ksm.c
index 90cc83275764d..509bd78156583 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -3211,8 +3211,9 @@ struct folio *ksm_might_need_to_copy(struct folio *folio, struct page *page,
 	 * So test, and copy, the page of the slot.
 	 */
 	if (folio_test_ksm(folio)) {
-		if (folio_stable_node(folio) &&
-		    !(ksm_run & KSM_RUN_UNMERGE))
+		/* Never place KSM folios into VMAs without VM_MERGEABLE. */
+		if (folio_stable_node(folio) && !(ksm_run & KSM_RUN_UNMERGE) &&
+		    (vma->vm_flags & VM_MERGEABLE))
 			return folio;	/* no need to copy it */
 	} else if (folio_anon_rmap_compatible(folio, page, vma, addr)) {
 		return folio;		/* still no need to copy it */

-- 
2.56.1


