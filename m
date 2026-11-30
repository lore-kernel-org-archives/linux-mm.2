Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3E57606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 08:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pisnp.net header.i=@pisnp.net header.a=rsa-sha256 header.s=rs20260908 header.b=YmdJlsHf
Received: by kanga.kvack.org (Postfix)
	id B0F946B05B4; Mon, 30 Nov 2026 03:35:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE5FB6B05B6; Mon, 30 Nov 2026 03:35:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9ADCE6B05B7; Mon, 30 Nov 2026 03:35:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 68BD46B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:35:53 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DA3D440879
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:35:52 +0000 (UTC)
X-FDA: 85491127344.16.3EC6658
Received: from www3605.sakura.ne.jp (www3605.sakura.ne.jp [49.212.243.145])
	by imf20.hostedemail.com (Postfix) with ESMTP id A44A41C0008
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:35:50 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=pisnp.net header.s=rs20260908 header.b=YmdJlsHf;
	dmarc=pass (policy=none) header.from=pisnp.net;
	spf=pass (imf20.hostedemail.com: domain of hiro@pisnp.net designates 49.212.243.145 as permitted sender) smtp.mailfrom=hiro@pisnp.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796027751;
	b=QwmCZ5Bwb8AuVAN7YjzUsUW+764A15z1gFvccyOHUZdcDeLsJaRh+uaPUA8XYCWxi21CMI
	Vgv117qqtXsoynj4MOxhAi4GzXWnQ1np6ia486moikSJjK+x7+Ev6i78/qFeXkFiLvBJ7C
	B/Os1eVSEFX45mcBOC7smWdPbAiJBHk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796027751;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k5VF6Dx6kF9NMtF+Y5ZOkYab5HOIl1FL41ZyO9m9Evk=;
	b=EwtlEetdu2+9WhzW3+uW6uy3aJa41EltACXGFKLeb38gDnJHL6Mv6QnhFk1l6FJTlWd/Fz
	AgkJ918GOMjm2R/ZanSLUw3sq7X7caCg1bRDICzLm4MlfPQwl3FzhqQc6AHIh+ZK0PRC6l
	irdkT9XOI1PqBVGH5O4qOSMAw41Jiac=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=pisnp.net header.s=rs20260908 header.b=YmdJlsHf;
	dmarc=pass (policy=none) header.from=pisnp.net;
	spf=pass (imf20.hostedemail.com: domain of hiro@pisnp.net designates 49.212.243.145 as permitted sender) smtp.mailfrom=hiro@pisnp.net
Received: from www3605.sakura.ne.jp (localhost [127.0.0.1])
	by www3605.sakura.ne.jp (8.16.1/8.16.1) with ESMTP id 6AU8YpF6026348;
	Mon, 30 Nov 2026 17:34:51 +0900 (JST)
	(envelope-from hiro@pisnp.net)
Received: from hirotakay.c.googlers.com.com (57.134.185.35.bc.googleusercontent.com [35.185.134.57])
	(authenticated bits=0)
	by www3605.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6AU8YbfO026202
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
	Mon, 30 Nov 2026 17:34:50 +0900 (JST)
	(envelope-from hiro@pisnp.net)
