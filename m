Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58D81606A320
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M28XfSBn
Received: by kanga.kvack.org (Postfix)
	id 981926B05C6; Wed, 16 Dec 2026 23:43:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9580E6B05C7; Wed, 16 Dec 2026 23:43:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7FA336B05C8; Wed, 16 Dec 2026 23:43:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3E4376B05C6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:43:28 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 865441A01D8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:27 +0000 (UTC)
X-FDA: 85552231254.15.F5DC548
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf21.hostedemail.com (Postfix) with ESMTP id 4D2E91C0010
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:25 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=M28XfSBn;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf21.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482605;
	b=JIf0u8KXWdCsHXTv9Hj0LQj/Yhjjnx7qmm4NyoMaUSgF+3y/ACEYnTtNVxtPUsqbww+HCN
	dlDncH/4sOiwVHGYi9B4wdApzKPjZquHPvI4hvRO2I9PjphYBqOadcmMEUcIviG7U0DSOX
	shCODlLuYrOUo0YClWpVQJVDJNi2WWg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482605;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KUqKIOJalcKGakKyvet2iLz2ci2vAWFeXNd+paoe8Cs=;
	b=2QHSWIwtG0qA1lLjiM12+GwWeLYiOGBJkVJPskzk7JMmRDGArVvcnGriRPh9845XI2kIzL
	xIlLy6vzKMdK2vI3zdlPNyn4uAyvK4ezD9G+kh/nzJBR/VQsVUdNWKTqaBhnaZ93RkXTfD
	tjVsfrXswd9nA5OcEguixHXxGqGinAE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=M28XfSBn;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf21.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482604;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KUqKIOJalcKGakKyvet2iLz2ci2vAWFeXNd+paoe8Cs=;
	b=M28XfSBnZexQYZflrBWEAYiUjtWmUAjyrUeWvL5qdD+Gb8nwMfo9KkwBER7DL4xXwCxKTH
	zEUju4zlJtfOwwD53oiB0j+KAq2OryT9z93I+LMjbaxIY6bU6sziFPRbMWW6/hf2V5OVi7
	EpxJMW6Kocb+sNSBHb4nokY5jtTOYR4=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-622-Vw_pyxXyNQamg2dP1YFWLA-1; Thu, 17 Dec 2026 04:43:23 +0000
X-MC-Unique: Vw_pyxXyNQamg2dP1YFWLA-1
X-Mimecast-MFC-AGG-ID: Vw_pyxXyNQamg2dP1YFWLA_1797482602
Received: by mail-lj1-f200.google.com with SMTP id 38308e7fff4ca-3b1d3d302b7so1132171fa.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:43:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482602; x=1798087402;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KUqKIOJalcKGakKyvet2iLz2ci2vAWFeXNd+paoe8Cs=;
        b=LPr4QcAls9KQURg3PuvO5LMZAemEbrJGfoyuKIKQAZjUtveLP1fjSTaew18vX7iu74
         GI900CBs1VZ0yAe99Uqh8cyxqeghTyRs8DaFbA/KH43MxQs65rDIJqSYZwcqSdahPxU+
         DKIYQJ8hSfBUco8tg1RywxhLwDDpA2urBeUdA8wmSfnAfqAF2F0Xjm/MeRpMSkQKqHGO
         6bUyBKWhN0micRXigiimsTRd+U4Lnps8LP9tyCwtmJrTUsidhCgWCpbXY5inG6PXxMe9
         TzybGIDbqwCf5j1Z2N8wYH7QYj/BetfpeU+BJA61EcZqdmHIyXLHVDYcCFTUuRi/9rfn
         ovQQ==
X-Gm-Message-State: AB4q+uE8fYV3i/o4edwIpmSwy6smLTBzCD0kkAvrrXsmUVW3sGTbv0AQ
	njHEOLVr74r03t4VCg0DRT/qn0XUMXvlHMkI1mo8NVivR7zyVb/UB0PZSRTgYZJtt1QWbh43mts
	RvjXZaTEXvS+7hZ2O2f7L2BApwK6t4pg5TfvPq1Aji9xcffO+ivOm+OPQIAv44y6otTurwq6MzP
	ZXtcUIJZh7uJ1VyAUF8GO3kBewi6xTxCkQGEWmRA==
