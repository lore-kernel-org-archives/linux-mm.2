Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7ECE7606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JySVAHIM
Received: by kanga.kvack.org (Postfix)
	id 0DFFA6B05B8; Mon, 30 Nov 2026 23:56:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0909D6B05B9; Mon, 30 Nov 2026 23:56:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E71716B05BA; Mon, 30 Nov 2026 23:56:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4265E6B05B8
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:56:12 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9F020120CF9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:11 +0000 (UTC)
X-FDA: 85494202542.18.2598FCD
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf13.hostedemail.com (Postfix) with ESMTP id 5632320002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:09 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=JySVAHIM;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf13.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796100969;
	b=30p4gyj53eXgPsNsWPEXpnJi5VGzyQWeEjgYNxjnquBlYtqhkBFnU97QgZpY2Ushnb9hRV
	R/sYxXGoC/Y0NHv89My9l+MLMW225+kRh23H+ouEcms0UHDf9u3V+2Bx36cI0St7Q0lOZZ
	6w4q6V5q2RzxlNChwuKvu8blqff1bK8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796100969;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dMJXuIfdsZGZnFamIyHLU5QOuVkM3ZpwXltjf4PL9I4=;
	b=CsxVO9AcRfxY5eRz0YGciy/TkUE4lKeqJoip5w2nPRBZaFASTlWgKTohXZaP/Qb+XUNWLz
	4XSnCTkGfyZOHqKmYE9ISRqPH3vqQZpH+V7NPrEOxkjAeCtbbrvF2LTHckkcRGTAR4FshX
	EbXoK0SJpJG59Z+2GZ6eRzkjAwfVNUo=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=JySVAHIM;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf13.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100969;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dMJXuIfdsZGZnFamIyHLU5QOuVkM3ZpwXltjf4PL9I4=;
	b=JySVAHIMSuP8s296MB8OuuxvGWx1aKWPYKmUS0IOdQ5hJFcbOZ1CqZAB/bhT4bs6p3TjiO
	S+gQuNlKCyYWSRg7fcgSK5qLA3WSF1+cl1RpEyP5VI2nNzYvpHFRjoz3ObFNfuCMVtJ1vk
	IDoZAOKR4TpeOBZxhyc3sVz6g6Nu6cA=
X-MC-Rep: binary re single
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-29-FMwOFnl_OL-1bFvVVhEjOw-1; Tue, 1 Dec 2026 04:56:06 +0000
X-MC-Unique: FMwOFnl_OL-1bFvVVhEjOw-1
X-Mimecast-MFC-AGG-ID: FMwOFnl_OL-1bFvVVhEjOw_1796100965
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c3250530f6so3001568e87.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:56:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100965; x=1796705765;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dMJXuIfdsZGZnFamIyHLU5QOuVkM3ZpwXltjf4PL9I4=;
        b=aDSGuAX2TzQx2zXiTYajc2SP7+hACT+lsqyJEMbxA3KieduS77JP8P+9lMY2dSxZIg
         55vpXHWVKDSoVLuNOETHaS11WAz1atJSMVNf5E5S7vc69XDl88Lwe9Eq4eFcnUCxum31
         mmJ3RYm+5zGwMgXldpguc/Bfh/e/+pj07yh29r7kZxi4qTRDYYB+vM/YF0zb6prOC2gq
         pinODD8Eh1tIeUXrU1MXpeBEowGYwpsEBQ9VeNR9B9B5I0HzYq32Ed2s0p2gwX2KuhjP
         f8mjWnS3FItBzjTJED4v7e+B8kxK7ZccVKsh7iAYTscKluKkA5r40/Fe0cizwu1+RDSm
         m2Lg==
X-Gm-Message-State: APuU4Z8RzimbRQxqM4+GCQx/L+6NZ4r8xxvLaWoZFwpX4AqSDBAgaOyW
	X2rru1S/ufneLLQ8UJEC8kDZhghVkshnCtrJy2b7NZgzx0gsxih12w5D8+c3FKPvxmdkbRZBRM0
	kfNDU6ELqDJgZMsWNzXJekIY6m9lV1DZI0e+B/xIMtyXmIrJBQZKXUA7n0T4nO8cvb+GFfnFEXf
	igBDcKIRaQDPTdBJ/KmGemqv3InyIu06vvdQaUBw==
