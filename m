Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1686606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CuvOP4Iq
Received: by kanga.kvack.org (Postfix)
	id 12EE56B05B2; Mon, 30 Nov 2026 23:55:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B8ED6B05B3; Mon, 30 Nov 2026 23:55:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E9ABA6B05B4; Mon, 30 Nov 2026 23:55:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 864356B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:55:57 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EE7171A06B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:55:56 +0000 (UTC)
X-FDA: 85494201912.02.88FC2EF
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf16.hostedemail.com (Postfix) with ESMTP id 74EED180006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:55:54 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=CuvOP4Iq;
	spf=pass (imf16.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796100954;
	b=kBsg1QkCL3wkTyBEm8sLC2LIIBpBUBzppV416iwIARm9d+3a8aOBZeCoS7N3ZS8m1FIlyr
	2z82w/jyp+cvF4R4Vp57ykUEpA0sSUOYzyv1u7yAA5P5C/D1+DyW1vjTnaG9UN7hsbWHsq
	kRc09J3rPlew+FQRRXtZL07gOrLvAZk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796100954;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=/sT13BPsPIlzj/MFkRiFAFuXYVtcUmHBePoPeIogBHc=;
	b=0Y8S5SXkE47VLAtGI8ExNLWQD9i24iC6IdYGWSx0uPVgfXoz305qwYe92302/pP4d1u/WH
	GBE98tfAy87inqWe04jIJ6Oko3DE3/SA46Yhg7R14JpPNYIdHp0UDTROFB55E9q2tyWLw2
	7PHmFRXGOOzwZux9bwuRTlLuoh8EeeA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=CuvOP4Iq;
	spf=pass (imf16.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100954;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/sT13BPsPIlzj/MFkRiFAFuXYVtcUmHBePoPeIogBHc=;
	b=CuvOP4IqpnUTbePAYVVxxHxxq4RlB9pkE4dFFZ2XabZcDDJiPg9eD63vqrSCBh0GZh0Mfv
	Qmz5NBnsW9c/wrOUpGW6AfoDrKUyPRucJ5NOL0NPJB2t2BweG3Ympm+6UxdQTPpXJJfHEk
	m7JSI+7kC3WzvsnO6dOau3p6Y6dcluk=
X-MC-Rep: binary re single
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-81-Lg_nslpYOgydmYmLlkdBHA-1; Tue, 1 Dec 2026 04:55:51 +0000
X-MC-Unique: Lg_nslpYOgydmYmLlkdBHA-1
X-Mimecast-MFC-AGG-ID: Lg_nslpYOgydmYmLlkdBHA_1796100950
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3ab2f8ce13dso64334521fa.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:55:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100950; x=1796705750;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/sT13BPsPIlzj/MFkRiFAFuXYVtcUmHBePoPeIogBHc=;
        b=ntgM88RVMffH/MOnpTs9e/2Hxurb+0zYAqFZfDEem/TXwxTjEFmJpb6UUr9Nt77JIv
         xdHV6L1J0w1Hx09dQ2VKWIlxy4UUT1UZhOUbpZdDXL4Lxw4ZJkypmgqceisjOqGNr/Z3
         lV3uNSlwpANBflu0DE8fKpt6GJh9rxX/z5Lhd0EiIDuGA39a7dsObqNIDe2oqKs9Pzx+
         1xfrz9UosaTfHsR3AqMIyuarWG+dCBp9JgSI8WQufbe+tZ/JhYIUjREqag8YQ+00s5co
         9AGnPWNOD1Ts4TB9QOjxvGB2RFw5b06CMsBoPGGmOcc68ZNTyLXluzB5FvR38wHVoc9u
         Bj6g==
X-Gm-Message-State: APuU4Z/3hmALzknSpuxzxU8LMs8WxD4DRewCH5urclNIdGtJZuvPTSFS
	a4azLlZIQGeU3U6JxZHys85VBuIrIH1gD2lUNTwBV0iqmwnDOp3mMm40/MPQX+jr6wXPrMyw2pR
	nfs2nllR6EJB/JM++8iKXE17MucY7r3ro5MlHN2cUX9TNb+ZsVIFC7ffLSQoxq2Zvoqh+Ws3YmS
	QqZHmNcICYgiLj2PFCKt1gS0Tr1TFPbYtBRcijHg==
X-Gm-Gg: AZFdTZdLB1SaJVNLvMOQBQDyfsZeAPQc3oWQaXgytqMk6+qvt17E/DxT3GatMW0a7yB
	K7TMBBxuNMpzsBBtCi9I2rbnI1xjLngIHj0f4kDIxBMEb5NxKO+YH6+/TWbfCooGmP67WTU1T64
	aBUvOMRFSO1RIGEbjbI2HDhtHBS2Sl5KYCLADfWidT1yxmaCg7Teeykicdos5uA8tZUyQon2O1S
	bYyKjqw2Vo8n+dTqFgZt19cMjJZV8dVmJZtbyjZBHf2jMNG1LH4f1k7Z05UqRTKtCHrQHOd+ZGH
	JYWmoZBpoSygIeBSAYrB0KD8mMd8FztioNxvKYuJ6APeJH6l++R0vioPycUYPSEHsXafI3PnRF4
	9LRzjwJraDI+3tN6tpuvl2Zt0ULlfyugDKn46SY08Lv+CfrcbT7aFipNX7iSl2ROZnT126A==
X-Received: by 2002:ac2:51ca:0:b0:5c1:4d61:2106 with SMTP id 2adb3069b0e04-5c1bc8a616amr7949092e87.20.1796100949758;
        Mon, 30 Nov 2026 20:55:49 -0800 (PST)
X-Received: by 2002:ac2:51ca:0:b0:5c1:4d61:2106 with SMTP id 2adb3069b0e04-5c1bc8a616amr7949062e87.20.1796100948957;
        Mon, 30 Nov 2026 20:55:48 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.55.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:55:47 -0800 (PST)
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
Subject: [PATCH v18 00/14] migrate on fault for device pages
Date: Tue,  1 Dec 2026 06:55:17 +0200
Message-ID: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 1DgkGs1WNyrYH_Euy8KcKO-jzKAQkLE0vLDpmeX1A9I_1796100950
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 74EED180006
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 3adeojp89t8tf9cryrkyzpz9nqnfb7ay
X-HE-Tag: 1796100954-127239
X-HE-Meta: U2FsdGVkX19UzCl+cFr0lIOG4DDGDAtFAwbROoOToRhReG6+oHJU9GEUri65tkxOCQMiKgCN211GcQAVnLj2rnMOcF81EPa+PaddlvY8Ifk0cCjassro0nyZwjYCAFUqJZMVbg+LhOQPqt37+5Ei/EpccQoEEQRH4fH5dHi4GIX4Z+i8t7DX15Xo4yY+AJR6OQcosBa62AslqZnbF0XupSYsSUEXPpFcsmRwSPWXSwlGvBtKUujk2NuK4qtOcdKXxxT9QpssN9Nju0twhw8m7CzYbBVIi148KkwaQ4VJaoS/aRuwY04gBe0h0m4ijWBOphjkv0zG8+WZ5GHHvW5ljSV+3brLW9pqufGjo4syiQy01SEM/B9DAr6iEwylMi4VKtnMiAxMnr+m7+aR7TLBQgMnlhx+MNEb2PKNerX5tMDreCfHYF8LQAOA8xtf31/FeUZ2fT0dHGbY2eFGZHI9AVLNPH1RFtirP6xRNg/yrlTcWkyfJfkvpxteViBYQ6DysBstq6WZdwVmg0YV/S2SmSZzIqj1veb/BhgQoGGhejzzPw/+HoqxuRIzRTVtTEBCnkpwJZvpm6hc537hqpBKA9MhZqacqoTWyUD8d2InDdmpEh8TarbU69A0XeZ2LZo13qsZdFZ4qkBd9/qPhHaEyzj2IOy+ZjxfZ65taEbDZParLGp18aIZ17/gXP53JRoepcJHaTTn8zKAsF8Cs1mEUko3XwBT4iNDStA885xFo7Tp/j4DBPAL3EHc19j+mRM9p8Blfkuk590rmfgngttcrG4J01dxZG8avXAW5CvmMEl3ZsYn+5gR/z0kWCMqlxCGqwoLjxLXboUDx7UsajJ/+UoE5M7HMEei1WblJmOKvi3S33NUeE/GC38UNzjRpu0cfWskCxkwq4J8Z1Ne28elBR8qKh0z57VMOW6pWE9GpZaoFszDx3h71wyW2pIAyMc8qCaIzZPF7X2asSwbHS/
 x60akWL+
 yJfgW5n7dSfVcjiZBfR6ldKsJmwZDbo89phhg6thbLq7bDU+T3NGWO9R6kchHEwp7nwx7I7SWwHQbIYMdOg/tM976cj9DEa+v8Ih6uk2K0vsJOy7sKMuov5Yrpfk11Qh2tgk88DniGmZns2gq1LekyrWgcgLIL2zM/Dra8iAn9RTMhzM6Wzwfgemoc9xww/3YHO1N1sg5KzfV0Li+p0H7wSicfK4jODV6MJ03l6h0zWLm7rsr3GzJTiwLuLq1QNgkb+P9kt7u7uHcYSWyEFBneedXvCil5o658NUgUInRU9uqM3p9ysJZEDqkvlxGdr1yzSmCFkuPsj0d/ge1pVU6ofU4tx5iSdeb65H9nsqthoLGSyRL77dJrNOYHsy403wWCTRfIRSpAtwwtpc4dfEUmLeSULdBp0I1I0WAdn7GZzh2AKiCSfpX2BJVzlTvSMi1iz2HSi+CXiP1hv7OUSuN/p7kiYkT5CYauxdk9YZlMpNaJiUce0xOzxPvfiMZoVD7E7DHZbZZPCrzQ62sRTrYI+uSn0mWOwLnvlVKbPNVuZNbuMOkdYwMqMu36dIOTJv5qM50nXRMb+Wmr7MuSYNKqMWnFQGcU5vtxM8DqvmvoczwTkZ60JlumfPm4xGa2gw2G+myg9kkqD2WSYF2PNjGmxOyCUTSc1Zc+pxwitiiubS/wLhpWlpEr+tJpmD50gO2GrgMWv21znBthtRTfmkvWgzF0PGS2QxIyceye+CaIsh2IxeYByTQ41dQ/rYJG3Pv/S6d+2i4PxpXW2oKpFxm6S6pJ1Piuukj8b7UKcrqhMDghMJIUR+Ic25blMdDfj5KThkuTiNTa45VbJZPwGBPrU0rSwsKiJyiu72b0xsAz3ooHBEOjnEBjrM8i04L2eDR+9LHmMSueyJYQiy9jhpJ56dpCXEokpYYiL9xWjgL3DbdUxmBV3KWvMEtiI6LtNTo4scU/AQPhd5N6FN1EssLacX20eSf
 E1L6cSVz
 0GJxkPK5GIDhI2DxPfuSirzVGBlG7wt32GdYcDLieAI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

Currently, the way device page faulting and migration works is not
optimal, if you want to do both fault handling and migration at once.

Being able to migrate not present pages (or pages mapped with incorrect
permissions, eg. COW) to the GPU requires doing either of the following
sequences:

1. hmm_range_fault() - fault in non-present pages with correct
   permissions, etc.
2. migrate_vma_*() - migrate the pages

Or:

1. migrate_vma_*() - migrate present pages
2. If non-present pages detected by migrate_vma_*():
   a) call hmm_range_fault() to fault pages in
   b) call migrate_vma_*() again to migrate now present pages

