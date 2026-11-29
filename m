Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78A2D606A32C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hLQZyY1H
Received: by kanga.kvack.org (Postfix)
	id 81EAF6B05C4; Sun, 29 Nov 2026 05:10:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CF776B05C5; Sun, 29 Nov 2026 05:10:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 697186B05C6; Sun, 29 Nov 2026 05:10:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 239F06B05C4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:10:30 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 606E6C04FA
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:10:30 +0000 (UTC)
X-FDA: 85487737020.18.43C52F1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 8D2B9120003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:10:27 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hLQZyY1H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947027;
	b=75CEVrEHHmfKr5vR1SxklQbco1HFww4uIq1vnOhn9H0aUzSCTGK2o7FDsbX4hHkJWElKWZ
	QWkmvvrn0rM2YM1d2WyjsIdi5qgMhgpWJImm+ZoeCJiR8eWvdmotfXookZlA7sUS12WC62
	EHy8TUJao1YmvR4rMU+yubAe6Bp7KIo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947027;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sKQ2WyZwDFgb1nh3LN0l98bh7qT7addXljv/+2AHrNU=;
	b=y41d/PJcJQXCABUM7Jae37NgJ1q/Ww63oBbD5RQz7RPW7c4s7Mu1G0HXeg70Qz67e3rHZH
	ua33A5rX3rfUvqYLWFec1x28ytsTg5teCOdzDoPQzFyINLoWviSC5H+rtQ0jKIuQhUak6n
	i6JiJBsL7RskDs2rpy1kBDq3Fm9vcic=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hLQZyY1H;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B625041738;
	Sun, 29 Nov 2026 10:10:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCBC51F00899;
	Sun, 29 Nov 2026 10:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947026;
	bh=sKQ2WyZwDFgb1nh3LN0l98bh7qT7addXljv/+2AHrNU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hLQZyY1HR6qeL8T1nZf+0ZO5fVU6AYOJ7ri/wvpcbKzPno9DH7sGgdpKhtLFt8Mgn
	 3x0vNcvrr27vqxrs44Xm+bZWw+7xN8HFWILl3Q9hIaoDXv5h7IhIxZ+m1pKEJ0Pn9k
	 n+ZNYnhIITVbxYF+hn2tl5Co/NUVTXZC32WPLfRjy/L2ValujGECK+u3/9k6xup8qP
	 WVml+lnUaJrr7b8+UgTocdsmcJlX9GqrH3SV3L0w4xAPVh85YKBlbMI6JHuORZVhfC
	 Q/qhrSgXpxMH6VqczD5SXwXwjksT70zEz6jUgm0t0Ar/szvrU/aP95eXDlGM+zuetz
	 TpzQhp076feFw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:42 +0100
Subject: [PATCH 11/32] mm/khugepaged: store new folio before adding it to
 LRU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-11-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2598; i=david@kernel.org;
 h=from:subject:message-id; bh=cF4GsH7tQ+SNnPAtRL7jLTYA4fbXoT3PMPVyB6vVk1g=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+pMe95amfhqnYxdkO7UeQXTskoXnjHW+jl7vgDjX
 qF99SGiHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEzkPQcjw+N7VY2LXYrlf1uu
 /rSM//vCDys8TT9fU7gqe1Y9Uenp+yyGf2aWffzXl62PW/ek4GLqXNO1DY+Wb7hvE3Wgddtzo6i
 TUXwA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 8D2B9120003
