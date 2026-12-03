Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2047C606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JrJZWED5
Received: by kanga.kvack.org (Postfix)
	id 34D356B05D4; Thu,  3 Dec 2026 10:17:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3256C6B05D5; Thu,  3 Dec 2026 10:17:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 23A836B05D6; Thu,  3 Dec 2026 10:17:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EACC36B05D4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:17:32 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 89373A821F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:17:32 +0000 (UTC)
X-FDA: 85503025944.12.5DB2D75
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf13.hostedemail.com (Postfix) with ESMTP id 940BD20007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:17:30 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=JrJZWED5;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf13.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311050;
	b=s0Lo5DcwssKM0BEYeu7ifqAmPZ1nExEN0LIfACfMsEdS6/lvnGUfDMe/BzTU7zykj/ksKK
	IjvNNewMlgpFAYuNGaCNnMfMFnvJ0K+uJkOvTnYRM8wezNqL6ouyuQn7/oE57fw5tQub/B
	lQRSiv3MilCGSgbqQqreiEf3UiwZ8NA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311050;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dAKRs/QA2xkr3nBfRAO3vBgp/UxLBv0E9vpAhHQ2rCo=;
	b=aOe6GDxocl2LVFDlZ1Jf/SuUXFP16FTGkOJgmW45/7ZbeoDv9ag/ateF56YKkBuIiSIPqV
	GDd2eYp3j0DJWZruFBlT9diO2COnvwCOcLWEvqlWjoCeG7M6gEgirJqDjEdi2H0elfd0Ju
	C4jZYPgMSlfT+UQpMhddYecWmkm4ZH0=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=JrJZWED5;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf13.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E8B4F1516;
	Thu,  3 Dec 2026 07:17:26 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4232C3F7D8;
	Thu,  3 Dec 2026 07:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796311049; bh=z9RSf9cJyF6A77w7xHqfbRw9KhYLI5v+mK4scUaxRoo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=JrJZWED5mC614/ii0Ihp/wySw213PQqbYKeyV1qc8daq8wNv1i0AiYr6oWZDtNiHK
	 waDNHShEnUVU/nsRHCa9PkCOBTGR9k+HP0Q92/+RRSu7t/Aa2KbNK0g7WhGdrMHdUa
	 524jIlGayXcsu67P0TPR0Z1NmoTXCNn3AA6b16QM=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Thu, 03 Dec 2026 15:17:18 +0000
Subject: [PATCH 2/3] mm: gup: remove unused argument in
 populate_vma_page_range()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-infinite_mm_populate-v1-2-da5f1bccb3a2@arm.com>
References: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
In-Reply-To: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2902; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=z9RSf9cJyF6A77w7xHqfbRw9KhYLI5v+mK4scUaxRoo=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrEYgAkKljrqoGu0/UPLq7h/xZpVOvjOcrmEWnU
 nEtumsLQWaJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaxGIAAAKCRBt1cPRWsUx
 M7STC/9Mp8rqTYtlHWxShKJPvFgmc+LYtKnpoJkCqA6PnLYULP6U4kAxncBNK9IpJfswhD4lR8f
 etBpkdC/TFFx8pF+UigfPRIohQFbgzRqq436tLBz+dcQ8uUzioYTV16qvkvxpra8onNugqRnAjv
 vlIs25rcMh1CE5C6J64I+UAzuk4yCrAkgwOm5mk7apu9qK2UHAOUNxt3wyMsWgJEwz+ywzFxqVA
 AcZKna/eWoHAEcuDHXdSdKhwk9O4K9BJTYLOT6KSoba9BejQ6Tf/vwfBxkdoge57ltVg266DR+u
 bziI+R2lRPR/CEYWNKNDolY1ZW7qBY/2l5WqfzrZgdCeikkBPi02fvgVGm6xj8aIfh0YUxbCVjO
 lBqVFLYb3GbJ15TVWwVKLFrteCKcqVD4nE5+g4MWyPK9lfIZ0xcEPnLt1BkfV+QVOyWergx1umu
 S6clrVbI7BeNCBOGIO4PDgl1IvUQPM2LfijNS4tvaV+AilfqAy3BjliHINwM21oIOlBZ8=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: gm7qm8uadjh43jqkscmuxft9d8w57ns6
