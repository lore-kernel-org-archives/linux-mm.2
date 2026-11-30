Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D123606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JDQTfsBq
Received: by kanga.kvack.org (Postfix)
	id 6AEB76B05B0; Mon, 30 Nov 2026 08:52:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 65F4B6B05B1; Mon, 30 Nov 2026 08:52:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 574A36B05B2; Mon, 30 Nov 2026 08:52:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 381006B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:52:24 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C8A6A1206F7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:52:23 +0000 (UTC)
X-FDA: 85491924966.27.DDF4B9C
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	by imf27.hostedemail.com (Postfix) with ESMTP id A42F340009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:52:20 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=JDQTfsBq;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf27.hostedemail.com: domain of nitin.r.gote@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=nitin.r.gote@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796046742;
	b=QsYeYHkwJASAij/F20JAYTn7kAaSf+VBqEangxf4MJIqfezP5rWZMPH11X/oSfgjSv5g++
	rEfzhJx8MxAwy0kA9RYIxnuyvAKhg4Olo1iXglj4GG9ZiANF6URSQdbD4I9Qervu4z1byB
	52YrOqV7VFDjJRUGXyQqmDnAIUEvvF0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796046742;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=MjxkRDYPO9XtAVAPTG/WXZjK19sHR5ZoEfnlxS8JxJQ=;
	b=a8S8vHxUyyiZXQsiUN3Z3SmNBXG2Y88xExxcchbwS6RWQz+fUD+r+MgBFemLnIjEDj5p0O
	RHULBBnwG/bhG9dynH0WL/8TYi0JBftBY2qBLqDOc1Mnwt7S/2BLD82sZyeugwPzvcctBM
	GEm1ARQ8ewpR8C3OXJCbmEEuWo4bcpA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=JDQTfsBq;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf27.hostedemail.com: domain of nitin.r.gote@intel.com designates 192.198.163.10 as permitted sender) smtp.mailfrom=nitin.r.gote@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796046741; x=1827582741;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=MjxkRDYPO9XtAVAPTG/WXZjK19sHR5ZoEfnlxS8JxJQ=;
  b=JDQTfsBqsLN5Jq8yXFhXiTe4LbWqXunwpDp/c4PjT427qNveE2basOPB
   cLGzXZ+iBsxSvoJ3HsSPCpyQUInQHeF11Bu3ZPjx2WNsLeZWA2YNiDYOJ
   L+jY5mpeuuHjATGx5/Feq/jqteXxY6yUkqkuiqrfNhpSqqzfVdTrCFDME
   /Irc5ILZ+djPdeZ0p+NuI7kmTRPVLNlCsZzxjB6PGYwGIf2meIJRuPgMJ
   ABNw8fJDGDxzRxhzDTpprBJvXHxpepJ0tMNcw9b04ttUKjqPa+Flvbpi0
   rqJnW8a/pwYSaXsavpNxnKwdQUfgCTIP4BAAlsw7cUxBmomDeULeWTXPX
   A==;
X-CSE-ConnectionGUID: icwfB94aS6i/XAryn5Xk1w==
X-CSE-MsgGUID: o3jD3VtJQ3aYCwfqNk1c7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4768712"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4768712"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:52:19 -0800
X-CSE-ConnectionGUID: FSO5HuZUS8KwuqwTJ6UDjw==
X-CSE-MsgGUID: KKW1qbLhSmmTps0G+Yl2ew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="14943652"
Received: from nitin-super-server.iind.intel.com ([10.190.238.72])
  by fmviesa013.fm.intel.com with ESMTP; 30 Nov 2026 05:52:16 -0800
From: Nitin Gote <nitin.r.gote@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Nitin Gote <nitin.r.gote@intel.com>,
	Stanislav Kinsburskii <skinsburskii@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Thomas Hellstrom <thomas.hellstrom@linux.intel.com>,
	linux-mm@kvack.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH] mm/hmm: fix premature -EBUSY in hmm_range_fault_unlocked_timeout()
