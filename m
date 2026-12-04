Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 850AD606A33A
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oos0QTgF
Received: by kanga.kvack.org (Postfix)
	id 648BC6B05B4; Fri,  4 Dec 2026 07:53:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F9446B05B6; Fri,  4 Dec 2026 07:53:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E8A36B05C7; Fri,  4 Dec 2026 07:53:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1DE776B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:53:52 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A0E32403E0
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:53:51 +0000 (UTC)
X-FDA: 85506292662.05.356A0EE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id BA80F40008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:53:49 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oos0QTgF;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388829;
	b=IrYg4ktrJJals40auifmWERNdtYxwovS9ZCDXfxDPMkjbIUj/4HB+ujgNetgnlqAodiJf7
	ps3o+lpaaVywnSkL9EXH4DYYRYBX3Jzg7nU+6Fqb7yLppCkT0pW9+aP1/HZmG60zV2pTdM
	5qXChD/KrnLoWiz2V0TgxdONF7fM0Hs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388829;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=njV7T8HBFyiA43Q+21GXydbu2dny9gs8tAc4ITjEC/0=;
	b=CAhSPVjm5gKFj2fV29IRl9iO3N5SI/Mq+rqdmjhHlxSvi4Ht4UY924sNoYO6TCIo5j6ikH
	vGTWht4a8wX5SDXokQsEtYPQ25eRkY5G9NSq5Y8Kr3/5Crtcg4tT1fwog1bGaWd3eaEAnx
	Xd8HFGVMTPw61FXwL9s1lW7RuFCVbfA=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oos0QTgF;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 13BD444EC7;
	Fri,  4 Dec 2026 12:53:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73FE1F00A08;
	Fri,  4 Dec 2026 12:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388828;
	bh=njV7T8HBFyiA43Q+21GXydbu2dny9gs8tAc4ITjEC/0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oos0QTgF69XAhwyjJa/wlR9kjgMJ8iO40f5mtx9ObgZ641GlCC4wfTAqZJ3UU61iq
	 MrIBJ/QNcyLpC5Tali++B/tWfiZsuePyi3Fd5tG9Mf6xrurSJdV1IoJaUQWQLBevFf
	 q50pucsr+kjLgh8+h7fn9ODenGP3dN0pBJNRhGSS7As6t7kY+ZEObvuzjoH/Fo7PoC
	 tMX/CT2MVVeymxHydiGejnzQtDiRV+/B5h9LKzK/qVpIDd2KJHAlyAoUN6VWMHBLHj
	 cbHpUgagFku+uWLcLIcCff769oWsE1adm1qTLi5ff0isjL+yZaofIKks7Z6ZAoEhNp
	 zwj1b3olZvemA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:02 +0100
Subject: [PATCH v2 11/31] mm/khugepaged: store new folio before adding it
 to LRU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-11-9aad65727632@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2809; i=david@kernel.org;
 h=from:subject:message-id; bh=skp0GcgSGxJle9G8EBapdzX+hrgqDmQmyk2aEt9Zgps=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv0/Pu/AuZV/9kjd1ptz/LblT4X6oNwl3p4HNoTI3
 pzHvK1qcUcpC4MYB4OsmCJLUPB9g5cv19VWu/Exw8xhZQIZwsDFKQATeZPM8N/lxyXBuQLW4lvV
 t6+6FhlQltr385yP7NlfpZ9vrKjao/WYkeFyevK9pKcpzbFlZgl53tPMnY/Zps6Tu5rxaLqNhuE
 WVT4A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BA80F40008
