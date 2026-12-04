Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C81D4606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWhXuIE1
Received: by kanga.kvack.org (Postfix)
	id E35D96B05BF; Fri,  4 Dec 2026 07:52:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE5B96B05C0; Fri,  4 Dec 2026 07:52:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD4B16B05C1; Fri,  4 Dec 2026 07:52:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 58E816B05BF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:52:19 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F0C4B1A03A0
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:52:18 +0000 (UTC)
X-FDA: 85506288756.10.E5B29C1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 2E7C04000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:52:17 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aWhXuIE1;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388737;
	b=jcUWen4PDp/mzLfmGnbhxvLIffjlJHZ0NxR7oKL02cNquWaBdkEQkpamYI7udhzF1SRhNi
	TqF3OmZJLqzn5s8H0L/OhJ3/s1+NPea+nEyv6QNm5YdzhDlHD78IUY44jOF2YJZ5e8+eG+
	XfzPYY7GXbu543403G50PK4CFRDDCQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388737;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tlNSNCCbgom+VUF3icEaPcMn7xuoANhCGHcVu65sXZ0=;
	b=Pbsn+pAHyAwZYkL5V2Eh4zVyOBVu8QwiRVvLcglvW0Lk+ckUrZsTQHMWDzdKddBC7eJrDW
	xKohebNaO6ioFeKr+g4LgODldLdSWfpkfQtjI2opu0KbmbIyhFbjqYqHgVkhh1qoW5zae0
	WtU0ITzTdhE407mZukkG/s1VDrldJu8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aWhXuIE1;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A265463291;
	Fri,  4 Dec 2026 12:52:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8926B1F000C2;
	Fri,  4 Dec 2026 12:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388736;
	bh=tlNSNCCbgom+VUF3icEaPcMn7xuoANhCGHcVu65sXZ0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aWhXuIE1rv3BFbGR2T4onIkVFvb4Xa+PkCxmB+hhprTmePvSlYDiQKxPDR9cwj/R3
	 x66qkZAZ42iszFrQAI24urIsVHBwOVZ7VTyhOsZxQH2xmlkIi3ZZbe0U7QqJGas6sO
	 WqlM9VlFM2h2S05TEUE9G4w/9zUF6DjCeeGXsEjA2u1Bys16KklCw8B1tduFKXYYn3
	 vK8Kavawmq2PwWrNJyDkeNJFa2+JKyHkjtBLZ+NaAINUUNSekTkDGbGVb5G+FbWsyh
	 viMpnXH3QZSs7WvlO/Kv7FAqPsfWnWLp9Oy5i1t+zEJSVvMTEqsdPmMFMJvWCWVsmu
	 ya3O5WaWy/O8w==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:49:57 +0100
