Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3895C606A330
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 09:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIDAT2YZ
Received: by kanga.kvack.org (Postfix)
	id 7F5136B05B4; Sun, 13 Dec 2026 04:39:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CDB16B05B5; Sun, 13 Dec 2026 04:39:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 70ABD6B05B6; Sun, 13 Dec 2026 04:39:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4C93F6B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:39:58 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BA7101608CC
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:39:57 +0000 (UTC)
X-FDA: 85538463234.21.FBE3B11
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 1AD43180005
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:39:55 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MIDAT2YZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797154796;
	b=VR474QU16dcKCO2Gppx5v6GE0ffvtyqLTYoCc3lfej3Cm3NFE/uSKoEN2YPOtO0djRW/ng
	Goaxo/O5EcIJKCPZCNLZAA+9e8z2tDiyjS38iM/A8iF7VcZxURm8nTSN253F6k+i4OwZQt
	lhG0bEaIITMEoguo7HuDGVYwUSdkzHo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797154796;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i2z6WRgqDcjULDsMHX2gBnCagAK5iBwneBA3OzhdKfE=;
	b=NNv8a5/sm0MzNvESqUIRbG1IWjGGGP3NsI3wst9+bD75zjdXFU3baPQZLQpP6Rs5k14v7k
	Qatg+QOmC7ngGmgnvaGwFQrTbfALmQVkh8ekcrZMHq5qDjpAH/tbrd7VIXtt5y8PsPN9bB
	saOt6FcxCt2e+wOOpUDHS5mKkS1ziic=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MIDAT2YZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 60A094412F;
	Sun, 13 Dec 2026 09:39:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 594D41F01563;
	Sun, 13 Dec 2026 09:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154795;
	bh=i2z6WRgqDcjULDsMHX2gBnCagAK5iBwneBA3OzhdKfE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MIDAT2YZY1gto09LCYpmDcVprmACJ1j82f5OnTbL0HSSU30ZI9KLH6L8ktSmhoQVn
	 3WvbZ5/9gXYlOqFKuniK69NZhdy3f6F1X5jUBFn+sJABc+QB+8eSBm6SqlxQIbltQY
	 5XUBxdNGcTW8qpazEOFNq0ORrJzIeRbXaGc7fixr8wSu5cdWfj1B3T2UOWTwFKJMhh
	 tSseFOSCCl/Ej0Ge7FwApECXsWzYiAjc0r0QK893iLXqUjN2bXl4KpJp8h1nwKg+gF
	 opdNfHggue17gipClgdJ5Azq5Qx7y4RcXZKcO2DiA0PuLl8l1BkZKOEiv9xNWh06mt
	 h8keOTUgEX+/g==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Sun, 13 Dec 2026 11:39:48 +0200
