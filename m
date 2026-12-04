Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8468606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lv/LcSRH
Received: by kanga.kvack.org (Postfix)
	id 13C566B05B1; Fri,  4 Dec 2026 07:51:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0EC136B05B7; Fri,  4 Dec 2026 07:51:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF6496B05BE; Fri,  4 Dec 2026 07:51:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CA6D16B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:51:43 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 587B11203C2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:51:43 +0000 (UTC)
X-FDA: 85506287286.22.683543D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 8A9962000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:51:41 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Lv/LcSRH";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388701;
	b=du7QR9XjpVUD+we9diNohJRus31ZYwXk9gI8cAgAhzD4DqTI4OlO0GQALxM+6eOTGuBAKN
	QaayNFeOApd1i01+QhcbL99keCRMXhIIAgF9seSs4tA01ad/Sfljt+41VqrCA2mvIj6tX9
	XYET4o17lYMDf1MMY0gghZelLuO1t38=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388701;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iVJt/gkd8X30KZFhrovRIW4AG41uSiV/5i3PvKbLhxg=;
	b=HgKm6fqbiaTF/zQJJJnimSId7cvAVZYpKd9aR/rNXZeY/xfVSvmA+wIma3tHxnyZb9uW/1
	NG7AbRk4Mrwsx2HE+YOZh3PceAbLSxN2B/4Dkg3zz9pUCYyWrYny9Ra6IUflIkAX0uswxt
	qx6JrZxN5ZYbshrCS34h15PSmY+eKg4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Lv/LcSRH";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AF8BE4080C;
	Fri,  4 Dec 2026 12:51:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34B051F00931;
	Fri,  4 Dec 2026 12:51:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388700;
	bh=iVJt/gkd8X30KZFhrovRIW4AG41uSiV/5i3PvKbLhxg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Lv/LcSRHzO1iHFG3h+io8rsjvgLqUKmWgR9XO1rO/JxV8N7cbHODQkqvAbHufbOp3
	 7FRtiO0fI4pB/xRW0AA/NmBZv4q0FVifEWFHS7UiJ9hQh6h3tX1CpiT0jfqNe2iily
	 Xm2faQYT/ZlqpT0Y2c1aHJ56m3lnSTGlR97d73MvFI3E5x1J4DIjGA49MSaZ9IKBtm
	 6KZmrYu09ySp7LhZ7dULxuY6xd6riAHjPjy5pIzGx2hOxA8iPz9ysig3+8BNYC7V6J
	 JCJBzcBp007R5VXmzba640H/o/A+1+KMf61s2DAw50yjFbvr2yLfmDBRzNCyyQgAqn
	 yVgMIebZxcxhw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:49:55 +0100
Subject: [PATCH v2 04/31] mm/shmem: fix commit limit bypass with very large
 shmem sizes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-4-9aad65727632@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2065; i=david@kernel.org;
 h=from:subject:message-id; bh=fe37e27evJejepHQgvl2+uuUehegpi8yVZYw+BmDZaA=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv3jdDnipfXYJcuYY6Iho8njG/FNQpXbozN9Zepbl
 HuvZ/ztKGVhEONgkBVTZAkKvm/w8uW62mo3PmaYOaxMIEMYuDgFYCLB/owMXx33hQs/il9WGc7D
 bKwzbd+JA88mLlRgiGl55vMoafP/LQx/pdxX7F131yNixRLzd387p949OS/zo+Qvm8Tq/FN7pgt
 oMwMA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Queue-Id: 8A9962000A
