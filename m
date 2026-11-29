Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 543AD606A680
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBE1j1tU
Received: by kanga.kvack.org (Postfix)
	id 2276B6B05BE; Sun, 29 Nov 2026 05:08:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D7AD6B05BF; Sun, 29 Nov 2026 05:08:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09F0F6B05C0; Sun, 29 Nov 2026 05:08:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D8D916B05BE
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:08:55 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B436B14012A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:08:54 +0000 (UTC)
X-FDA: 85487732988.23.5FD27D0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id EF1B6C0003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:08:52 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NBE1j1tU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795946933;
	b=sSGlmzhBSqLp7rQQNVob9oGVSYQosW0TTkG0oWnaN99jx7mIizwruw3dlWJo5pHVZ05Oz/
	t2fNaj8ArX83lTmTErDv5ZMGDwP7N6X2NEx0IlE6a7ONEzgdbFpzZ5J+jK6xpk5unnFBg9
	CKv/todpyRSvSHDsfIFPvkwXutt9q94=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795946933;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qvLSv1NTXAFggz4j8PHXZYEt8BBQNjDaYkDx4EeSutQ=;
	b=y4bFraYcfInpS5V+VsQXcSWCb5pNhTObp9wGdqwfLGt5gvEFbwY8aAIbHLVcIC2/IaB9Km
	A/539YDjw4LYqSUbD+oo+52+4HjKOfpndsIxkbxUh5Zu9i7rWpOaTR+aBUwaYrrr3F+BDg
	C1g0i6yerXW99bFIC3FNczQuOP4ZjhI=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NBE1j1tU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9EDAB60F36;
	Sun, 29 Nov 2026 10:08:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF04D1F0089B;
	Sun, 29 Nov 2026 10:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946932;
	bh=qvLSv1NTXAFggz4j8PHXZYEt8BBQNjDaYkDx4EeSutQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NBE1j1tUhNEqvS2eTeXS7lIgAmnLgJx49HaQS+yeZGzP9fgTzvlJk/HHOcVLU40a6
	 sCpnJpJPzZVWjg8ar/eWo9uKw0NnWdYo3aEreAtzznxyuh7YipZAgZd+K8dKzpHXuk
	 givTOhvySKV8Z1Ab0Qp4mY2LlctwChY6gkTfxsjrkizUe3ICHPFwAUSXuTngZfjlC6
	 eslNr8ceP7pVceJLfMX3zYiy/N4F8FTmOPPdgZJHlly2WYGeaunN/8Uz8nJ+kCEjN8
	 z7E3l4USJ+/sUrTN18/VQ5Ce+4SyYf1bhG3cV4v/aWA/jxWjlUHTm11loPlLW/xeC2
	 0W2CPncxPQwoQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:37 +0100
