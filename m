Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A8F9606A334
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ulKO66X/
Received: by kanga.kvack.org (Postfix)
	id 55FD86B05C7; Thu, 17 Dec 2026 08:57:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 537386B05C8; Thu, 17 Dec 2026 08:57:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 42B726B05CA; Thu, 17 Dec 2026 08:57:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 11AD96B05C7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:57:14 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8DEEB1A01E9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:57:08 +0000 (UTC)
X-FDA: 85553626536.05.4CBB48D
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf17.hostedemail.com (Postfix) with ESMTP id 594C04001A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:57:06 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="ulKO66X/";
	spf=pass (imf17.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797515826;
	b=tcoFaJK6NPmJbkPpeQ1fRu9evmHbqXaOVML8ATYXZOuSWgXQuKZAs/24CI7GwRq/LEph3T
	uPSB18SZp4TYGPTU9AEaQTHH83xLjBCl+6UKl8Mfcg3bvxyzMy+4hM9KN3zuI/Q+HuFlLM
	aRYLKgbGGb/F7+v7JTgNvLS7QdwrcWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797515826;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Uotw4ILU7v/aZey8dVI72bWfl868cIj9R+XPFLOWrSc=;
	b=v+bKL7wh1FecFNBFvOickjYDJ3J8nHbOQYcBUPfW+mzFXQpZcZEKInYxyvp6p5GFToHeRT
	7N+hOAkBlVppVLaGSOORNZ7dw6RZraXk0lCT5fqhaw8dqvycq0uvRDbKQL7XkA2MKKDWoh
	jwqWJmIqwBKeRSyanrZ6kgSQnZqhC9s=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="ulKO66X/";
	spf=pass (imf17.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B173119F6;
	Thu, 17 Dec 2026 05:57:02 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 00C7A3F632;
	Thu, 17 Dec 2026 05:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797515825; bh=JLAhIsFC1L6HyRQ8ZbnM74MsyiNahNjXMCm3zaaSX14=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ulKO66X/FShsdERQkFk6rajSSuPaoOvll9VVvILqqPjjoKg9WJksMzBmIHUZxMEwh
	 IvMKAbYwNJFmfU/GhJTeSODKQoO8BUZosX9n9VyQJzaAEMpTmryLi0XjlnPXbvSThu
	 ZjI/avDczee7jgqnGtspGYEIL52UzND2FyEv8vVE=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Thu, 17 Dec 2026 13:56:44 +0000
Subject: [PATCH v3 3/5] mm: gup: make mmap_lock acquisition in
 __mm_populate() killable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-infinite_mm_populate-v3-3-240e400d76e4@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1028; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=JLAhIsFC1L6HyRQ8ZbnM74MsyiNahNjXMCm3zaaSX14=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrI+olzT5nkNxXKKhKkXXUSP69mv3+beXfCRZWB
 EeFz8ZG1AuJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCayPqJQAKCRBt1cPRWsUx
 M8dTC/4pwojz2dgcffAsB4ife1oXiAUbytElRDIgXsRm6h0FxZ5V7O8++0hSXfF3B/WyQohRNh0
 74VUPwzpxzp0hAcvZssXAnCnntp1YDOVj25pgOm8xoHcBN7z/NFEu6RfVMawFX7GRhL/vF28rmW
 PaWRE///FWQqRbslgrFtscaCguitZQ5QAl2GO6Fe09PQRhMqkepu3E4aR0Gjy6rzgj6uh7uRK/Y
 q3SZUBZtSZ+sxiqgt1qHTVrEHyAV4UJ6SpkifmjKgPIbqTrFe0qe4IchpgPNiDekfLzSjOf3oOn
 4NsOBEjoEh4nYZtqGwHL6MU0Dq6HVfJjvjL6C2RFxTgP4xd7khn6+zLmGmb6/d0N8ZG5j7H1Y9S
 SOsz7NDhcuQ8vpGti2SILdnybnSfcYm/RvGiKhNMLaMXqJzsL5/+pMLAOPJE8soourJSh8YrDLn
 4O/244AIFK4YDQnt15eYeNtv28lQu9IIPFugpWIAaH/mLRGqKlnnVLEvf8A9G607ctLxQ=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: su8bccrokhkoohopms53qfnut97xtgsr
X-Rspam-User:
X-Rspamd-Queue-Id: 594C04001A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797515826-971640
X-HE-Meta: U2FsdGVkX1/7EbhSzDwP/FnQgALNhvi1550ZTKw9j/Iau08/PKPXgupnP4QxiPB20leWGFYBRbMXABcFjHjp3HmURfDG2D4OCEnppKk+EL1M3S6X8tg26paQjNrlWkR1ZAH8eVGRQ5fiyQ4J84fRAmXBE7QH7+rIFV+GOv3nWtS1dpS5ol850qWVAFvqVmqQNk49fTH+ATlzsZ09ZRXGg1d8WIludrg9yIoCKHmVxEXujY1wvSGJH15HE1Zs20SzY3DNWg+3lL8Gf9QMnqGSjP9mLpOD+XTsi37+1rFc8KMuEWZgCuUfFS2UrFSiUhFxhO+55hvtOzQKKvp5NCOfqYkebigrJp5RJvrMOwRZeBjEdkNuRweeT8lUYlSK0ZNnF068Xtjozx0wX/PbE1v8wifHH80Nf3CRH4KnnTjIRCEdaZfU+gR47IBR1FbbABCobRVEknY0wh5QdFfS2xxmJDuy8wC8OBBpY5m3wV/CCN2IR7qeBNaY3Bn90Hrs6KYZS6AkYY9KgTGbh0l50ZkN8PhNvEjSUEakGCPrv0EDHalKHy3bcSDMFfxz6Q7QWrwZx7HGjOdMwwZyTVBeWn+x65t57ERDTPzaRJuHVGSO9vbLD5ekcsQaJix2Pwrm/rEjEypDrrOYP+beekPC4ZcS68I6I/B/b0luJ1qy9bBSq0NS7myFzvKq7n3mbx6EdVS/94rHjWirJWX2g21hWmhtPSxIaYOQVxUyYUXwfimf96FEJwMArc0jaISQuj4hmJVjUaqVm0KDYWJTQkTu1lXLNhqgN/a9WLWLucQbmaBDUXxE8CRPA/Ar5R6AEWqGNNB0XgA0QNP2zJXkaJld+APbf0WZCT2Vdo6AcU6kJpiLYQX0pe9kyKeLwZHdy05k5iSNeNKU7ViEtRnf/51RXZNmELY2ciFHvl1lkEFegOsGfEGEMNDdhxQvtlRNMfnz7gEyns7oGfSzhAhwI+q2iMh
 shJ/ogwy
 J6C5lqRbngOkVkigzlqADdQ0SXxd5XdpRxKMtNOKbGbVfB09rGWzLl/alOvDPWx+O+SGptfnycBzDnwu2NdnIHUNKYLxBD4FHpL51VnIL4O7jlG8j+hlK6itgn/CnP4FY3lJkWDZFV5Cl7sqfDxuP3D/3J8sytOacOiiPLUjZTlk/0SrGzUNXb3NP3pLGvxY7zQIyuyMrAbeB6KVoyoQMFjGmvQanUwCs+D8Lv/+4lIginrmkFEirpm6hFrHDqCToPnNYNCBCdmAseqqhUF1ojU7fFnouw9vzOWp0xve0n7Yx1nPYDremA1IO3xPOQN4KRzVUkUrfHAHx2ZOHOo4o41VMuegBh1G63TiwpcamBmRKnOW3MSXpqRFnaxncmLytWTPOnTK+H5CR9xWW7F8c9aw5JYQnQ7iUKFS8efZaf3k3BHE1u94myK12eaO2nD2CrL/mbcD6wWlriq2cAJne8rOF0USHWncY0FVFbsgToqfqXfW9PUrDrLkXRYchO2EdbVW0iOdZ/D54pEziZ6JN2hLSWFhsdt0Gp7bH972RLX5b8YK4BaGr5U6kA6nLCa50tvOIfwriek9iU6g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__mm_populate() acquires mmap_lock with an uninterruptible wait.
Under contention, this can delay task termination even when a fatal
signal is pending.

Make the lock acquisition killable so that a pending fatal signal
can abort the wait and make the locking behavior consistent with the
retry path.

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 mm/gup.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/gup.c b/mm/gup.c
index 2e564167c72d9..331c0ece3a6c8 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -2051,8 +2051,9 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
 		 * Find first corresponding VMA.
 		 */
 		if (!locked) {
+			if (mmap_read_lock_killable(mm))
+				return -EINTR;
 			locked = 1;
-			mmap_read_lock(mm);
 			vma = find_vma_intersection(mm, nstart, end);
 		} else if (nstart >= vma->vm_end)
 			vma = find_vma_intersection(mm, vma->vm_end, end);

-- 
2.43.0


