Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25791606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6OODRnl
Received: by kanga.kvack.org (Postfix)
	id 4E5576B05BB; Sun, 29 Nov 2026 05:08:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 495DD6B05BC; Sun, 29 Nov 2026 05:08:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 35D746B05BD; Sun, 29 Nov 2026 05:08:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 105976B05BB
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:08:17 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7BEBE1205D2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:08:16 +0000 (UTC)
X-FDA: 85487731392.30.B91944D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id B0DA68000B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:08:14 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E6OODRnl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795946894;
	b=d+tGHh9aS9Rf5hsv9v3rs+7OuGhRZQpM0YL5KLwTrpe+u6+7+CJEKNp19CPuoi89Op8zos
	PDOIJLV6rlKUYSCuh7Vwt8OPnI/Oh+IsVAiOmCWhxcG9zZOO/frCtQM6sCTs4N/3lsF9Go
	tyjMXHAgD3LBXV3eCuW6J3MfaRthJeI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795946894;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w78osjBxjO/MJxGNbEVhjjmtBmqyuAbpA5Q01c9jMBs=;
	b=Bmib0tFM9vIaJRaEa2F+K9AeC9GXKB2i7rYTSjxOW38tXpgvt5G628S75kwlT8Jgl3IOBc
	W+Qo3thjUhMqaFK1NHM437/SSVs2UI8dY9+P0MhQzIN870DwUgy3yllSFx5TC7h4nBx0af
	7v2CAPX8XNLb9J7PZlc8S1e57kZHrmI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E6OODRnl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3457060D27;
	Sun, 29 Nov 2026 10:08:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2891F00926;
	Sun, 29 Nov 2026 10:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946893;
	bh=w78osjBxjO/MJxGNbEVhjjmtBmqyuAbpA5Q01c9jMBs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=E6OODRnl5hGMYDzSs2/Aeo82XpuorBaJjqwnx2BNnX7xAC/gN850RN1yfkzTuUlfo
	 YmP2HPMQib/p5cTi/R2UFQzKN6qOUBXcX0z6ICtnt2t7B9DA9pepAzN9HvUh61D5fF
	 UfsnqZ2eByYU7IQT4f/FFz3H6QQ1uIZPgMQOgl1kA7TNWITwlCrTzC5eyMAn0Xjsyx
	 xG5SODeuzfSZAYZ1+gOi9Aq/lPyRPHOM7LaZVs3dXq1xHXQxH6vvBw3RGJcjz4Wvmo
	 k5wH+QJNN6RyUNtMfc3txdl/y5i4Sd5UeYYefm/B0ZG+lxH/e7nZtoKRBcSeI2t3tR
	 jDfKP5+aUO9ew==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:35 +0100
Subject: [PATCH 04/32] mm/shmem: fix commit limit bypass with very large
 shmem sizes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-4-f66094116801@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1899; i=david@kernel.org;
 h=from:subject:message-id; bh=4CRTYX5aqebyINZ+d8EqjPtyseW5oPC3V2MdXfkZoBM=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f2pPD2Db4r3hmJjxtMt7GgwM3iafeLFclnnmoZRVJ
 zct6vjc1lHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBETn5g+GcgJ5LJE/V/e+2P
 M+cObdXX5cz/XfsqpsQ7Qa1E1ez8lIOMDP8FYv9N3K/sf7XSc1P6PtNnvQczZssoPpLM9Pt+v7X
 RmR8A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: B0DA68000B
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 44amy51wk98bhxi46mqonshhaajhoz9c
X-HE-Tag: 1795946894-195880
X-HE-Meta: U2FsdGVkX1/nzowhN8q4VKNNhfJl9zXdKZ9UOz+6hJ+G1gIbMxJtIJXsS0p98hOA6RhMwsRAVP2Jxcd4mgMPYEO6QaW1XoSGD/J/hc4+JxO+7N7j1fCNfPkH9O3gcYx11mhxpqRhoiVlbMFBqBwR8+K017Q/Au09weCdlmVlIaFOSg6bLMaVQBoyl4Wlph9DorGPqSW1t+3z/GUo6qXJmgBwSQ6tY6XBd+QK0gsULLIXYu8GWofEmrjAc6t7Xuz/5DSMjCDYkXvOdh6BvASNs+yrNFveW7fRbh8engOqqvUrIARWsS2ujklH5TbJHhcWLoG9eEDK+ZEgE/IvxNoBHcVi6l4Wvh/WG+UoyPJM0cJD5Ll+3G8tFWEi3186wK4h+2TN+nsp1eiQH85YuX2+1ANnxHAudfoJ6W6dVEe2pZn2h9j6pOwiA2wzaxl1Jv8la672zHB1RyNpwJX+jjZhwsJJFiuNKcWfnBuuR5CORWvX11NG2o77Ik4Md35AkOhT9rMyqoNqrkb6NK5R1M3YZ2o6c193sW+Lb/J4JfhaW1Q/TlN4Y6srF/7IOUbgyUmV84R1ouwU9SDLLTvMeVDL8gL3CQSQt3Oa5o3YyLZ2u7CCAGwp78btzJOASUeOihAjCJfyb2d2NtjdIIMr5t5wqzmpkaJvZlQaTFO8A0aevqgO/n97LsvY7m9pAdR3k4hwE7urHG2KqSMlbqh4QRcrbDe0rewmrTpbYILrCgDjsS+F70tuhnsjGjauMR+mkKiqKhymiWNKVS/Fui/l+pht74gtsfmtRBRk33eO5VjdCMAd/P5jjRe0UNs1j7oCPKFrM18ek7RXPyf8gOMoBddyr7d+KXWeqY7WPkC9yEAJOvAwUu1c7M+vhoAp0zbCG8JDx+8ZsiICSJ1BefjsD+57z7IvFGNcTeczY9v+uCv4+12BB423bdHgyeXe8NHsgzAHO74mjmieCklgh6G8aR7
 APt2Frr0
 Q05c+lwik62FrPHc7S73pWSVX99La7mKe0dN8lzZ8n87TEJQ7LfGZok67n4zt3LhQyqn24ZS59SWhFRbMHJy4s2rIb363Oo0OaXykAO8D+UtRo+4ubF0M4QXwOLcEaO967pmc10d7ZtpH9PS41QDu3X2ICnBuzbmg2bcTgcWRUZaluyw+/lBWWeePDHCkSwjkPPByTQ1OXjG6zVPEeqinU0aytPHKLi2jLkQLMIV+DKFBYyY6BqWq6/kkefS3brZ1bfSGCOsBCf/eT2SsNWqK724erU49g2z+mZCUu1QN+upLykJ7GZ20qRJGqUAlfJK2a01K6EbPv63b/1G92OwkHE/ygvZjjfQtD5WCgOSIFMOsJSTGs7TGimJBepOLGWePelrsA3uKd79QGl9Ppq6lz3pXJ3gAZyasAGHJU+P80VsjI8sTXYI6m1VHdK1xHVGnNdKdW53aGZ+ja28D/L+/fnV7MGIM9+/gslCbZB5Le0aGgEC6dJwDROmctGPt/8u7tRTwrT/VjWKsJUON6ZFFaaU/0bW3S0+4TKYC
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
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index ce8f8b5f00ed7..0bdbbdcac4aee 100644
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