Subject: [PATCH 06/32] mm/shmem: seal the size of SysV and shared anon
 files
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-6-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4530; i=david@kernel.org;
 h=from:subject:message-id; bh=OhqsDAGNlc8d7N/FtP/ProE+CMbrtMbuBWdWCnf9ZRI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f2qv79A+yPqxJeTfjihZdxbDrbdOPfnV9Jjh78+tX
 fmSs2YWd5SyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjARIwOG/6kbZnqt9PJX9Us8
 e2RfXMgjxemRjEFSMdI7rv9ZcFfzwk9GhqkV3Ed/5X19qG7sUX58za+yN68eTQvj89mjI3O+Pzy
 Ymw0A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: EF1B6C0003
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: f1jtctroputsobic4d73wb7zkac68fjs
X-HE-Tag: 1795946932-565961
X-HE-Meta: U2FsdGVkX18UTyqJhn1ZW42Hkotk6ATtAzVFjMx/WqPWX2sqywq/CxgMzqjX2WfZ0M6mmKx7fYLtXTz2Gl8AzTPGi/DJHARrkFqcTunV/iaJTo/e1dZ6ZXzIOsaJ0hTofWxQE3tvjm2GgamRojWdFJN27soRtJN911U697DoGMTdY7p8WqvwKxIQYOqAXZFE7Mreo//mHLknn2PvczSINBqJJ73ACqFwXsek7iHsgvwV8iIhYIHlMOy8fIiRHAdqc5Fv6jWNBbOd5MCd/pM0QDz0KYrVp0i32fpKbaWpE0s/wV5VMG9qcvPe7buCIuEGQtPgxZF1S79AR1xFof4wb5iuH5SNCgnnabuK71I0vxOd9xVXvEWmSgyAeUB0wBi15Fp46wNUb1mN4Z5iH7vAXxeqmYjcnz9lSHNPnDC/BmICPingX+I8V0Dnb1VTm5JssmJXqMndszCDFE2htdjoFdn9M7bs3fcK68GOZyDD+cEhNkDUPghfLYpqegUHZMUNKK+n3FjoA84XvNEF/qC04E7sadDvhkpItoRi2OD1388idWeQFu3ML+qqbpPGbfz68Q5hqrh9zpa+/+RckoSGo7rT5S7ZHKM3PUyIqXdI96V9ix8BoPZF+R7DKxlZE/blmEckQcpVeHv33q7al3GSVOwfDd3/V8IgUvYxo8QA4zLs+tFNtahQM0YTmjPahfOleUO4Fenq5RObF7h54wsUNm4xgGiIfUt5BaxxJsz4DQK4pwKg0Z/0y+v5+v+ZPV18MCq30UiXtNgKrzozC1H93ssczO44H2MWwojRN+87CuX161JbvuZW3q3zBGnOYNh++ZU7pJbOrDb4lX3FMw3Iodt4nZ51bie5JxaukNr0lsIenpxM9Ybnq7QQSyu1jz4WRS4yLh7Xd/y/XPii2r15dSc6rBwXnFMeaQC/4R0U+hKayuqYnPom6CcK47Him8gINfsEtf6vJ3IuA8gO4Hr
 xo2rM9Ud
 RdEMACX68IqahEET3sNYM5WlJS5VM4f/wDAD0GNNsNR+0eJUld9tUeyHs7iS0kNVINZlwWqLpz00L3j3qZXDVOa5HsoxY8eLm8/kfRYTPXwM3V11EdwwXOStgs7Eu/VQ/QTg94IzW/mnhxp5s0dn0r3cSfIscJY/UZvOx+PotG/GMUWkokOLTSJN2ZfiyXJOp4MzHfMReWMNgrTslxZj+Emt0djJmGmqeCs3jSAT8nYspFRdDZuCPc+Wd7wYkofGautp0cifgFhS3bksfdwD3IpQ43PnpNfJ+khitj7kUDIPcPETZ5UaxQeuyq4zMhZ1MhIxBmXr3KDocNRg2Homc9E/z10kWpYDZZonI6+fucYu/9eBvVyI8hASvQNloI8zSdUXjDZyndIHfjMh8Fw/MqiELh9asarYYTbBEcucMVoAFBqdGfzZ/DwoioCGTg5oWgBy9qob1NuurSF3/3WbHhMorFGi7H8qj8/YSHWoG4LkCLSW+bps7WokZGgUapuCQmq0LsXnex1A2WRrdHvRq9nbmJjMLDcxaWxufcaKMO4ZEItGdYpO2wht7ZRDYpTMRhkwakJzCZpULI+M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A process can resize the underlying shmem file of a SysV shm segment or of
a shared anonymous mapping through /proc/<pid>/map_files.

We account these files by their size when creating them and unaccount
them by their size when destroying them, so resizing them can underflow
vm_committed_as and the RLIMIT_MEMLOCK count of SHM_LOCK, and add pages
that are charged to neither.

Consequently, an underflowed vm_committed_as lets the whole system commit
memory beyond the limit of vm.overcommit_memory=2, and the RLIMIT_MEMLOCK
underflow triggers a WARN_ON_ONCE().

Since commit 77142517990f ("shmem: update memory reservation on truncate")
we adjust the commit charge on truncation, but not when writing or
fallocating beyond EOF, and we never adjust the RLIMIT_MEMLOCK count.

Let's fix it by sealing these files against growing and shrinking when
creating them instead, similar to what is being done for SysV segments on
hugetlbfs [1].