X-Gm-Gg: AZFdTZfS/AbhlhuMe2P+x9TuEaQGm+gMvMcXsv9Y0Xpg6NQvZ1EVEcX//ydBpcwblf8
	fAJ3ErLzClb8N8hnJ5mlxRL1t3YlZ0g/S7Vgph2iPWPqSKse15+bsezD2Fo6GVmXyhMtyAhmGhk
	ZOe17F29uvFe21ov4Y/tPph26WeVEzgcD5Fh5Sf/zBKlNq0EMyq9i8DqCBfRhridCfmRRm1Gm+1
	+ns6VpM2LmVj/0F4iUPCHPKVqaMOVimSq+eTrBvzF4mGu5QfqiZ9Yw/NMjVlc/0K4aJ/sLWGKHf
	IfEBzPeZ3U3nh5Em3nnQU5rzsWIpqHU3GHBjlpAe35boRIG4UUfAwRSS1CJg8UGa0DfDFhbDAv9
	d50zNUL2jsiXlmZhF64U56ZWLy0M5uDrQO9JWrswS3n1Q9QrgtQmLYUuWNsIdo7+m1SY4rL4z/o
	+gYYmk
X-Received: by 2002:a05:6512:6186:b0:5c5:4c60:d536 with SMTP id 2adb3069b0e04-5c55ac69384mr170499e87.7.1797482601500;
        Wed, 16 Dec 2026 20:43:21 -0800 (PST)
X-Received: by 2002:a05:6512:6186:b0:5c5:4c60:d536 with SMTP id 2adb3069b0e04-5c55ac69384mr170470e87.7.1797482600873;
        Wed, 16 Dec 2026 20:43:20 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:19 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 14/19] Documentation/mm/hmm: document migration through hmm_range_fault()
Date: Thu, 17 Dec 2026 06:42:03 +0200
Message-ID: <20261217044208.3464597-15-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: dVHJOaFU90c0gcqDDgjkOIJuuNLkIYN65Uzl8rg06Ow_1797482602
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: qcinedksqnszwy9f9ecx8z91h168b9ek
X-Rspamd-Queue-Id: 4D2E91C0010
X-HE-Tag: 1797482605-832267
X-HE-Meta: U2FsdGVkX19ZbvNd9xUDr3bq2SN717jAeLkhmBS6eGqfRa/YxUH1AoNfJtEbx07Bp3khrf+oCwr8wYF144PIpHpaWahgaeQ72s0/Vfh/9fFKee8SFRBRs5rGr+330P8zYbHjW9wD8WI/wRMQ4qXzu+fn4/HabqaISiQuELIGIvDvLlGzMVHsOFlJASeJ/MRLhZWecjh4yB57X2HIRkyegfLYm4/m7lJGIsCMypLT3ptNky2nE8o17v6MEEpxjEV0HQNHGQ8D3RC15Wzzp1/8yRnA+xv/6adqo9D33n30wwcUfL9oQUxDfAMyzPKX00pGUAHNG7laIq6UaSovHWeN+gr7Z2BmAPsytxWVsdO1hN9PlcC+ihQOsVkBMUGb0tf38ICaH1ySACBXyk+040UeTSHeCd8LiAhD9YSHpvwE7xKwDzc97NvypRWnh4WsvllS08Rvb9jZU79JDl+qDx1qKXYLYImkrj+/BCYSwZxm0yUBDxlNrSL1XYakBpSrULqNA1PsvLUeh539ncKwInnel1R5ZRNrxyyUXxd61ufzMez9KIcaVbEBvkgwlpbsRbqlhyUyba5I+mVa7MKIvi5ESoTjG9rSdLlEGSY/IJp8r8s+Yotq57t1k/B8n1yMPn6wN6vMNccCUZd6DA+ZNIOxHfZ/bVe1wBwz8Y+pNT1OElB7XRuf4c1yFIgm8i6W+FD/DdvlzEnifp4cW20ppPPX/L/ZSm0M12W28Sz8/TP0f+PFFIuo7ciG7reABGM4opjNjOtfVh6zv2mON7WbIEgWFGQbcmW6l8E+Tliq3zKjqNokuTiTJWCSWpxjmE2ys6QcxTe2pJOIcPjflqggTbAFB/FCAUF2dY+wl73U7wtWTgeSVCLIYRDYTu52KIEdg4s3J3c01yC9VTCdJV5jJ3xJgp6g5aZ5f0zW9nlrXnJBfqp0kdijFfeWM/bte332B48NoGOfGIs9AEH4em95YlV
 sUubwLPV
 aIqeNJd5kjLI98ruLwwLMY87Blw2p81zKnSoxB3SnVubJWN7mmNd6IWgFyA9zTk6uZHvlwhNX5zZo5A7kHPGInXJ/FIdTPiwl+xUEYLyjpcdUUI74XowRwMic7jlWY9fVryVg9IuImuH/1WXnK33wmo+EGVgT8DYjvw5GlrAyxVnqLDdhj5ybW7NmQLS6skMVyoNOjWIMn7B8NsgIGXlCb7iVb2HxUchc8BKNv+K/LFa5GA2/YvG9e/1rmENsOCPbzaTf99dBEN6hRCy5xpigCfn/Tt3GBBCMtChGBceeq6BfLqypbDT3JW4VYIn3r6x4ABE0SlmxgEgXRv9ndQ97pkdszAFmlw7fQdhlWOi/oga7nWizPHNsmVjxEdu4eCshOwD6y14manN/q0tLNFiBLs3Y3++XxdMHEvwb5nKYyxufTgIsgNLt+ODwBd4wGOPsnyTxkfbkYf8a1u1pzXusb6WVOymSjGc9yqvrPGkgSuNfCYMqUBBqyH8hTUte8c3ZgG5eF4DqIwa8VDt+/PnNSrn8gZGwOnEdcd0N3hv3ReXqW1vFMv0Umal1zhZbyTd8S4SD87oLfnYVIzTZ2XzgXna/dl9MVaFRgmP6JbFhY8L3TcZft1K7a59b3A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