The problem with the first sequence is that you always have to do two
page walks even when most of the time the pages are present or zero page
mappings so the common case takes a performance hit.

The second sequence is better for the common case, but far worse if
pages aren't present because now you have to walk the page tables three
times (once to find the page is not present, once so hmm_range_fault()
can find a non-present page to fault in and once again to setup
the migration).

It is also tricky to code correctly. Today, drivers such as Xe implement
migrate-on-fault through multiple HMM page-table walks and migrate_vma
calls. This requires additional presence checks, range-size adjustments,
and retries to handle non-present pages, partial migration collection,
and concurrent page-table changes. The resulting complexity and repeated
walks are consequences of the missing MM primitive.
This series allows faults to be resolved and pages collected for
migration in a single walk, simplifying the implementation and reducing
the race windows between separate operations.
One page table walk could cost over 1000 cpu cycles on x86-64, which is
a significant hit.

We should be able to walk the page table once, faulting pages in as
required and replacing them with migration entries if requested. The
current collector can't fault-in, so add a HMM based collector that can
do the same as current one, and additionally fault in if asked.

Add a new flag to HMM APIs, HMM_PFN_REQ_MIGRATE, which asks
hmm_range_fault() to prepare the pages for migration during fault
handling. For the migrate_vma_setup() call paths, new flags,
MIGRATE_VMA_FAULT and MIGRATE_VMA_WRITE, add fault handling to
migration.

