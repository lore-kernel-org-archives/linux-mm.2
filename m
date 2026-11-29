Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6267F606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLgUyGo4
Received: by kanga.kvack.org (Postfix)
	id 894DC6B05C7; Sun, 29 Nov 2026 05:11:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8465D6B05C8; Sun, 29 Nov 2026 05:11:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 70DE76B05C9; Sun, 29 Nov 2026 05:11:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3FD096B05C7
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:11:27 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C56B41605B5
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:11:26 +0000 (UTC)
X-FDA: 85487739372.30.09C46AE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 01ABA140009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:11:24 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OLgUyGo4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947085;
	b=HGUyrLPaOsD9R05FoN7vI1U59Bo/m/hIXzsmTZpR3XfWeR3bAVXl3QN9thlmRiqwQw5luq
	Ejk5w+ZH6Vhm9Hx5fL0rz5ptr1drB2FbwSzp8vaNwHPO+m8gNCyk57w/7fxN54frD5OUf+
	Kyf2Hd/BrbciheMbjwfNICpI644wx0Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947085;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uxBUo9BW68m04W51cn0tYMyQjIQrF5fLNJ2gjhFc4dY=;
	b=dWZx+DxB0AUu5qqU16nEcHirjCK6g6KRMAzE9rQOJNMLhqnOzAVhKMlrNsDvdi/+KV4xHn
	CutlKCNOANZgMfiocd/8m8f4lK4Zt7uEicG91dufBnrTMbe9JeiV8xpF9jFVblSpJGhSd4
	gMlLLYNBiyt7wLc0DIW9tJLhxYnwEpQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OLgUyGo4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4251E40F8C;
	Sun, 29 Nov 2026 10:11:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E6AD1F00896;
	Sun, 29 Nov 2026 10:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947084;
	bh=uxBUo9BW68m04W51cn0tYMyQjIQrF5fLNJ2gjhFc4dY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OLgUyGo4OMNLp/aeR9uj7HGmtfyLmvBqrSqLrwo6Xsyxk5KX+ShOB/r8oPAKehnMW
	 +RzeboUCe/BfUxJZQTEcrw4X2AhBGRGZ6YwrlNhUd8wHrGn5TYHFAiu0CcEK1RCBHs
	 uYqyru6xDKOztiMo0PVGSnyp+chjSzxZnOYeBdaRI8vjm6h0skTdcslIzzWXg8uk+p
	 0UimnytcSzZ3Gati6PRpoLK4uC9vTe5qMnLxTE9zp9IkXCpxczC/J/s7QD9iyQO+te
	 dypppWdZxQWj39H11lVRKiQRnlo6cTmTtC2ZlykfdCjGyuaA57KIOsr23KAb3nNRqF
	 ZRrhqi8DrzHpg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:45 +0100
Subject: [PATCH 14/32] mm/huge_memory: split huge zero PMDs on unshare
 faults
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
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
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1933; i=david@kernel.org;
 h=from:subject:message-id; bh=ctjUqRCFT3PSU98LTpepv3JzrE6NQOJILJsmu+Ub3DY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+o0VbEtuuS1t3mb484/O6YLe7Eaft4+Yap+aMMhx
 X1mYccPd5SyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjARn8cM/0z2eER4nf0ndSFs
 4qsqzouvAn7bP15fNL1tuVzlnT42q+uMDI+vuZb6fuG7Nmmd1PXyKfeUywNiO+t3OPivLEnbr9x
 pxwoA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 01ABA140009