X-Stat-Signature: siiyc6z89psnt9np45t3srkamxyu8btm
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795947027-473735
X-HE-Meta: U2FsdGVkX1/1pGVYKZKUAItC7m4gpQCXDCkHxoZkfxNkyeXte86eZhp1X3M4ICWvlOIe3bdIxbPpw6UrxzAtgPHiQ5WcI0W8lfN5FWFgDbEdFP133fWcKD8zXb0ckCnUaPeS9E0u22THtLwT1AxiOSCYJ9Vo1SE9b0UjExz6v5ix7iupQCLZ/iWTC92ZrrZvQcx8//5uiE2Iq/krwblTf93U8JSqL9BNpfQOXG+ABbSw1auPhbgWJMSH64cphuf+6ha7/RhPG2V1qCytL+4AhSzkEm8nf/LV4uujfZyLvyXgqNPyEstUiU79BNEPlPS5ln/k1NgCXKn1fC+acsSXLtagGvdzwHWYgaAL/4d0SWXsUNayjLUUqaJO4IGy8r9k0e3SNj3rIi7IhxQdXIEhaxr8Pafyeg00OMx8WU+5tqspLT1Pw5rZZL5pdrlrmWZlq/PuJA8ApvBJYPVFrr5M2SYrmkeH2FKnuxKEQd7R/sFjDworGRniUgAiFGdgHV1hRvUzdQExQkSgtzIsqrv8eN4GMton1GWL/Pt1xmx6ea1iSLS8X/krLqIwFCVOql1OmQ0/WnmryN7bZbTeEfQ5p/QV2jCyw5WB8OE9Bd5aC+aNJ+T6+2Q0Rezakj4ipFs7D5ftrOppqIK/r3ynMy/u4bkOvnSX15Xsub/510GB8W8Ub62k7eodChjFMxjbLOKaKLJyFUco/KGvTz0GfVJ5RrtncBj6uauDdqzGBPiApcqu5aEHBx2V0/KJEQ0wAAgd7Zkuf5vjUYCAkQKYc7JEjDe5rRZedgg+ltz02YsP1rcMxCfFVmZ0oL8eR/1FHaIhDbyhGl/gT/MUSbTyUDQI5adF20zFmcwVxjW2/nOGgP/tJ1DehElUTZuevsboINSyzcrcazLGWVGJvCqIxdLO4E2y7UeWwQujele1UWMkWCnMWEBrUdsFJCa6aKWg45s7x9hkrOWJ7n3OTyTD4w1
 5a/jdiSA
 YW8jobqL0Z7hO4yDZOxwQVAOI5JZ4CIV8ap/V6h7bsMxa9FbMx1i+GluTU2hB2xVSm8i5iLaCeVGt1fJ0kjriizPHzwALX1tl3Ps61qRe02D5JGk+GjtacggEYwdoYLIZE+npbK814GeuVdKavPoPWccASm28fISZUbbltd6+q0iDhMPrvCwTOnJ67RCTKWduWJY7OPnR5uIMXZbCTqfYfZFAaihFo6Zwb0rOhWMITeslp33oUzMtScEwP51qpNrCygIkrwFY3iFUtjyMv4b0LWzyWV9FkN2AfmdGdXDx0D0rFyMAuv9f5O8H+AWngBryBVaptNDKaWtsh2zfaqBvT+OiYYCbG0aHQu2Ght9+9eXJTxcVeWT6R/ZMU/jHInlmlxl8AcR72+6l501tTu0zFgs9Y5OAMIkQGiu6sTc6EwsnYWMe6tL0XnJy9/K6ai/vZL3fTeM2lViMBDQ3jb9XAf5TJQiT/n9P+wC1TEX4Dg8mfg3ij4V0nF61zEg7VNKVr+0bWdgcEe5ceSWSS7dtbJ8ybpfmhevijt/BiB/0nVYV0YI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

collapse_file() adds the new folio to the LRU before adding it to the
page cache. If SHM_LOCKed, the folio will be added to the unevictable
LRU. A concurrent SHM_UNLOCK walks the page cache to make all folios
evictable again, and can miss the new folio:

    collapse_file()                  SHM_UNLOCK
    ===============                  ==========
    folio_add_lru(new_folio)
      /* unevictable */
                                     shmem_unlock_mapping()
                                       /* misses new_folio */
    xas_store(&xas, new_folio)

Consequently, if SHM_UNLOCK races with a collapse in a SHM_LOCKed SysV
shared memory segment, the new folio can get stranded on the unevictable
LRU.

Let's improve it by adding the new folio to the LRU only after adding it
to the page cache.

There is a more fundamental race that must be sorted out to fix this
completely: check_move_unevictable_folios() skips folios that are not on
the LRU without taking the lruvec lock, while lru_add() checks evictability
before marking the folio as being on the LRU. That affects all folios that
are added to the LRU, and requires a more generic fix.

This has low urgency, as it only strands a folio on the unevictable LRU.
No need to CC stable.

Fixes: a2e17cc2efc7 ("mm/khugepaged: maintain page cache uptodate flag")
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify description and comment ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 708a73f45dd81..c25f732f2bf84 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -2647,7 +2647,6 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 
 	if (is_shmem)
 		folio_mark_dirty(new_folio);
-	folio_add_lru(new_folio);
 
 	/* Join all the small entries into a single multi-index entry. */
 	xas_set_order(&xas, start, HPAGE_PMD_ORDER);
@@ -2655,6 +2654,13 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 	WARN_ON_ONCE(xas_error(&xas));
 	xas_unlock_irq(&xas);
 
+	/*
+	 * If SHM_LOCKed, the folio will be added to the unevictable LRU. Do
+	 * that after adding it to the page cache, so a concurrent SHM_UNLOCK
+	 * reliably finds it to make it evictable again.
+	 */
+	folio_add_lru(new_folio);
+
 	/*
 	 * Remove pte page tables, so we can re-fault the page as huge.  A
 	 * caller that wants the PMD mapped now is told to go and do that.

-- 
2.56.1