DKIM-Signature: a=rsa-sha256; bh=k5VF6Dx6kF9NMtF+Y5ZOkYab5HOIl1FL41ZyO9m9Evk=;
        c=relaxed/relaxed; d=pisnp.net;
        h=From:Message-ID:To:Subject:Date;
        s=rs20260908; t=1796027691; v=1;
        b=YmdJlsHf3OpkXWkYgk6icl/WLOXnztTKXa+jlmQTaUrO8Dw9A7tFZVkB+TYb8VvX
         a84T7we9HvPAvDSVRph56UQiPaNc2byRFjUaXL3BXylZq8Pnqcg/Ia2EnlwhYzIV
         iSkCmvHt+LkuXUUdL7b3Df+izuWhyCatYcVdXTEgL33U3PzVGgYJOpjWqONmxVH+
         v6KoRulv1JBhQPhqY7lfSRJmlJFDYCR1YEpG8zrT+ONzllZzAiPwWpF9wVgJS6yA
         xun+sDD+cpWZmasOaNdSTWHbMHz9ZcxpBJKtJF4iFsNLyCz+iKd5M2W6C02Cd0pD
         4DSAvw3xHTdHs4qRggzzHg==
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
Date: Mon, 30 Nov 2026 17:34:04 +0900
Message-ID: <20261130083407.2669584-2-hiro@pisnp.net>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130083407.2669584-1-hiro@pisnp.net>
References: <20261130083407.2669584-1-hiro@pisnp.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Anti-Virus-Server: fsav312.rs.sakura.ne.jp
X-Virus-Status: clean
X-Rspamd-Queue-Id: A44A41C0008
X-Stat-Signature: hs7i1siktbadoro3k5f46qjefcbh4di6
X-Rspam-User:
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796027750-70570
X-HE-Meta: U2FsdGVkX19trP/Rw4dcdxingALdMc9fcYgG41D7Wmeovkh442M2sYWUbeUGyriD/XXK3Y2+Tm5fFFENj9gjNkDn76Oxu9UsF/Hu6h5SJXxPkxP6+Cwb/xD4WXh4iHwdXSjS2F+NsYJr+DUwrjw6OJDeiXVZNjNwtfySB3FJEEJ0U73iqnxl7IFWDVBWSPhuXoWeXQyRwm1OfjSXy701XeO+CRjefupI8ieB0R8xoKONX7YI/WuYNc2rDvcQDaEKONxCS9RbkmqO1s2cSmuMYojhmz2ug6yhgCeIDtnpb1ydV19tm/Mvc6N8iLDVk2W0/KdvosgepIH+wa+f6rFJ1x9IeZdBkSELmcXChA87zci3rKzFQTKvNZbQr52e/6c5PZOEJz2MFrxXy1RuvUW8T+jBJq5BgVp4LgsoByDEEvR7kukU5Y/ctcKL7xs1/Nr4VC3X6PvLUsXorQrImSGp3v1Ur5UGJ7RKkR52RIbL6q6zzBMg5BX43jXE97pFY0jNFQ33Chbtd1jCbM5s76G34SbCjJOBSpVairARSD73MywG5qzV/q0mqlGXwhptrjdFfHWH50k4it9r9LgdRNxcV1igb/BytX/OpAQfpKxnyLAI5Ds9TmGanmGTtwO1krLJyqeX3Hm4OesRWiqp3lk9v+wBgZs3JafOSPw69B8RaLpiFFDmQa6V4/DmLaXp2qMiryfFmIlPjG3c/Hu8zuzSR5TzQlJYBQRAbfQhBDgCFinQzLQ4WF+yw8wjreQJsqMgfaE0/siMvZIJ1Ey8T3VRcdX5OZwKKGXouUkQpIk7/cBcNocPGclvQLAk+GKxC4j2sR6k6hDEqnHbsR2OKIcssXKlyTKZ/lDcM2pW1GDQ6WufSaaxjb5+ktZUKjkpVq3J8kCTRP930pO9+rYCXmdsZ2tRFxdMRTnehLq1eb04ukXHgCsRqj1eERUJZ83E4mgXo5QlHephj1YpX3GE88G
 VQY2skyE
 Eu+2EXDGEl2WanZlAm2r7vqTC7/2e+oVW/CR3rxuc2uk+E8bkeYjxcppfSu/N8RWmCYqof5LSHE3jWjEOoU+VYf/KUFT4I0oM0Y0bSpwbl7PLkBK0pno34lAzlTkNUOL7qWW2/KW7tzAuYU4poTCh4M9bBzp9gzLlTDtAcqXZ/JHiI4GA0G7CKtRHYJ369d7ey/CAQefCl7Vyes1pb2qnBb+7N0q8Zh3RbsHbVYfdIFGVDq8R5P/K1GJS+cz8soKJfG6839Wxi1CuSxq8GKIS6Bzg+wzUV18occHAm+0iec8ATlt/oWC5gN+1nK3gQxjSQ711Z2ZsPEQpF/BvkEQNEbtwVEix5+EFUsOOBxJ485dchWlPIFWczjb94I9SgUYHXgbO8QvvMo403pc+Rj4JK9g94B+jKBVGgGW+VgM59VK/1jJWC7cVDDFGpBl7ppybtB9zkk6t/b9DAnMYBhB/eFWUq2OIUGZdsJ0tJOdbaTOu218oxysJ8eygLpRie4Si9K6LxZ9nvn3Dy8VlkGcRE5F6fbVm+oPmL3icOZYgBpliPm/JMiDm252ctES9emyoTK+eO+WCuTTMmET0dgriHBRT6L9tRHr6z16Q6go39xyrsBLYUiqgF9eTYjxFtWd2RcVGJSt+uET1310PeF+eSL1nOUKLzwVOK05LKvnfKWGkjd+G/U2jEsPOM9irkPdIF96D2eKTNVc4FtSiWgOZ96GdBFjeat+urL7GckI3aCJP14a5Zy7v6rOGANzYIuWZ9MQI97tlIrpEg2Ze1EK0l0m61nBqBaD1NX/uiqF1Arn1PaSFsJcf8CHhXrd6EvG81jL1h4XSlGaWNph9TTXEVCNCNzt8/uisYSKGktjIjYJmzFHxBcpMazSaq4feyuYYxlMg72tY0eyc8yOXTPhGP3SWRMMg2vDWoswDNko6Dtt2FTE=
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
 MAINTAINERS                            |   2 +
 fs/proc/task_mmu.c                     |   1 +
 include/linux/mm.h                     |  12 +++
 include/linux/mvolatile.h              |  18 ++++
 include/trace/events/mmflags.h         |   7 ++
 include/uapi/asm-generic/mman-common.h |   3 +
 mm/Makefile                            |   2 +-
 mm/madvise.c                           |  29 +++++
 mm/mseal.c                             |  20 ++++
 mm/mvolatile.c                         | 143 +++++++++++++++++++++++++
 10 files changed, 236 insertions(+), 1 deletion(-)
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
index 000000000000..bc8828c8e6c4
--- /dev/null
+++ b/include/linux/mvolatile.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: GPL-2.0 */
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
index 000000000000..fbe1028aaf5c
--- /dev/null
+++ b/mm/mvolatile.c
@@ -0,0 +1,143 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2014, LG Electronics, Minchan Kim <minchan@kernel.org>
+ * Copyright (C) 2014 Linaro Ltd., John Stultz <john.stultz@linaro.org>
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