X-Rspam-User:
X-Stat-Signature: zrhgeq3nsj6k3mesx43fke1jfapnbwgy
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795947084-17920
X-HE-Meta: U2FsdGVkX18G4WnkUK6cL+Hb8lWB9GSavmnd6k/W5SVO8V3DqDHZDw729Ug7ZO+SSoTcFB3yN0XGnX7gNPked6+0i6THNbao8FsslKRgCingwFf+npJ5HS/cUx1/vYS4nq2kxz6/kUPrVDuf4VtZfCtdiTVcX+aKAEdMtoMR3zDVFs9PuT2eYVOb/tMdc+5e10pdH0JPM/Y+BE7PchSMk8we1AgkFmWgMtpbpkaWEtsmzP2NaPQAxp1mbUFdIhB9bBax7tqkUnalnJauK7srdnozvjzFfYApT7CFazsqC3Kqr/omUVoeRrEoFZXKis0HE/hLqgtJj9rtlsuj6aQsjM5Vvvz84CXm5lJiiy00DlgL94+eJYoxsXw6n89rRN+B4slEtZ1Q/gFDzU0/pcxctY/wUWL84IxH7EFkC9sYy3oCpvP1duy7sQxq6FFs1+pKOYvZNvqmZdhlhqyMLRJZkhAhQiJGHOv16cO7ynTvYekpOzUhXsWX0a0QhbjjiS0b8MhZPieUX7+ymh3hcGHEcsMtUYb/cMA2BejB4uamAMHx/cE86ond4jg270CbQcoe8S118qBK4UjwbfqFTd5PmEa3YEjnjxLF/esGQ6ToKM7VTDUSN703LCLZYkANlDEJs2N93YX84NKYEgEc36UR+JWhUWcYjIF9ENDqE2hHix+I+Qvw7GU59oly+jSnFUPe05dDD3ftolFUsIS28qvI2O0oVSaDfk4gp4il8nQHE7hvT9yfRPn4TuH3GPOZdKQPnmynG5fOqQK1J02hSfZoB78MhJVAhMx795Yfpwcr3AIwbFtr0O5GfYkUlCQjdjbc2zXMvpgev7PadjqXiTyxtJxROwn+lTo/UUpdrKKvoJkiKJBHOejZhIAPDS7iCc014OM4fepek+QE92Bf40E7BRgrmOxopEr+RkSl3MiJYMYBBoU27kV7IMsuiFpaCt6l/9UDruLxQgJODjfQjBG
 8dBbQf11
 Hn3anhZvWFjEtFsrtmDfPYmZm7ubpvuNGcqOfVvd1ESqpYYX0JfGCjser4W52SbG6xZSB2s0oEu9bbl+tAF1FT9TLlwUYDry8LgXJscyTrmSOAiWPxKHFV9/b93HA0gXYKOj4lBIIk7kkcoNt6vBu9y+j2wLXmAnwWuo6Lheqy3NdmWnpQb136wjfwww3+opzyxDUZJvz99RV7rvh2c/TBse6kqL1GHymmv6CyAO4VzGfORyyzgbqVvMcWkRqkjtMALav0f7RO8aRByb+ns8x2zrX33bad2pMY2i55al/br99UTanaBPoNjBTPJJ445T6BFcqLrJZXUmjzYycND7G2LFcVqdzssqv5J7DSd2a3TYoa9gozPJVmSWYSY+/kHAxXpwE+g7wZq3e5KSDK71jXLdoP+AZ5kkqITQ5RZ8M3He17fpc+bz+eGRYUboa9KyFPEXPxJWIUmnPesBCWAp82FpnvpJjQPbvJshw44PyHmt+l2aAxcEpwUXjrv6kkhVcrTBN5HZIwNrTFTaKlXdkidM/2C9YSB8TQq5UW5n2S7QXdok1ojBmrfZCPe+wRVt5wwskwPPwuYVLKidw2o19pw/0VQ==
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
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/huge_memory.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index b15e5b22b1801..0b4834f843c73 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2182,6 +2182,10 @@ static vm_fault_t do_huge_zero_wp_pmd(struct vm_fault *vmf)
 	struct folio *folio;
 	vm_fault_t ret = 0;
 
+	/* map_anon_folio_pmd_pf() does not handle unsharing correctly yet. */
+	if (vmf->flags & FAULT_FLAG_UNSHARE)
+		return VM_FAULT_FALLBACK;
+
 	folio = vma_alloc_anon_folio_pmd(vma, vmf->address);
 	if (unlikely(!folio))
 		return VM_FAULT_FALLBACK;
@@ -2224,7 +2228,7 @@ vm_fault_t do_huge_pmd_wp_page(struct vm_fault *vmf)
 		if (!(ret & VM_FAULT_FALLBACK))
 			return ret;
 
-		/* Fallback to splitting PMD if THP cannot be allocated */
+		/* Fall back to PTE level. */
 		goto fallback;
 	}
 

-- 
2.56.1


