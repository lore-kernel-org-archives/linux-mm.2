Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD3BF606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 17:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQDTH/MO
Received: by kanga.kvack.org (Postfix)
	id C4B4D6B05C3; Wed, 16 Dec 2026 12:52:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BFB026B05C5; Wed, 16 Dec 2026 12:52:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AEAE26B05C6; Wed, 16 Dec 2026 12:52:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8F0C16B05C3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:52:37 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0D4D9160AC8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:52:37 +0000 (UTC)
X-FDA: 85550591154.21.13E1315
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 49CD1100004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:52:35 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="RQDTH/MO";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797443555;
	b=ldE+jIf+YF2gvkhXqE029XTVKI7nP4R0TB8mQiaO80Rn9iTl8DgBZgfVW+f6H/FeDv+IkR
	77mnS438uaPlzpVgLLOMF7mHSbFcFQYfuuYoPid2AwT6QUiAnxJNfVngJju3Px/RpZZJ3u
	2XrzAkwSFqKJB+2qZ0avwGWCBb/T1kA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797443555;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3DIHN1+E5SwMhBEBCHmK8fxNgfO7Lu92nTEHQjdggw8=;
	b=DhGatpRDCr2SJCWV7I0rEkwQ7ua3Ax1rMBzQSEJSAj37zUFfE0I73Xa2Wlw4gTQ4gRZc0b
	rTalq7aX5TBJH10omFCF9/ndpZlXAHB7tb0jojobWZkvXvAK2H3/ij5SDq2eNsd2ZXjMtU
	js05Sileuh7BX4tDLmQCFGuyBXagEGg=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="RQDTH/MO";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 77AC44389B;
	Wed, 16 Dec 2026 17:52:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D83C21F00936;
	Wed, 16 Dec 2026 17:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443554;
	bh=3DIHN1+E5SwMhBEBCHmK8fxNgfO7Lu92nTEHQjdggw8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RQDTH/MOyeUZdxof9CveAPSaR1r/fz9cDe3EzJCuKohzb4qRxIhvL7ccUVq25B5KB
	 zxLnGMnCgZqZCVdfdOp/8JekJvvIzxSLUV0x4w8UN4/7JJhpRDXg28TJVjZOLy5aql
	 zAZocjYwC3Rs5M/G5jqdKA449HzWqGqf2vecyAM0W5NTb1KOrf8BoyecP2wdPZdqXs
	 kMTG+ftojmmzX0g/sH2+1xLfNRsnndz1Nq5T0AnxpO/+6vEsXohm3LWM6utWpvSJ9P
	 tijZWrmLshSGabuTPVQVXv0vo+NfA91NTFXRmYJsQcbccSz2JSr8jOsuEwaZzECGFV
	 /zo2n3xSHOAhA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Wed, 16 Dec 2026 17:52:05 +0000