X-Stat-Signature: mmfg8sugm9xw9cps8k51tceowpd1a8n7
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796388701-214386
X-HE-Meta: U2FsdGVkX19r7r2nWnnVEwb1kI5Lf9W0y5zdIW9xQxjZpAVh9rVIEx+ZRehERWo1RX/reae625xSAv+OEdHJR/PNHJeckMlx2WxsIpN4XP0/Ms7/cl5RlpueOE+i/Q0ldJU3h8CfHbt2nplOK/33djZVRlAj0Md48sh53GHFVWwzo79/R8PeTspHr2W1cU9Kv20uFkCqhLEqkpqoJd4SZhP+T9iLX/lRMb9PJguGBdwa9WH5G7bu9skhjFetJO1nV90ufwOHXhkf3AfnO8XzdzTBWOBj4W1Pl9S+mf+41xAsAb89D8vwzgLJioH7jTTZFOUCSa5GvWN8GH4ahyRfU7eaQkDXFhIQ81cPn/kwD2+EY1pcHeZNRbHn7ZPiWWYXwv3EazytBsBnYAWEZcT2VJ+ZJGiMFDQwbq0C8CYWHVFpGHmo5yXIpgQWDqfI51Qdhe8AWcE1jKv29yTPILgCbHpQTpI1jWnQBg7THm+dChwoPkSCVZzawmmWkKL6lLqZSwE9jBiLOf/JO63gGOBGsHQPwB+PrhgvgW0RVn1jqWi7oQMtn+B9EEE3W9cECycuAsrt3UUVwYkFBW6w639OzaFwlQRvpYZUhRrXSl3bE9yx3YqfGfnyGAGz3EHiZN0E0KYs1i4LwoMUUOhOwGdapf7S6fDe9rV4kiZOnMe4gYuVaPo1HUXkJcoZw8yiMztZAT3g63ZzyC1c3cmRYkvNO+01CvxX5dL9fNxAf6g3vL4Ry5am76vP35orRlJ2ZQgSot9xFd8jR08GSSUVBauXDQwjvPNVfI1ut1AEg8KzK3+blWi4myjVVrNuY3EszWXk4Bgz58AFtT6kUOtGfcDYd98xcEh+GPE+BEKjbVpTBpr91Qy/ztmlqChUAMY4df0obk0flG+ioDAW6hDIoasAJm64Y9LTdJYkKF10dvz65TrwePjX58IUFy8bk77r/qxU/rBTyURqtGVn5mBjdy4
 J9mM9YUG
 BDUdQz088+WqJRTknYWFY8gAPDcf1Tx/QMCBYPpiCUjaqh1IO2U5i6HCX7u2TcVX5dLm4Cdtatp7+m8+NnpOTHY/HTKzLTLwK2MSCSLvBbrTCyRMDgYUqNcGpN/uj5NLqODCP1nBWt0wGsUMX1A2G96OVB5stG4yxgEXgpIWGSYYRROeUSudlkOwTcMIkWQkfycmr6b7YJij0jFa777o6ZHeFTy/7Z69ZT4FuE1eaJFSbcuj+04q3SN5o98AGkonPiq8Vc8iiLN5HkckkI6idJHf0XRR79yKiQnlTnB/2WWVJTrP4BZBY05ImH1HKMzqo8iQ3WX2l5z0vshEQAOQbmXUvfEfhkODGCpA4HRW5GqKFcZXpj1qX3gZOW1qtmZsrxqjsu7+ctnRZNYZiyOmus6454tHmIozA0+Gkuo5YjbDUCgFGkGOyia9+SkgmYrhNtVpXlpkr/kafB5FtsA8ZRoGAj9rFguWVYFQuvRva6uUKoIEYN90Rp1gXtXAN/SEdVgfAIqU8tMdcdrKPrDWcR/QdhRz0o4XJgr7OG8K5RhP6jTzlOlUGs3IIx33iYWvLS1spYeVGpKLfMnBHR4BawX15yOIEORcsThc9UWVdf3ve+gnIvJ7njPEz1g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VM_ACCT() uses PAGE_ALIGN() on a loff_t, a signed type, which overflows
for sizes in the last page up to LLONG_MAX (MAX_LFS_FILESIZE on 64-bit).

With the default shmmax and shmall, userspace can trigger this through
shmget(IPC_PRIVATE, LLONG_MAX, IPC_CREAT).

Consequently, the resulting negative count makes __vm_enough_memory()
succeed and lowers vm_committed_as such that it will go negative. This
effectively disables the commit limit with vm.overcommit_memory = 2 for
as long as the shmem file exists.

Let's fix it by avoiding PAGE_ALIGN() and just using DIV_ROUND_UP_POW2(),
which cannot overflow. We now reject such problematic sizes with ENOMEM,
like any other size above the limit.

On 32-bit, VM_ACCT() can still return numbers that don't fit into
the long that __vm_enough_memory() consumes. However, only ftruncate()
to 8 TiB or more, through an fd obtained via /proc/$PID/map_files for a
shared anonymous mapping, can trigger that, which requires CAP_SYS_ADMIN
or CAP_CHECKPOINT_RESTORE. So we'll leave that alone for now.

This has low urgency, as it only affects systems with
vm.overcommit_memory = 2.

Fixes: 09cbfeaf1a5a ("mm, fs: get rid of PAGE_CACHE_* and page_cache_{get,release} macros")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 7dfef65cfdbc4..58b337efe7b02 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -88,7 +88,7 @@ static struct vfsmount *shm_mnt __ro_after_init;
 
 #include "internal.h"
 
-#define VM_ACCT(size)    (PAGE_ALIGN(size) >> PAGE_SHIFT)
+#define VM_ACCT(size)    DIV_ROUND_UP_POW2(size, PAGE_SIZE)
 
 /* Pretend that each entry is of this size in directory's i_size */
 #define BOGO_DIRENT_SIZE 20

-- 
2.56.1


