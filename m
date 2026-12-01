Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04CBB606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 12:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XxiC5jaO
Received: by kanga.kvack.org (Postfix)
	id 17B3B6B05B3; Tue,  1 Dec 2026 07:26:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1051C6B05B8; Tue,  1 Dec 2026 07:26:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F0E8D6B05B9; Tue,  1 Dec 2026 07:26:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C4CC16B05B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:26:04 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 56A96C0E97
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:26:04 +0000 (UTC)
X-FDA: 85495336248.04.F06B377
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	by imf31.hostedemail.com (Postfix) with ESMTP id AC8C020009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:26:01 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XxiC5jaO;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf31.hostedemail.com: domain of nitin.r.gote@intel.com designates 198.175.65.14 as permitted sender) smtp.mailfrom=nitin.r.gote@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796127962;
	b=SiIqbTF5pjtuLZktmMVI4XE9Zq18Hiv8ssrGqqMHwFT6BQtDwrlc9zCF3h4qEcww8S1Nzi
	5bDQZ6QXnftPGXAPflWhxBmiMMj3/fk5ssGzgvrvdxUaZxgkt87S8Jb2KaC8v4fF0lFQ46
	jgMps4WrXFxPAc1Ei2RNIINtPpkfNeQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796127962;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=jrLBx4DpMx4OCB/c62Td3LnmL7wZWDKpIJ7nyCwJOnI=;
	b=tuF/y3rwC3HmzbVkwie3Z5tJZRsFIBvWj19pHD6VBHKc4DSE3esDePWMJ+8aQHsnMF+4Rt
	6GiJ3f1IELrLqpB7OBf4Q31sn7qAby01hm7PwsdX4IJ/IRJ+G8h0oNFG7z1Iu70NLoUPpr
	/71Hkyy22DQmPkkWLSoeaOfEcmFuOQQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=XxiC5jaO;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf31.hostedemail.com: domain of nitin.r.gote@intel.com designates 198.175.65.14 as permitted sender) smtp.mailfrom=nitin.r.gote@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796127961; x=1827663961;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=jrLBx4DpMx4OCB/c62Td3LnmL7wZWDKpIJ7nyCwJOnI=;
  b=XxiC5jaODmfQWlaqDCdawW2UIdP3OhIHy3CK74t+uBHgg5V4+UQizEJv
   BfjfIf54+ufcAj/513PjS0qzTjsnJ+sLYcWdB+HaxbkzwgKHxzxhpcdNt
   898TbOw6NMr84yZezFHCj6gsmI+qWYz5xeNtadvycImi44ovIyxu7d8BL
   zqwlSUPo5JIVNeg8QLMNSGSUJ7bPcr6zqzKRcaqbPZaMlQ7N/Gv3EX6z/
   yye2qhYjF/vp1nU21P9sScW5RaqH9GXCVHPoQMpbMhhQBoNFzfPH197fC
   /FPq/3hfKtDnFUvXwaBQFitDp6spJNm6B2tVhVtNCbI7yupPsm3z8mDkZ
   g==;
X-CSE-ConnectionGUID: omDipcN7TSSWB9/53WkVDA==
X-CSE-MsgGUID: 8qdMGUWrQ3ujsMJeGCf2Qw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4911212"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4911212"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:26:00 -0800
X-CSE-ConnectionGUID: dDLkGrmRRVGDUBHH9ksmuQ==
X-CSE-MsgGUID: /j9Q4t9CRZKRedhsD87adg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="14856213"
Received: from nitin-super-server.iind.intel.com ([10.190.238.72])
  by fmviesa012.fm.intel.com with ESMTP; 01 Dec 2026 04:25:57 -0800
From: Nitin Gote <nitin.r.gote@intel.com>
To: skinsburskii@gmail.com,
	intel-xe@lists.freedesktop.org
Cc: Nitin Gote <nitin.r.gote@intel.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Thomas Hellstrom <thomas.hellstrom@linux.intel.com>,
	linux-mm@kvack.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH] mm/hmm: fix premature -EBUSY in hmm_range_fault_unlocked_timeout()