This series also avoids a problem in the current collector, where
a racing MADV_DONTNEED could make the collecting arrays overflow.
Collecting into an address-indexed hmm_pfns array, with stale entries
rolled back on revisit, removes that class of append overruns. Fixes
like "mm/migrate_device: don't collect a range twice", now in rc5,
address it case by case in the old collector (that patch prevents the
crash, but entries collected before the lock was dropped are not checked
again - that would need rollback and re-collect). The new collector
covers the cases fixed in rc5 as well, and the series has been checked
with AI review (sashiko) for both the existing non-faulting flows and
the new faulting ones.

An extra benefit of migrating with hmm_range_fault() path is the
migrate_vma.vma gets populated by the flow, so no need to retrieve
that separately.

Tested in x86-64 VM with HMM test device, passing the selftests,
and verified not to have regressions for current migrate_vma_setup()
callers.

For nouveau migrate-on-fault the test harness was: Fedora 44, Mesa
Rusticl, and a fine-grained-system-SVM OpenCL program.
Nouveau SVM is opt-in via Mesa. The OpenCL program passes a plain
malloc pointer (64 pages, array of integers) to the GPU, increments each
element on the GPU, and verifies the result on the CPU.
So it drives both directions of migration. With svm_migrate_on_fault=1,
no migration at bind happens. The GPU used in testing was Pascal
generation GP102.

