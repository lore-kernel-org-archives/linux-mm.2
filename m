Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E048F606A338
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWiNHT4j
Received: by kanga.kvack.org (Postfix)
	id 0CB056B05C7; Fri,  4 Dec 2026 07:54:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A2BE6B05C8; Fri,  4 Dec 2026 07:54:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFAF76B05C9; Fri,  4 Dec 2026 07:54:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C799D6B05C7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:54:09 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6CB88A7EAF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:54:09 +0000 (UTC)
X-FDA: 85506293418.02.6A9F573
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id A3B75140003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:54:07 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oWiNHT4j;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388847;
	b=72HS2Vju9snUxa1XHXMUT0rVQf+DUMUR44buYrRyttpABGV3DFMngOJ/gMUMYj3K7VKHjM
	6dUrYlMlaa6PlSdLZD36Frq8YpSZwcJtL6kRHHcVgBgE09+D9oW1hNx72TA5quewRLl9qL
	99BtF8ciKPSnWE5cxQuwx6LIXTYW7uc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388847;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QpC4v/qRSxnd0Yv2+Oxj7ksvfGWgNEINzL8lChcscQo=;
	b=3/DJh/+KlB2paJ21C0YcXUtg2kQfzhxfRis6EkMl7aD/KdZhLpgXyri1+uhn5r1thVBzZ2
	vgDUBCfoQPBjLiN44ar6tFGBnUqDz6xiT5plbqChyNHkY05cCPL9fhIPSFJWvuMcjSZYHj
	SgRMY6fSM1D1r6mratOdxv3mMk0gPCQ=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oWiNHT4j;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 247AD63399;
	Fri,  4 Dec 2026 12:54:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70F4C1F0093B;
	Fri,  4 Dec 2026 12:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388846;
	bh=QpC4v/qRSxnd0Yv2+Oxj7ksvfGWgNEINzL8lChcscQo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oWiNHT4jtaUr4Y2EB1fXLJFonEnMyWasUgrEZIVxAHXJLQ2BIQcXXPl9TiGgPAMfv
	 K2R/i5hEd4F5A4uMhcJmw5/HcCNe58diMC80o8BIvYvgYOJpItSORvPVXGLbxDZNsK
	 o1fhWKJHmbRkPK+xQz4YcPvo9QBMoi1VbxgKgCzoIZ8Ixc6EmghcyfQ1GkwvTylzOs
	 0nJdzopNEVR3LMacTQ1BCFz1nSWWG5vVW0rGwdgTCwMzYqzn0aWsdQUBDRBRlP8ZPE
	 QMkHdsk/V4BHdlXX50lp7GZ6YmQV415/imauFd/foq/DjZHFDqBfenFf5OcEx8bbn7
	 PUSwqUsvuaV3w==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:03 +0100
Subject: [PATCH v2 12/31] mm/khugepaged: check PMD support with the folios
 locked
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-12-9aad65727632@kernel.org>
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3928; i=david@kernel.org;
 h=from:subject:message-id; bh=R+hgOF3rDUKgQzFrxAUNukyqMq8iD0QFAoTWFz17VV4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv3/v6yJL9yY69mOy2tXvEo7ebSjoe+lZHho8Ca/B
 9OTbu050VHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBEnGIY/scx3NJ33PC1ZK+U
 1qc7Ky+L/1R7+On9h3DfyS8ir1cYxl1mZDjpsMbj3eVtc17KTf1qGbbRbHJdx/QK4SuM11jSQh7
 YCzADAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: gan1x4dsp7drizh7f9cygk7g51pworeh