Subject: [PATCH v2 3/4] mm/madvise: don't hold zapped pages over a uffd
 wait
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-some-more-ai-fixes-v2-3-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
In-Reply-To: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1237; i=ljs@kernel.org;
 h=from:subject:message-id; bh=b7kjpi7t8Th2wLPSNJtv1SV8VoalLhudDyVharliabs=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLKVzp+8bPn8TdH2JpN/Ox4E1sT/fTwpO7Bh52q+Os9K+
 bdb11uu7yhlYRDjYpAVU2R5/kV8f5BI2LzOC/5uMHNYmUCGMHBxCsBEWt8xMjznFV0oXW96RiQh
 4fAuB79ueYHtOVqsCRuPv5zx8ojl0v2MDN/CJ2y9Wplhk/ezT3aHpa/Fx8+X4iOe7p3WO+FSnq6
 9CS8A
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: dfwrhytjfeouifedwo5konmhjhcdfpsw
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 49CD1100004
X-Rspamd-Server: rspam07
X-HE-Tag: 1797443555-488827
X-HE-Meta: U2FsdGVkX1//SCTVQl1hHl/zjBcsJoyAl/ijRgB2RLqyToxTkhGnLvFgBxUMyte1ZVdHHeTatb8Dw/2ca8urRaseaHMF48jknJIEPdUUElZ+P8ZDRsIuzpYciKRaHq0GyvOnA6u1tj71nSZ1v1be3OGSqHBYGymTV1q3v1845SeH7G/qpTr9Qi94vOp+lwvyB29kKKpMYbyrSYrskV17B4+T3gpIVhcdrtLbV9Hte9DPQvAu8/CxNBJWp6CISAnv9Pup4Ob8ocrcru0vh2DHrnJL4HyG4I68Jw4VuXaVuL8nCDfro+j+ikCxwYjKHcrbZxziXevuZTu9GXROvd3I62txBltybrP3xflfVq2IHyDdprQJbFmxGp+U/hYF2jrwRX41uu2ytya50Nni5lRuq08hXGapxls3hk7a7kPL//gsizuztNuUZjhpPrCxvXb7b+DnQA1QYaJb0AEJd+kuwToFu3tBKyW9YbEdvO48vlta46cn1E9f6LxpDYAvUoV5PB/QmC6w+UAxbv2xvl4rNkg0OKa4zfssjgKVH+R262zA4XOhnvHLStftIQIWe0DqnuMHltk1+YtrJoQSJ8dqE51tpmGt7ePXefSLaUquGdAwr0QSXSDkKa6YmMiGhnuQbD8jiPBP2QdizNj92ab0+iZqkTyEpX/TtQrxrgtuETd+bjw6VR52/+4nXeqAfzbuVrlr/W4PXKctzfUto6HPzi1VZRKaZVYddbmly1B+f7RZeODjuoCJBuuR1xs2T1cLmP1ePxxYs8H+O9JJ0hl4pevNzeuzZoSEmCVasajOlNWPpc2tmJGY3h5Umgpnc3eC2qunMEvvYkU5Dxu+d4pcJrST4tR55A7nsgzJaaIGrsM4QTL/VA86XtiB0qzW9j9FJyI84mf1RRp1nEtQwz2xYwVu2UJZKnTCVB510zCT7cJMdKHazIYJ52cXLtqDSuW179i1P7yvkHicfNBeI/l
 vqZRwhtT
 txZAFDDT1dt+7TmX6uajIJYkfiIDZWf3FYkUjEB0c8ZEzJVMrbY1G4h9sq+DmhQKck6KrAxwIxDPApaXIO+RZeG4RecBFbuIgobem482dfl8bNm7pXP+syXRne2DVoJ8yVL1+pM2l7k9lMJzLSXu4ey8e0Zfv072mQm4av9tP0d76Xk+r0mUcPbv/Xfjhoi5pBPEcFSLtBDqOrHzwG9R8+oc9E+N/lVTkEHLb+qSMFxaYo4817fnJE5CEpaE9TXy/oTETZZj0pnwG8gumF92fZ2xteVr2bkNsZlPtDNL25DTIZCzpW2us+CFn33WE89p10b1BtxbO7ArTk4/hwFnS/oqaJpbVnw9bgpV+aWVdrHR8KquPIlnowW1DbBX4OZaRzNPGqxSYVS2bgnUwgvpasSQLQCc3QiHG41pOMVNYTR1r/sfuvVFra3UIl2oO+whb9PRFdtx2HtmL5rE6iwXevmciIV8fgNrF/I/u
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

madvise() opens one mmu_gather for the whole call, so pages zapped from
earlier VMAs can still be batched in it when MADV_DONTNEED or MADV_FREE
reaches a VMA whose userfaultfd has UFFD_FEATURE_EVENT_REMOVE set.

userfaultfd_remove() then drops the mmap lock and sleeps until the
monitor reads the event, and until then those pages are not freed.

Flush the gather before calling userfaultfd_remove() on a uffd-armed VMA.

Fixes: 43c4cfde7e37 ("mm/madvise: batch tlb flushes for MADV_DONTNEED[_LOCKED]")
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 mm/madvise.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/madvise.c b/mm/madvise.c
index ebb4ce7daf6c..d59d1ef7581c 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -929,6 +929,10 @@ static long madvise_dontneed_free(struct madvise_behavior *madv_behavior)
 	if (range->start == range->end)
 		return 0;
 
+	/* Don't hold on to zapped pages while waiting on the uffd monitor. */
+	if (userfaultfd_armed(madv_behavior->vma))
+		tlb_flush_mmu(madv_behavior->tlb);
+
 	if (!userfaultfd_remove(madv_behavior->vma, range->start, range->end)) {
 		struct vm_area_struct *vma;
 

-- 
2.56.1