LLM tools were used to identify some of the pre existing problems in
current nouveau SVM implementation. This series comes with two patches,
"drm/nouveau/dmem: serialize the copy channel users" and
"drm/nouveau/dmem: commit migrate_to_ram() only after the copy is confirmed",
which directly impacted nouveau SVM working in testing.
Quite a comprehensive HW testing was done, and with the series nouveau
SVM was usable. A follow-up series will fix further pre-existing issues.
Also, a follow-up fix on test_hmm.c will fix its pre existing races wrt
invalidations with multiple fds, as noted by Andrew and Aveline also.

Changes in v18:
  - Cover letter changes
  - rebased on v7.4-rc5 (drm-tip)
  - addressed all sashiko's concerns
  - improved selftest robustness (patch 10)
  - KSM folios are not collected (patch 06)
  - added uffd checks for collect
  - added guard for shadow stack areas
  - split two independent nouveau dmem fixes into their own patches
    (12, 13)

Sashiko's concerns in v17
https://sashiko.dev/#/patchset/20261103061629.972669-1-mpenttil%40redhat.com

Answers to sashiko's concerns:

patch 03
  Q "Will this break the build when CONFIG_HMM_MIRROR=y and
  CONFIG_MIGRATION=n?"
  A fixed in v18
  Q "Can unconditionally calling memset() on range->hmm_pfns"
  A fixed in v18