X-Rspam-User:
X-Stat-Signature: 7bjygkqp5h9y3gji9zb9kiodjru7pdtx
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796388829-98694
X-HE-Meta: U2FsdGVkX18R1ahWHZHx0DqWTyTqsTsx5qiIhcipry6HBoRl3KtHpV5ql1ZqyDDppIaAiArgY/qTIj3mLIXgaQisRWbxent6PF6w4rAohXYOU8aGUOMryxdsourFI5UrUUHDIvzRIXDiUkcDI6Qi/KJ/DEb80bNk7uifT4Z+wdJQEQ9FBwjNthNLXIivnhyNh41ru8718WwEPJDfLyvh8cOkrnvYIu7eg5WAkvniiJzUYEhXvaFR+JdjDnjnpZURnI16qrJOpWVvZp+/Aag0hnvLtqxLpUFlqaxiQ1bPEcLj8WGLzDc5lPP90kNVFlZgDCPkVaHcOTT1DkkT50eOoc4IUu7tP/eTZ6ybyxZlc9SLpimvhC1VmRkoF4zEvWCdbSlc9ZKqRsftjBhVukxKRw8XyE9l1bPyvh/LiH6l/r1TYw1rt81+2q8OvMOBm0HQRPRZ6E2iVNPqa/J30UKuEWcVvUVkKarUT3lVwxbogbNopeptbfeMk6fRCLHM9FBlhIMFgWWCg47YN4f+VcUZegMNW/48JAuk8QqwAydZ/txBY+0Leke7CdFTQy6P8Tj1T9YflKRozSk9BsRA3Y4/PjJE3P/FzlqRscmFx4STM5NCy8IuX6Jh0Jf7+r315A38e259UAiTa6/uLjg8lu/6lEJm8aFr1cy7N9x905bz+z1BEgHq3JI75XFmfP9mGMaLOy6GJmn+iVfZZjSBQNmu/F18xatpV6iIyyxLhHrlEwcOZ/EamAF7/PKYNsPAkNQw8I9RDAKOZtDiozIC3hpM+AyE+xtUdDjbWTmkbxY61FH8Rwft01HJJIYv//nmQI8QpVTKtsFGea7V6lAuGyvKT7Rr9RlKjTpN2V5ptVHVjsaakUcrLZykwMkyP2aAd3u/5JZtfmXDNzHOk0ChefFQKGwinVYjrAVon7vrMqvY4W/dCPHsMRRK1ebM3G4PyegxQv29ouSIaom9x/hDv5K
 8ne+50dg
 uPe8sKX6HBIeBDjWqn+6j8RkZxAOgnP/jwlULdgO4ni91xvARkdjcC1HVM8C9WpJ4tme+o4JeXdy/bWl5YEukEKsMuHGcx5lD648OYK1YR/FqzIDKVH2ZyLQ5HRqfuUHQgnOUMLwmDMfgKMBEwFcyV9hVMdVMdK9UHNPQGbWRv4ejJAGHKma5DKmbbk9xGTuBDapiV9aYOZzYMB2CydeDBOF1KNnvwufLnEkhlyXDrMX9OcjoO/ySx/qXa0jUeyDGBuu6tA+55jg8tt1D017hHG7g6jrEAifCdrSTt2dMm3P2rgkRpwe1pZQ8y5VgPizYeJMMIrt9onJrwtjHjOA/BwYlsxlxQ/Yrx06Kcw0TYXT8/zf9rXD2GuCugGc1PrS1uvoSdXTGE453VhfeRRFT9fOUwkEZ2V98RQXpKKRdTls0I+WsohiaU29MpIycBwuXVtudiUHbPOhTmZgLgaUCafbqOE/8ZpzNfwqVjl8U68hAN3zaoQQJJlS9nIIObbt6He6JVnZjX5n3fegJM84409m8tPE3cqZqmNgms5qY2uZM6rMxM7jIaeQK14/cxvU9OBMPxZVgbA4kp0omeTVdQZpm5whhvtIoc54LcOjqjoPFESbfbhMnCjUbX5Uei8YSvKHzYJRSx0EWnyssbRZmdaa/xUyunCUJtx8Qa31XqZ32Ccw=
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
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 2e8e5b94ce8fc..a2d13d989a558 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -2648,7 +2648,6 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 
 	if (is_shmem)
 		folio_mark_dirty(new_folio);
-	folio_add_lru(new_folio);
 
 	/* Join all the small entries into a single multi-index entry. */
 	xas_set_order(&xas, start, HPAGE_PMD_ORDER);
@@ -2656,6 +2655,13 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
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


