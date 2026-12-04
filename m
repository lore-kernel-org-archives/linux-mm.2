Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E9E74606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfSazi6l
Received: by kanga.kvack.org (Postfix)
	id 24F8C6B05C4; Fri,  4 Dec 2026 07:52:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1FF736B05C5; Fri,  4 Dec 2026 07:52:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F07B6B05C6; Fri,  4 Dec 2026 07:52:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E0C676B05C4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:52:55 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 88061A7E5D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:52:55 +0000 (UTC)
X-FDA: 85506290310.08.6A71E54
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id B844C120005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:52:53 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lfSazi6l;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388773;
	b=YLvtBRuuFM5gtv44nMUhvOEffvRdB68bEE7CQptUADYtVJRkROOO9PgNwb9WMsZcISgJNC
	Fji5MNSryVADf80v7MnCHobcMtIuz0HLp9mUyaGDMuFgS764NPFuVCxa5oIMz7Gp2oW2nj
	1jpRTBkcFPoYUb3awYgaSfTO2lHlAYo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388773;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wx2JKkYA1obOuW1cAE6pXfQ2P20myPFLjJGwEo3fzug=;
	b=Hx927U+bbTK6/g/5LWa2YuUzGsEv4G2dtI8VK2mfXDatxpqRmPrLb6HycoGMRBOUJjJ/n1
	+R+TdfUvHXhtM22BB5YEyMpPfjEsYA/dVHpia+IcWtpSZgeOnTU05BWZdcjlI5xfgwcygI
	sDK3RZPxVWizk497mqj6Gsih5BmaDyY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lfSazi6l;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5742363291;
	Fri,  4 Dec 2026 12:52:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 852861F00934;
	Fri,  4 Dec 2026 12:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388772;
	bh=Wx2JKkYA1obOuW1cAE6pXfQ2P20myPFLjJGwEo3fzug=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lfSazi6lqfBpM9I51buZ53ag3bR8Pqc1p7DKPZ6LX8u3MPx3+rRpHwkVrfNF3ifBE
	 R/3jnxuF7s5Sox0MEXZMwfnahSIMYfY/VFwIqAKqmrkBr76yOrWFaLvToTkKYhMdLE
	 cZXqdWpY1qry1OHgtvUwMGmDC6IyNqoq+KdKpXQyk9xWc3PTIz+AisJGITYFot54PE
	 x1tqLn39vCd6rvbgG99/cPa/UghKRqNrMnjBje6qpeLmzpuTg093v3+h/zzVvAgcLq
	 VhjR8rIs9efAR6lM6pKQYP8bwr+H25YlpQNeHQzB5s4qDcpgRA93KJ1/+zOYHCvqAC
	 WUxM8He7JPdlQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:49:59 +0100
Subject: [PATCH v2 08/31] mm/khugepaged: flush file after unlocking folios
 in collapse_file()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-8-9aad65727632@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2746; i=david@kernel.org;
 h=from:subject:message-id; bh=G8/3G/hXrHgz5vukewVAoc5oW33SP202/v3Xb8FKBJU=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv3TVmdZFnH5/M1ZLwWlPwYIshgsYan+++3C5G2Vs
 +7vE9hztaOUhUGMg0FWTJElKPi+wcuX62qr3fiYYeawMoEMYeDiFICJcL5g+B9/WPb5rqWvspJn
 VWhvP/39afmll5YlDW4xBtYXfks77dNi+J+7bJbVrFffL7gsLJ9s2WMdJcTS0OwW8mL7Vpm1O79
 JhbIDAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: zjd1bst35ximacbfzgjjqybtetjn4t3e