patch 04
  Q "Question about failed split and continuation after it.."
  A When migrating, the caller only uses the entries collected for
  migration, so faulting is best effort there. Since v17 the pfns are
  cleared on entry, so entries skipped after a failed split are reliably
  0 rather than stale. v18 documents that, with HMM_PFN_REQ_MIGRATE,
  hmm_range_fault() may return 0 with such entries left unpopulated,
  and that callers check HMM_PFN_VALID/HMM_PFN_MIGRATE per entry. This
  mirrors migrate_vma_collect_skip().

patch 05
  Q "Should the anon check happen before splitting?"
  A Yes. In v18 the check moves ahead of the split at pte level.
  Q "Should we also reject folio_test_ksm()?"
  A Yes. In v18 KSM folios are not collected, as in Chris Mason's
  pending fix for migrate_vma_collect_pmd(): rmap_walk_ksm() may miss a
  fresh KSM mapping when restoring the migration entry. When faulting,
  KSM pages weren't collected anyway (never PageAnonExclusive).
  The second mapping's stale pfn in hmm_pfns is covered by the notifier:
  try_to_migrate() unmaps it with an MMU_NOTIFY_CLEAR invalidation, so
  the caller's mmu_interval_read_retry() fails before it maps the device
  from that pfn.
  Q "Again question about failed split..."
  A A failed split skips the rest of that pmd range, as
  migrate_vma_collect_skip() does today, and the walk continues with the
  next pmd. v18 documents that with HMM_PFN_REQ_MIGRATE faulting is best
  effort and that such entries are left 0 even with HMM_PFN_REQ_FAULT,
  so callers check HMM_PFN_VALID/HMM_PFN_MIGRATE per entry. Since
  the pfns are cleared on entry, the skipped entries are reliably 0
  rather than stale.

patch 06
  Q "Can calling folio_lock(folio) in migrate_vma_split_folio() cause an
  ABBA deadlock when another folio is already held locked in the walk?"
  A The blocking lock came from the existing migrate_vma_split_folio(),
  which has the same exposure. In v18 the split path only trylocks,
  like collection; a busy folio is not migrated and is handled like
  a failed split.
  Q "How are PMD-mapped MEMORY_DEVICE_COHERENT folios handled here?"
  A v18 applies the pte-level checks at the pmd level too: a
  device-coherent THP needs MIGRATE_VMA_SELECT_DEVICE_COHERENT and a
  matching pgmap owner, and SELECT_SYSTEM no longer picks it up.
  Q "Should hmm_vma_handle_migrate_prepare_pmd() check
  folio_test_anon(folio) before collecting or splitting a PMD-mapped
  folio?"
  A Fixed together with the pte level fix.
  Q "Could hmm_vma_walk_pmd() similarly loop locally to the again label
  when hmm_vma_handle_migrate_prepare_pmd() splits the PMD?"
  A It could, as the pte level does, but returning -EBUSY is deliberate.
  The split sends an MMU_NOTIFY_CLEAR invalidation, so with a notifier
  the walk ends with -EBUSY, and the caller aborts and retries the range
  under its own retry policy, including its timeout. That costs one
  extra pass per huge pmd split, which is rare. Without a notifier, the
  retry loop in hmm_range_fault_locked() walks the range again as PTEs.

