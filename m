Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4DE53606A329
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGdeC9U8
Received: by kanga.kvack.org (Postfix)
	id 5FC4E6B05B0; Sun, 29 Nov 2026 05:11:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5AD9B6B05B8; Sun, 29 Nov 2026 05:11:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49BC26B05C7; Sun, 29 Nov 2026 05:11:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2922B6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:11:10 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5C76D1205C7
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:11:08 +0000 (UTC)
X-FDA: 85487738616.17.D129F18
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 9BD4420007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:11:06 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZGdeC9U8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947066;
	b=APrGoUPjf+c/WpVRvb2hTrncgtSjPckDeSgScN+Lc7I07Z/FEUdqutTzDEPACzg0fSWxeO
	W+OTStL7z7XUH6quz7fThDKkMT1o+6hB4+OWTSj6yWJW2p49VsUN4gDDxhZpWqw7hOsSK3
	kAZMr9C2Qq3/h4WrBOKwA+e8g4GpaD4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947066;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wh87nwZkwpJcj4KDbv6vc5kzXHHIsX1M2GsogV+KzEA=;
	b=2ltMIcmYtV0WN4rQslzoGA2ztAEFj+a35ANmsSKhHOnFZN8OS/ng8pQlMGNmlQzNDZ/xLs
	lOH8TzZXgPulf6Z9nKhOnotuWXS2FSktIXwYwbKamEFfQ8TYxT0iDTjHo3WEowdPKolCFE
	mjj8od2dDzWkN/kv7D3drgN/6+mZVSw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZGdeC9U8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C00E6129D;
	Sun, 29 Nov 2026 10:11:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8403D1F000C1;
	Sun, 29 Nov 2026 10:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947065;
	bh=Wh87nwZkwpJcj4KDbv6vc5kzXHHIsX1M2GsogV+KzEA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZGdeC9U8Nfm6StKwNUzD1745DeFeTC3QPpVovl6BNJilSaClPXdr036sTmgt8CWsu
	 RzJtD3BjPgLoxDymznpKKEQcxSkEAJ0DjpUBJknQSjaSFteXs2in2g2x/hfPEdM+X0
	 6WPpmUu5ELM8ezPXNY4xZ2sETQg3k54hPmM+9iNSLQwuMVgIOnpQAEGM5N2zQoFDRV
	 hiFj8NIcrxvf1Zr9BWSfz2ru3aY9LPDIRYIiuifNo4GFSRPZzr8YMMrVCD0yTA3EJu
	 0zNuTwdJpocgNq0E63AJoDjKWLsiGjgxQtUaKNjL46poJsa7gQGJlM6KxDFZXPwtXo
	 690J+r4qTzawA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:44 +0100
Subject: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal signal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1389; i=david@kernel.org;
 h=from:subject:message-id; bh=j81L+An2B8yd139ANTOr7uFvofZ1EiTyQviJux/soCM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+pYHp9QddJ5+hQTjYYyZ5kEf6MPD9TVkrok6kSm3
 FW3My/vKGVhEONgkBVTZAkKvm/w8uW62mo3PmaYOaxMIEMYuDgFYCKlfxkZzv++9/aRdtcHp8Kq
 QoHXQm15BotK5u24zmGqx6V060/LDIbfLJrzhM8ucLtppsixsObF6n1525YdOm8aIeIX3Jcc3WL
 ODQA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 9BD4420007