Subject: [PATCH v2 06/31] mm/shmem: seal the size of SysV and shared anon
 files
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-6-9aad65727632@kernel.org>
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
 Chris Mason <mason@kernel.org>, Christian Brauner <brauner@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4746; i=david@kernel.org;
 h=from:subject:message-id; bh=sxi9K2SZuuV4s8axUyyiSY/3w44i0dbrNK8RI2QZemI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv3L2vzk1aqzc+se3uD8IBYtIpQgW/ya8Uf/tBsLW
 6KC7C8c7ShlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAiTv8Y/kdMjltYvZX3UvSb
 J5liEzc2nr+wu84g7/3hXN7VbcJtq+YyMhzsbNz45r7Haa3YzX0vBCdsyNnsvz7hy2Z77sy3zzo
 OlnIAAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: fo3ymo5bemns6xner473fmaididbundi
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2E7C04000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796388737-474396
X-HE-Meta: U2FsdGVkX1/sUFol8tRf7sngamO2b1BLbpMGMU4Y0PenjJkwef/ychT2opmDH2bHH2hzyB5xKRttMgnRKN/3U8mTetSyDSth9Qhq4pZUTzdzPF4vQsSM5pXgwL4xS+MMTEDXC+BDyWDswVyqcAFm4FSCSonEi0sk9+OEYqd7BSq9eIvAD3w5Ws6HHYX5Mi2W7cHM6BNlqWQWabNX0s0jskhvLpolExVUCyZhtg50CQfgbH3rDah6espKM5Blm2GdAnXCnilecKRc9ghP4tXZh5ZKFxEiAz7eY+sUl30hYE/UkO/E7yUA/xRdR5I5rJgiKkB//4Xx2lGXoz0q+RUYjQUdgj8eu7sNAJe6AiaOZGHDlOcZYy7HxALRbBHSeo7j/zaiHBCWlAQn+4u2GeKnPJ6P/YC0F/VQsHlzvjSGeNg+9GjR9zfkFTkMSpvrdLwQ2yTnJL1GGZ+sI12cbFi3AiQv6rrmP5hzfYMDAv8b6hAEx2AJR782DgbWx3CCCjet6untbmZps6CBTNMh7i5ONX9AO9hCRG31c0oodKCQ7m3jrMBNX5nVgxxmqMTOC6USBynSUKS3F9xCjC21KZ/ZhT85YgtWfVJ6bo3uVlVMjJL7vebBSt3tT+Ax+3iHC7XeH5UaWbotlxIdITV3Sg4VoLRegmafTAFe5Gu/EAr9C6Md1mQLvZ2nqxwuQk1f70fd8luh4suJSr4+zrkJel9fKOSbdXIrz7L7opIhiKfAu2hdryaiHJDiJut/J3cjwj2cY3/oZ0XmIA8kVH6ptL8691XNeMwQQGbSKO5uqScc5uHzgc1xlX8+zq/z32YPoir83lk77uiVWloI/tZgixH6sn726FNaDmpv/Kni/2QGL14sSuWvVaJBLzWHNmmwVeUkVZvTFRHldB+BBfHfAolSdngg8C6MsQB3BjAbxEssFzd/k1cPHEYItzNbwMQJEMSd2vBvAIZz92TkdvhYf/b
 VgXEU5O4
 aRMIlVqKaN/7Xv7yKVnjAMbAgTnTRx/YchgW4wadDclFf2X46GG2vQk3FmdL3OlLTibI80y72ekWq2oPkN3v56W4O8QHfNXJbvTMp4dh1CNtYI58GgA9ViJDlNULhdV9XIlfBQG0ywkkBscCMmR6hoMTnwsVPhlWSHQ+HP3Cs8Zs0bFms3Rab794+dia9ZlSKCW6OKN9hTVGIVC/dpVqBaLKE2gO+T9tjCVOXHmXaAlhpCF4hT3UQEVRHoxAJRsIqqlvg6svR6gSeGfwa1Nhno6htTlFpaR+NpAEaVWd5JZfvmj72TYxgRhapaJaceLuQ1WOm8AtSsad4pEi2FyY0e9NweFAGdbO7Gg3woJL/7tzpyoPlnYOs4KpqmXSLtJmCmbYRRHs4fkpafJ9cHap5b5NxapuK2MvljeQvbbgARuntzCiCTtAFT/a9jKX+KLzHtzZhSQnJXnfUn6kfTkkn1v2pmCY9b3oNkiWbh+BqvmGISkhhUw+QkIRh66eIc0V1O1+eFw10cU1oKa6xG4g6ESR1Dg9jm8Guu52RDuIRP8aH1SAXRajGdwCPiRp+MrU3JhXTSaG7wqQHPIQTEs7NbGwPQ6NIlM/17vYfitAXr4MTbcAehefwaNg0xg==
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
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Acked-by: Christian Brauner <brauner@kernel.org>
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
index 798581db29853..5536371e344ac 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -6290,6 +6290,7 @@ static struct file *__shmem_zero_setup(unsigned long start, unsigned long end,
 		vma_flags_t flags)
 {
 	loff_t size = end - start;
+	struct file *file;
 
 	/*
 	 * Cloning a new file under mmap_lock leads to a lock ordering conflict
@@ -6297,7 +6298,10 @@ static struct file *__shmem_zero_setup(unsigned long start, unsigned long end,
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