patch 08
  Q "When hmm_range_fault_locked() aborts with -EBUSY.."
  A Same as the patch 03 comment, fixed in v18.
  Q "If the migration PTEs or PTE page table covering
  [range->start, addr) were zapped...can those earlier collected entries
  in range->hmm_pfns ever be revisited or rolled back, or will they leak
  folio locks and references?"
  A No leak: entries collected below last stay marked in
  range->hmm_pfns, and the caller completes or aborts them
  through migrate_hmm_range_setup(), migrate_vma_pages() and
  migrate_vma_finalize(), which unlocks and puts every collected folio.
  If a migration pte was zapped in the meantime, remove_migration_ptes()
  just finds nothing, the same as when that happens between
  migrate_vma_setup() and migrate_vma_finalize() today. The zap also
  invalidates the range, so the caller's mmu_interval_read_retry() keeps
  it from mapping the stale entry. Rollback on revisit is only needed
  for entries the walk visits again.

  Q "if migration PTEs or the PTE table in [start, end) vanished during
  that window, won't returning 0 without re-walking [start, end) skip
  rolling back those collected folios,..."
  A In v18 the split path only trylocks, taken before the PTE lock
  is dropped, so there's no sleep there any more. Entries collected
  in [start, addr) that aren't revisited stay marked and are released
  by the caller's migrate_vma_pages()/migrate_vma_finalize(), even
  if their migration ptes vanished; rollback is only needed for
  entries the walk visits again. Leaving the rest of the pmd range 0
  after a failed split is the documented best effort behaviour, as in
  migrate_vma_collect_skip().

patch 09
  Q "Are MIGRATE_VMA_FAULT and MIGRATE_VMA_WRITE in enum
  migrate_vma_info and their handling in migrate_vma_setup() needed when
  there are no in-tree callers?"
  A They're kept on purpose: they are the migrate-on-fault entry point
  for existing migrate_vma_setup() users. Without them, pages that
  aren't present (swapped out, or another device's private pages) are
  skipped, and shared pages are migrated as they are, read-only for
  every process mapping them. With the flags, migrate_vma_setup() faults
  the missing pages in (and MIGRATE_VMA_WRITE breaks the sharing first)
  in the same walk, instead of needing a separate hmm_range_fault() or
  GUP pass first. It's two flag checks on top of the hmm_range_fault()
  path that test_hmm and nouveau use directly. The v18 commit log
  explains this.
  Q "Question about possible build break.."
  A The build issue with CONFIG_MIGRATION=n is fixed in v18
  (the pgmap_owner check goes through a migrate.h helper
  with a !CONFIG_MIGRATION stub). With CONFIG_MIGRATION=y
  and CONFIG_DEVICE_MIGRATION=n it builds and is harmless:
  the collection functions in mm/hmm.c are stubs then, and
  migrate_hmm_range_setup()/migrate_vma_*() aren't built, so there
  can be no migrating caller. The helpers follow the existing
  migrate.h convention, where the migrate_vma API is declared under
  CONFIG_MIGRATION and built with CONFIG_DEVICE_MIGRATION.
  Q This is the memset/-EBUSY issue a third time.
  A Fixed in v18 (same as patch 03 comment).

  Q "while hmm_do_fault() runs, a concurrent MADV_DONTNEED can zap
  migration ptes we already collected below last. The walk doesn't
  re-check them, so finalize finds no pte to restore and frees dst. Is
  that a use-after-free if the device has already mapped dst?"
  A No. The same window exists in mainline between migrate_vma_setup()
  and migrate_vma_finalize(). The zap sends an invalidation, so a
  driver's mmu notifier sequence check fails before it maps device
  memory. nouveau and test_hmm do that check. Collected entries stay
  collected and finalize releases them, so no rollback is needed.

  Q.1 "migrate_vma_split_folio()-> folio_lock() possible deadlock?"
  Q.2 "when HMM_PFN_REQ_FAULT is set, a migrating walk can meet another
  thread's migration entry and wait on it in hmm_do_fault(), while still
  holding the folios it has already collected. Can that deadlock?"
  A.1 migrate_vma_split_folio() now takes folio_trylock.
  A.2 Fixed in v18: a migrating walk never waits for another migration.
  Such entries are left uncollected (best effort).

  Q "the pmd level has no folio_test_anon() check, so could a file or
  shmem THP be collected or split?"
  A That's already fixed in v18 (from previous comments).
  hmm_vma_handle_migrate_prepare_pmd() now skips non-anonymous THPs
  before locking, collecting or splitting them, as the pte level does.

  Q "a failed split returns 0, which leaves the rest of the pmd
  unwalked. After a restart, it also leaves entries collected above addr
  in the earlier pass unchecked and not rolled back."
  A Skipping the rest is the documented best-effort behaviour. Entries
  collected earlier, above or below addr, stay collected and are
  released by the caller's finalize, so no rollback is needed for
  entries that aren't revisited.

  Q "a writable protnone pte or pmd is collected without HMM_PFN_WRITE,
  so MIGRATE_PFN_WRITE is lost.."
  A Valid. v18 sets HMM_PFN_WRITE from the pte or pmd write bit when
  collecting, as mainline did.

