Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 000F1606A333
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUCpVIfr
Received: by kanga.kvack.org (Postfix)
	id 299B76B05BA; Fri,  4 Dec 2026 07:51:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 249E56B05BB; Fri,  4 Dec 2026 07:51:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 139B46B05BC; Fri,  4 Dec 2026 07:51:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E33FA6B05BA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:51:06 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 66AEBA77BE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:51:06 +0000 (UTC)
X-FDA: 85506285732.28.19457AA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id A232140009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:51:04 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AUCpVIfr;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388664;
	b=HtYdVSv/tZun3aJc0THcnVzVJ/+6IZN3WjAlV9EQG/Q3oow2OzARCfSDJYo8GIOkV5AHIN
	JYbGPny0SONN40uKkWWV3YbC+hPNTUGYTOGgXHfe9d+pKw5RkkM7vz50JXPXB5onZoSGY/
	NYefg0yo+tQ2sDJbi2Yn76fOkqDnicI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388664;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v2FDswEbVgjHTa/6MfLasYjj2ch++s3Ii3zl8sd2B00=;
	b=nlva1xR07NVmadglJ5MIdc6GCAvWBfYmg61NuZ/g7EjtyBtDKO5aRUZT0T/4c2h9pSdrSW
	IZ8Iv6d/cWqDtrrJlkmwLLDECmf7DIsycoOdQBWK/uuFdR3lsxO6MLoAynGCvbBm01/MnW
	2J0leOkguHhfovZUDi4sL11OxGJ4MYs=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AUCpVIfr;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3E43263375;
	Fri,  4 Dec 2026 12:51:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D742E1F00A0C;
	Fri,  4 Dec 2026 12:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388663;
	bh=v2FDswEbVgjHTa/6MfLasYjj2ch++s3Ii3zl8sd2B00=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AUCpVIfryNgoS9lsSNx8O1fHj7Qam0tGxaMCKGirp01Z6BYUMA79fC86PASzm5rP/
	 Q06OKaAh7AedHWWRf7uqxcVxb18t9B4r2nSkJRhSL6foVdKWoi60OsQYrcnyyIDbxe
	 2Ugrod9ZZPXWm9AC5RQlPAjOJDsOmCaIeeBhQas+dRlJrh6PQfwyBBx0ttI9yknK1w
	 ESSLf5AvpqMg1bmdQVQd/fzRPYXndaMcpQB0WknVTv5r5tTyNL3YtOaVQgtRdt7RKM
	 6hAoZaqnGo7QCkH51ym5PCGq4K+DQXZ5gQLnDgGdB8IQxJ/fIFypzUQabI27Dw8nph
	 FXg6azrRcMRUA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:49:53 +0100
Subject: [PATCH v2 02/31] mm/shmem: don't skip parts of a split swap entry
 when punching holes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-2-9aad65727632@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3901; i=david@kernel.org;
 h=from:subject:message-id; bh=ypeuHNPjCaLjKGtz1i+10bzBN3GvNLeBOz5zgbIE4R4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv377dvHs/1LCPeOJTLXWU7Y2Cp5CgucidB72DSl9
 fATeWmfjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACaSdJvhf9WqN6/7PgebTptZ
 J8G907sx9di0GysbJf6En7woHxe+9zsjw9ymxUdyP+0qPZNkFOB6nvO5y/UJt9zcbslytM8KW9n
 WzAMA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A232140009
