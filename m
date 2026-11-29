Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF0CA606A335
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/I45vsA
Received: by kanga.kvack.org (Postfix)
	id 7DC2E6B05DA; Sun, 29 Nov 2026 05:15:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 78BCB6B05DB; Sun, 29 Nov 2026 05:15:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 67A7E6B05DC; Sun, 29 Nov 2026 05:15:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3E66E6B05DA
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:15:29 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C4E8B1C3FE9
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:15:28 +0000 (UTC)
X-FDA: 85487749536.21.CA5D5D1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 11838140004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:15:26 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="A/I45vsA";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947327;
	b=t3B5Kj53Nj8ZISOeVkHqNoSB6x1VoyrtDoFX/ux+Koipjh9fuJuBsUTn8a6ysffnipv6kD
	fIzmPujdFt4ch1b5lPYtc6tAWoGkVz2F+eth+1egzOqmOgDFGzUl10DkNGTEDUGCC4tOqg
	+LyLMVSUIyQXe5+iyZWTepmTqubaGpY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947327;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jwWqX3+uaWa8M/xNjyRF5eCCvUcm8oQcoSAAq2gg3PU=;
	b=Oe6PiezRtfvSxQLd/3PPd3vQhaDwhUEpw4vsCLnfV6b4TFQC5hCckyoWBqMueIRczW+V3h
	T9/Da5IUuTOJBli9RK4aNbODvkeMCu38Lg7pwBXawSqjRlM47VUmfLcKFwV2Es5pTcgDhq
	c9XbfuopzJH2C/Fm2Kpcm1h6Yfvg2tc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="A/I45vsA";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D4D3612F9;
	Sun, 29 Nov 2026 10:15:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86A4D1F0089F;
	Sun, 29 Nov 2026 10:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947325;
	bh=jwWqX3+uaWa8M/xNjyRF5eCCvUcm8oQcoSAAq2gg3PU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=A/I45vsAwh39p3pU0FsTU/dMG9ZBdhIiZJmt6BSa/5Q8VKd4OYGaawGIwjyz+qw/T
	 h4AGEZFnR/pna9AwGpqrxGqgN6yTgzts/hHInk4EliMcQ1DAav5VTFCNEZ+MTKUIkj
	 hEdgh8erYRBiTSH/jqCy3+1f8p4hMtxTN6cAfRJS/bs7gC8HjngnAdud4UPEdksvob
	 /wZjsVNqV39xZI6u4ERGLJL6dF1nXaqn9lMpop4uHeojCZf7xebyCJORuH79uU5Frm
	 HUYB0mkNy6buDqS8PfYxykpRJVTtfS8RJK2ajY/ww62qfKJToyoxwF7qo6ozQmhGY4
	 lI8UkyTOpcAow==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:58 +0100
Subject: [PATCH 27/32] mm/ksm: copy KSM folios at swap-in without
 VM_MERGEABLE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-27-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2960; i=david@kernel.org;
 h=from:subject:message-id; bh=M8JH+XqwAoJV1zmumJV49liLIYf7lKQhzKvUIOZilxo=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+qF7fmVUtIuxVv+fm/1T//aZxX8Rld+aex01avYZ
 WG1rdSxo5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgIlYPmX4zX76/G3juVNNFx9q
 meMpoyQuNMUsXUmpbcq/bouLnjEamxn+ByZ3lKxUOnXKak9qxI246v+Vv9RWKhQocYgGzIkxEPz
 OBwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Queue-Id: 11838140004
X-Stat-Signature: ygdf85zudqt74zq8zgipytkmjtbb84t4
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795947326-486183
X-HE-Meta: U2FsdGVkX19IWdllozEM7rpvvoxR5RGLomz525bL7cR27w1VWIl2y3hH34gAAQtqFhqMVPE+YAUWRSJJZfD3yZ2t3KGxtiO5E6mC4KF5TPdXxEzzRsJ/y4OkB18vyvuDKvc8oNjQuwIuh2J3Af/BeNHylg59ThAiIVuamPmz9lBHFZKNtNjiNtfjJZ595r84qSvtrwXH4kyHjeNePRylb9hl4ZBvSQa+fZjwJcJC6o88aQZvZ92p7Tkz3zvhi4nEiQBweR83kLRuuHuC7qPtbg+WjUdzxCV4ZVulPzK4vMaVNqsuPxQA6JXkrkV0iiPknGvu1/i/JfulQjT5JNaWqOxTAKzw5tWmW4zgm2AHGt5Dv4ugYnOQyjvB+NORL/hS1LdR5/jWMHCH15GPD9ynEUAWmEGCP86t4914Q/0ZL8j+IzHqFDYvjhMau2Ki/Jn+ax2WLYqFOKBPX6Alyc/570FSVasZm9pGByUEaQJ5IisUXNOKjOhAUVbprq+x4wcIoN6XgI6EurMPzqW2Atcs8W9LJBB0ru3gvG8UOa6H9OQnDcXjJPEFhK7NEHSNE/Ox5E7kG36A3d/+/dTKbVYx3rW8OwolAneO87VWE4L2OjH+pzrMpORQ9H7+/5tNofVnxA35gQsUu1CmCq5PFhq3rb54KycSY1qfxgW8/mD7z2qhH/nmpl8Rnfp/nxBZvq6qh36v/sWyeN9H1IzvDZ85JtGyonHwby6RfWmcy7q3oK54Z2rCznlicI8lGw0eqrJa+kZ7aOtnWU+Guddni9Ei15diz1xqt+uynF1B1usY61Ns6JVpvukqn2Bt+fiEX7EKU9RyIC4cBlFzmHJaG6djopIul2S81/H15JS+rnJtqa1bHZ+zpYPuc7wkb+ytelwRdErEphtETYPNUZY3cOceb1Kfu75/B/xmem0y2sdvfkOV1EpJ9MQWsF+4+uFhE1diePDluwAFIgA6pqXC8r4
 yBmw9Rgc
 y+3BOs03kgI/9b7pwSrP+W2IIfEx6Visr16zRMgB+WmRSHGRs9CBEmrrj01ZXKBr9mbbf0muQpSJyrz/6H468mSdfvNcuvLGp6R+8VN3bd3P4OVt0izJuOTWWvPwTp/FStoSZai0kNZ7yuxK8knoagK1v51Ubea8ezCv5FdC96Gu9PeR8wAQEPQLNT32kEz+wP0bjgqVr2k16PnnckhIjxlv1ZIGhn1S6YEhX8cg+C7A7/QOQMg+OOL2/sU0ec37iiYcV+JrwHZIv5tmMb3GeWiwVzbs39McgWOJgQfHJIvn/I1lcQJ0u6VpiJf7IjHpq4qAJQ98bjLQY3O3oBp69PnMGR1xgqkjP7cKpvtV47Pjd1iy573Quk1f80ESRo96EhEiRjPnqshMcemmnJvpZt4+hNSfVnJo25BNYvnn5CLyVpzKg4N0OMg6zdxThYbzl5qIfKpcFz2KkBkE6ytzWYP1kzQ+VeQIjL9LZ3qrbbXVZkuw7eIQJ0ry+N5fCGgP99xDXQoE9Eq7Rq3T/gDH3m9G3LacKCq2hwxs1uWs+KeXHG4nc/Gw202olvyjiDLeBfSFuDWWwfyeFpKYtcR5eZEPxyA==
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


