Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA189606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lO0fQyOU
Received: by kanga.kvack.org (Postfix)
	id 1A7A86B0757; Thu, 10 Dec 2026 04:08:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 158426B0759; Thu, 10 Dec 2026 04:08:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06E336B075A; Thu, 10 Dec 2026 04:08:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B94E46B0757
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:08:51 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3C4D1A06B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:08:51 +0000 (UTC)
X-FDA: 85527498462.08.CFAD6A3
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf04.hostedemail.com (Postfix) with ESMTP id 5036940006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:08:49 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=lO0fQyOU;
	spf=pass (imf04.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796893729;
	b=uN7Nk3bTEdszrxxQgeHxnnVeEMY0fZsuHmq/ae2QPPmTBsC8uiJ/433kfKKjdtkTBr9bEr
	LnhnaTEF5wkRBiqge6ACnderrbwR/DFaOpRr6wJ4vrXjNTWchfh6M7cQSLLwdbuoYprU1Y
	m8Zd45OS8zih57ZudaSErEfhRRaS7B8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796893729;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YLBdt2a7NhG9E3f/+VIdZqH6GM+5ysmvZXsXk7V2dfI=;
	b=uCf5onk3OZinWDCNnTyuINs7v/m4oYRArb+BLREHFocV+bbldyiGSf2Q5XZPi8vF689GmD
	MtsgxDwPL7mGd5Vym3oyrtpKVOF0bwFQsEmcmYqXJPZMoKNQJR7rzEpZdt7/pShhlyBrlU
	W344GFQ3im0SZf7fZep03vlPY3Wwvfs=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=lO0fQyOU;
	spf=pass (imf04.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B3A8716F8;
	Thu, 10 Dec 2026 01:08:45 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 064763F86F;
	Thu, 10 Dec 2026 01:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796893728; bh=sZYdA9XEIzwy9oqR/H53Em+09MGcnRgUDX6Z3X7Mjio=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=lO0fQyOUPF0hpeMLPjMTlp4ug88gXX2rlWGgorCgqBH+VUFN5zenIWHgDUHu/WKQF
	 hQDHreRPBKnMr9c9R8LLQ4+LhYHymH0eDLbnr3YC8zniIcl04BlY2hhqGlo08ogN/0
	 dbbQ7rs//CAS3CvJp5AOSbVKJdG+fL73XzWmJViw=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Thu, 10 Dec 2026 09:08:27 +0000
Subject: [PATCH v2 2/4] mm: gup: remove unused argument in
 populate_vma_page_range()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-infinite_mm_populate-v2-2-e895230d07d5@arm.com>
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
In-Reply-To: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>, 
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Harrison Crosse <harrison@crosse.dev>, Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3054; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=sZYdA9XEIzwy9oqR/H53Em+09MGcnRgUDX6Z3X7Mjio=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrGmwX5U6+hIvaYcu2kzZwWYgrCmNBVjZL946I1
 8bh/3veMNmJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaxpsFwAKCRBt1cPRWsUx
 MwA3C/9HF8BYhycgTpS1D01iiFHpaf24qdy78zU4im74PvPJV0Up9lytJ6ZPcMtwqVjMTPKEWss
 vc/aMyOtKKmX9xCbKE/eSzYqpSnDDwbT7fTngBFATQCyuFth31kTBkKTkKMqgOODCFsDwQ3xYbj
 m3udK6TFBJMWmAXHjc9qdUMh/kAVFd/TZNpPJ8sN3FICidsZrv3kHccIh4tpn+55Cg27I3Xgv8a
 3EBLvQBuZAq00YI5mHema1YwO0CP7pYc+ZimJk6Z4mVdibDCSh6DC04URR9BOSpqHItrFXwueTD
 eF5a9wcF4jjwxtYYXwZJ0n0maZxf8VcdlrEMBxcrjZgp40lOMYgq36s93O2AQy3lCC1YboD1kY0
 j2hZkrHw4usYRh1EbYgnW1u/F+sLo6ATfcXw1qud5Fit2/qIYuYZhW4ENV8NOoI3Y8Q5rzua0gH
 APhqaOK0Qtp5waFhQH78Fr0cekj5EvXzyAfchGAybcTkwMFewhNQwGclKSdYeSTmowMjs=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: kd6fretu47oz4ejmnhpnwsgma63bmqfy
X-Rspam-User:
X-Rspamd-Queue-Id: 5036940006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796893729-506642
X-HE-Meta: U2FsdGVkX1/ufxK2rge4nMNf1pqaaj7H0ypfiudVUBqyyosIu9A9dViEeoc1bR3qonawZUQtpDpO7zdGn3ZpAwS8vVhQgWSu4cZMt7rn/k+D8Lw67bOTvks2L55DvtKT/4Wbz4qZ+kWuWGS/vpSjiWz9XlgpX5U4x3rJfb2TXobmyBkKA+6MLfoMnyKrCJYmUu4HGD9qgB3emqbEnc9MdOJOUoCcyCljV53I07wX/roiEEA3dBOOj7exmVQMqoi+k/TtnPchGQ8fzQTSrnVhmKxYVIcd21DAQENwKl44QE9x0auBX+LR2Zp5a36HqxWHQ6+zRaV5jVSXeN0YjcVp9Hjz8hISQhNN6TFVR7/+5SxjmYjPalMPbBhzuz8lzd5asJUK48gkYjhMnKl1NCX6hFkoHgLAOPFVx+V2YVr2UHTEu8FPa1oNyQrrinM8fx8jexOBhCaAz9VYzKSdAi/rdwz8i/E0RurSknWQ+MSrIjNnmGi8if3RBMz/e4w9NJIjCM1+vjoibKV8dZUo6FQkPcz0bjl9XIH+46brpcEJVufKpHMKueyBDJLo8WuaPcOH/oD1EvUyZd2lkhBdRoArrnILAPbWHScCNRAZ4S3wTcQuBg4hpwH6MRxB2M3Dl5L7KlyK4NCgoIgaUh96QrzK6LMhwtzDs/A+mh2sslar8SlsGK8ch3chpgFMjfyWA+DpvKaprFcedmpwcN5TZhKrGjtr4l4WWOXJKX8u5Y3KsC+42h0PLZGVeUg2hxQUnaq7y3krAjg8C8XZFeleHz5X2Xpo1jXDH32Yot5udTM5w7dMxMT/SmAnDsOw16e+LD48Kh/XWZcfPwRn5awyQ5sXtrmIUxcKhLQqAm0wsb3PU3GYKdubG5WUv6b/6LkgmRHDhQz8kf/8gziJAyfaIlQBpbxoBc7mgZqKeNc0dazP0s51x5yJaHW0thEOfIGWYjoUE5+AOPghJeXM2pbZQTw
 6kzleld4
 UQy3DKza3d4f/iaBotYACjN/j0/o5n1AtqLny6cXN0JV4KBDoQR88wsyd4wKW3rstEsmMW9J7yXedQ++NFFaInqKRfPPQ+U1+g8b/TkXqADWjQ3inKzhYqfjlvjAQo6fp3Vtwy0WQ0Oi+5LnSdiMUZs0iMzTIdsr4FHMdpBdJWnHxpVl5Jw+e76Pk0OqcgFXgXcnfjFvckLYgN8NAP5CaZv9agVm/1fwyEl1MmmNn5Qdjm+y8mvsyI/KW1G1K5ABtMdsXetiXiljgTAEe9JJrSkZV1a3R1ueLaOWgoIYQIg4DFdD0ZQAEu6vheh9Ac64GfpWb5tTqRQq3LSg8oinUC+Qs+erHxIepfverDaeLCLwQ/LMb+jjKvd8UknuwHZOCxBil8pZqS84FKWy7/63D2PPKx9Pn7eog9avRb5WoZSwKaMsX6fhpKs3loKbgVQYfulZEE7rZ1LKyxg6EpcGjEZ+hS+38dEhyyVwQEu/VaZGucHLLF1irC+M/EZnyN2sjeQ7b5mzrqgjxLnhBp7OMDeSGUQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As __mm_populate() uses __populate_vma_page_range(), it removed
the last caller that passed a non-NULL locked argument to
populate_vma_page_range().

All remaining callers pass NULL, so remove the argument and pass
NULL directly to __populate_vma_page_range().

Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 mm/gup.c      | 4 ++--
 mm/internal.h | 2 +-
 mm/mmap.c     | 4 ++--
 mm/mprotect.c | 2 +-
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 077d2b7e71fc6..d8b19137cfe61 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -1968,9 +1968,9 @@ static long __populate_vma_page_range(struct vm_area_struct *vma,
 }
 
 long populate_vma_page_range(struct vm_area_struct *vma,
-		unsigned long start, unsigned long end, int *locked)
+		unsigned long start, unsigned long end)
 {
-	return __populate_vma_page_range(vma, start, end, locked, false);
+	return __populate_vma_page_range(vma, start, end, NULL, false);
 }
 
 /*
diff --git a/mm/internal.h b/mm/internal.h
index de48d84ab65c2..524fb5526948b 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -945,7 +945,7 @@ struct anon_vma *folio_anon_vma(const struct folio *folio);
 #ifdef CONFIG_MMU
 void unmap_mapping_folio(struct folio *folio);
 extern long populate_vma_page_range(struct vm_area_struct *vma,
-		unsigned long start, unsigned long end, int *locked);
+		unsigned long start, unsigned long end);
 extern long faultin_page_range(struct mm_struct *mm, unsigned long start,
 		unsigned long end, bool write, int *locked);
 bool mlock_future_ok(const struct mm_struct *mm, bool is_vma_locked,
diff --git a/mm/mmap.c b/mm/mmap.c
index 7618e72766a52..4b104217a1531 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -986,7 +986,7 @@ struct vm_area_struct *find_extend_vma_locked(struct mm_struct *mm, unsigned lon
 	if (expand_stack_locked(prev, addr))
 		return NULL;
 	if (vma_test(prev, VMA_LOCKED_BIT))
-		populate_vma_page_range(prev, addr, prev->vm_end, NULL);
+		populate_vma_page_range(prev, addr, prev->vm_end);
 	return prev;
 }
 #else
@@ -1010,7 +1010,7 @@ struct vm_area_struct *find_extend_vma_locked(struct mm_struct *mm, unsigned lon
 	if (expand_stack_locked(vma, addr))
 		return NULL;
 	if (vma_test(vma, VMA_LOCKED_BIT))
-		populate_vma_page_range(vma, addr, start, NULL);
+		populate_vma_page_range(vma, addr, start);
 	return vma;
 }
 #endif
diff --git a/mm/mprotect.c b/mm/mprotect.c
index e18d4e12fc341..209efa8691745 100644
--- a/mm/mprotect.c
+++ b/mm/mprotect.c
@@ -851,7 +851,7 @@ mprotect_fixup(struct vma_iterator *vmi, struct mmu_gather *tlb,
 	if (vma_flags_test(&new_vma_flags, VMA_WRITE_BIT) &&
 	    vma_flags_test(&old_vma_flags, VMA_LOCKED_BIT) &&
 	    !vma_flags_test_any(&old_vma_flags, VMA_WRITE_BIT, VMA_SHARED_BIT))
-		populate_vma_page_range(vma, start, end, NULL);
+		populate_vma_page_range(vma, start, end);
 
 	vm_stat_account(mm, vma_flags_to_legacy(old_vma_flags), -nrpages);
 	newflags = vma_flags_to_legacy(new_vma_flags);

-- 
2.43.0