X-Stat-Signature: wksa999gya6df7jm7onarp6phhcwtczf
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796388664-213408
X-HE-Meta: U2FsdGVkX1/z8eWp0d1RBBS39YmRcYn4Ev0yImDAn/8f7X+t3k5e/r6k9DpEiFhvgw6sYCa1cyIuGOKb1qPc2C68qS4OGaWQeT2QP7U65mnzpI4oAF9bcg/P4q1Aoa0t2WQNLPp70Rw0ERVqCilFYF6W2/SdrzXo5ecx2ZrH3alaKYmYPlAtf0bmsYDMAxWF59RUQIGUNUX9SElZRz9W3RaJAPdHEXolMAqrTWxxL2jd4s6iKWQt/R1fObwowD+THsS90ptQ474f9ifnJ6+DaT9+kDaY1gb4YvgJo4Z7ILhuEtV99EBSJlUkceZo4ez4skTibobqGlx2tKigBaJblQVEVIg8FonrSNM24SePUZtUQG1YyOYk7MF2dei63yv0R2FdpdbRAGq5f3tPx/WbxRTy5MWqZV/fOtkmTPVP446mob2Jz8ooC6mCiQbuYWwVhQLsA042SzTJM4TBoi/MPyGZnn32kunoywZkmCY+sK7XQ+QbyKNtoYoCY1dYJC+9B/gojuJoH+9kRlTS46Pi0etou3vE3VEA1mNbTOROWtBchwDIZS7Dr6bQCoei8Fzb2YGXdZUI7huaDSElWjjj5sNUaqQHuQla0Inw5qL7gTeEyYPChpe/yQw4YKVbDL/l03YGHSgJmPB6ZNJyaWOX1oHn9S1dtwjXyLh7PL/B7yb/1OG7A0hvDRQyf8SITp+QvzTAkGA9+y0KAGdi8eNJiyEO08rEfNzboOCHPPl4IqbU3IwOjhm4unpoSqNzBhmFWC9AJ7Yr1ZYSXJuMkGLq9K9PPB084DWY+AmrCX21vEaTDVzEqbSdiayAF4dGGuwYD5pt5IM3yn1ahS7yD0qEsjGFhTfaeZ+70YTVSHbvAyCu1FLjoZqCncNfuo7StmgbQ4TabGznTdLdWbdc/N8yW3zptptQGM7hfzjW0aKhS9lU4MxcAi/TIfCbjKaBxOXuN0aGSPMRns39IEgWH5E
 XExXBo7J
 QAiO5zvM9pvbg+otQxsQoie9h9YebKh4/+fbdDgzBZ4B0tX4bPHOMtrV7GID2OBr8PFaZInXQywK1fgSkgUeTSc30qPQMibHQdQW/Bj0YJ7inw1b3J8BQS1P5aUGmIhDBbADGfYIc9jpcVz+6ifpu6Se7ldCtrOutN1BHp2o5jfriynPFmCAIVWs3/XlQyWTQ4RGYyL2Fm/yZpQu0bJ9NHJMaybbjGMicCKJxDVjB9IHOJYz50TBfrC4CN5/XDDxJWOdepBVqgKefpCICzIg8MyuoQivDIK2j4HctIV3NaTXy51ATXX/bjbisWUc/E/cDX4mz7IkNSWH2YNCvU3kUtgcC+r/Y5DfON5oCvgQo19aDOGploXnJYidowDL3KlyD5eHBXCdsXIAtLDZAsWeRn33mAhFTLhPuo47fA1uY5j0WfXvsCH+rFf7eiCikxOdyJddSQfLpLhf1HX75Gfu61AuIk8OZm/xakdhTFNR776RXC4TfCphWCn55zQQ9hS4UWSLtjlFqwTQEI+nEI9k7cmruCG92kjqXZCLeNwnHvlWJlI58dXGdKfmHxjLdgwfSskBQCEH0O/MWJByOQ4WqOIhxwqzj/okLdqgQnsS/SSF/mPpLv7lvNb4d5g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The final loop in shmem_undo_range() looks up a batch of entries and
calls shmem_free_swap() for each swap entry. Concurrently swapping in a
folio that is smaller than the swap entry splits the entry. The first
piece keeps the value of the original entry, so shmem_free_swap() only
frees that piece and reports success. The loop then continues with the
next entry of the batch, skipping the remaining pieces:

    hole punch                        read()
    ==========                        ======
    find_get_entries()
      index 192: swap, order 6
      index 256: swap, order 6
                                      shmem_swapin_folio(), index 200
                                        shmem_split_large_entry()
    shmem_free_swap(), index 192
      order 0 by now: frees 1 page
    shmem_free_swap(), index 256
      /* 193 to 255 are left behind */

While truncate scans again until nothing is left, a hole punch only
makes a single pass and does not revisit these entries.

Consequently, punching a hole into a shmem/tmpfs file with large swap
entries can leave old data behind if it races with a read of that range:
fallocate() succeeds, but later reads return the old data instead of
zeroes, and the swap space stays in use.

Let's fix it by letting shmem_free_swap() return the number of pages the
swap entry covered, and looking up the remaining entries again starting
at the first index that was not freed.

As the first loop in shmem_undo_range() already frees all swap entries
within the range, these additional lookups are rare.

This has low urgency, as the race is hard to hit.

Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 57eaa867028ef..a302ec07b36fd 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -1207,9 +1207,11 @@ static void shmem_delete_from_page_cache(struct folio *folio, void *radswap)
 
 /*
  * Remove a swap entry or swapin-error marker wholly within [index, end].
- * Return whether it was removed, counting freed swap pages in nr_swaps_freed.
+ * Return the number of pages the entry covered, or 0 if it was not removed.
+ * Only a swap entry holds swap slots: their number is added to
+ * nr_swaps_freed.
  */
-static bool shmem_free_swap(struct address_space *mapping,
+static unsigned int shmem_free_swap(struct address_space *mapping,
 		pgoff_t index, pgoff_t end, void *radswap, long *nr_swaps_freed)
 {
 	XA_STATE(xas, &mapping->i_pages, index);
@@ -1474,12 +1476,15 @@ static void shmem_undo_range(struct inode *inode, loff_t lstart, uoff_t lend,
 			folio = fbatch.folios[i];
 
 			if (xa_is_value(folio)) {
+				unsigned int nr_pages;
 				int order;
 
 				if (unfalloc)
 					continue;
-				if (!shmem_free_swap(mapping, indices[i], end - 1,
-						     folio, &nr_swaps_freed)) {
+				nr_pages = shmem_free_swap(mapping, indices[i],
+							   end - 1, folio,
+							   &nr_swaps_freed);
+				if (!nr_pages) {
 					pgoff_t base = indices[i];
 
 					order = shmem_confirm_swap(mapping, indices[i],
@@ -1500,7 +1505,13 @@ static void shmem_undo_range(struct inode *inode, loff_t lstart, uoff_t lend,
 					index = base;
 					break;
 				}
-				continue;
+				/*
+				 * A swapin may have split the entry after the
+				 * lookup, so only a part of it might have been
+				 * removed. Look up the rest.
+				 */
+				index = indices[i] + nr_pages;
+				break;
 			}
 
 			folio_lock(folio);

-- 
2.56.1


