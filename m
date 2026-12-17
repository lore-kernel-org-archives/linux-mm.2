Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A82B6606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=asWe+Hfj
Received: by kanga.kvack.org (Postfix)
	id 11C7A6B05BA; Wed, 16 Dec 2026 23:42:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F2DA6B05BB; Wed, 16 Dec 2026 23:42:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFC776B05BC; Wed, 16 Dec 2026 23:42:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 957076B05BA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:42:55 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CBE66401C0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:42:54 +0000 (UTC)
X-FDA: 85552229868.08.260053E
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf18.hostedemail.com (Postfix) with ESMTP id 9992D1C000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:42:52 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=asWe+Hfj;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf18.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482572;
	b=f3vk+uedgmEvNQOVmYRv6anOP64TJXWXYzHLUwNG9K/B7qZyik+aHqndkBF3qNL6bXPeZt
	CNzjmJUrklGUdHW7TpeyBufNfDSL4dNpSP2d5TawO6N6Kv+TxJ1D6Cf/ClL/M7e+pG1toj
	z28ubHZSoJjtdOei4XIcaZuGzgxvSzs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482572;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sqw/rxB32uuaTEhvQVXz2y78JlJTE78PxQD21pDjL9E=;
	b=LDDhzxr0yacaSzOQw4n3Jicjc2rP9EtKlu3Ne/fUWUO/BnO7f8GXYfZkicWSyvNy/7UF0B
	r98Gj3EJasoy9ewSEFjJ5oMqbOSos3l5DJ79SbXoKAG09ruWXq3O6rmVkUmlgSg4RWU/vQ
	XQzSmtsR0ZegmdyH3Qdg7OoaABsPkjk=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=asWe+Hfj;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf18.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482572;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Sqw/rxB32uuaTEhvQVXz2y78JlJTE78PxQD21pDjL9E=;
	b=asWe+HfjYKtqA7igDUw+brDjIAoTs3E10sAB5gsmJ/dLNs4XlKOxAOSHOILljqB0ycGNU5
	m7YBkoAVIscREMH9xzfn1DofX6iZ4g2rHFQWIdu4s4iQwMOh1LIrhoZhXZYBCWo0YlsR8I
	TNeDFNAhhVFLoRmzk7z7hB0aYMYh7Mk=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-377-j_dLjlCPPL6qf4IqpAAIHg-1; Thu, 17 Dec 2026 04:42:50 +0000
X-MC-Unique: j_dLjlCPPL6qf4IqpAAIHg-1
X-Mimecast-MFC-AGG-ID: j_dLjlCPPL6qf4IqpAAIHg_1797482569
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c3b255340dso88934e87.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:42:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482569; x=1798087369;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sqw/rxB32uuaTEhvQVXz2y78JlJTE78PxQD21pDjL9E=;
        b=FBsPZUytDazfwxT0iRvpVYiCWXqrGyQbFP7kgRIwMJGDcutdTN9fnz6DXp5EZCLZlh
         amG5ecDmmdD/eKghRxB8o6Pl9xyvrB7AdWNp0e8ut9mhNLdGbQsOr9rHvp23HhblZqTA
         01IUkvcsZ71VVoQlDBMp/fA6ncVAMsGXnizt5DTbmOEET4N8SxPXKskzjYgRhxyGAG3l
         hNAdld7a0EKf2nKJnPXBYL3NjNuIyyyhNQAi/pFIX7/tfmH+QSouHVaT73Bl4Cz/Osaa
         w/epIFXd0fvhN/uTT75CQmj6OCZDi0FxZdaQGki/Jjspg13ZPl4ArVyZChIeovvX013R
         6kbw==
X-Gm-Message-State: AB4q+uFphCM3XZCsaAsZfgfrPhZvuMe/qC49Wl6VWZZktNsT2Ga85AEm
	aDTXqZshHjHbLJwfX+peDQSbyRyOetnnYCzCX5Ehxz5wz/HqL23JktlISVyYJp11ZF2XJKm5LPA
	PI3M+qPZXSTG8x/EprJC8ZkQynxAVB4wr9ve+tPrFybZW2Tns4F+9XP2cMIpuyUW91y6suhr7l2
	wA1ftZwpx56bcdxWjTu+JxeWPx1DNlQaEtQfPEAA==
X-Gm-Gg: AZFdTZd6u6akh8/YO5TKhiTTj5apGbyk3oR/xSe1IdZx4Zg9aEzN8gJ6WVjElbJCf8/
	jyqVNbhiAa0ZftvYPyNAcxrVOrQeO/inOrisFu+1y8mU3EyW+ZqJ17dJqP2BlYRyDNJHtcsdBxl
	iLYnX7j2nOmXcWJF9LFWV0FPvt5ebrcR7lMWH2083+u+LnnVYNaQPaX5B8oZDHy1+vAbjzbSjNT
	YPD1PqQgn56MZ1LRH2heqSQ6rGHiz3tvJN3/CYGgyInBRM1sRXwggWFCecieQMotIVFibFfKFqr
	JOWKGN1qZDY9lTtDL4VjoqfGFCOpFSsN7Wgo2XOXserXcidVEqrcXFkxMumoifeBCuIrihw5bLp
	Ai2KvtIeQ5DYg6suo1/6e+gdnbCT3pfNl/7jR93MTWP2hlPcvYB4h8wTRJYWXYVz7/+7HqjhzzO
	voGskG