X-Gm-Gg: AZFdTZckwstF9S9bj2k86vzsE+HmIUfHKbbmoGQXdo6hDL6EnCtnikCgLbJgwoPOpUR
	DTsyxADjao2LeGat7vHvFSNGPhy7BUA0pSix5Gyzv1ZSWnnKBCECUF3849Ch4KQpemgI8ZLE11T
	k/xVSPh4uU2VYuKeypLodrE27Q2Q5wNhr5ZZcRwEYcNIUI6rgh/GMcHPMHyDKCQt8gl5uqLPqOL
	MtMJ2KOd6l+amUD8kXC8XXYrdwFJZXfOZr7VS8ROZmGcHbOKcRm3ZiVLtTQo1LJ2KeKF3irYjVX
	/PjvhIotpNuVoFy+QQ2s3rFxGU0hKHKROQe390m+BUSXGr6NerMfIEQz+KcePDcYDIGdNHxJ29z
	ZVQgsHipyZwUfFiGgVDafBfcDTqv6G0bJEbtL1Jx9dgEw7an1n+OhQrdf5IiE5FAG8SHGUA==
X-Received: by 2002:a05:6512:1192:b0:5bf:f40e:b54 with SMTP id 2adb3069b0e04-5c1bc89c40cmr10599688e87.56.1796100965261;
        Mon, 30 Nov 2026 20:56:05 -0800 (PST)
X-Received: by 2002:a05:6512:1192:b0:5bf:f40e:b54 with SMTP id 2adb3069b0e04-5c1bc89c40cmr10599658e87.56.1796100964670;
        Mon, 30 Nov 2026 20:56:04 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:56:03 -0800 (PST)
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
Subject: [PATCH v18 05/14] mm/hmm: implement rollback for device page migration in HMM pagewalk
Date: Tue,  1 Dec 2026 06:55:22 +0200
Message-ID: <20261201045531.3622535-6-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: eZ2mETlkXa_nSpcqVGxkYPZQVSBsgSdknpGYPXNISlU_1796100965
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 5632320002
X-Stat-Signature: z8mqdytk6hcm4qmuum3npqrr1tqcr7c5
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796100969-598508
X-HE-Meta: U2FsdGVkX1/XAnl93VqDkEQFHZLgz92yswWo0GWLd8mnWySa+iHA9qums2kXNykWqlAum5uxbm2u0EJ6O+VtKohebMoMNYDuLPSDGR1MRwKVO8abFfbj23iIvnntVdvL2TC12Orm6sRUBYPleMXwbsGPUwITNLhuSHI0pcDR+L0NmguuXHrgo/Ql6n1VtteqZbzSv1sxRPabwoJXK+pKM7KN6wOycnteYPkzrBTdj3T13bwInRVN1jW2WvY5KCgdG+pYYemRDb5u4p+wTjMaedOY8mRVlpOzejfcFZXlBMefuwskauGsfrqCo7GuS7miyXDpkRXJ5D6ZQKLJ+Qt1jfl1KVhdzXcGrWpCdv/V8o6jtW+Japrtc7t0go0IEd9hk4ox+n6yRLElqBDxdO0ZvcpysULm/9JTz+5s3WksOH9OKGnsU7j48/R+e1yLzXmVvIQ2IY/ft35AHcFcT6aKbgSzD7o8ClHJhYcdrxgim/yXuFoXaRNlA2Es/E7rlsV0m/5hIbgrFGiWF7AcP54wvvswO413A4YFXWPaCgt5ks0G2wy0SQYk9EVRkhJTkEuQAtxsSJKa1s5bAkhn43v/MfMQ5Vw3urc2orxJg1JaZ1KGdCLkb6J2NOAUtX0sIJhbl/8W6B/hJZuYPiQzeXZOv+Jc2ObdNR+4XpRHhAScV+rnqZN/eLewq3JeY78+FYm7n3L/e4e+kFpMvuLoR10ZvrXmXl7J1AUb3XMFVp/IBhn2/XDu9cLa+xI8NB8ZEpEaW9hol7tvqvHGm3GerzhrxJxxsPiiQlZ+UNG99vihw60HYbjgdm7J4zGNLtzNAde6AnS94TajWpRq+zV4M6hDvHdZfez68OSW4BBI69lqEuoIAon+wMiLHIvP2yjd88H7NryIGwNrchhSLxF9IsEiVI56fT9k3QfYdZhxFqms5oFw5KWozNyzzAzDpfkQK/1O1Fgt7WOE6D3Qs6dyhsA
 wv1jzOtX
 +EhgkM6iuHk64vx9Pax2tvkP2/zFpb8xzJfWgKXJ8BBIzmwNb40ELy1n1x+Rkmp8PA3GDABkvsap2woMbGYZ/fH2WEyAdZkdQb4GxAqJmwD+QcgVHSop40nIs1KIBNCEv27gJfS7WD3gUcFDaUgBjJrntfR00j6geQgCS+N1m7HthTcAM0VMjEGcAzLKXI4mF3xr70zRUSW8f5n2hxOhtGOKHrolF+o8Kn9Z09titX4P3Xp34LP8adkcQgukTSxffRYOt5izHPY76SW99LEDn0pLLm6Sslt5ew0mg1YruboZXj83HFTcjXKQ9AzNBGOocqDpyo5fMDEWr9pJxBpzONBT4/aXw29yCh44dirimsYLtEXruvjSK7eizjzrfa0R7lpIKS7hdP7hvIKHpaUQzNPXOlzSRnOhz+XODOmCyeYP677eeRrJbFq1lHfTwpNIfAQgfOUg3oigYSqImA3oFBYV6woTouasfR2HLwo0IgCkdvpi23IC7aYN0XfDiIqIITets6lJhP8qaBAo0tJ5kT0vX/Vin/iR2SEhI8tkYiPVd0ogs6nVgIdxpT3L6P/lw7E8pkwjWII+xqd8B95RoCuylE2sf71j+4Hp85gnE+v/FWBMDXtJdIJ/kaUE4MVATqi5B4c/uLmiOhC4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