X-Rspamd-Queue-Id: B844C120005
X-HE-Tag: 1796388773-985188
X-HE-Meta: U2FsdGVkX1/zCYl6cT47VGeoyj6ghpWNIMzpyFtX0dWczDa81Z/knuKtXySIy7ROl6JNZvGREDpWeQVvaegurvZnJxuvW8A9ucMRAIWuIouwNzztqZtbQ5dc5vfrJVD5YAaMWb3i3zM1humtwK+J/gzu4hhq5eRt/kGZfxOxtmaY7teP0jKe6IIuMVnBPq5IvBH3mOhasMpFIh/WiAbeucnAd4knttD9dZUt+ghHfLm5Trr1FEd6x0/eW0oz18bqZ2gjrNH3CXy8xt1Fp0uUuzfIHQO1LVc1QYFZIAfmC1ub24lwF37mh30J7gjfvaY+7z+xepsgL8WH6VceBwdVjjp2iLuqSmnuAM1/OOtlExSqDjUjqvHpd7QFMZn/iWh2dcXUrRGQUPzlEPuAvLC0QiprlAzWYRqbGOtX7lGzkJp99ktLOmt03Du5cVGRrKT60MyjWaVPJb7CAQ/NUupb8ItHZhlrIBQ9ImYIbHZyEwFjfpgczfCiifs6C9WKbWkKnuQsg33Y5QAa0hRdL5h0DwXkXwGFcBTCtyTDD0mdDhIT3eI69u336VREuSnyugqenaPaYolIiU5BQFRrugMI60Ykes/Uf3Tzkpk+oyIEWSQuEZ/pRPly75l+JoySsjk3CqZLysf2InksGcWIbqn/M2BmcVWYUvypAkgoPMn7hKDPEjw8cXZrgCeI3yV6ZaG0DqJC3NUJe7gvIvjRZt5pXhvZtUojob3va/M6YnrtHNNtn6/sSGk1HS8apv/d9spFe82DkjbllThyx8l827hNLYCN1omBkwJWKArI2OHT+MLxBSsLBrEj3AoLAX9xzaX1+lbde2617dFS5pZbdnykSyF/G04FtjiXc0o0Mp7hUqag0H9IpPfdRNNsi8p+o2MRTwhSFqkJ/O/rJEjS715K4Wg93LvPWy5DRHare/fxbIMAyYl+35GzaOqj2C9jAu9ktaFa2lAoHwGepmO4As/
 s59d2PKF
 dNrXQRG0kGEGppjbw1xW14dDUaPW4n9bU71djrRu0YOERAWnnG0sczpUCm2XrqCuCzjNNGySaSDmAwgV2HTCjG6r03mJVbcDmOiU+O6+Mz5L3HdocAXNA90lZ/NSz0sQg4V6ReEyFzLmiabrjveJpL6Jo7iAhvL4GhKBaxg/lvPS7EJqPU1sBwDQM9oF2lUtDm5RnXVgqYzuOK1TOjLvCcs8I/eg2p/KzHyjAZfCUKjaDv/wWd/gh+7FgwxXAYvTozRWB+uemUFDnEY10wwWzgp+y+/Vua419+EVGVukWl7cOn4m6hsqgPFXiI7sE1l1OdNZAX67Waw11P2pT1rmLPYIhiFU159vBWcwRFnNsnN1bv+bJQW2su5aYqeYWJ+9AqEOESODLQSTYkNtDEfR/WwuN9E9YyCZZnvsH8bKAHfw3a6MCSzafw2wkHaQUzXHfnTmETPaksbOscnjUWWnNQ4G1lQ5oMclhyscWC/VXEm02sHoUjJWJuNZY50WfXpqGUAOXGN+SYBNdq+l8GhrXB9f1dTwPRMIv3pg/hUIG76NTbZDg4fYef8CTEgrX3Xo7FMGiHIX4a+SGKavdzbhkSMObYYrRnQjTR4ckJ5gV7kjWIxI6gc273EgiJDcE3sBM4yzALqtgOpyr1cdz+vFqmTE2Q5v/3p9BuPYpFCiTtlie6d7lR1KgvvktxFIE2xejgelSSZZBURCL/BiTIU+S2A6tIg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

collapse_file() calls filemap_flush() when it encounters a dirty folio in
a file that is not open for writing. At that point, source folios earlier
in the range are still locked. The writable-open check is racy: a writer
can open the file after the check.

On ext4, the flush may need a journal handle, while EXT4_IOC_MOVE_EXT
takes a journal handle before locking folios, and a journal commit blocks
new handles while waiting for existing handles to be released.

Consequently, we can deadlock: collapse_file() waits for a handle, the
commit waits for extent movement to finish, and extent movement waits for
a source folio lock.

Let's fix it by deferring filemap_flush() until rollback has unlocked all
source folios.

This has medium urgency, as it can deadlock ext4 in some scenarios.

Fixes: 75f360696ce9 ("mm/thp: flush file for !is_shmem PageDirty() case in collapse_file()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: rework code; simplify comments and description ]
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 6658c1da02903..83471396bd996 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -2273,6 +2273,7 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 	int nr_none = 0;
 	bool do_readahead = false;
 	bool readahead_done = false;
+	bool any_non_shmem_dirty = false;
 
 	/*
 	 * MADV_COLLAPSE ignores shmem huge config, so do not check shmem
@@ -2377,8 +2378,7 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 				 * forcing writeback in loop.
 				 */
 				xas_unlock_irq(&xas);
-				if (!inode_is_open_for_write(mapping->host))
-					filemap_flush(mapping);
+				any_non_shmem_dirty = true;
 				result = SCAN_PAGE_DIRTY_OR_WRITEBACK;
 				goto xa_unlocked;
 			} else if (folio_test_writeback(folio)) {
@@ -2712,6 +2712,10 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 	}
 out_put:
 	folio_put(new_folio);
+
+	/* Flush after unlocking all folios. */
+	if (any_non_shmem_dirty && !inode_is_open_for_write(mapping->host))
+		filemap_flush(mapping);
 out:
 	VM_BUG_ON(!list_empty(&pagelist));
 	trace_mm_khugepaged_collapse_file(mm, new_pfn, index, addr, is_shmem, file, HPAGE_PMD_NR, result);

-- 
2.56.1


