Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B74B3606A32A
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCFHYSpH
Received: by kanga.kvack.org (Postfix)
	id D4C546B05C0; Sun, 29 Nov 2026 05:09:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CFD846B05C1; Sun, 29 Nov 2026 05:09:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BEC0C6B05C2; Sun, 29 Nov 2026 05:09:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 96C276B05C0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:09:32 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 17FAB120596
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:09:32 +0000 (UTC)
X-FDA: 85487734584.10.DF7DCB5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 48A5616000D
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:09:30 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aCFHYSpH;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795946970;
	b=RVJHp+BWnmn68CjI5WDMn4gp4e2rAfoxoORvHfCi2kQhAL764f/qYcluCTy992iYCJKD/m
	WegJlL4hThbDEGD7p7GsiWZpKVXg3Ytrt4XiBVh7YDuW8t/BV8P0bujl5sTqJE7vH5O1tl
	9SX6Wikx9HhMLe7mLFHzbFAF46NI690=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795946970;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2P1rpGaTp6YlmnufSrY9sCDjESpfRlPPOb9JHMdN4OE=;
	b=Ltvnm0aQ08NJrLOn5H9G9+5Wo03gh0M+Ysfznu4OrN9KZTD+YYa06HgQhz2AoOcNgLiOti
	1pJXHv8XAgARFOwQuli6q3I9my3cmtYvG3IEMUp8ijGSW7kWN+KcrQQ58eQnqJ9a38n0ht
	0Bx+aOGT5rkeySoXLlR44hD1K1d0qFc=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aCFHYSpH;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8FC8341472;
	Sun, 29 Nov 2026 10:09:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3B651F0089A;
	Sun, 29 Nov 2026 10:09:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946969;
	bh=2P1rpGaTp6YlmnufSrY9sCDjESpfRlPPOb9JHMdN4OE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aCFHYSpHiIIKpwBHrskPyciOwI+PHpbHF1pql4nWSkNL9Yx0ADJ9TKXDuQ7lz/iAh
	 TpZZfQX9TpOPpi+chrwcelk6OwEmNqHIo/gqFcSCyVjAsBzHaBmLm8cei/M6HILNks
	 pMYN39wBJnGdPzfOhVdk4zzyI17sRq+7HxN2JJvnkUYq9Iw13FA6D/rCpcPdIBPwS9
	 qa1PEXZUv3FKdomiIrrIcW16ljwdSF3OHfpBakmZi2m8K813VCiyDXYJWVn+tY0Roi
	 hWeWyjrUpThPNp9os96iRg0GGKWzpBcpMhoVgXc24nFaXOOl/sIFPFwa6D3VNC0wEh
	 tu2DEKnZc4m9g==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:39 +0100
Subject: [PATCH 08/32] mm/khugepaged: flush file after unlocking folios in
 collapse_file()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2482; i=david@kernel.org;
 h=from:subject:message-id; bh=jICKWjwihzllWX8cjqXBG/GHJkggykKycyHwALxdUd0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+q4XLz6R3atmEzfozlezvqaD01enreN/iTEeWVZH
 Pc8Xl6PjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACby/BQjw4TNMXxM+706Ji1+
 tyxg8eqmw/NZT9rXPV8n+O1k51/2tAaG//7mB6tCF85Jnd13R41tZYNO1vWwR1NNfmspbGSM3PJ
 PnRcA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 48A5616000D