X-Received: by 2002:a05:6512:3ca9:b0:5c3:b25f:2c36 with SMTP id 2adb3069b0e04-5c55af2e860mr158948e87.66.1797482569190;
        Wed, 16 Dec 2026 20:42:49 -0800 (PST)
X-Received: by 2002:a05:6512:3ca9:b0:5c3:b25f:2c36 with SMTP id 2adb3069b0e04-5c55af2e860mr158918e87.66.1797482568585;
        Wed, 16 Dec 2026 20:42:48 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:42:47 -0800 (PST)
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
Subject: [PATCH v19 05/19] mm/hmm: implement rollback for device page migration in HMM pagewalk
Date: Thu, 17 Dec 2026 06:41:54 +0200
Message-ID: <20261217044208.3464597-6-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: VUVpl5BkF0TKM5Rte5JhQ62kOOi5SWKFQEPLEC3J3X4_1797482569
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9992D1C000F
X-Stat-Signature: 784ee1uizrcf94d3t3mi1iymy11kj5fs
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797482572-890257
X-HE-Meta: U2FsdGVkX1++OQdVfyIhfaU6Pj0hlsKILXGUd05h+2Vfnh+1RLK//IZ2NCRuxtN1dIBq6w5QfuVen9ZIFlaly9vgex2VmCuewK9p3+lTqThJFRY388SOxEcVgSpIi46TyG3imgsQe8jKKSGgTOygFD2y0nk2EsNtS+i/YPy/iN2j2kQgdpw7uSZpjRDLZNVtMoW9Xjx5XNWjJh9juIHPQA9ZbGkCnn3xH8/Ud+8fQxN2wNkBpXZfywzT1L6Ht9LkHCY4mAH3loFnXJnV1Zf36FHlTpEhzrwrLZTJeUR1olp3gyLnxqfmJIg808KPWsLdt+Msad3INAW63nSDsrbwdI3PSCOA4hwNTltyolItVMiFk7oo3/WgDqYA+CTJrgUhBRddIJPytiPP76/VEA7XXuJp63ZIpAIrFqNHuPZWEete3W0Azw4yml7nfkYBYo5irZYrIIK/MMVVoR1ncwQP4vai//gkpUB1x1e/gEIIcOedKIPrGEdr/zGd4T7aNMAWm/8MdYdFI3WAxy7MmQC2TGetoPExy3XuUYK/xDGqr5DmgIBYsWY3gEBZIACbsEb3P70wZb5Ybo8Tj2LH8t4NlxML5N+4r2uK6rdyAQpwJd7YN8s/+tmaSJ9v3Jy8QTSASV8UY6r2l+oJtD9QjRE8qbaWESNS1IH3TA+vUvs8tAc733w/vTCZIoIK/TpIoCiCdGIb3/94FO9nzOoX3CzOJVBBMw2mkuKXHTjtkNEoerExCxL7arJZ5Fd8v1x5QpC9pfLKxLH+n1zRCvdoP8ld4ssAdNknLCC7bMh/vPbKb0//u0kPIO+200/OO1DN/+WI8W+f5xC/L6yeufjf9N+w+BkM09wDLvL97MQATaf+0l1GnkpWBOVMKYQQFSfI2M3pxZvJaRzRUhq2SaqENuZvUzfe2x1ufXdq963HGVOYI0SqJ5+xeYkQ7vJzHuviT73s28Qiw1nXObiOBM/yR6n
 0BGT5dS/
 cZNKUIfU51ZzbY1z77IJ6l0XK19LD1toA/OecDZrnFMEVDn+MhqxQUSFySkAD+zpBTUvFSJ9NZarwtQpCxuOwQMGwfZjNLRuMOGMTQdZDVtdwoe53C8C4v8Fb73LcvQKhf71agVnFJMM110TYjCxu5Ck1UaXLkr4VJYgWPBqaAUQ8dkXkWF1cGh74Y0nykPLw6HRlQI+2CiuFB5/yYiyxmwq56CPTBIB7wRC6VkI1G61/LkTamI53X9/Nwb/2VejY36JbYV9oni7l6kLWg8WiRiAHezzqlyMTuCiPJL9NlNptrCTltoHdqO0IWuEOsyqZZjXlGk0npfk4wpL80Mo7u9YrsJSS4KVI1CnHVzHAy5yExMMyFZK7RYl9MSHuwMTQkSiDjc27eegpotlOnPXTkbMuH9sZvK2oTjp4o1AROlbEDIDqpdKUop7tIjkHclRZL1WwIVEHQg1eMpRWE03+jwVITEqWfB/eN3HO8hlB44Dtf0a3DC1v7TnwxAnXZgm1Uq8O34ivDd1Z25QDPNuHOIkhnmHMzCgHCy6j2lgkqbKxWYjPNIy9lfnnOTBmsfFb4O7aikcdOvXT92zsb+2hjTEbi/o1yRfSGTr2oPY4BFaAUhQ484Kq5LM0no3vmnoqrzNEFK+tzQu29zs=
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
pte and pmd level (marker plus the same page) and kept; after a fault
the walk restarts at the faulting page. Collected entries the walk
doesn't visit again stay collected and are released by finalize.

