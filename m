Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1C00606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 12:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pisnp.net header.i=@pisnp.net header.a=rsa-sha256 header.s=rs20260908 header.b=kmxk/PCQ
Received: by kanga.kvack.org (Postfix)
	id 854A36B00EF; Tue,  1 Dec 2026 07:42:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 805736B05B1; Tue,  1 Dec 2026 07:42:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F40B6B05B2; Tue,  1 Dec 2026 07:42:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 497396B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:42:01 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C00BFC0EA7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:42:00 +0000 (UTC)
X-FDA: 85495376400.18.8B52E08
Received: from www3605.sakura.ne.jp (www3605.sakura.ne.jp [49.212.243.145])
	by imf27.hostedemail.com (Postfix) with ESMTP id 2788840010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:41:57 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=pisnp.net header.s=rs20260908 header.b="kmxk/PCQ";
	dmarc=pass (policy=none) header.from=pisnp.net;
	spf=pass (imf27.hostedemail.com: domain of hiro@pisnp.net designates 49.212.243.145 as permitted sender) smtp.mailfrom=hiro@pisnp.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796128918;
	b=6QSaZTIaRo52DrAWyAKZpxXE0h0w6fG24vDXz4xb4o3dYDO5x/mzR+noCQMqi7DQsZHLJm
	qVQ+0p2QIGC1iVkwqxbiAVrlHiLL0HEnYjRHxekR1+E4CUl6x9TBxFkEY/RutE8+1A8cq3
	9KcORsibLNokKVsoGEsxJAmtGChQAwE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796128918;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D1wMWnDzwfxItvzrJedZaCZibENMPFY2oc/vQf6sodw=;
	b=7kcxdMSnJXyDDVYEkhJsRFa8gdaaq64km0p2ODVHUfOb7GRkU2c6ooU1r8pShqQz5kiJh3
	XN4m79ml41HNDxfE/yOEcjByJivQX0/mpyTm2SHmfzmcgo2lVWY989f179WEoSyVzTtCIU
	eAqrV6oPpsB3mAowmNFc4Gpmf3HfxUs=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=pisnp.net header.s=rs20260908 header.b="kmxk/PCQ";
	dmarc=pass (policy=none) header.from=pisnp.net;
	spf=pass (imf27.hostedemail.com: domain of hiro@pisnp.net designates 49.212.243.145 as permitted sender) smtp.mailfrom=hiro@pisnp.net
Received: from www3605.sakura.ne.jp (localhost [127.0.0.1])
	by www3605.sakura.ne.jp (8.16.1/8.16.1) with ESMTP id 6B1CedfK085507;
	Tue, 1 Dec 2026 21:40:39 +0900 (JST)
	(envelope-from hiro@pisnp.net)
Received: from hirotakay.c.googlers.com.com (196.15.81.34.bc.googleusercontent.com [34.81.15.196])
	(authenticated bits=0)
	by www3605.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6B1CeV2d085445
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
	Tue, 1 Dec 2026 21:40:38 +0900 (JST)
	(envelope-from hiro@pisnp.net)
DKIM-Signature: a=rsa-sha256; bh=D1wMWnDzwfxItvzrJedZaCZibENMPFY2oc/vQf6sodw=;
        c=relaxed/relaxed; d=pisnp.net;
        h=From:Message-ID:To:Subject:Date;
        s=rs20260908; t=1796128839; v=1;
        b=kmxk/PCQhdvKoHhPlJck9ChrXLhiVVIdW/phoEm0l0kdLT1t2tHATRWW2A6z3Nyi
         6zpZnerxWLKfkY8zyqrKAdXb8cEA5mC3C2HOdOfQeP9Cv0oAbiSWjwtaNxZ0oRJJ
         qXq51hE4FOgUnbATFDct6W06s/uz3pdMvvoOJq4RUWJt451r8uEmMC3KTzwzX0Ea
         bxerOgTxVoB2SXIFls6yO2yYKY2j57G74jswzT0kuOpHYo1udC3qzfs1lBnoAA8K
         LPEoXha2aWF2Jqw2V4ALZBWe4SrcmYBkegyLNEOZbUd8zBd6ivdsxwR7aaWLuP+F
         KALZ1jarBjJlUs6PP/67UQ==
