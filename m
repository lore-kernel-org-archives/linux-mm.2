Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81FAD606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 06:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XoySWaG4
Received: by kanga.kvack.org (Postfix)
	id 9ED726B05B9; Tue, 22 Dec 2026 01:44:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C5296B05BA; Tue, 22 Dec 2026 01:44:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DB246B05BB; Tue, 22 Dec 2026 01:44:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6B0606B05B9
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:44:22 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E38771C5342
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:44:21 +0000 (UTC)
X-FDA: 85570679922.19.2F41A2F
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	by imf24.hostedemail.com (Postfix) with ESMTP id 65F8E180010
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:44:18 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XoySWaG4;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf24.hostedemail.com: domain of wangyang.guo@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=wangyang.guo@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797921859;
	b=gY/w3VWkoQz7Ewmk/IX90Taqc1gkIHglpCbLHtfV6lNRy6CoJrmGBPPxkqFgaOo+iroqjW
	bs3IjRdv2hkE6WQnNgF8TdpeDkirLH3pwcH9aScHTUy2M+y2OSGoFywC3pKesHXqfCL1Ge
	qjKjscx/JmQ94ho+zBaBkN0Qsbj4eX0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797921859;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=1/u+yra9ZSw9XOsjJFPF5TGmmzQbBGhcF0deGGPd0UQ=;
	b=t4T+2ISGWQc4UxAuR2y5K82O2s9/SXDtT7/Hy9EO+cvYOuch8TX7+O0lU/iBkOm2AE9umJ
	MljqQU/I+PzwJqtpVY0lEdu/ojhLtgBzxoUKYo1nOJnxdx/ZCldjeYd308nY4NHC6lMT9/
	2MoVWX1wQnbF/dL0257ynBoTXAy6n4w=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XoySWaG4;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf24.hostedemail.com: domain of wangyang.guo@intel.com designates 192.198.163.17 as permitted sender) smtp.mailfrom=wangyang.guo@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797921859; x=1829457859;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=1/u+yra9ZSw9XOsjJFPF5TGmmzQbBGhcF0deGGPd0UQ=;
  b=XoySWaG4r49qLt83nTjhJwPlpVB6oEneTwJTR2lUG60DhwSCzwvyUoMD
   G8ZjLAnr63ghrwdWrAspo/HdJSpX90Y1GHiKf8J/gwt9KHl8ok/PuMbOJ
   pvmSKp+/aVeXTaUWnWVISuJWL2VxtoSOkaTsDTQAk36t/p0cK8fHej/US
   YLzSevuQWIKeVpe5uJTHVQ3897DRtDbus8H/rTWpXtZD0xXDLt214FC4B
   vJRhsPe7fa/AKnj5WXH1uBDL0tfvW1Kar90FgWo8qpkRI7AJutfGB3sor
   l95j4DYkTpI6sTM9ZKwpth+ck/p/g3F/sw9zF6L/w/ZhimRLCzLe1GyEB
   g==;
X-CSE-ConnectionGUID: iq/oY+WHRS2AB5rBsAlkQA==
X-CSE-MsgGUID: BWor54NwTtWi6kFsjYfRLA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6623749"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6623749"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 22:44:18 -0800
X-CSE-ConnectionGUID: RUuJf3jCRh6B4nQdU85Z6w==
X-CSE-MsgGUID: U35W3adGST+fsv1snVteWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18900964"
Received: from linux-pnp-server-11.sh.intel.com ([10.239.176.178])
  by fmviesa008.fm.intel.com with ESMTP; 21 Dec 2026 22:44:15 -0800
From: Wangyang Guo <wangyang.guo@intel.com>
To: Hugh Dickins <hughd@google.com>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	tim.c.chen@linux.intel.com,
	tianyou.li@intel.com,
	pan.deng@intel.com,
	Wangyang Guo <wangyang.guo@intel.com>