During the migration pagewalk, the PTE table could be cleared and/or
changed into PMD leaf or even another PTE table while dropped locks.

In these cases the possibly inserted migration ptes are gone. We have
to however undo the collecting done so far, so unlock the folios and
drop reference taken.

During the pagewalk we notice such scenarios if going to recollect a pfn
but have already committed to migrate the entry with HMM_PFN_MIGRATE, in
which case do rollback. Rollback clears HMM_PFN_VALID, HMM_PFN_MIGRATE
and HMM_PFN_COMPOUND, which is safe, as migration is entirely driven by
default_flags. The marker helpers are private to mm/hmm.c.

For the revisit to happen, our own migration entries are recognized at
pte and pmd level (marker plus the same page) and kept. When migrating,
a fault covers only the faulting page, so that our own migration entries
and caller owned device private pages later in the range are never
faulted; the walk then restarts at that page. Collected entries the walk
doesn't visit again stay collected and are released by finalize.

This comes before the collection itself, which the next patches add, so
that collection always has rollback in place. Until then it is a no-op.

Cc: David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: Leon Romanovsky <leonro@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Suggested-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 mm/hmm.c | 137 ++++++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 136 insertions(+), 1 deletion(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 747319b4ae81..273d0e364fd7 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -89,6 +89,33 @@ enum {
 			      HMM_PFN_P2PDMA_BUS,
 };
 
+/*
+ * hmm_pfn_collected() - is this pfn entry prepared for migration ?
+ * If collected the folio's refcount is increased and the folio
+ * is locked.
+ */
+static inline bool hmm_pfn_collected(unsigned long hmm_pfn)
+{
+	return (hmm_pfn & (HMM_PFN_VALID | HMM_PFN_MIGRATE)) ==
+		(HMM_PFN_VALID | HMM_PFN_MIGRATE);
+}
+
+/*
+ * hmm_pfn_rollback_collected() - undoes the collection of hmm_pfn
+ *
+ * Note for total rollback the folio's refcount has to be put
+ * and folio has to be unlocked.
+ */
+static inline unsigned long hmm_pfn_rollback_collected(unsigned long hmm_pfn)
+{
+	return hmm_pfn & ~(HMM_PFN_VALID | HMM_PFN_MIGRATE | HMM_PFN_COMPOUND);
+}
+
+static void hmm_vma_handle_migrate_prepare_rollback(const struct hmm_vma_walk *hmm_vma_walk,
+						    unsigned long start,
+						    unsigned long end,
+						    unsigned long *hmm_pfn);
+
 static int hmm_pfns_fill(unsigned long addr, unsigned long end,
 			 struct hmm_vma_walk *hmm_vma_walk, unsigned long cpu_flags)
 {
@@ -105,6 +132,8 @@ static int hmm_pfns_fill(unsigned long addr, unsigned long end,
 		}
 	}
 
+	hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, addr, end, &range->hmm_pfns[i]);
+
 	if (migrate && thp_migration_supported() &&
 	    (minfo & MIGRATE_VMA_SELECT_COMPOUND) &&
 	    IS_ALIGNED(addr, HPAGE_PMD_SIZE) &&
@@ -233,6 +262,9 @@ static int hmm_vma_walk_hole(unsigned long addr, unsigned long end,
 			spin_unlock(hmm_vma_walk->ptl);
 			hmm_vma_walk->pmdlocked = false;
 		}
+		/* Entries collected from a vanished page table are gone */
+		hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, addr, end,
+							hmm_pfns);
 		return hmm_record_fault(addr, end, required_fault, walk);
 	}
 	return hmm_pfns_fill(addr, end, hmm_vma_walk, 0);