From: Hirotaka Yamagata <hiro@pisnp.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-api@vger.kernel.org, "Liam R. Howlett" <liam@infradead.org>,
        Lorenzo Stoakes <ljs@kernel.org>, David Hildenbrand <david@kernel.org>,
        Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
        Steven Rostedt <rostedt@goodmis.org>,
        Masami Hiramatsu <mhiramat@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
        Roman Gushchin <roman.gushchin@linux.dev>,
        Shakeel Butt <shakeel.butt@linux.dev>, linux-kernel@vger.kernel.org,
        linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
        linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
        cgroups@vger.kernel.org, John Stultz <jstultz@google.com>,
        Minchan Kim <minchan@kernel.org>,
        Alexandre Marciano Gimenez <raging@google.com>,
        Tatsuyuki Ishi <ishitatsuyuki@google.com>
Subject: [RFC PATCH v1 1/4] mm: introduce VM_VOLATILE and MADV_VOLATILE/MADV_NONVOLATILE VMA handling
Date: Tue,  1 Dec 2026 21:40:16 +0900
Message-ID: <20261201124016.1558756-1-hiro@pisnp.net>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130083407.2669584-2-hiro@pisnp.net>
References: <20261130083407.2669584-2-hiro@pisnp.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-VADE-SPAMSTATE: 0
X-VADE-SPAMSCORE: -100
X-VADE-SPAMCAUSE: dmFkZTFURq9JkDFp8LTOOT0SKLkwzsmD5iyNj9jUm5N+BMwNclsDGLmfGe156jMeK+/Kxg0wZ/F9uiJZvFcR7vP4huifzMBywQxm9Y8NHEVkjLfWyZcjBu+Y6YEcorpj4yZv5ERBMHmUtGIzlEBErENuDeD1AO5ksV8wIAkRKxpybdgMJGaEEl6dmH9z74Zgtm9Dkn3GD8uW4MmSnDdyuUkHDwt9g4uBMc6GrhSfk3eJPeIEGXy3FrYh392X3lIX1wUdJWXsBcU+3i3vQo4cUduMM/tQ2eYzqI/MLh5+reBTL7HBAi5Tt8F0aIH2GqbeBctHQmCovACWGz6atk6LE5KyQTO+jcw9H9Q9xgc1T053JDLEIhkHE5zXd0s5IO1bpWCTAGHWR8OChcMcTJaCrwn8Lpcohq3BP4bVgL3lDi6934MLXFLtOr45biuLP5XoSmDqyHrnVctyEJnBpO2KyKHLJwoXuo/dc1894/v6P9j1Hic+p1kC86tGHBzk+RqW++pKApSfNqqVv0Fd/d73vknMHUt1VpzmWWB5WY6QJc6/aCgZViJfsOYmafu0gia5EVmoKdNU7cHoRxKZLJA6N8BLnBWgh3Dkw4Cza4NeZXwqMTI/WZ2ljDtMLoqkCK+CkUS/a+vPgAs/iAoeELGyiQveroN72yPoU8nbWc16A7/lp4uiBw
X-Virus-Status: clean
X-Anti-Virus-Server: fsav414.rs.sakura.ne.jp
X-Stat-Signature: 71w474kbkxegm8thnrauc9msfatpj3xh
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 2788840010
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796128917-64774
X-HE-Meta: U2FsdGVkX19vOAw+mghW0EUdaASnVdzg9KQso184rsIUW5FRCgBrOUY/RrIMiAZUm3vv9LsELNcPiCOxlkH/PKmqykaq58RPkJ1cHhfJQb/evjSqttesTezsd9pQEieVFCkSkDG4BZp7gnhw8GKA/3hZfGz8cMXTDzlkXd4XrBzuw8qcW/C/FjcY8L0R+NM6g2uYMRKyXpykW1+JykjwefW5IoWpk3prQzZIZe00cOPgtvfYJG+VKczJUSOrRMAVOfbQHRa2+2hoDT2C9fuQlQk01E2TcEVdnP3mAXiP2DjHM9S0apXNsj4ig4X/6gnI3ImwAw5sVLp+ouwCRxcPeLbrDqLxORYyZAPiu4aLD83HpngzNxJn88IOP/UwyMwy5BwLUpeFoXV/r5a21IDmIu5V0AzTkWv9WaxHh1KoQuszJEqujht3fIaT0lnoO1uhmZZvy/3u7R6KSH0xWuFnb86d0J99BO3/DbgH048fVm/oU+UzM4oz6XSF2T+XE14EX936ud5hhYpUmMudCuffA1X2+VZt//ABs/GVR6BxXBe/r39Vjaz+coQS80JGPuhTFDtQVaYYp4u45DO/u4L6cvNBVnQcbeRDNpbzeoT182lGGGrFW5PH4fgAseS2yEt15DaKfR2vkuJkp1NK+DTxsdJ8Oa9qqeSPKsV9aGDsZFflCw68pqOXvJpK3vg90HfIyIMfeeqINmJkUgO3zWtJ9HKsOJku5bHoNKQnU3Hdma59BEMZ1xAQh+nzYoVkJNOdxF2bAwisG/rX0QSo3eYgfzH3qUvdz89L2p6HE69T1+FsNDLfzJ81j3jSTaCgOs1Losbti1q/8xnzHoC8oK0EmbnCPna9SE+N1pGvLSzkWx9x/ohtDa9n4I8lU18fe/5o9u8bVqjdz9mnrYn+3XbURJP5M6aZ3ZwKCWSYwhw/knaSTwfbJ1L3CC+ZcmePN+EJK0wPxbGaQYg7cqCJLXW
 fwPAH2wP
 8krXeZ6z37cjTgZTlHSo4s3dpYHeDsMyr4SfkZE+JPiZyzuHaauykNnAul7sCHxuv/3kocyqyKioXWlgjl+IUGixHoF2a3dcFzOplrNDhVkHcNlzrRtXofwbAnTu/5A5eRUx7wl2ZD5rjjQoSHZWO+4tMZJVwQS6ECvFQhDT+50qr1om1WGbTPf4lZIrkOdRt/al754dFkmB+aXJxaGWa8rSkllNym4Q8/ACxNeWiZ+WoKjPCBPlWF6Akwba+WVjObGAnPqoRzxOUCUoiJyUCcUVPKQVrGi4Fep9ISfSo4ECnL6rgDpaZEamAR7HsqNSPpSQ6g+IkMOKiERCcEpP6UVlTo0gmieLgepoQuXTiRwd+wQkB5cBpkeW79fMMmK00Q+JGs1xjNxO5dsijMJrfHk5USNApBr8IhcV/KI+v9umy6G3OWMCAJgbBAd7FsEnj2FoanVYUYERoCWXcKd6CAXoXZ0Zq99BV6hzUYZZIxdLHeRnJ2AvFA5CT2AOkrfOOvcMUrkjDWMbC8xgpS8PONp5HJO31cycOhKloNbFCIco+U/EKN/XTADokq9Bijk3Wee0I8zZPaE2vSn+AzOia+wUFQw8Sr9ULFuyqz1p9vHbily4FoojlYkk0L+/vjz4dd+/lgZYi8LCM4PG27jE/uzV6LGSfQnmcf9m968Q7+rec/jqsk6OppxnS82lZMYmVPLbYA7KG1aKgfzdaVMbGz+DXPif2VH1sv1u4o7QK3hdCyogAYdOasd6vWluwEHBK4SNgC4eXrEDq2VLpF0xCKOyHP4RmOxUrQRJ4MRck5GvAsLhCChp3f3DsWBQA22seDeb15OOI2pJoUlg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Userspace caches that hold regenerable data (such as decoded images or
compiled assets) need a way to let the kernel discard cached pages under
memory pressure without swap I/O, while being notified whether any pages
were discarded when the range is marked active again.