Date: Mon, 30 Nov 2026 20:01:49 +0530
Message-ID: <20261130143148.2164561-2-nitin.r.gote@intel.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: A42F340009
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 9woi46t3gi5krgx3hn8bajigu7tf9qyz
X-HE-Tag: 1796046740-978271
X-HE-Meta: U2FsdGVkX19x/NQSBMX5M1Y56kPvdVXH8d70VDNRv27B3AtktimL5d4kfFdOeFuxOgCHADTR+7bhjg+BnVMAM3uDiV6OR3yjFQk1fUg68Ix4kWo0I5gMkhZjFxEA8dqIKr8emgu3KMXYTCDkGYbN+LvLLKRhee8rPru6LNgbnxZ6aD3JT1MqAuTHbSegF7UBRYI8unwutzg1C5qUBk3H+P6B6R/seBmEHMsA/NXLAdoNM6MtKM5r/UiJ9oXPe2h9Ds3FdRQTWU563dV2yKEI/6AkL8O/5dtnTSM/6qpMSQavsYmjvmQJmEuuSw2efpNwDqoB45Dsb0HQMhu7OthpQYHnEb9VwQ6b1kHCzUJHAECQa5EAsOaiqpgntvFlzav8hXBcaRdlztcVS6KlIh7Hz1IYSF+9TwkDftrcTHXtnINn8R/zZ1J6wL1p3N6c3hFnPZxqvdtNXAJOzwrqdyB8vETDG5srpCKgUo7xXGmLD21XSLaIRnMCEeBCCIsuYoIsYhxmzaBskVexWo3fZLT0oibsRUsosgOfyBjimDFQQr65+8TK2THSaNKyilQZ2qbIlLgLY+IFB8b9ClLgK71qrvGdXSO4V6YWeMF8nh2qdEbHMVO5C1UL4rsVr7JLG6ZSudQcO5h67hS0Rij8Hx8mR8+4av0G/D0sGQ30s1ypjZQzLa/JfYxChJNXtg4Jx9v59JFlmybK4YK/by4Z6fi3hq3M2WHT4Y2839w5ZvHCaUIHrQY0/j2eASbhszatrrG7a7R/IlNcX8inY7QUN/GnwPAkatuhd7do76ZlTG2ktz0UZ4sL3OtXIFJJtDwuiSGaeHjFXaSry8heKgFpaxIMPtb3g/4Ol/i2lUwrUWCcg+Qir19prAhKWXN7P/RyeEBrUDpwvPEos0cNG0VU+pKLNvQu9Zq/RBaGR49fWLjIYcmdqHvlEI43N1BWCY1z6dML/afTT6id/zH3sOYy4Hv
 eg3LshWB
 mdYTdJAqd+L7v85lSZoGcl3oOnVtoHPB3uuetvurPDmn5aBknJv9BTYvn0QyRNj8cj0Gz2Uqn8uBgkbox+cEw3ZihaixrYOz3J9FuZ6ZVglLkRLFcvb4pn6TXN/dfoNoFQjgW4MM438RXdmRtxwbOmmIt9Vm9REHhb7JAvtakdNFm6c5U7gq6OQLDxWpdmiHnh5X8RkLK/FR3n60/2nQzzUDUVSlLxwpBToJ3LcipZuc6Hsyw4qRExCmF1pi6SkLkru7pbNT4RUGll10mSIAdsW2A2wpyE1TuMSTUpDzbcxNL7G4hprSN1LhtS85P5Pk8Un5n/o5Xztq1Ws+P0mGmUyq72qBKkc3IOX34MDdy/B49x3arWHf5mrwDYc0zXqtl0pqBgQPDdlj7/BiywPfAOm7FVq4o8fW5s5hpFYVdkCGMGRXtdcNriQC4ftoG8YUIm3G/cXUfDRRlJYmXTMI988NKf3TM+fQab9oZMJeEmi7MmWT/4JddMk25u8cNefIRRbfiDX/a1Q3dweRTC7SzxGrnOnxG1jkRqL67XQ3QUBVIEms6oTzXC7hi961zTyuyVoL1u0BVfknqUCfDFtroU1o24iVr9rr1UMlH7MRJ5MfCWLBr+tsq5KfSSi2DTz2M0QBvfkXRWnrlfDzQRHby2x/gxNVyAPwdZUchKPHxmLSUC+Bb//YLfJmrb6GEv/hIjufYbPBqS5lZZQq9ggyyCiFT/Pmb58CHniVY1etBLX8RAFPNGV/ZV67QI43uAYJp8QDz/PFegfOS92Q=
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

The open-coded loops that the helper replaced only checked the
deadline after hmm_range_fault() had actually returned -EBUSY,
so lock waits never consumed the retry budget.

This is seen with igt@xe_exec_threads@threads-hang-*userptr-invalidate*:
one thread's mmap(MAP_FIXED) holds mmap_lock for write while the xe
notifier waits for a hung job to time out. Another thread repinning
its own userptr waits behind it for more than
HMM_RANGE_DEFAULT_TIMEOUT, and DRM_IOCTL_XE_EXEC fails with -EBUSY:

  xe/xe_ioctl-CRITICAL: Failed assertion: __xe_exec(fd, exec) == 0
  xe/xe_ioctl-CRITICAL: error: -16 != 0

Keep the retry timeout, but check it only when hmm_range_fault_locked()
returns -EBUSY with mmap_lock still held, i.e. on a real invalidation
collision. This restores the behaviour callers had before the
conversion, and keeps the deadline reset when a fault drops mmap_lock.

Assisted-by: LLM
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9096
Fixes: 121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap lock-drop support")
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
index 9871d3c3cd07..e520424394af 100644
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
+			/* Only invalidation collisions count against the timeout */
+			if (ret == -EBUSY && timeout &&
+			    time_after(jiffies, deadline))
+				return -EBUSY;
+		}
 	} while (ret == -EBUSY);
 
 	return ret;
-- 
2.50.1