X-Rspam-User:
X-Rspamd-Queue-Id: A3B75140003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796388847-407687
X-HE-Meta: U2FsdGVkX192c+C8gTWKbUiohKLhqwDNs0jzyGjW9U5GK2sAV6PwHU7Vp1vO0oBJ6dMLqy6GF9unVnNRlAOs/vhK8Bg+kQX+tNycT/utbDo96ptVWnuhPDJ4ID+aFCXHxliOkTQXuirfAzk14th4YL+fHQXSwhWeYF+BqUzA4jX4Tb7+ZQrJkC89mPua+PYumRD3SeXWt+4xoqKT/EW7X5UN0mw3QnZXoytKZgXMNkRMAIEcJ68wnPqah4jdttnZnGKPgXOEQaM2pz6ldBUxaj4RNt3GykGuCNttj9DMwo0+VnT1IglQSxrSJ3gRtPfSyAKOLN38J9jEilsUtlJkweEfX59iT2p3h3VqUZxnN+iBRka1RoDWHI8L7+//h0Rq5TFrELesTKVboUiu0u++vODpu0lQg87R1Gt2+CK5ceSqLKWF3MxaSbR9jQrWiI7tBatsIw+Qfj9IaxgvyWddkWF3Gs9ONtJ0v1mvvgMHchr/Tdlo/niE8GtRkvfZbh8qqZiK2OPPugzu/VrcLpo1PwGT5D1hCDm7R/YbVEx3YnsYUhLm6XIErK5b84MyluhwHEbhQFTyt8H65XGw0Lz9WmiTnMFvqjGXcFVpzfJJyW5PPi9Eo2UTfsVQCTowENa2UPMqEbDQJbhbOK32W/UiQr2Q6cJldQtiJLwGRrS3zp5x+Ih7zbb3w7UUlwennyGj5FqfkkzbItfohSyKbsfiBYv+NSgkdhpEYGX1+Hnfn2eUzcKxOb0JpXNIZ/igl587yu+w5ubVI00T1yF9kXOJ0ZDJnJMJfkAPHest/M3AJvB9gJtl3bmh88MSCSmy+WKbx5qsksCtkd+kH+RY5Nc2rXfT9Dy886DUzoXgwAoU7K9PvRjr6InOS08BwEpZhi/9fBmOfqEzEJs9jir2QRyZWEbnr3KyeNAgOvuaDdjrcoyK8QriA7NLaaPk+uYKabQISMWiCT226/UYR+lExAa
 VAPcKMxW
 0mRRSLPzNpA0BAUTWjLRmeNZX7Cx8nKLW0rULCgp8XR7OEe7Gw/TTklUiS+nJPGeDsl3P5pn9F5RZqHBPB/6VXw5se4D1DQ9y1H0+ralIQswc97FkBIQ08GLCOKO2IQm8r9dbjAWwQWaODsFAGmrH41o+mqzRdf8+M62eGXQt6gQYk6jZOhFaZgqb/XWwEPfUnhFoyULhndL3uKuErnBe8vwdoCgCtaqq1oSa3LzjLVXdEnasdjaVQpu83pC5WN4oSQcLvF6gYESxQqnRyCea5nResZn+GKLM4PKm4iG4DjXWXe43REefarVz3k0KeeJBPnHZMsyJBElQ/+DHmOy4Z6yU/KLP7Q/mOO34a2szJiJW3+8RKqGUe4n+VNhisVYoj62T6Q+/pr7RaXKnMRofwO5F+eUFTuSHzRAm/1jBTYnKxgFe0lyOaE0YQTfttoQD789Y316sVRBNKEEBuZfKXZR4yQBiE48FRJnopO9S0ZTYmB2t+laEkUIVqDHtncFWMNeYyOGDIGLosETzUUNMSM/ZlxvbS7r6dvEhwnGM3IZ1ddzccRGcz/0xKxjwmhSfTprhCbBE6ezzppjdtLsCTbUA/oHxe+YPST1uUsgWIzYHx60AO3hOf0TBY9j4dQ6BiIYld6TYWgfb3vjDQnPajGv7lbGjjj0yLmra
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

A collapse that races with chattr +j on an ext4 file can store a PMD
folio in a mapping whose maximum folio order no longer allows it, as
the maximum folio order can change once the page cache is empty.

ext4_change_inode_journal_flag() empties the page cache and then lowers
the maximum folio order under the invalidate_lock. But collapsing only
checks early, in file_thp_enabled() under the mmap_lock, and
collapse_file() merely has a VM_WARN_ON_ONCE() that the same race
triggers:

    madvise_collapse()                ext4_change_inode_journal_flag()
    ==================                ================================
    mmap_read_lock()
    file_thp_enabled()
    mmap_read_unlock()
                                      filemap_invalidate_lock()
                                      truncate_pagecache()
                                      ext4_set_inode_mapping_order()
                                      filemap_invalidate_unlock()
    collapse_file()
      page_cache_sync_readahead()
      xas_store(new_folio)

Consequently, on a nodelalloc mount, a write fault on that PMD folio runs
out of journal credits, resulting in SIGBUS and an ext4 file system error.

Let's fix it by checking again once we have the page cache folios locked,
stabilizing the maximum supported folio order. A MADV_COLLAPSE that loses
the race now fails with -EINVAL, like one that starts after the chattr.

While at it, drop the shmem related TODO+comment and just check shmem
as well, as proposed by [1]. This change was made possible by
commit eb92d97f7e6a ("Revert "tmpfs: don't enable large folios if not
supported""), which went into 7.2 along with the commit we are fixing.

This has low urgency, as chattr +j requires CAP_SYS_RESOURCE.

Link: https://lore.kernel.org/all/12bac4614aa4b37490e92051d484f4f2cb215076.1789701677.git.baolin.wang@linux.alibaba.com [1]
Fixes: 8a088263a097 ("mm/huge_memory: remove READ_ONLY_THP_FOR_FS from file_thp_enabled()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: rework code; adjust comment and description ]
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index a2d13d989a558..de00e0d2a6d5f 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -2301,13 +2301,6 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 	bool readahead_done = false;
 	bool any_non_shmem_dirty = false;
 
-	/*
-	 * MADV_COLLAPSE ignores shmem huge config, so do not check shmem
-	 *
-	 * TODO: once shmem always calls mapping_set_large_folios() on its
-	 * mapping, the shmem check can be removed.
-	 */
-	VM_WARN_ON_ONCE(!is_shmem && !mapping_pmd_folio_support(mapping));
 	VM_WARN_ON_ONCE(start & (HPAGE_PMD_NR - 1));
 
 	result = alloc_charge_folio(&new_folio, mm, cc, HPAGE_PMD_ORDER);
@@ -2543,9 +2536,17 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 	 */
 	try_to_unmap_flush();
 
-	if (result == SCAN_SUCCEED && nr_none &&
-	    !shmem_charge(mapping->host, nr_none))
-		result = SCAN_FAIL;
+	if (result == SCAN_SUCCEED) {
+		/*
+		 * A filesystem can lower the maximum folio order only once the
+		 * page cache is empty. Recheck now that all old folios are
+		 * locked and still in the page cache.
+		 */
+		if (!mapping_pmd_folio_support(mapping))
+			result = SCAN_FAIL;
+		else if (nr_none && !shmem_charge(mapping->host, nr_none))
+			result = SCAN_FAIL;
+	}
 	if (result != SCAN_SUCCEED) {
 		nr_none = 0;
 		goto rollback;

-- 
2.56.1