This comes before the collection itself, which the next patches add, so
that collection always has rollback in place. Until then it is a no-op.
The fault paths need no rollback: a migrating walk doesn't fault once it
holds collected folios, which hmm_range_need_fault() enforces from the
patch that adds collection. Nor does the walk come back to an entry it
collected at pte level: after the pte lock is dropped it goes on from
where it was, and a pmd that changed is handled again for the whole
range, rolling back what was collected.

This is the simple form of the rollback: the patches adding collection
gate it on a revisit of the range and, at the pmd level, run it after
the pmd lock is dropped. The checks for our own migration entries are
defensive: with the walk as it ends up, it doesn't meet them again.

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
 mm/hmm.c | 123 +++++++++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 119 insertions(+), 4 deletions(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 11bd6014b360..0f8e1842445c 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -118,6 +118,33 @@ enum {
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
@@ -136,6 +163,8 @@ static int hmm_pfns_fill(unsigned long addr, unsigned long end,
 		}
 	}
 
+	hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, addr, end, &range->hmm_pfns[i]);
+
 	compound = migrate && thp_migration_supported() &&
 		   (minfo & MIGRATE_VMA_SELECT_COMPOUND);
 
@@ -309,6 +338,10 @@ static int hmm_vma_handle_pmd(struct mm_walk *walk, unsigned long addr,
 		return hmm_record_fault(addr, end, required_fault, walk);
 	}
 
+	/* Entries collected from a vanished page table are gone */
+	hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, addr,
+						end, hmm_pfns);
+
 	pfn = pmd_pfn(pmd) + ((addr & ~PMD_MASK) >> PAGE_SHIFT);
 	for (i = 0; addr < end; addr += PAGE_SIZE, i++, pfn++) {
 		hmm_pfns[i] &= HMM_PFN_INOUT_FLAGS;
@@ -358,6 +391,15 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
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
@@ -464,6 +506,9 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 		if (softleaf_is_device_private_write(entry))
 			cpu_flags |= HMM_PFN_WRITE;
 
+		hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk,
+							start, end,
+							hmm_pfns);
 		/*
 		 * Fully populate the PFN list though subsequent PFNs could be
 		 * inferred, because drivers which are not yet aware of large
@@ -505,6 +550,54 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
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
@@ -527,6 +620,13 @@ static int hmm_vma_handle_migrate_prepare(const struct mm_walk *walk,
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
@@ -672,11 +772,11 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 	/*
 	 * After goto again the pmd is read again. A pte table is walked on
 	 * from addr. Anything else is handled for the whole range from start:
-	 * the pte table was freed (a pmd isn't collapsed over migration
+	 * the pte table was freed (a pmd isn't collapsed over our migration
 	 * entries), so whatever was collected in [start, addr) lost its
-	 * migration ptes with it. The collection added by later patches rolls
-	 * such entries back, unlocking and releasing their folios, before
-	 * their entries are written again; here nothing is collected yet.
+	 * migration ptes with it, and is rolled back, its folios unlocked and
+	 * released, before its entries are written again (see
+	 * hmm_vma_handle_migrate_prepare_rollback()).
 	 */
 again:
 	hmm_pfns = &range->hmm_pfns[(addr - range->start) >> PAGE_SHIFT];
@@ -706,8 +806,23 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 	}
 
 	if (thp_migration_supported() && pmd_is_migration_entry(pmd)) {
+		/*
+		 * Our own migration entry, collected earlier in this walk.
+		 * Decided while the pmd lock (taken when migrating) still holds.
+		 */
+		bool own = minfo && hmm_pfn_collected(hmm_pfns_start[0]) &&
+			   hmm_pfn_to_page(hmm_pfns_start[0]) ==
+			   softleaf_to_page(softleaf_from_pmd(pmd));
+
 		hmm_vma_walk_pmd_unlock(hmm_vma_walk);
 
+		if (own)
+			return 0;
+
+		/* Not ours: entries collected from a vanished page table are gone */
+		hmm_vma_handle_migrate_prepare_rollback(hmm_vma_walk, start, end,
+							hmm_pfns_start);
+
 		/* Someone else's migration: when migrating, don't wait (see pte level) */
 		if (!minfo &&
 		    hmm_range_need_fault(hmm_vma_walk, hmm_pfns_start, npages, 0)) {
-- 
2.55.0


