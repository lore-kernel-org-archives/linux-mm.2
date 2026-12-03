Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 847D5606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYSTJUBa
Received: by kanga.kvack.org (Postfix)
	id 89B786B05C2; Thu,  3 Dec 2026 12:15:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 872F96B05C3; Thu,  3 Dec 2026 12:15:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 788DA6B05C4; Thu,  3 Dec 2026 12:15:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 50A7B6B05C2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:15:38 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E09F2407B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:15:37 +0000 (UTC)
X-FDA: 85503323514.25.0E740C7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 49131100015
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:15:36 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mYSTJUBa;
	spf=pass (imf05.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796318136;
	b=mSDFmZJ41HEoVzlNcjRsTyRhQPbrGCPw+9aAj+XTv9nLlGJMtBCqOUslMz0TEXmO6rtFFr
	wi/haWKKNZPDqgSa4Gyem5njHVUiqQfoSyPpr2me2NAJjuJBaloX7MTrJMN5HZgKi0ItEI
	vpNcl6cQgvl4J4VzWlUjvN/7596c5cA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796318136;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pFQX9VIhOVKJ5J8IIvgvW5ItkEpbGGdH5WFkq4FP2Pk=;
	b=ab/K/n2xt3+YfGPVzV3rxzE2fNXuyh5mcZRGIgAxli6mXWD9xJFywKWlW042qhyKoLQpwb
	W2v2GI8CDDkN+KlMah+VZ7aYg1V2fJE0fbCkxPAQGZ9GOKxqCWXaVDRoHHQtAi6JXPu3Rb
	XlGlBXRuyXYSmvbojynAafpN8Ka8uqM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mYSTJUBa;
	spf=pass (imf05.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E1ACA61B65;
	Thu,  3 Dec 2026 17:15:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892E91F0092A;
	Thu,  3 Dec 2026 17:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318135;
	bh=pFQX9VIhOVKJ5J8IIvgvW5ItkEpbGGdH5WFkq4FP2Pk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mYSTJUBaOXPi9FU/cuvG4DJyFCtThYBsJaS56ff9z+ISVOWSU6s9aXyGnbI/uzJGo
	 k7ZhyXX2FZUTKM/HzC6das5LUFZzloyBrM6xs5tHODPfBf0h8uZ5jAaZBQSHRAtBj1
	 r0RTZgcCRKnCQbCArUL1P8XKu9zJ19HFkRPzsWkJIkenH0o+x5VZox+S4QiIfSlL73
	 ILkdLjDkIDIO+FJOqhdo+xtYwP22cqPvmKi0Wo7S4yMN53vlccX3DejvsoFJIaMf/E
	 HFE3SsgGAVf6l54Lx3HA8WlJ2I4/kV0QAUzatQhtVSPlUheIXulVjMLARVsQQLi7gd
	 XaYy6J3LSpVwA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Thu, 03 Dec 2026 19:15:23 +0200
Subject: [PATCH v2 3/4] userfaultfd: mark THPs moved by UFFDIO_MOVE
 soft-dirty
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-fixes-uffd-sashiko-v2-3-308ce557a7b6@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspamd-Queue-Id: 49131100015
X-Rspamd-Server: rspam03
X-Stat-Signature: ajbzt887k1wtqgkguwytankm71z19qcz
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796318136-626631
X-HE-Meta: U2FsdGVkX19yrQdjBvcFJ1kXfvf7FBaJWI+b2d2ljqcY7chtlz6fmui0T1IjAO9JmspakwsaiFHYEC2ghppj8Rec7xCKPD7UQi5bppKgZjOAnIcAgixI2cHHwNRb9bzjPsXhANaC5zhmGBxFV5KKSNrZmptU2ZrPnAcSFOAufzaIUJ+0rBKJceZB/lW2zfFtD+q/l25sI5qiSxIcd48qFc1Epxfek7p6R8vQrktebU5dSjWP0PhBgNPLLXckyF3aUvh/Y4OD/3ZFb6Foay4v0tuCn4gcOS5CYBClWtl/6HNgy3f4PjE5ikyMU1Hy6GJ/OrqtoJXHE18XcmytPPQ2P3LSUlBjPOPNJARJ6bBeUhgX/Pv1kdxcCebh3/d2MOlnvXOFZdCPJ2ZLHrfA3NiofbzhglR8K4uqND9drIH/0rkGOsu+4XprobihXACJMvyJXWEUqmjBfhOQCYRN5GPZevZIeK14RwHPT5NxZYMUHne3II5340lSgoTnuJeZ7M77MyzHjHNY6B08cclJ0+WVv0wBR8wSiVMwOqx5wQnqMhlCiM/GPfu6FmQTdHT/PbkWZSbftNeVWJvNM5fF3wtJf7DnE96UybjX4ho33MYijA12wpAUIAZoPWlflhvcD8xUV3CU9yI0vtoHdR+Gq3CADYOS3JCD96LVpaRhfIGLwbzHt3C0vxO5SfonVfq35ufkmKWlYwIuUQwM951/aLgJnFBRYqhVljd3zp4PK7DZ508w1Vbdy83CGlssljgVKxZYbR/zCQ6yDQ/f9dMDE7SjPflNtQLH9yDgaY45i8G+hR32ANz+W+YOtusKA9FDMLF+if5opWyl/gaaPqtmApJF7YpEspvs+07w/jD3ooQVYsncE1pP+Inl8rmnfMJmQfxnRccDqW26JoY2pINGqbOs3QIbJUmOrkm8akl/QKyZSw9VREPxM8ECGj0Yl5UHPfZyXwzHwaTUOC4r3bb2PAx
 DQAE+3Q/
 9zkGkbiizyHTKZvQxVIOpqhH8qA0spLZpgroY474sZ2k1g49mfOQMls3lwJFjstIYCinonyrbBr2z2fzQUtrbt5K6MbOH9+S71rwb0JBLa6ZPoeVAq/+lataTIjEC/+d2Zv5EFRpNMyo8wDkoto7WgVjY3ZWhujD2GXiiWTsLMnFpgRFxuhIChyBSvXsY1iW+2nLHGExPv9s3ShjPu0cB52udB0ik4YelW4OsdidErlTl4mnb1yfzpWtV+b5JjSzhDFDLFuGCOXmar0L7w/t3XRT/2gZMn0DUBGWkSVmAgfSWJH98H29AUvIvqsBq/pkMD1LiyhIRGvc8lTMC4JPtEyfO566tcXe0SyXBE5bYZvqYpZFhupRxzogqPYVadtg7Wr8sCj6uYdCgiuW6nZNWggVGL/gS4BWzwKNMEOcD90dnOdnMMTCZtQL4wlQ6zDAwxxUTWaA9nJgDB29AOda3C3hECpyP9g79XLR18c1dxIpAPzNs0vfE/icZJ2qgy+l6cQeqGdsdmJOVpcc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UFFDIO_MOVE marks moved PTEs and a moved huge zero page soft-dirty, like
mremap() does.

A THP is the exception. move_pages_huge_pmd() creates the destination PMD
from scratch and does not mark it soft-dirty, so soft-dirty trackers such
as CRIU miss the move.

Mark the moved THP PMD soft-dirty with move_soft_dirty_pmd(), like
mremap() does for PMDs.

Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/huge_memory.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index d065b26a94dfa..f0cb8b0e469f4 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3014,6 +3014,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 		_dst_pmd = folio_mk_pmd(src_folio, dst_vma->vm_page_prot);
 		/* Follow mremap() behavior and treat the entry dirty after the move */
 		_dst_pmd = pmd_mkwrite(pmd_mkdirty(_dst_pmd), dst_vma);
+		_dst_pmd = move_soft_dirty_pmd(_dst_pmd);
 	} else {
 		src_pmdval = pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
 		_dst_pmd = move_soft_dirty_pmd(src_pmdval);

-- 
2.53.0