Subject: [PATCH 1/2] userfaultfd: keep clean THPs clean in UFFDIO_MOVE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-fixes-uffd-move-v1-1-41bf8de56e45@kernel.org>
References: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
In-Reply-To: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: sje5k4wcijaasdwsypgpfcoch65w6z4r
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1AD43180005
X-HE-Tag: 1797154795-201036
X-HE-Meta: U2FsdGVkX1/QTf7ykRBpLxQYU638HYs9TpCWxuKi1kwwkA1mNM4u2EPMo7YFILVzDuvBRjPuvpNCzpJJ4YbvuLr5MdoyeqypWf70DpYeCoWP9oaOMGDvnSxZBjT8ttfdFmgI5QqMnl+ytnaALz7QMffEaPvIDZ8WMoN46aHC1KuErtZixlo+X1hgxir2usFhhvOjuzSXoFe4V69KBQePa21sewUl9kCG2upEm0iXyqXyjEKB11/erxhnBiXm3DEmMJiVRGzS6WNC1+5MuZHUkt+P32ug5mTCO7TLhU0UG/cW/rwJlFh3lsUetAT3IpVqNEPtRohK3wIQNrh3/LMl+65QdVCtS0+G6USrLOK9atcs1aeVPOOqMlrg9EFMDLGRXt0yXloDgPCDSkyMsefvr0RYBjZ9KwMg2imjsyRdVrHH57bUsyYq6vQxVLO0f8EsSwXMndcbZ499crHnYh+U22Q1BeSARS9A4+9D2DIbuwdYwuXN7/56QH+Cfn9FXxel3EsCMnmuQ8a1MzgakvkAtQ3FDq5P8oEIeq5l6zOyvLWex8ypO+bxGb7/1HJ3xgbjLuxhc+w9a3zrqttZY8snAjtUA/ycfB10FaZbm/kgiy0kVKGuPoT6QXeCnokbtL9y7IQhN66qCrSy2Yd5Xdrl/YWuW00HduD39vDjeFargdehYU+oqKKrc577CW7rfI2aoKYmes6w96SBJQamO3Z++IgkrBW4Plylu9FBBTJayRo+2AhODaXMAX+dsSN7T6EHUEuph388ASFpmBJ+ADNEbOu/SXH0tsiA43tgBiAJjjNIeMKHiIYT2IyKUlKKdKzF9DNSvW0kSpfcmP6KK5Un+ABNbMcjXMl/ahaCQs7CyN+S7+a+LSuu2k8SFFbG1yz+ZO7dbXAvTSoOZl12DBJ+kKccgOZVclO+8fkM7AkXsn3TLcnuXrTZ221tYFnO1wyBopKKNNp9/XOI98Hzryw
 9alBMklj
 GuTFZUj04hlCXPde+ff4hJPvc22x1Glj2uiXKKaKTngw3YdOHmZFjYuOQsiiRtlh6KKn5Uq48k368cntoCJ40VCV07Sd3670TkQoQJbquU/B5lTlDR+4yluSvTQEAa0UDFMS6NR5U8N9BJW36J2c4tJgo2t+a8G2J8ejvhugJAJSKVFWhiXP7netzwPY/w/mN7tduFqqn4KuZeyyMvLV0PLy9SRxYozd9gwFuSfcdXkzpWvI0Yrj6CY/B5SyJs+hXynZDtcsPrv5P6yWsMObuKCPhSOZKmoTZQlRMryb/rxAv9685M2+rWaub+GXZOBDEEu4i0DleGb4lX8PvBPNvfJ8h2QHy5DzP96A2tPkhfoRBjI5nWYJXm4mkh0pstMawtrv7NJ3yrOyenH2tqsF8B4zhPFDyB+c27LULksiEBesBMI7f4bRWI8mfhHYIGmVkcfX2MsQEQOzCyqGi1STC5xVwA5nWWaZWqjdAPYnOjhTvyhwxYu5sARAH0mM/JFcrt6dXj+nxbwIigRBSm2yxbJgqFzhUxGYh7vwutYOB2qwQhYPGfqP6/zYSbHwMb/mnsPY13mFYufpYtXo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 75cb1cca2c88 ("mm: userfaultfd: correct dirty flags set for
both present and swap pte") UFFDIO_MOVE keeps the dirty bit of moved PTEs,
but move_pages_huge_pmd() still marks every moved THP dirty. It follows a
comment about mremap() that is not true: move_huge_pmd() keeps the PMD as
is.

A THP is clean after MADV_FREE. If it is moved before anybody writes to it,
the destination PMD becomes dirty and the THP is no longer lazyfree.

Reclaim then swaps the THP out or keeps it instead of discarding it, and
smaps shows it as Private_Dirty rather than LazyFree.

Keep the dirty bit of the source PMD, like move_present_ptes() does for
PTEs.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-de372846-99e0-49f6-856e-afb1e25d81df
Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/huge_memory.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 15acb509d3e46..5c5201d590188 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2983,8 +2983,9 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 		src_folio->index = linear_anon_page_index(dst_vma, dst_addr);
 
 		_dst_pmd = folio_mk_pmd(src_folio, dst_vma->vm_page_prot);
-		/* Follow mremap() behavior and treat the entry dirty after the move */
-		_dst_pmd = pmd_mkwrite(pmd_mkdirty(_dst_pmd), dst_vma);
+		if (pmd_dirty(src_pmdval))
+			_dst_pmd = pmd_mkdirty(_dst_pmd);
+		_dst_pmd = pmd_mkwrite(_dst_pmd, dst_vma);
 		_dst_pmd = move_soft_dirty_pmd(_dst_pmd);
 	} else {
 		pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);

-- 
2.53.0