patch 10
  Q "test_hmm retries inside dmirror_range_fault() without aborting the
  collected entries. Does the memset then hide our own entries, causing
  a self-deadlock and leaks? And does a timeout leave stale state from
  the previous chunk?"
  A Both are fixed in v18. The migrate case returns straight to
  do_fault_and_migrate(), which aborts before retrying. The timeout
  can't fire before that single hmm_range_fault() call.
  Q "if read_retry trips after migrate_vma_pages(), the dmirror mapping
  is skipped. The retry doesn't remap pages already committed, so the
  read-back in the ioctl fails with -ENOENT."
  A Valid for the test. The read-back now faults in unmapped pages, as
  dmirror_read() does and as a real device would.
  Q "can two 64-entry pfn arrays on the stack exceed
  -Wframe-larger-than, as happened before in test_hmm?"
  A v18 allocates src_pfns/dst_pfns with kvzalloc_objs(), as
  dmirror_migrate_to_device() does.

patch 11
  Q "Could this wording be clarified regarding what needs to be called
  when hmm_range_fault() returns an error?.."
  A Documentation changes in v18.

patch 12
  Q "dmem and TTM share ttm.chan, but dmem takes only migrate.lock
  while TTM takes only cli->mutex, so can they interleave pushes and
  corrupt fences?"
  A That's pre-existing in mainline, where dmem had no lock at all. This
  series serializes the dmem users. Using cli->mutex would ABBA with
  svmm->mutex through reclaim and the mmu notifier.
  The proper fix is a separate dmem channel, outside this series.
  Q "fence_done() now returns int, but nobody uses the result, and the
  commit log leaves out migrate.lock and the migrate_to_ram() rework."
  A Agreed on both. v18 restores the void fence_done() and describes
  both changes in the logs (now split into their own patches,
  12 and 13).
  Q "a pending replayable GPU fault stalls the copy engine. In
  migrate_to_ram() nobody replays, because the fault worker is blocked
  on our migration entry. In migrate on fault, the GPU can refault after
  the early replay. Does the fence poll then stall 30 s?"
  A Case 1 is the same dependency as mainline, which then commits the
  unfinished copy, whereas we abort safely after the deadline. Case 2
  follows the order that worked on HW: replay before the wait, and map
  only after the copy is confirmed.
  A timeout there aborts and falls back to mapping in place.
  Q "the abort clears MIGRATE_PFN_MIGRATE but leaves dst[i] set,
  and __migrate_device_pages() doesn't check MIGRATE when both pages
  exist. Doesn't that still move the mapping, flags and memcg to the
  destination, corrupting the source that finalize restores?"
  A Yes, fixed. v18's abort clears dst[i] (unlocking the destination and
  keeping its reference, so it's still leaked), so migrate_vma_pages()
  leaves the source alone.
  Q "in the fault path, the abort keeps the VRAM dst but lets finalize
  release the DMA-mapped system src, so isn't it pinning the wrong
  folio? And doesn't a leaked VRAM page hang driver teardown?"
  A It's the right folio. The copy engine only writes dst, and src
  is restored as the live page, where a stale read can't corrupt
  anything. The teardown point is true: it's the cost of not freeing
  memory a wedged engine might write, and a wedged engine needs a
  GPU reset anyway.
  Q "a GPU write fault on a read-only device-private VRAM page owned
  by nouveau is reported without WRITE. Is it then mapped read-only and
  replayed, refaulting forever?"
  A That's pre-existing. Mainline hmm_range_fault() doesn't fault
  the caller's own device-private pages for write, and mainline
  nouveau_range_fault() maps them read-only in the same way. The fix
  belongs in hmm_range_fault(), as a separate change.
  Q "should nouveau.svm_migrate_on_fault be documented in
  kernel-parameters.txt?"
  A No. No nouveau module parameter is listed there. They're documented
  through MODULE_PARM_DESC, which this one has, and it depends on the
  experimental SVM option.
  Q "why does bind skip the migration when svm_migrate_on_fault is on?
  It makes an explicit bind a no-op: pages already mapped in system
  memory never migrate, and THPs are split."
  A It's intentional. The parameter selects a simple, fully lazy policy
  where everything migrates on demand at GPU fault. Pages mapped in
  place and compound migration are things for the better policy the
  commit log already mentions.

