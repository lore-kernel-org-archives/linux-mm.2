Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89256606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=malLgiH6
Received: by kanga.kvack.org (Postfix)
	id A8E846B05C1; Thu, 17 Dec 2026 08:57:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A3EC86B05C2; Thu, 17 Dec 2026 08:57:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 92E296B05C3; Thu, 17 Dec 2026 08:57:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6745F6B05C1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:57:06 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 66781802F0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:57:05 +0000 (UTC)
X-FDA: 85553626410.03.7484D54
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf16.hostedemail.com (Postfix) with ESMTP id 7D9F3180003
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:57:03 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=malLgiH6;
	spf=pass (imf16.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797515823;
	b=VmvnSb+v29TI0rH7k8dTmuLinkh2mwHknDccTKOWu/k6xPsyGTON52pQObjHvvAE5GKxyT
	wDIol21nmR1f8d2I04E2TAS3WLBmCArWcsBtadzm8Ab2MHQcx7vzRxsUVUWTBDU3B7Q914
	sdI2tpxKT2Ay3ZBsOkE+fquMEdxMxU4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797515823;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e8GhsZMROlCx+Ds5sUrsP+cu66blr8ILr/YOb7icqX0=;
	b=5Ynuw45IOXl2TFCnHU1g5zM5L5Ios//YLK+C+EZTwqNKWecl5kTLxd2GYV6q2/bRo6gJDt
	htDCQ+m41R1i8ldRlzFKriCrSxoJT7+zBMDWzRVX0R7GnyGTIqCExzb4fX0W4YZWNpK22+
	jChFFsTajkWvN7hI6RxbRDmGRGGLimc=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=malLgiH6;
	spf=pass (imf16.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 022F01575;
	Thu, 17 Dec 2026 05:57:00 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 46B153F632;
	Thu, 17 Dec 2026 05:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797515822; bh=xziUfle4kRTR4CO6Ggsxa2WjmZzYJwojAzwLEq1SzIE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=malLgiH69x6xaH05aod2StmM8WFHOiStQkXLlxv5JTJ2sCvsFZvQkRDxNPS8pKWBa
	 OyhZ39VUp8E95pCX5jYSaVj7tYmJc87Bdjv6VDTiJMB7ASsh8MJ5BByazAVC4OukIu
	 VIr5xDK7lCey3vYRyTJencaq83ASKfS3l+RgGkNA=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Thu, 17 Dec 2026 13:56:43 +0000
Subject: [PATCH v3 2/5] mm: gup: remove unused argument in
 populate_vma_page_range()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-infinite_mm_populate-v3-2-240e400d76e4@arm.com>
References: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
In-Reply-To: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>, 
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Harrison Crosse <harrison@crosse.dev>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3114; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=xziUfle4kRTR4CO6Ggsxa2WjmZzYJwojAzwLEq1SzIE=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrI+okT3vnZfJLQC2ULOtmshTbI9J6s4cxQDRiV
 HTngO10knmJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCayPqJAAKCRBt1cPRWsUx
 M7ghC/9qb/Lbb7O9suRwcQ0MvMAgyExSsq9OzHwuGR8as++ByPmO2Pf5da58wN/2fjtRZiPBkf2
 J7gHe/Lm3Its9+lms3GmvvQlXetM2aAspmdsj9DScFSIvtPSpPvd5QhjvIoWdI8tP7yxIeFvWC3
 OFoJvyVUTFpW5jyWd8JKboJCzhOJUkPUfEQxnYnW/rThbVTOAfpYQ1UQaPk+iG+99v0iToJVRwp
 7DeA2pjkiEjw3rhnywr7dvUoPSTKopgd3k/CKB47j6UJ7F9rubC4N+dfwbKngSopxBtmtt1Rms/
 9I4P4bo70Vltt3wsPDi5om2CGrSqUL8EZBDJGKyBDYEuZ/Jf51bzURQwfEyKGGgBnOHpRwNKs7H
 OfcAEoaYe9LwwxfPqAeA8qkdbhKj9RM4rbek7j3+U1CbOgxGNZxMSeQ+3FR6+wbfkjqvvfO2h/o
 z4Ew1ZkcTc7U1/r3xWJkX3vmwLAep0UT3vBE7pxLNMowZX/LlCVicVu6qqTgEBAKm3b9c=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7D9F3180003
X-Stat-Signature: pneyibdspmiwkjchizoyeqip8tedsx4r
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797515823-646479
X-HE-Meta: U2FsdGVkX1+PRyFHgrBw2fqua3UgHaXe2puUjKs1jatAekjFuP/oKPHR+iigKoMIvVmsTytvlDVZzjGfaTlqNk9gZJhG/Efvs8BPe4iC9r3t3ZVxe+wyqrh9Eu2ei4zjWPnIpbZDF1xyWN4YHmLlT2/SDVgTQMMFyiE4whLxsRaN46K3cmF4tRSGW3NpCnFamc16rrfV2LXWOjzKLG1RVO2Q6olgCmtM/Q5vys5gBxq4OWLo7HZ/lFZUQ0o7pIE4XoLtqsBIuSgZc2LiDBFdX0W+Q56BV61vI8FmGewdYVnUxa3gcnFkGKwdos+7iZ/9QWq71zQ3iWQgTfXDn6CI42DEmB+6AvjdqwVwnou5+fDHgCIea9W2+nOm5K0nA06NC1vgC1tkxhnTZq/HYqcKtSRykMZhFwb4dL51WwvxZThAhtHqxtDJBYKIX5cOoiO5CSIidUljfdqc9OoGGlzEr4pbLGudBvnsmqMJto07j9cGwcweoduLJr99ubNr1V3mGgZ16Llj4oV0qm3g5xSHxgJNEvGHmv3asUjtwscRe+lPLPh3mGNaNOA+1CuSXpCk5FWfdIWg+4DeDwjCqZDYROzoib9hTkXQe4vOvK+f/r4kA5mAupz4xv2veKF5N/ChEXQ4moVE3TxtiEzYv19PsUcdDZgjA6s4C4VVVf2Eu1HEOVGQKNFmsEy6rSxNW99QBVoHTC+U0c/0trHKczEYvocwVmopmJgXZa7Mt/rVc4585Wlb7O9ME/l1uwjjXu/CPJh0PNijzR5hrK0PvABpTLwp8viOlK/jskpRX8hiu4DB9u+YltsZiQet1xZlZseQ9y6y4yV53JXIM56T7RpqQbasMcqh+yjukQPO83sReNdCx3FzuOiPlldWy7bWvBP2/IutlSLuMQqGUximb24+lsGCzxjUYF0MO6qjYCPxBEVL6hcEA28KwNjxlDkGBoyhqMzZnPjGSETx1QTm20f
 JUMJCF+l
 tpKI94mOOA9Hnzv9MB9LhYkLqmMM9lzrdh5KK5+3JAyeGaUqZ7MNazh9jiJIlJM9RfUuPpylgN+e0noF9/SoKgvHayrlbckha2n7LITanBcvzaX1mSnTxxAlhgxcV/5/GnI7DosV9HrOA6rAT7aXnIWM1ZLUXVE3AuQiuFzCbrF+99VWpoN6Qf9T/ML2Z6UwpK1EosbcWwszozSn9Hla4l46Ow8iIzhbiMsQXeYsckjWxysIEy27NBd2BV7WFHuwt2XQNoLv7d86N9tBlLLhHGsKf/FZb6Zb6fcdx7PKL986Bf78NaBneZKGqTfB3uFA7RIFoEuS6/9NrRC5j4b8VRkNX/2Br4fV4tzxph/6G3JeoPq8Kw5Qoc/+GNapXjVauBlGudwqCvtA7FHP54qie6wzxwqmECU+k+u5XDbVBxTuz27/h9x0bC646cgAS6adLvlohyry+ENSbcKZctURYmZ35Gx3tucrNj+kefc9Dyl9Lflf05IW0Owll6KsdZgYMzz9B1bsSAoZnc3tFmB0/8oValxr1lvIGQMf40djBiLGnczhcdolX6NKDSA==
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

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 mm/gup.c      | 4 ++--
 mm/internal.h | 2 +-
 mm/mmap.c     | 4 ++--
 mm/mprotect.c | 2 +-
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 035fc97c6a5bd..2e564167c72d9 100644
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