X-Rspam-User:
X-Stat-Signature: dob8sojgdurafz31sgrc9g7j9qpzzmco
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795946970-16292
X-HE-Meta: U2FsdGVkX18/2nq7cucHn07OHMx2Ajj+e+NVMnQd2zt9TZxgOfpGJNwpt1YkTxwvywzlrlkw4UNmRMYPbW7kA/pnWA97T8b3s/iA7p6PvW3KvV3vyeZYKmuPhEGAocSBGC88CU3Stq59M1fqO8OjPVEO7qAidgz6B+OGAW4AJ1inhAIHKkrMZYLyS+kgtYn6ieTqLDzyrnhTYdvyCT4URMw3QXSpng/JPMvFK0fX/qrIMb3oP+nlVLB0si1wr4Ngmj92qrDuRmeh2UpiMz/T5Zdynb6uN0qhTv75zDe7xTZZCTDvnmIx09WHm9y13BwuUa4t4uL1u5sA3m5kU4Ovs3f+/xyrmcasLY4EAViGtnIC2pbiQOhGSmT8zOJX3ltJ2GuRQ6pnr+bwdxsAau7IzoHwW4hvWtCIvExdv2Gv9PLpvMdZuWwsPeWmY+HqPV/CU6KnXxy0tVUHQ26LLs1NF01Zc/40FuEQVR7On3O55Te/mideFyl+6ojFxzy72ynRL3OK0LE58O9SIP7G6IIo1jqPTP6cb6757kp82sMQLL2qCpynUAJaxRY1c4AStfwaLGmroIlPoC5vtkOqGD9XJNXd5nLixbo7j9JdPQpuOtVxs7OzyQ0vCWDZ3dTlIQxHJz4zTSvE2+hkb+/5T9J6PSL+8yZ75qqpniB67/W36smrYUv/dkjgZcJCgQW6fmnBGjbdIT11KJYPelfO0wkXIQk++kBstU8whprOJn8Cxkv5BvxV4er1fZGR2R2JV+QuN1yh/Id5AGRQghTEB4LT4+QQsED7Z/aczAFJwm/WxGBFpIJ6iwzqwDlZF1tqb0mUiUvoV+AFrkyz2qPbEVaBV84YZ6OIvznsYsIRhXeFYO0XI2zzB+MUZSAxXKpvcB7UQX6h40fggdHz25SGTIGuD5apNNYf+ayzAcPTmGjLbHCoZNrVZUXlJqSMNGPRKhlSgZgORrYTD4oKN47WrhU
 6a+8+hNb
 oWVdhufkYcNB+i/YS9aNYoMKjS2Ic15unQ82QG72MGjl414RPfzxqC5/vFradZcIumoVVQvYA9X9G1NK1i8/7vaLoCm0CTEsxMoG6kkZ1P8MXR6MenSzwh0ro99knz0jGKe2SaVlAK3/byV8AIgEWkrzb3vEwvYbh+yPIwUW7MOrJ+cj2VDnPyNbjQqxZVKuP1YyByqy4EYxBu3k5AgQ8xZ7vKfFwjxUKjDGPXRKrLTP5/pHs0vjHt1i56y538s9KPSBZUKbJb/pyJHsY+Xws1ZWWFTK4JLaujllgx6ERU6PvUDwhMafN6TpVs6QHaYD/GesITiS+z2HzZYOuy5bveNnYPhL022wKmHZyVeU8pZUB9iTPs+bVVJG78FTBDWAc5jYeWlwXCEKOAPIlNZve12DvWFW4LkH2CXaamfBspiz3YxBoTAmCQV+b0Cjl8+LsK5F0uwgW0heSblfRZrBJahMacq9G5q9c9CsCLMHAHDCU+Npe+S3KgpcujC+zebESaIuQzBRbba22A0iUh/S/S+HkhPeFTPwS3m8FtC3kFC/nqcPYghfSXo3UiLQMcA1Grwayae6MQJO9DMcTxd2loi5X3g==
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
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index b133c378dac72..7296673378c72 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -2272,6 +2272,7 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 	int nr_none = 0;
 	bool do_readahead = false;
 	bool readahead_done = false;
+	bool any_non_shmem_dirty = false;
 
 	/*
 	 * MADV_COLLAPSE ignores shmem huge config, so do not check shmem
@@ -2376,8 +2377,7 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 				 * forcing writeback in loop.
 				 */
 				xas_unlock_irq(&xas);
-				if (!inode_is_open_for_write(mapping->host))
-					filemap_flush(mapping);
+				any_non_shmem_dirty = true;
 				result = SCAN_PAGE_DIRTY_OR_WRITEBACK;
 				goto xa_unlocked;
 			} else if (folio_test_writeback(folio)) {
@@ -2711,6 +2711,10 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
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