@@ -268,6 +300,9 @@ static int hmm_vma_handle_pmd(struct mm_walk *walk, unsigned long addr,
 	cpu_flags = pmd_to_hmm_pfn_flags(range, pmd);
 	required_fault =
 		hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, cpu_flags);
+	/* Entries collected from a vanished page table are gone */
+	hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, addr,
+						end, hmm_pfns);
 	if (required_fault) {
 		if (hmm_vma_walk->pmdlocked) {
 			spin_unlock(hmm_vma_walk->ptl);
@@ -325,6 +360,15 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 	if (!pte_present(pte)) {
 		const softleaf_t entry = softleaf_from_pte(pte);
 
+		/*
+		 * Our own migration entry, collected earlier in this walk:
+		 * keep the collected pfn, don't fault or roll it back.
+		 */
+		if (softleaf_is_migration(entry) && hmm_select_migrate(range) &&
+		    hmm_pfn_collected(*hmm_pfn) &&
+		    hmm_pfn_to_page(*hmm_pfn) == softleaf_to_page(entry))
+			return 0;
+
 		/*
 		 * Don't fault in device private pages owned by the caller,
 		 * just report the PFN.
@@ -408,6 +452,9 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 
 	new_pfn_flags = pte_pfn(pte) | cpu_flags;
 out:
+	hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, addr,
+						addr + PAGE_SIZE,
+						hmm_pfn);
 	*hmm_pfn = (*hmm_pfn & HMM_PFN_INOUT_FLAGS) | new_pfn_flags;
 	return 0;
 
@@ -418,7 +465,19 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 	} else {
 		pte_unmap(ptep);
 	}
-	/* Fault any virtual address we were asked to fault */
+	/*
+	 * This pte needs a fault, so it is not our migration entry: a pfn
+	 * collected here earlier is gone, roll it back before faulting.
+	 */
+	hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, addr,
+						addr + PAGE_SIZE, hmm_pfn);
+	/*
+	 * Fault any virtual address we were asked to fault. When migrating,
+	 * only this page: later ptes may be our own migration entries or
+	 * caller owned device private pages, which must not be faulted.
+	 */
+	if (hmm_select_migrate(range))
+		end = addr + PAGE_SIZE;
 	return hmm_record_fault(addr, end, required_fault, walk);
 }
 
@@ -445,6 +504,9 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 		if (softleaf_is_device_private_write(entry))
 			cpu_flags |= HMM_PFN_WRITE;
 
+		hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk,
+							start, end,
+							hmm_pfns);
 		/*
 		 * Fully populate the PFN list though subsequent PFNs could be
 		 * inferred, because drivers which are not yet aware of large
@@ -466,6 +528,10 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 				spin_unlock(hmm_vma_walk->ptl);
 				hmm_vma_walk->pmdlocked = false;
 			}
+			/* Entries collected from a vanished page table are gone */
+			hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk,
+								addr, end,
+								hmm_pfns);
 			return hmm_record_fault(addr, end, required_fault, walk);
 		}
 		else