X-Stat-Signature: dqmns9d9s5t4iw9zfy34k4mwxpapbrd4
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795947066-767165
X-HE-Meta: U2FsdGVkX1/HTuX0EJ3iksdrXWXDxM1is93UF8o3dH2XqWO1L9+xRrGr4wy40fqzSczIIEJua9L62uUqDJQE+5D8zi+wO41R7DDJNmY3EZdnBjUQehIt39NVU6m614BsZJZD6Vwg3ZVuoM52GEUeJx0yeXR4iYPP5GloUG/AbWCWCOKoEpLexzUsaeN0PD6Kt8/4wCbIcvBaSpUKhjABoYZDCN3EyL6aFhAGY3EG6F6yUEtO/xj+ZMoK7A+zhIpKMUWkrvcZDRcwwpifufCZlZXOWfkOrmTndGBJTJyczXS9qkHimrhdy7OIdMVwMHaiG1Iyr0Jumocm0ie9aPQUvt9AzF8QeuyuwStgHL+8txf18K5VFYBaZNut8nRfLt0pXoe+0M6cYWixSy2A3iYY5QuQbrKU2+f3WYxfT49eKlbL9l77RNGU0sEZ336a4GGn4OTYGL+u/GXSSw+TY+QcDUGPOMFLR1kb29+WesHIzEMFX74lQ4GsqWQCkdZc4GmeohQnoNELK4FolUKWte8xHdDsTKqpmtggCvdmUMgK9y86jCCtjvpIuY2l/AAN0UWMQOBkDlpzNDyQLoWae+PBqinF0ZmmeqWKFjeqclaS1IpFHOzdRHEJpHvLv0YrIWW7YXwvy53+gVXJJNdVUY9ZzZnt9tivh8GHUoEft49NCz5TI0jnT56mRwR6csDsC/f/KjKuQD3TN89k56zWGZZXEhUnBvvytHviQR/Ezuj7JF963uf2HSDv/w2MgQz+YNYB+ka06B4jSu0UtelLxVXb+ds0IOCqBYVDwpImTZUudo/Kw9hHMVj+ppE2bmlTO9Aedh1hgXoLk/6lwcrrosvBLhUTl+ZCIiMahqV7vbHiI6beUUf3Q6giYv7NRwItM1BTgzfUlb8Vk2iG4DTFp1jZHOVulL2iyS6QBtTUe5Tm1hg9ToSiweqjbjYQqvSgYJwfXu0FmtZv/R+5m5OtCqT
 5LsWpv9o
 Q3Jy9j8/B5w/TTIpQMeOWPhTGpz8k1gcRsDDdlHR+uHzkyDe4KtJMt5z0/GKtyyhaCn3nGowhTYSHP2Ty/hPfMKzeE6F6s1NBGgM8ok94Z6NfGvuIBK2o8f7utOeMwwyopLiG67RqVr4VfwR7w2ZBSVi/MVIrOWWD7SF7Z4IWdIyYXZoQsnMZhuHPlDFdojKI+31WarO3KdyKTSiVencsqkF4eCiZAOtq5FFb0y7P9VxeoFx+aB/w4rMtzskZNsHVJ4I5aZ+/CApQyfDn2tcNuTQ4B3KK1LHuWGt/lsxH/RtKAcX/Wg+Jb/gANmbg5dHZnmpTGBuZxoO0KEJCNX6lkhGd+Zx9O9SxOM9TWCLfZJxeKMFNWqpxtPZLd0ZJfM7IF6W2rWr+EDu98OCfeBIuWsblIxp5S1cSDDD+eHvWJTT+JCqg0PKPX6AX7LmiijVK5JXAvqK3rD7hrAfwhkYyR9fq0M2NHifwsTa5ax+INPRuRW2kn563AF00Q7MstxjVt2/M5+rTGlHyVEo2lYdDHY2n8A2aL3Fej/VO9lbitHO+yuBRVdoD+q3oOtf/jP7KYXQ5dsDw9j6kO4mWovkeLnzb5A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
the rest of the range. Consequently, the exit of the task can be delayed
for a while for a large range.

Let's fix it by checking for a fatal signal before each PMD, simply
breaking out of the loop. User space will never see the return value,
so no need to return -EINTR.

This has low urgency, as it only delays the exit of the task. No need to
CC stable.

Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 091e4136ba037..0495fb1a9e31c 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -4,6 +4,7 @@
 #include <linux/mm.h>
 #include <linux/sched.h>
 #include <linux/sched/mm.h>
+#include <linux/sched/signal.h>
 #include <linux/mmu_notifier.h>
 #include <linux/rmap.h>
 #include <linux/swap.h>
@@ -3372,6 +3373,9 @@ int madvise_collapse(struct vm_area_struct *vma, unsigned long start,
 	for (addr = hstart; addr < hend; addr += HPAGE_PMD_SIZE) {
 		enum scan_result result = SCAN_FAIL;
 
+		if (fatal_signal_pending(current))
+			break;
+
 		if (mmap_unlocked) {
 			cond_resched();
 			mmap_read_lock(mm);

-- 
2.56.1