Introduce the MADV_VOLATILE (26) and MADV_NONVOLATILE (27) madvise()
behaviors and the corresponding VM_VOLATILE (VMA_VOLATILE_BIT) VMA flag
on 64-bit architectures.

Check the whole range in check_volatile_range() before changing any VMA.
Unmapped holes fail with -ENOMEM. File-backed, hugetlb, mixedmap and
special VMAs fail with -EINVAL. MADV_VOLATILE additionally fails on
mlocked VMAs (-EINVAL), because mlocked memory is not purged, and on
mseal()ed VMAs (-EPERM), because sealed memory must not be discarded.
MADV_NONVOLATILE stays allowed on mlocked and sealed VMAs. Conversely,
mseal() fails with -EBUSY and seals nothing if its range contains a
volatile page: MADV_NONVOLATILE first, then retry.

The check also fails with -ENOMEM up front if the boundary splits would
exceed max_map_count, so the usual failures change nothing. Only an
allocation failure inside a split or merge can leave a prefix of the
range changed. The start address is untagged, as for the other
behaviors.

Disallow MADV_VOLATILE and MADV_NONVOLATILE in process_madvise()
(vector_madvise()), as its byte-count return value cannot unambiguously
represent the positive purge status (1) returned by MADV_NONVOLATILE.