With this series migrate_vma_setup() collects through the
hmm_range_fault() page table walk, and drivers can collect directly
from hmm_range_fault() for migrate on fault. Update hmm.rst to match:

Describe what migrate_vma_setup() collects, and that it doesn't fault
in missing pages.

Correct the lock_page() wording: collection only trylocks the pages,
and a page that can't be locked is not migrated. Note that
migrate_vma_setup() now uses the hmm_range_fault() walk.

Add a section on driving the migration collection phase directly from
hmm_range_fault() via HMM_PFN_REQ_MIGRATE and migrate_hmm_range_setup():
the range and notifier requirements, how collected entries and holes are
marked, rollback, skipping only the driver's own MIGRATE invalidation,
the mmu_interval_read_retry() duty, best effort collection (shared pages
aren't collected when faulting), the rule not to take, until
finalizing, a lock that a task faulting on the collected pages may hold,
and that nothing stays collected on an error.

Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 Documentation/mm/hmm.rst | 136 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 134 insertions(+), 2 deletions(-)

diff --git a/Documentation/mm/hmm.rst b/Documentation/mm/hmm.rst
index fc1b8dc19825..1a9a55bef6df 100644
--- a/Documentation/mm/hmm.rst
+++ b/Documentation/mm/hmm.rst
@@ -348,6 +348,12 @@ between device driver specific code and shared common code:
    Currently only anonymous private VMA ranges can be migrated to or from
    system memory and device private memory.
 
+   Nothing is faulted in: present pages are collected, empty entries of
+   anonymous vmas are collected as holes to be filled with new pages, and
+   pages that are not present (swapped out, or another device's private
+   pages) are skipped. Drivers that need missing pages faulted in collect
+   through hmm_range_fault() instead, see below.
+
    One of the first steps migrate_vma_setup() does is to invalidate other
    device's MMUs with the ``mmu_notifier_invalidate_range_start()`` and
    ``mmu_notifier_invalidate_range_end()`` calls around the page table
@@ -364,11 +370,14 @@ between device driver specific code and shared common code:
    entry results in a valid "zero" PFN stored in the ``args->src`` array.
    This lets the driver allocate device private memory and clear it instead
    of copying a page of zeros. Valid PTE entries to system memory or
-   device private struct pages will be locked with ``lock_page()``, isolated
+   device private struct pages will be locked (only trylocked: a page that
+   can't be locked is not migrated), isolated
    from the LRU (if system memory since device private pages are not on
    the LRU), unmapped from the process, and a special migration PTE is
    inserted in place of the original PTE.
-   migrate_vma_setup() also clears the ``args->dst`` array.
+   migrate_vma_setup() also clears the ``args->dst`` array. It does all of
+   this through the hmm_range_fault() page table walk, see "Migration
+   collection through hmm_range_fault()" below.
 
 3. The device driver allocates destination pages and copies source pages to
    destination pages.
@@ -427,6 +436,129 @@ between device driver specific code and shared common code:
 
    The lock can now be released.
 
+Migration collection through hmm_range_fault()
+==============================================
+
+The collection phase of migration (steps 1 and 2 above) can also be driven by
+hmm_range_fault() directly, sharing its page table walk. This lets a driver
+fault in and collect a range for migration in one walk, which is useful for
+migrate on fault.
+
+To do so, the driver sets ``HMM_PFN_REQ_MIGRATE`` in ``range->default_flags``
+and points ``range->migrate`` at a ``struct migrate_vma`` it has filled in
+(``flags``, ``src``, ``dst``, ``pgmap_owner``; ``src``, ``dst`` and
+``range->hmm_pfns`` have one entry per page of the range), the rest of it
+zeroed (``fault_page`` must be NULL). ``range->notifier``
+must be set and ``range->notifier_seq`` must come from
+mmu_interval_read_begin(); hmm_range_fault() fills in ``migrate->vma``,
+``start`` and ``end``. ``migrate->flags`` needs at least one
+``MIGRATE_VMA_SELECT_*`` bit. The range must lie within a single vma, otherwise
+``-ERANGE`` is returned (``-EFAULT`` if it starts in a hole). A vma
+hmm_range_fault() can't walk (``VM_IO``, ``VM_PFNMAP``, not readable) gets
+``-EFAULT``; other vmas migrate_vma_setup() doesn't handle (hugetlb, DAX,
+shadow stack) get ``-EINVAL``.
+
+The mmap_read_lock() has to be held for the whole migration, since the vma
+must stay stable. hmm_range_fault_unlocked_timeout() can't be used: it fails
+without collecting anything (don't call migrate_hmm_range_setup() after it).
+
+Usually ``HMM_PFN_REQ_FAULT`` (and ``HMM_PFN_REQ_WRITE``) is set as well, so
+missing pages are faulted in before being collected.
+
+Migration requests come only from ``range->default_flags``:
+``range->pfn_flags_mask`` must be 0 and ``range->dev_private_owner`` must
+equal ``migrate->pgmap_owner``. ``range->hmm_pfns`` is cleared before the walk
+of hmm_range_fault(), so per-pfn input, including ``HMM_PFN_INOUT_FLAGS`` such as
+``HMM_PFN_DMA_MAPPED``, is not preserved across a migrating call.
+
+hmm_range_fault() collects the entries the same way migrate_vma_setup() does,
+taking a folio reference, locking it and installing a migration PTE. Collected
+pages are marked with ``HMM_PFN_VALID | HMM_PFN_MIGRATE`` in
+``range->hmm_pfns``. When a large folio is collected whole, only its first
+entry is marked, with ``HMM_PFN_COMPOUND`` added, and the following entries are
+0, as with ``MIGRATE_PFN_COMPOUND`` in ``migrate->src``. An entry with
+``HMM_PFN_MIGRATE`` but without ``HMM_PFN_VALID`` is a collected hole (empty or
+zero page) that the driver may fill with a new page. If the page tables change
+while locks are dropped, entries collected earlier are rolled back when the
+walk visits them again; entries it doesn't revisit stay collected and are
+released by migrate_vma_pages() and migrate_vma_finalize().
+
+The walk arms an ``MMU_NOTIFY_MIGRATE`` invalidation, with ``migrate->pgmap_owner``
+as its owner, over the range it collects, and ends it while hmm_range_fault()
+faults pages in. The driver's interval notifier callback must not call
+mmu_interval_set_seq() for that invalidation, or every migrating call fails
+with ``-EBUSY``. It may skip only the invalidation of a migration that this
+notifier itself is driving: the event, the owner, and that the migration is its
+own (dmirror_interval_invalidate() in lib/test_hmm.c checks the migrating
+task). Any other invalidation, also one with the same owner, is handled as
+usual, or the device keeps mappings of pages that are migrated away. The skip
+stays in place from hmm_range_fault() until migrate_vma_pages() returns, which
+invalidates again when it fills holes. While it is in place, the notifier's
+sequence doesn't advance for this migration, so no other user of the same
+notifier may run meanwhile (lib/test_hmm.c runs a dmirror's ioctls one at a
+time), or the migration uses a notifier of its own. The task check also matches
+a migrate_to_ram() that a fault of the walk itself runs, if another user of the
+same owner moved the page to device memory meanwhile: the driver's
+migrate_to_ram() declines then, while the task runs a migration of its own on
+that device, and the walk reports the page as the caller's device page
+(dmirror_devmem_fault() in lib/test_hmm.c does so). The driver then clears its
+own device mappings of the range itself, before copying.
+
+As with any hmm_range_fault() use, the driver checks mmu_interval_read_retry()
+under its own lock before mapping the destination pages on the device. By then
+migrate_vma_pages() has committed the migration: on a change the driver doesn't
+map, still calls migrate_vma_finalize(), and retries. A cheaper check
+(mmu_interval_check_retry()) before the copy can still abort the migration
+instead, see below.
+
+Collection is best effort when migrating: a folio that can't be locked is left
+as reported, as is a large folio that can't be split; the rest of its pmd
+range is still walked, while migrate_vma_setup() used to skip it.
+Entries under another migration are left 0, since waiting for them while
+holding collected folios could deadlock. For the same reason, once folios have
+been collected nothing more is faulted, as a fault can run another driver's
+migrate_to_ram() that might wait for them: such pages are left as reported,
+while an entry that can't be faulted in at all still fails with ``-EFAULT``.
+So before collecting anything in a pte table, the walk faults first, in one
+pass, what that table needs, up to 512 entries (a whole table with 4 KiB
+pages); what a larger table needs past them is left to a later call. A driver
+retrying the rest can keep each call within one pte table and 512 pages.
+With ``HMM_PFN_REQ_WRITE``,
+a page still left read-only (e.g. shared copy-on-write, past entries collected
+in an earlier pte table) is not collected either; a later call faults it in,
+so a driver calls again, typically on the device's next fault, until it gets
+the access it needs. A write to a read-only vma fails with ``-EPERM`` before
+anything is collected.
+Empty entries and the zero page of an anonymous vma are collected as holes, to
+be filled with device memory, without faulting, except in a vma registered for
+userfaultfd missing faults. Drivers check ``HMM_PFN_MIGRATE`` (and
+``HMM_PFN_VALID``, see above) per entry.
+
+Faults by other tasks on collected pages wait until the migration is finalized.
+Between hmm_range_fault() and migrate_vma_finalize() the driver must therefore
+not take a lock that a task faulting on those pages may hold, e.g. one taken in
+its migrate_to_ram(). Its notifier lock is taken as usual, e.g. for
+mmu_interval_read_retry(), but not held across a call that can sleep and
+invalidate (see migrate_hmm_range_setup()).
+
+After hmm_range_fault() returns, the driver calls::
+
+    void migrate_hmm_range_setup(struct hmm_range *range);
+
+to translate ``range->hmm_pfns`` into ``migrate->src[]`` (``migrate->dst[]`` is
+zeroed), initialize ``migrate->cpages`` and ``migrate->npages``, and unmap the
+collected pages as migrate_vma_setup() does (migrate_vma_unmap()). From here on
+the ``range->migrate`` struct is ready for the rest of the flow (steps 3
+onwards): the driver either completes the migration, or aborts it by calling
+migrate_vma_pages() without destination pages (``migrate->dst[]`` left zeroed),
+and either way calls migrate_vma_finalize().
+
+On any error, including ``-EBUSY``, hmm_range_fault() leaves nothing
+collected: it restores the original PTEs and releases the folios itself, and
+the driver just retries or gives up. A migrating call does not resume a
+previous attempt, so the previous one, completed or aborted, must be
+finished before calling hmm_range_fault() again.
+
 Exclusive access memory
 =======================
 
-- 
2.55.0