Subject: [PATCH] mm/shmem: avoid false sharing in struct shmem_sb_info
Date: Tue, 22 Dec 2026 14:25:35 +0800
Message-ID: <20261222062535.39013-1-wangyang.guo@intel.com>
X-Mailer: git-send-email 2.52.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3d5dqzx1prft3emfme5cq8q5eutb8syj
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 65F8E180010
X-Rspamd-Server: rspam07
X-HE-Tag: 1797921858-730886
X-HE-Meta: U2FsdGVkX19YsynZro6rVViWaK6aKIGy5OxNslUr+qU1daPAnNziXxXdGyVeXvCpUT8vwEw3oqV8228ubMWC2WVZFVDyFVQmw6fU5E5yUP20oqnJFQRvSLlfuwXympW8TwEtyFjFTgX+KRv6/38usSERpK41RQX3M3LpB5yWl0xNf7LuNzd0nbzOxzlFPoGZ7Ba/xUuahQX6g+YAlKeagVKF2uogMXWeWQVLtAwUWiQpVEAkme/fccwGrWwaCttBwjk5qEHDDRFMAawOfuKfc9fic52MWxbhg0D9ZGw0CeZNgrXc7O/r2uFpokZq8ySDxnMdf6WoffMQFmZFliDPWWhM6Pc9V8IPZrNT0Yql4cQnJ2kqUwdaF53g688JqkIgkryS73reUptwTMXovoxy1YY6S9Lfu/J1JyX/pYdxDqBfVTiaLf5+9nZH9Rrp5IM/Us0d57EJROXw3MpoE64/0QTQEbo+VQa6S4UB1Nz2uiUaq2mN5KVR9naCEHZtCFHKNB60XZXuxc3FQTxYYiZnyIC6znF+Alpgk9K9T/JKXIRfUJ6K1PK+2t5y/JzfwAXQ7TVzIi7gbc2FNeVWpSSkvp4w6ntzz0W4gxBWbmw0OIFdrJMb0lddpZZFmIB1a3q7A/zW8SSVzPV6+WlZMIF8Iwoh7xrCun9bd6id7D8spaa4oMsQreakB5SB6EEUVTepGYWaLbuObMOUEFDj73wuykv/XCxYLHntCRiqtr9KhfQKNPF4bVh/QtwoJoEeWqnNSn2tvShlyvhfoOowQTck95ckb3oAmCk10udvKHf7HqFpg8Rh9PYm39A2vYtySQWt/0p3bbw3aY7TG6v3X2WnGcWw3/D6iuAbU8W5G/NxDHCVUD4j6kcXAvHyDowQh/GVyfCu/NI8ADn+X2piPLgbAJ7N+NsMObtOmSIi2kF98gLsJ424fAw3PTc5yQ7syLcQOUdvoszQZocpSn49Mc0
 kzAji81m
 KSDTKvCLzdw5q9SYMA0rM+lfstTQFw6CvvDPjfMwkvITqE7PRTolfGYh6ugTFPQ9Qza3k5dodhWBJ3cE8ZetnJRdnBXRdUoBqdtoTrdR1DFQwSTQ0TrsG4qcn/BNMAGafyxk+nKrC9aIDu4qubJEEGxECz6VoQ5mkQ6jzk/BgcoQvoYX+qrHqKSpWLnsvFYS8Delv7CJ0KkeT5kSBwkovnLfoJXiZ80tYXyFsG01NfZb0rqgG5PGj3naAGHmADSLkfLd1X4gsXhRsye4N5jjtsSwL6EyKrh+QIib6+P0U9TpEpirAs2JbWXlm+x9Gy7qdlUb8LZNrA2pmz1PmsSR7iDTvXDTzgBo0h2c2Np4cIzP9qZRDFy8hiDCWjoQg2hpr/4sbDcJvLKHh3Ib5Aw8kj1NmPMWq92GmV8X3FItIMuiVMk0S367YMGgG4iOCaa9BBVZW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under concurrent tmpfs metadata workloads, struct shmem_sb_info suffers
heavy false sharing across its first two cachelines:

- Read-only limits (max_blocks, max_inodes) share the first cacheline
  with used_blocks and free_ispace. Every inode create/unlink updates
  free_ispace under stat_lock, bouncing the line away from readers in
  shmem_inode_acct_blocks() and shmem_statfs(), and contending with
  used_blocks.lock during percpu_counter_sum() and batch flushes.
- Read-only mount options (notably huge and noswap) share the second
  cacheline with stat_lock and next_ino, causing heavy HITM stalls in
  shmem_huge_global_enabled().

Place the read-mostly fields, used_blocks, and the stat_lock fields on
separate cachelines. Although used_blocks keeps per-CPU deltas
out-of-line, its inline lock and counters pointer are still hot on
statfs and batch flushes. Move the rarely accessed qlimits into the tail
of the stat_lock cacheline to keep struct shmem_sb_info within 256 bytes.

On a Granite Rapids system running 64-client dbench on tmpfs (mount and
clients pinned to one 64-core socket, 5 iterations), throughput improves
by 15.5%, with no single-thread regression.

Reproduce:

  numactl -N 0 -m 0 mount -t tmpfs -o size=4G tmpfs /mnt
  taskset -c 0-63 dbench -t 20 -c client.txt -D /mnt 64

Signed-off-by: Wangyang Guo <wangyang.guo@intel.com>
---
 include/linux/shmem_fs.h | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/include/linux/shmem_fs.h b/include/linux/shmem_fs.h
index f89b4b151133..e30fb266ffaf 100644
--- a/include/linux/shmem_fs.h
+++ b/include/linux/shmem_fs.h
@@ -76,24 +76,28 @@ struct shmem_quota_limits {
 
 struct shmem_sb_info {
 	unsigned long max_blocks;   /* How many blocks are allowed */
-	struct percpu_counter used_blocks;  /* How many are allocated */
 	unsigned long max_inodes;   /* How many inodes are allowed */
-	unsigned long free_ispace;  /* How much ispace left for allocation */
-	raw_spinlock_t stat_lock;   /* Serialize shmem_sb_info changes */
 	umode_t mode;		    /* Mount mode for root directory */
 	unsigned char huge;	    /* Whether to try for hugepages */
 	kuid_t uid;		    /* Mount uid for root directory */
 	kgid_t gid;		    /* Mount gid for root directory */
 	bool full_inums;	    /* If i_ino should be uint or ino_t */
 	bool noswap;		    /* ignores VM reclaim / swap requests */
-	ino_t next_ino;		    /* The next per-sb inode number to use */
 	ino_t __percpu *ino_batch;  /* The next per-cpu inode number to use */
 	struct mempolicy *mpol;     /* default memory policy for mappings */
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
 	struct list_lru shrinklist; /* List of shrinkable inodes */
 #endif
-	struct shmem_quota_limits qlimits; /* Default quota limits */
 	struct simple_xattr_cache xa_cache;
+
+	/* How many blocks are allocated */
+	struct percpu_counter used_blocks ____cacheline_aligned_in_smp;
+
+	/* Serialize shmem_sb_info changes */
+	raw_spinlock_t stat_lock ____cacheline_aligned_in_smp;
+	unsigned long free_ispace;  /* How much ispace left for allocation */
+	ino_t next_ino;		    /* The next per-sb inode number to use */
+	struct shmem_quota_limits qlimits; /* Default quota limits */
 };
 
 static inline struct shmem_inode_info *SHMEM_I(struct inode *inode)
-- 
2.52.0