@@ -489,6 +555,54 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 #endif  /* CONFIG_ARCH_HAS_PMD_SOFTLEAVES */
 
 #ifdef CONFIG_DEVICE_MIGRATION
+/*
+ * Due to dropping ptl locks for splitting for instance, would we
+ * overwrite already collected pfns? This could happen when pmd
+ * pointing to a page table has vanished and been replaced with
+ * a leaf pmd, or another page table. In that case unref and unlock
+ * the folios, the pfns of which were collected from the disappeared
+ * page tables.
+ *
+ * Migrate mode drives fault/migration requests only via range->default_flags.
+ * (HMM_PFN_VALID | HMM_PFN_MIGRATE) denotes a collected entry and can safely
+ * be cleared from hmm_pfn[].
+ *
+ * Rollback is only needed for entries the walk visits again, where a stale
+ * marker would be mistaken for our own migration entry. Collected entries
+ * that are not revisited stay marked, and the caller's migrate_vma_pages()
+ * and migrate_vma_finalize() release them even if their migration ptes
+ * vanished meanwhile.
+ */
+static void hmm_vma_handle_migrate_prepare_rollback(const struct hmm_vma_walk *hmm_vma_walk,
+						    unsigned long start,
+						    unsigned long end,
+						    unsigned long *hmm_pfn)
+{
+	struct hmm_range *range = hmm_vma_walk->range;
+	struct migrate_vma *migrate = range->migrate;
+	struct folio *fault_folio;
+	enum migrate_vma_info minfo;
+	struct folio *folio;
+	unsigned long i;
+
+	minfo = hmm_select_migrate(range);
+	if (!minfo)
+		return;
+
+	fault_folio = migrate->fault_page ?
+		page_folio(migrate->fault_page) : NULL;
+
+	for (i = 0; start < end; start += PAGE_SIZE, i++) {
+		if (hmm_pfn_collected(hmm_pfn[i])) {
+			folio = page_folio(hmm_pfn_to_page(hmm_pfn[i]));
+			if (folio != fault_folio)
+				folio_unlock(folio);
+			folio_put(folio);
+			hmm_pfn[i] = hmm_pfn_rollback_collected(hmm_pfn[i]);
+		}
+	}
+}
+
 static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
 					      pmd_t *pmdp,
 					      unsigned long start,
@@ -511,6 +625,13 @@ static int hmm_vma_handle_migrate_prepare(const struct mm_walk *walk,
 }
 
 #else
+static void hmm_vma_handle_migrate_prepare_rollback(const struct hmm_vma_walk *hmm_vma_walk,
+						    unsigned long start,
+						    unsigned long end,
+						    unsigned long *hmm_pfn)
+{
+}
+
 static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
 					      pmd_t *pmdp,
 					      unsigned long start,
@@ -650,12 +771,26 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 	if (thp_migration_supported() && pmd_is_migration_entry(pmd)) {
 		unsigned int required_fault =
 			hmm_range_need_fault(hmm_vma_walk, hmm_pfns_start, npages, 0);
+		/*
+		 * Our own migration entry, collected earlier in this walk.
+		 * Decided while the pmd lock (taken when migrating) still holds.
+		 */
+		bool own = minfo && hmm_pfn_collected(hmm_pfns_start[0]) &&
+			   hmm_pfn_to_page(hmm_pfns_start[0]) ==
+			   softleaf_to_page(softleaf_from_pmd(pmd));
 
 		if (hmm_vma_walk->pmdlocked) {
 			spin_unlock(hmm_vma_walk->ptl);
 			hmm_vma_walk->pmdlocked = false;
 		}
 
+		if (own)
+			return 0;
+
+		/* Not ours: entries collected from a vanished page table are gone */
+		hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, start, end,
+							hmm_pfns_start);
+
 		/* Someone else's migration: when migrating, don't wait (see pte level) */
 		if (required_fault && !minfo) {
 			hmm_vma_walk->last = addr;
-- 
2.55.0