Date: Tue,  1 Dec 2026 18:36:28 +0530
Message-ID: <20261201130627.3544416-2-nitin.r.gote@intel.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: kana1deeom46mibgahnbdj8mzgfqyk1k
X-Rspamd-Queue-Id: AC8C020009
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796127961-6585
X-HE-Meta: U2FsdGVkX191+j21/2sMnt0gHAoEOc1EKutTZz579T0wsHg5Tr//W2vwiUhhnRv/6bd5gBBdk/PHLLFfI5FEL4l/G7TWFDFRQd4vjGUIm3LyAYUGFYqydJUYIrMZhz29Fx9pNoxqiCic5nT3g4SDn2W2G5gZlbVcJ24KuYzYiTGnB7n9M95UWVgUe//DvraPRUPpfEzEaCLlIUYEawZgw+hl2KQ766UVCz1Jk0aIARkHyeDrV31N0U6wJWIUYPmanF+5nmiCeQjniwGnglGBtFAKkLwtvPE9BfztPMd7taFPiIeu4GAkkFcEpm3rZCbTiIPengtW29wKG0VB7MFzF12Fh2ifZ/WvpwHMDKkWh4kCPsc9R+Ce8m5UZVH+vS7P+lpTAXKl9M3wxr2eEK6g3yJMrRDDAfPxsD6L1shpa3+RIT7StC3agz3nlRg5iB1mohxfGE+prsxJo42fGUXEixtFQpzzT5OiG84BGLIkSdTPXH64He+5JXxebZQcQiOuA5JyTOKDajxZ36mx/tizZ9oYOExNQ+mIolxTS9wI7bHVFG2+U8cj8VT9J0upu+YAl922FSUK3JAZZ64LAZAx7UhCkDJh2J1/gAcwJIODv36BrWPfN67tPCAH6gKG5vuOjSz7Gq/sN5pA+2QBuAaVtolwc1rcGyGkQTOPmeaLuOaO9u+rraJmOxvnODO5N2WXBLd3YDvioFf9b/SoG/4LVh+Mz9RgdclzV90mS7R9jPF/xgZUah879TRGn4THqxuGh7tP+On1vtlS4oYLzY0khZfsbni+JdWuBqK2Qo2egRCLMmkzpDDax5liAH1NiAAUCAtY75+NixwXtpU6AhEMh0FOw5Gd36X3+DiOHuJKdXoYiHzLwgu+8zs0+ZcunFbZysI7C2XSr9DDPDpojpxIvyJzW6Ec/PzlPb4AegwD5BOAl3x9ytYQnHl56Zlw219R3KiZ9aKPXRbMUjwCaKR
 3QosZDl6
 y8yRY8TRf1SbZVM5ETcBOXdVBU5e1GZUib/LWkq84tqIyZBB637o+lxN/g6OlyCPTpsYUIWeNoi/LpVY6fkISsk5hqarHjEWjZ4/JOjM4i2pFACx+AgCoco6P6T0w5lfmxJdQS2SOdRLs6srOC3c4KTD+mvRdWL2iZVYHeFqogYm9xPik2SlscIjAqqmmcwiZK49aG8fKH3u7E5HT3gu/VwN8gH050T+3rfmmIuZDrzozTzsCjl0ugGI/HY702muADoyov931Dc+egUQHxzrIRAfBYNYK1dvwiYkJTyDMLkzt1yyjtzaZq5/lxRs2AWwg4/g6YgKg9ge9sCtwOy1bQvT/hqTiybapWijlvK2acU2xVOdabhLkwhz+0ybkT6pXmplDaKPGyXjklplNMbIyC/8hxZq6SXFko+Y2Zqkm5khAM0qectKSrAmso6WiF7d/dYfrkdoJBPWTHHIajQOL0SCbIiTGIJMjWnwcfcCSXAKSi7+ebSNUtalF69nJ14sGH80PoUJVUpldpfi/wERAtiz18YIXMkj6DQBrJFj/BTinAsYl4v1gGTLF5dLNFWaaQARZ6ZlqCy6Fnq7yDV6U6uB2QfH086x8IinjFpF9IIYjcl7UMIeQMHt7ZOuG+qnSCX8eNkCM/aOFAiohOYrao8qVeEsXtmbDyr9cco2J3UoQxOfDSRamlmqYq3RnoPRj1mQv/T2eGCDtxAHWTJgUq03q4de08gC+EpzeNloWMgZpbBR3D3ZKhu+lHA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hmm_range_fault_unlocked_timeout() starts its retry deadline before
mmu_interval_read_begin() and mmap_read_lock_killable(), and checks it
before calling hmm_range_fault_locked(). Both calls can sleep for a
long time if another thread is invalidating or holds mmap_lock for
write. Today, if that sleep is longer than the timeout, we return
-EBUSY without even trying the fault, although nothing invalidated
our range.

This is seen with igt@xe_exec_threads@threads-hang-*userptr-invalidate*:
one thread's mmap(MAP_FIXED) holds mmap_lock for write while the xe
notifier waits for a hung job to time out. Another thread repinning
its own userptr waits behind it for more than
HMM_RANGE_DEFAULT_TIMEOUT, and DRM_IOCTL_XE_EXEC fails with -EBUSY:

  xe/xe_ioctl-CRITICAL: Failed assertion: __xe_exec(fd, exec) == 0
  xe/xe_ioctl-CRITICAL: error: -16 != 0

Time spent waiting in mmu_interval_read_begin() and
mmap_read_lock_killable() still counts toward the deadline, but only
check for expiry after hmm_range_fault_locked() returns -EBUSY with
mmap_lock still held, i.e. after an actual invalidation collision.
A long wait therefore no longer fails on its own; the fault is always
attempted at least once. The deadline is still reset when a fault
drops mmap_lock.

For drm_gpusvm_get_pages() this restores the behaviour of the
open-coded loop the helper replaced, which only checked the deadline
after hmm_range_fault() returned -EBUSY.

v2: (Stanislav)
- Clarify that notifier/mmap_lock wait time still counts toward the
  deadline and that expiry is only checked after an invalidation
  collision
- Scope the "restores previous behaviour" statement to
  drm_gpusvm_get_pages(); the old drm_gpusvm_range_evict() loop could
  time out before faulting (Stanislav)

Assisted-by: LLM
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9096
Fixes: 121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap lock-drop support")
Reviewed-by: Stanislav Kinsburskii <skinsburskii@gmail.com>
Cc: Stanislav Kinsburskii <skinsburskii@gmail.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
Cc: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org
Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
---
 mm/hmm.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 9871d3c3cd07..dbaedd5e4c1b 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -815,15 +815,15 @@ int hmm_range_fault_unlocked_timeout(struct hmm_range *range,
 			return -EFAULT;
 		}
 
-		if (timeout && time_after(jiffies, deadline)) {
-			mmap_read_unlock(mm);
-			return -EBUSY;
-		}
-
 		locked = true;
 		ret = hmm_range_fault_locked(range, &locked);
-		if (locked)
+		if (locked) {
 			mmap_read_unlock(mm);
+			/* Only act on an expired deadline after an invalidation collision */
+			if (ret == -EBUSY && timeout &&
+			    time_after(jiffies, deadline))
+				return -EBUSY;
+		}
 	} while (ret == -EBUSY);
 
 	return ret;
-- 
2.50.1