Also expose the "vo" mnemonic in /proc/<pid>/smaps and mmflags
tracepoints.

Based on the earlier volatile ranges series by John Stultz and Minchan
Kim.

Link: https://lore.kernel.org/1398806483-19122-1-git-send-email-john.stultz@linaro.org
Cc: John Stultz <jstultz@google.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Alexandre Marciano Gimenez <raging@google.com>
Cc: Tatsuyuki Ishi <ishitatsuyuki@google.com>
Signed-off-by: Hirotaka Yamagata <hiro@pisnp.net>
---
This patch is only to adapt to Google's internal rules. Reviewer feedback on
alternate implementations (including the possible use of MAP_DROPPABLE) will
be addressed soon.

Changes since v1:
- Add Google LLC copyright and author headers to include/linux/mvolatile.h
  and mm/mvolatile.c.

 MAINTAINERS                            |   2 +
 fs/proc/task_mmu.c                     |   1 +
 include/linux/mm.h                     |  12 ++
 include/linux/mvolatile.h              |  22 ++++
 include/trace/events/mmflags.h         |   7 ++
 include/uapi/asm-generic/mman-common.h |   3 +
 mm/Makefile                            |   2 +-
 mm/madvise.c                           |  29 +++++
 mm/mseal.c                             |  20 ++++
 mm/mvolatile.c                         | 145 +++++++++++++++++++++++++
 10 files changed, 242 insertions(+), 1 deletion(-)
 create mode 100644 include/linux/mvolatile.h
 create mode 100644 mm/mvolatile.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 3a19da74d00c..390c2197b3d8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17528,8 +17528,10 @@ L:	linux-mm@kvack.org
 S:	Maintained
 W:	http://www.linux-mm.org
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
+F:	include/linux/mvolatile.h
 F:	include/uapi/asm-generic/mman-common.h
 F:	mm/madvise.c
+F:	mm/mvolatile.c
 
 MEMORY TECHNOLOGY DEVICES (MTD)
 M:	Miquel Raynal <miquel.raynal@bootlin.com>
diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index 5c54aebe2118..4bd0085f008a 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -1248,6 +1248,7 @@ static void show_smap_vma_flags(struct seq_file *m, struct vm_area_struct *vma)
 #endif
 #ifdef CONFIG_64BIT
 		[ilog2(VM_SEALED)] = "sl",
+		[ilog2(VM_VOLATILE)] = "vo",
 #endif
 	};
 	size_t i;