X-Rspamd-Queue-Id: 940BD20007
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796311050-44287
X-HE-Meta: U2FsdGVkX1/XE5zJnuvRADrMpFjqvkEgIlhKRHK4tqk+m+OAOoUAHTHKYX2HB+d2bZhRenSlmnePOCHObZwhqyzhvJm0BokI8pi/SEA+uHbd8mHuVZbKCaFz6ekJna0UlpWkhMDTAKWWsoAnFc+rYZ6+/F537SPMONLkcsuNgsSeFhaGre5kgKbwsxhfzoRwQf5I5lOA0VXyxfBIUJe6cW2rRHv99dhkQhHDxqOdD8FVCk64Cq3MidpxlDiiUbVjXnWZbAir1svrIIGqPJ7eLm7SGSUfcZWGLVF2E++9vgoNH6OWY5uH8mIBAYW5NDTuxWc2LQTgNYSWBD3PRm1UlNMgdieqSn2Ju4f5XPedG53IySV3dADqSXM3lEvd2+LTCUyMYCxHnd6LeYzTLC1DdfvgtWJkFhruRp2luVKaD4GuXSecPzwBMfzbT62kBg57FsxWYSoAsNl1FWw08AFTJHNrcwNuXk00Js4G0H/s+cKQswCwswZkyMPyk6qbOtmzyb57peGnor5wdiBOA4bNMFDFRR8WRirWQUTVr+qh3FIuVt9zk3rL+jWc8wZiBbuCunWSPywCYdWarPJMk3RzjBvUKj2tQV0DeJ1fGhmZYagbjf5GkA5RKRnZwXkLgTVUXIdESvb756GUbavk5XUq1BKKnR86HCEypeaIRVd5QcaEAfHiGO1UyJZdd8XNM4WZTXua4XN0Szdm6UN30xcb9LIFRIEaGjOBp4C6mxcSTABoNlbTOCYAybC0EtzdTpmb7L+Jx5efnur7Ijo57EIjtNHNIEGaJsAG8skhDZnRIN+xgK9Ik6Kw3k8iUxoUpvGnpNZpgSgjSvSMDfb6neSSwxVlYsR4dGy5SZ5+wXfjPB2Gx04zQwGTO3wTwfa91LKl57YenWrUP/CSeQlZDTK5bL8CKafBiAicmm5a70JQtHjrY1kR+n/xU2O6lUBPjanGSghMekx7fQw43gVnScT
 wmsTSyNx
 plWjljDyDP8rArBuVSsUQemHoVUXzE+WP6YKvWdCWCWV2AdI9jlcwaFJfsrvVkv6b4DBIZe/4xBVCtMJCqnvU2uTAC0+61p7ZrDOtplxtrN7yVgHbRa6j7iPB/l5cyX9h9V4AkxbaKkJ2I4k63ESmfFH9nWKXAg1RIpUHFQPldftLEoA5E46IggCiA7UNsigGv2le6QM1UCy94XuAQ0C8RMs89l+YF2Or9vGwuhpdmRCA9TwCro0lgO4X0WpFcHBxAOT/DVlerrddnWM0wcNIB2Tz/UqxesoU0HeRShrk/JwBKV3YDzND02clLrDVgRBXsSZarUFNkaD3vrBhSn0ATgAHwGXfiqyeW6lQDWlatG4L/MdXwTXBJJAUaP2AhCxN2p64JjkBZErTBu8Le1cefIQ3Pt+9oWqBm49vGf2AeT4PENili1qEybD4wqlUHPg1PBPz5ajUEmSqChDlws77UNg/ftBXXl56GbZUDs0umaLYsVTjrR3RS65FmfmAxGn6nU2VZwOoz2Z6T1cn0qEHaxseig==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Current users of populate_vma_page_range() set locked argument as NULL
always. Therefore, remove locked argument from it.

Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 mm/gup.c      | 4 ++--
 mm/internal.h | 2 +-
 mm/mmap.c     | 4 ++--
 mm/mprotect.c | 2 +-
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index d2ff0b667e37..4c0d00c37c21 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -1966,9 +1966,9 @@ static long __populate_vma_page_range(struct vm_area_struct *vma,
 
 
 long populate_vma_page_range(struct vm_area_struct *vma,
-		unsigned long start, unsigned long end, int *locked)
+		unsigned long start, unsigned long end)
 {
-	return __populate_vma_page_range(vma, start, end, locked, false);
+	return __populate_vma_page_range(vma, start, end, NULL, false);
 }
 
 /*
diff --git a/mm/internal.h b/mm/internal.h
index 2132dd593b44..6d1dccd03284 100644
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
index 7618e72766a5..4b104217a153 100644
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
index e18d4e12fc34..209efa869174 100644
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