Link to v17:
https://lore.kernel.org/linux-mm/20261103061629.972669-1-mpenttil@redhat.com/

Cc: David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: Leon Romanovsky <leonro@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Lyude Paul <lyude@redhat.com>
Cc: Danilo Krummrich <dakr@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>

Mika Penttilä (14):
  mm/Kconfig: changes for migrate on fault for device pages
  mm: add helper to convert HMM pfn to migrate pfn
  mm/hmm: preparations for HMM to participate in migration
  mm/hmm: do the plumbing for HMM to participate in migration
  mm/hmm: implement rollback for device page migration in HMM pagewalk
  mm/hmm: migrate collection in HMM pagewalk - pte level
  mm/hmm: migrate collection in HMM pagewalk - pmd level
  mm/hmm: add lazy MMU mode support for migration in HMM pagewalk
  mm: enable device page migration from HMM pagewalk
  lib/test_hmm: add a new testcase for the migrate on fault
  Documentation/mm/hmm: document migration through hmm_range_fault()
  drm/nouveau/dmem: serialize the copy channel users
  drm/nouveau/dmem: commit migrate_to_ram() only after the copy is
    confirmed
  drm/nouveau/svm: add support for migrate on fault

 Documentation/mm/hmm.rst                     |  123 +-
 arch/powerpc/include/asm/book3s/64/pgtable.h |    2 +-
 drivers/gpu/drm/drm_pagemap.c                |    2 +-
 drivers/gpu/drm/nouveau/nouveau_dmem.c       |  467 ++++++-
 drivers/gpu/drm/nouveau/nouveau_dmem.h       |   12 +
 drivers/gpu/drm/nouveau/nouveau_svm.c        |  164 ++-
 drivers/gpu/drm/nouveau/nouveau_svm.h        |    5 +
 include/linux/hmm.h                          |   32 +-
 include/linux/migrate.h                      |   75 +-
 include/linux/mmu_notifier.h                 |    3 +-
 lib/test_hmm.c                               |  217 +++-
 lib/test_hmm_uapi.h                          |   21 +-
 mm/Kconfig                                   |    1 +
 mm/hmm.c                                     | 1222 +++++++++++++++++-
 mm/migrate_device.c                          |  648 ++--------
 tools/testing/selftests/mm/hmm-tests.c       |   73 ++
 16 files changed, 2380 insertions(+), 687 deletions(-)

drm-tip
base-commit: 87312a33227c3d67b5dd786d81e093ca7a0cba56
--
2.55.0