diff --git a/include/linux/mm.h b/include/linux/mm.h
index dd09c438fa23..0f9373c40274 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -355,6 +355,9 @@ enum {
 	DECLARE_VMA_BIT(UFFD_MINOR, 41),
 	DECLARE_VMA_BIT(SEALED, 42),
 	DECLARE_VMA_BIT(UFFD_RWP, 43),
+#ifdef CONFIG_64BIT
+	DECLARE_VMA_BIT(VOLATILE, 44),
+#endif
 	/* Flags that reuse flags above. */
 	DECLARE_VMA_BIT_ALIAS(PKEY_BIT0, HIGH_ARCH_0),
 	DECLARE_VMA_BIT_ALIAS(PKEY_BIT1, HIGH_ARCH_1),
@@ -532,9 +535,13 @@ enum {
 #ifdef CONFIG_64BIT
 #define VM_ALLOW_ANY_UNCACHED	INIT_VM_FLAG(ALLOW_ANY_UNCACHED)
 #define VM_SEALED		INIT_VM_FLAG(SEALED)
+#define VM_VOLATILE		INIT_VM_FLAG(VOLATILE)
+#define VMA_VOLATILE		mk_vma_flags(VMA_VOLATILE_BIT)
 #else
 #define VM_ALLOW_ANY_UNCACHED	VM_NONE
 #define VM_SEALED		VM_NONE
+#define VM_VOLATILE		VM_NONE
+#define VMA_VOLATILE		EMPTY_VMA_FLAGS
 #endif
 #if defined(CONFIG_64BIT) || defined(CONFIG_PPC32)
 #define VM_DROPPABLE		INIT_VM_FLAG(DROPPABLE)
@@ -1561,6 +1568,11 @@ static inline bool vma_is_anonymous(const struct vm_area_struct *vma)
 	return !vma->vm_ops;
 }
 
+static inline bool vma_is_volatile(const struct vm_area_struct *vma)
+{
+	return vma_test_single_mask(vma, VMA_VOLATILE);
+}
+
 /*
  * Indicate if the VMA is a heap for the given task; for
  * /proc/PID/maps that is the heap of the main task.
diff --git a/include/linux/mvolatile.h b/include/linux/mvolatile.h
new file mode 100644
index 000000000000..224fcafefcdb
--- /dev/null
+++ b/include/linux/mvolatile.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright 2026 Google LLC
+ * Author: Hirotaka Yamagata <hiro@pisnp.net>
+ */
+#ifndef _LINUX_MVOLATILE_H
+#define _LINUX_MVOLATILE_H
+
+#include <linux/mm_types.h>
+
+#ifdef CONFIG_64BIT
+int madvise_volatile(struct mm_struct *mm, unsigned long start,
+		     unsigned long end, int behavior);
+#else
+static inline int madvise_volatile(struct mm_struct *mm, unsigned long start,
+				   unsigned long end, int behavior)
+{
+	return -EINVAL;
+}
+#endif
+
+#endif /* _LINUX_MVOLATILE_H */
diff --git a/include/trace/events/mmflags.h b/include/trace/events/mmflags.h
index 935893e5ea53..cda8b8ec7b53 100644
--- a/include/trace/events/mmflags.h
+++ b/include/trace/events/mmflags.h
@@ -198,6 +198,12 @@ IF_HAVE_PG_ARCH_3(arch_3)
 # define IF_HAVE_VM_DROPPABLE(flag, name)
 #endif
 
+#ifdef CONFIG_64BIT
+# define IF_HAVE_VM_VOLATILE(flag, name) {flag, name},
+#else
+# define IF_HAVE_VM_VOLATILE(flag, name)
+#endif
+
 #define __def_vmaflag_names						\
 	{VM_READ,			"read"		},		\
 	{VM_WRITE,			"write"		},		\
@@ -233,6 +239,7 @@ IF_HAVE_VM_SOFTDIRTY(VM_SOFTDIRTY,	"softdirty"	)		\
 	{VM_HUGEPAGE,			"hugepage"	},		\
 	{VM_NOHUGEPAGE,			"nohugepage"	},		\
 IF_HAVE_VM_DROPPABLE(VM_DROPPABLE,	"droppable"	)		\
+IF_HAVE_VM_VOLATILE(VM_VOLATILE,	"volatile")			\
 	{VM_MERGEABLE,			"mergeable"	}		\
 
 #define show_vma_flags(flags)						\
diff --git a/include/uapi/asm-generic/mman-common.h b/include/uapi/asm-generic/mman-common.h
index ef1c27fa3c57..cfaa94aea62a 100644
--- a/include/uapi/asm-generic/mman-common.h
+++ b/include/uapi/asm-generic/mman-common.h
@@ -79,6 +79,9 @@
 
 #define MADV_COLLAPSE	25		/* Synchronous hugepage collapse */
 
+#define MADV_VOLATILE	26		/* Mark pages as volatile */
+#define MADV_NONVOLATILE 27		/* Mark pages non-volatile, report if purged */
+
 #define MADV_GUARD_INSTALL 102		/* fatal signal on access to range */
 #define MADV_GUARD_REMOVE 103		/* unguard range */
 
diff --git a/mm/Makefile b/mm/Makefile
index e7245cb88c66..b4811b6e7a15 100644
--- a/mm/Makefile
+++ b/mm/Makefile
@@ -45,7 +45,7 @@ mmu-$(CONFIG_MMU)	+= process_vm_access.o
 endif
 
 ifdef CONFIG_64BIT
-mmu-$(CONFIG_MMU)	+= mseal.o
+mmu-$(CONFIG_MMU)	+= mseal.o mvolatile.o
 endif
 
 obj-y			:= filemap.o mempool.o oom_kill.o fadvise.o \
diff --git a/mm/madvise.c b/mm/madvise.c
index 96f2387b2f46..d9d9d5a7221f 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -33,6 +33,7 @@
 #include <linux/shmem_fs.h>
 #include <linux/mmu_notifier.h>
 #include <linux/swap_ops.h>
+#include <linux/mvolatile.h>
 
 #include <asm/tlb.h>
 
@@ -1548,6 +1549,8 @@ madvise_behavior_valid(int behavior)
 	case MADV_KEEPONFORK:
 	case MADV_GUARD_INSTALL:
 	case MADV_GUARD_REMOVE:
+	case MADV_VOLATILE:
+	case MADV_NONVOLATILE:
 #ifdef CONFIG_MEMORY_FAILURE
 	case MADV_SOFT_OFFLINE:
 	case MADV_HWPOISON:
@@ -1967,9 +1970,15 @@ static int madvise_do_behavior(unsigned long start, size_t len_in,
  *		triggering read faults if required
  *  MADV_POPULATE_WRITE - populate (prefault) page tables writable by
  *		triggering write faults if required
+ *  MADV_VOLATILE - mark pages in the given range as volatile, allowing
+ *		the kernel to purge them under memory pressure.
+ *  MADV_NONVOLATILE - mark pages in the given range as non-volatile and
+ *		report if any pages in the range were purged.
  *
  * return values:
  *  zero    - success
+ *  1       - success, and at least one page in the range was purged
+ *		(MADV_NONVOLATILE only).
  *  -EINVAL - start + len < 0, start is not page-aligned,
  *		"behavior" is not a valid value, or application
  *		is attempting to release locked or shared pages,
@@ -1999,6 +2008,18 @@ int do_madvise(struct mm_struct *mm, unsigned long start, size_t len_in, int beh
 	if (error || !len_in)
 		return error;
 
+	/*
+	 * The volatile behaviors validate the whole range before changing any
+	 * VMA, and MADV_NONVOLATILE can return 1, so they do not use the
+	 * per-VMA walk below.
+	 */
+	if (behavior == MADV_VOLATILE || behavior == MADV_NONVOLATILE) {
+		if (!PAGE_ALIGNED(len_in))
+			return -EINVAL;
+		start = get_untagged_addr(mm, start);
+		return madvise_volatile(mm, start, start + len_in, behavior);
+	}
+
 	error = madvise_lock(&madv_behavior);
 	if (error)
 		return error;
@@ -2028,6 +2049,14 @@ static ssize_t vector_madvise(struct mm_struct *mm, struct iov_iter *iter,
 		.tlb = &tlb,
 	};
 
+	/*
+	 * process_madvise() returns a byte count, which cannot carry the purge
+	 * report of MADV_NONVOLATILE. Reject MADV_VOLATILE as well, it is of no
+	 * use without its counterpart.
+	 */
+	if (behavior == MADV_VOLATILE || behavior == MADV_NONVOLATILE)
+		return -EINVAL;
+
 	total_len = iov_iter_count(iter);
 
 	ret = madvise_lock(&madv_behavior);
diff --git a/mm/mseal.c b/mm/mseal.c
index 7a8ac66dc215..058b2194fb1b 100644
--- a/mm/mseal.c
+++ b/mm/mseal.c
@@ -32,6 +32,24 @@ static bool range_contains_unmapped(unsigned long start, unsigned long end)
 	return prev_end < end;
 }
 
+/*
+ * Sealed memory must not be discarded, so refuse to seal volatile memory that
+ * reclaim may purge: madvise(MADV_NONVOLATILE) first, then retry. Check every
+ * VMA before sealing any, so that a refused mseal() changes nothing.
+ */
+static bool range_contains_volatile(unsigned long start, unsigned long end)
+{
+	VMA_ITERATOR(vmi, current->mm, start);
+	struct vm_area_struct *vma;
+
+	for_each_vma_range(vmi, vma, end) {
+		if (vma_is_volatile(vma))
+			return true;
+	}
+
+	return false;
+}
+
 static int __mseal_range(unsigned long start, unsigned long end)
 {
 	VMA_ITERATOR(vmi, current->mm, start);
@@ -75,6 +93,8 @@ static int mseal_range(unsigned long start, unsigned long end)
 		return err;
 	if (range_contains_unmapped(start, end))
 		err = -ENOMEM;
+	else if (range_contains_volatile(start, end))
+		err = -EBUSY;
 	else
 		err = __mseal_range(start, end);
 	mmap_write_unlock(current->mm);
diff --git a/mm/mvolatile.c b/mm/mvolatile.c
new file mode 100644
index 000000000000..207a39eeba64
--- /dev/null
+++ b/mm/mvolatile.c
@@ -0,0 +1,145 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2014, LG Electronics, Minchan Kim <minchan@kernel.org>
+ * Copyright (C) 2014 Linaro Ltd., John Stultz <john.stultz@linaro.org>
+ * Copyright 2026 Google LLC
+ * Author: Hirotaka Yamagata <hiro@pisnp.net>
+ */
+#include <linux/syscalls.h>
+#include <linux/mvolatile.h>
+#include <linux/mm_inline.h>
+#include <linux/pagemap.h>
+#include <linux/rmap.h>
+#include <linux/hugetlb.h>
+#include <linux/mmu_notifier.h>
+#include <linux/pgtable.h>
+#include <linux/mman.h>
+#include <linux/swap.h>
+#include <linux/swapops.h>
+#include <linux/pagewalk.h>
+#include "internal.h"
+#include "vma.h"
+
+static int check_volatile_range(struct mm_struct *mm, unsigned long start,
+				unsigned long end, int behavior)
+{
+	VMA_ITERATOR(vmi, mm, start);
+	unsigned long prev_end = start;
+	struct vm_area_struct *vma;
+	bool make_volatile = behavior == MADV_VOLATILE;
+	int splits = 0;
+
+	for_each_vma_range(vmi, vma, end) {
+		if (vma->vm_start > prev_end)
+			return -ENOMEM;
+
+		if (vma_test_any_mask(vma, VMA_SPECIAL_FLAGS) ||
+		    vma_test_any(vma, VMA_MIXEDMAP_BIT, VMA_HUGETLB_BIT))
+			return -EINVAL;
+
+		if (vma->vm_file)
+			return -EINVAL;
+
+		/*
+		 * Mlocked memory is not purged and sealed memory must not be
+		 * discarded, so neither may become volatile. MADV_NONVOLATILE
+		 * stays allowed.
+		 */
+		if (make_volatile && vma_test(vma, VMA_LOCKED_BIT))
+			return -EINVAL;
+		if (make_volatile && vma_is_sealed(vma))
+			return -EPERM;
+
+		/* Only the first and last VMA can need a split. */
+		if (vma_is_volatile(vma) != make_volatile)
+			splits += (vma->vm_start < start) + (vma->vm_end > end);
+
+		prev_end = vma->vm_end;
+	}
+
+	if (prev_end < end)
+		return -ENOMEM;
+
+	/*
+	 * Fail before changing any VMA if the splits would exceed
+	 * max_map_count, rather than in split_vma() after earlier VMAs have
+	 * been changed.
+	 */
+	if (splits && mm->map_count + splits > get_sysctl_max_map_count())
+		return -ENOMEM;
+
+	return 0;
+}
+
+/**
+ * madvise_volatile() - Mark or unmark the VMAs in [start, end) volatile
+ * @mm: target mm_struct
+ * @start: start address, page aligned
+ * @end: end address (exclusive), page aligned
+ * @behavior: %MADV_VOLATILE or %MADV_NONVOLATILE
+ *
+ * The whole range is checked before any VMA is changed, so unmapped holes,
+ * unsupported VMAs and VMA splits beyond max_map_count fail with nothing
+ * changed. Only an allocation failure while splitting or merging a VMA can
+ * leave a prefix of the range changed.
+ *
+ * Return: 0 on success or a negative errno.
+ */
+int madvise_volatile(struct mm_struct *mm, unsigned long start, unsigned long end, int behavior)
+{
+	VMA_ITERATOR(vmi, mm, start);
+	struct vm_area_struct *vma, *prev;
+	int ret = 0;
+
+	if (start >= TASK_SIZE || end > TASK_SIZE)
+		return -EINVAL;
+
+	if (mmap_write_lock_killable(mm))
+		return -EINTR;
+
+	ret = check_volatile_range(mm, start, end, behavior);
+	if (ret)
+		goto out;
+
+	vma = vma_iter_load(&vmi);
+	prev = vma_prev(&vmi);
+	if (start > vma->vm_start)
+		prev = vma;
+
+	for_each_vma_range(vmi, vma, end) {
+		const unsigned long curr_start = max(vma->vm_start, start);
+		const unsigned long curr_end = min(vma->vm_end, end);
+		vma_flags_t vma_flags = vma->flags;
+
+		if (behavior == MADV_VOLATILE) {
+			if (!vma_is_volatile(vma)) {
+				vma_flags_set(&vma_flags, VMA_VOLATILE_BIT);
+				vma = vma_modify_flags(&vmi, prev, vma, curr_start,
+						       curr_end, &vma_flags);
+				if (IS_ERR(vma)) {
+					ret = PTR_ERR(vma);
+					goto out;
+				}
+				vma_start_write(vma);
+				vma_set_flags(vma, VMA_VOLATILE_BIT);
+			}
+		} else { /* MADV_NONVOLATILE */
+			if (vma_is_volatile(vma)) {
+				vma_flags_clear(&vma_flags, VMA_VOLATILE_BIT);
+				vma = vma_modify_flags(&vmi, prev, vma, curr_start,
+						       curr_end, &vma_flags);
+				if (IS_ERR(vma)) {
+					ret = PTR_ERR(vma);
+					goto out;
+				}
+				vma_start_write(vma);
+				vma_clear_flags(vma, VMA_VOLATILE_BIT);
+			}
+		}
+		prev = vma;
+	}
+
+out:
+	mmap_write_unlock(mm);
+	return ret;
+}
-- 
2.56.1.839.g22a8290db9-goog