Truncating such files and writing or fallocating to them beyond EOF will
now fail with EPERM, and F_GET_SEALS will now report these two seals.
As udmabuf requires F_SEAL_SHRINK, it will now accept these files, which
shouldn't matter, as obtaining an fd for them requires
CAP_CHECKPOINT_RESTORE.

It's highly unlikely that any user would rely on this: e.g., CRIU only
maps and reads these files through /proc/<pid>/map_files, and only
resizes memfds. A search didn't reveal any other relevant cases.

This has low urgency, as it requires CAP_CHECKPOINT_RESTORE.

[1] https://lore.kernel.org/all/20261125-hugetlb_fixes_2-v1-17-db27fd2f71a8@kernel.org/

Fixes: 640708a2cff7 ("procfs: introduce the /proc/<pid>/map_files/ directory")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/linux/shmem_fs.h | 11 +++++++++++
 ipc/shm.c                |  2 ++
 mm/shmem.c               |  6 +++++-
 3 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/include/linux/shmem_fs.h b/include/linux/shmem_fs.h
index f89b4b1511332..9dc9956852dac 100644
--- a/include/linux/shmem_fs.h
+++ b/include/linux/shmem_fs.h
@@ -3,6 +3,7 @@
 #define __SHMEM_FS_H
 
 #include <linux/file.h>
+#include <linux/fcntl.h>
 #include <linux/swap.h>
 #include <linux/mempolicy.h>
 #include <linux/pagemap.h>
@@ -119,6 +120,11 @@ extern int shmem_lock(struct file *file, int lock, struct ucounts *ucounts);
 #ifdef CONFIG_SHMEM
 bool shmem_file(struct file *file);
 bool shmem_mapping(const struct address_space *mapping);
+
+static inline void shmem_seal_file_size(struct file *file)
+{
+	SHMEM_I(file_inode(file))->seals |= F_SEAL_GROW | F_SEAL_SHRINK;
+}
 #else
 static inline bool shmem_file(struct file *file)
 {
@@ -129,7 +135,12 @@ static inline bool shmem_mapping(const struct address_space *mapping)
 {
 	return false;
 }
+
+static inline void shmem_seal_file_size(struct file *file)
+{
+}
 #endif /* CONFIG_SHMEM */
+
 void shmem_unlock_mapping(struct address_space *mapping);
 struct page *shmem_read_mapping_page_gfp(struct address_space *mapping,
 					pgoff_t index, gfp_t gfp_mask);
diff --git a/ipc/shm.c b/ipc/shm.c
index 83ac223352ba5..d868d1daa45d9 100644
--- a/ipc/shm.c
+++ b/ipc/shm.c
@@ -762,6 +762,8 @@ static int newseg(struct ipc_namespace *ns, struct ipc_params *params)
 		if  (has_no_reserve && sysctl_overcommit_memory != OVERCOMMIT_NEVER)
 			vma_flags_set(&acctflag, VMA_NORESERVE_BIT);
 		file = shmem_kernel_file_setup(name, size, acctflag);
+		if (!IS_ERR(file))
+			shmem_seal_file_size(file);
 	}
 	error = PTR_ERR(file);
 	if (IS_ERR(file))
diff --git a/mm/shmem.c b/mm/shmem.c
index eb224ee26c685..feae93e05b27b 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -6288,6 +6288,7 @@ static struct file *__shmem_zero_setup(unsigned long start, unsigned long end,
 		vma_flags_t flags)
 {
 	loff_t size = end - start;
+	struct file *file;
 
 	/*
 	 * Cloning a new file under mmap_lock leads to a lock ordering conflict
@@ -6295,7 +6296,10 @@ static struct file *__shmem_zero_setup(unsigned long start, unsigned long end,
 	 * accessible to the user through its mapping, use S_PRIVATE flag to
 	 * bypass file security, in the same way as shmem_kernel_file_setup().
 	 */
-	return shmem_kernel_file_setup("dev/zero", size, flags);
+	file = shmem_kernel_file_setup("dev/zero", size, flags);
+	if (!IS_ERR(file))
+		shmem_seal_file_size(file);
+	return file;
 }
 
 /**

-- 
2.56.1


