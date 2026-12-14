Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1D8E606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRXwpeDb
Received: by kanga.kvack.org (Postfix)
	id A35226B00EF; Mon, 14 Dec 2026 03:04:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0D706B05B2; Mon, 14 Dec 2026 03:04:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 94AAC6B05B9; Mon, 14 Dec 2026 03:04:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 77F236B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:04:36 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0E9A8A026E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:04:36 +0000 (UTC)
X-FDA: 85541851752.25.2C4782B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 62D6C1C000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:04:34 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nRXwpeDb;
	spf=pass (imf18.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797235474;
	b=mgX6ahISi4kXnN28M1E1ZpyAZabNOKJWolycXmmwCCpeZcVRu3ZDK3DLKi4I2UyVhk4faS
	j9OpXTiDdKJhj7EEjw3NCVZvt2A6woHWF+fT7IX8ndiGzAiLyjF9wJtIrfZ8DU/l/phdHa
	TWEVLWFRZ9pqpTl5SsYXm5BJrdDQ4GE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797235474;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UPj4x69/Dihls+BnZawOKb+wVyyaeOgowppmG86AGRE=;
	b=6KO2ILhXxqpUiSGgzqNzIJ5OL9YZiGQkZjGXfJWxwtzlfD1eA7JfpxC6fvudLmonk5/JA2
	ijVm4n4Co4oG101oIYXYNnZpuAgUEhqWf6euVk1G9zAWTrH9rmvsDquZIb1Yp7ZUrfF8Z4
	SsHVc71sURPK1/qbEnt8HbbywxrdXN4=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nRXwpeDb;
	spf=pass (imf18.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1293561CF8;
	Mon, 14 Dec 2026 08:04:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 529331F00936;
	Mon, 14 Dec 2026 08:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235472;
	bh=UPj4x69/Dihls+BnZawOKb+wVyyaeOgowppmG86AGRE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nRXwpeDb5IBk7gn9fE/6JBX7PaSkH67cimbEtXcTSGtAXkhQUaSTMaVmSM+4R9B+p
	 MarXW8OzDVpQ7GJsu510HGxC2Zyp3ESqDbTt5ZDbLxb8xhIGq7brGtH+hrTZjEEv/x
	 V+u/CySr3dZRXdWDLcx/lSc4SCoyaYzPXqDIcEPJxILXTSCK0NOruoeBU6gOvjL37j
	 uD2S97XZAqXCeguTUS2IlIkT9T3QSB6ksvelrJwXj1z+2IzVw2bT5SJRsxtlJPa0yu
	 c6mRsfGqyIoa7SvE+9xi6WQwHwcNR1ihZN+paEA1xRySbzAeFmMfzpQYs5ULT7M9UC
	 oRn9BFQXrgPug==
Date: Mon, 14 Dec 2026 10:04:27 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Pavel V. Panteleev" <panteleev_p@mcst.ru>,
	Peter Xu <peterx@redhat.com>, David Hildenbrand <david@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH 1/5] userfaultfd: fix lost wakeup after
 UFFDIO_WRITEPROTECT unprotect
Message-ID: <ax-jC0S2rOXFz2xY@kernel.org>
References: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
 <0fc41fa96449475ba93e5606298fa1a9.1@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0fc41fa96449475ba93e5606298fa1a9.1@linux-foundation.org>
X-Stat-Signature: iza9dde4bjajujjaw1u91h49w3b57ad7
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 62D6C1C000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1797235474-711755
X-HE-Meta: U2FsdGVkX1/VIJ5mWLz0D/6B0AoYfzbna4vb1UZCwPGFPWRadwU47UB6MYSmrjIWoZLIosJdNtxWF2E5ZwxR4JG71RNCtdLj2StkOD+SXLF9xMa+IU2C5zCFhUoxB31j64BMQPEZ5yrS/cQwJdA3kk2xdOwRikvJ/wSNT8W8dx0jXCD/ej5tZKFN0AiPHFl9PNjTAMg4fMoSVA9/KZ6fDgGf8Y3amk5QtGFvZUPPuv8ohmrJfR14L9rDUyh2uOIiu3oscauqcjNjOq7ygtDyKXVyiaTQna2Qw6XD+v60rJixoGmzcedyUR4CqCuZmTm+i7RWLrv4lhGsicK5HfYuyYjnujBBcEbZyNJK4GR3oRZbHM/DfLmBSG7VWFrZDwGL3iV+/L3CJWCXJE6alMljivWjRjgIOmOBe7t9PAFPIhUr7TE8WNfdU0Q4nGh8XaNbHiIuCm9zZTeSI/2vv22RVtKbEcFAnYN/zmsdCR7erjEb2VVqZIV2X3eeiUr1G2Oj9Lm092Xsl2DEao/lUBY3437O3F4EQ4SAjYM6JQE5VhIgbdjzWHsuhGBjRQowAWn5quaZzGfbYRu2fT7OrdSnBzOKDKHk1WRaC7F3fZ2etMiIzWS5F7Mzo2/hj3Zu7+Kd4d7UECPq7unjmIsZ5KSJ7xKwNsKn42H+S/xfhrCmzexzn6sFftpnJQGVcaJ2ehUsDBTx2SBDKLCSuWOFSJXG/VrLeHXTjXUnD5sRRGlsdqwNGEToMdQgrS5RNuLGTjKnPs0GaiBNkRK0yZ8mUprObRIpnrTO46qG8rGCdre77n39CFDIKZGtHhYASlcWiZXovPxdCpaqXAe2V6OtZWxi56dPBKdr/BsU69WC5231i60OYz7bnBDjtiaU3ZgKiFlBz8LqtiDfTOv2W6+tvPtzvuaXSvaCo0tj6DViSVvyPIbk3iHxzTyhN92IJcgNbyVlzhGq/ZugL5QacHvCQVD
 +PB9vEfq
 lJVs21RqGtkzfGT+cQIor34vsEUOtXSY1wl+GvynmV2aEbM8eDz/YSfPIp74mxP+3HEYrSmE9i0ZIOjqBtsLkmubbpfwIYYXqzVjhirK733DXwx2QWi6p2lo6kylPELE2u9yiqFjRg4CyzaPLTFBBgdCXAoVR4+ajAlwdG2Uk2Zwmnr/y0Mw83TCf7Lmg3ZRrijgfSjybPr9/6GB/v9/daO3q3GdaMZ52lOMWm/a7YhAYzdwDruK1TNbmaBQoEgCsSA5XDYAKJtbTVqLt4nHdYsnvWvb92FrMmu5wtUphqXms3Zk7XpWdafGuxP9zzvAx+5NEAeRIWUDVuG4jQGKzJU/XHFpDmsbsk/4kB3lV9Qczg1wuVo+a5Sa3BEmbvEU63TebkTQDeLAlQbqCvOf3bb594SOXKoQMazp28xx1PCGD4cYt6+EMX6WtvLkDzAbvIvZCwICA5k47GVsyXFwYIzlCNfY02UVlV0AGLP5e7zpCOU0NNJdlJiFSMWAGmTeZ61pFW4v+AMW3Oe8Ccal1z+s6uF3y2B43xmfZ6tP6/hq/zeIOAdPExBBcbXRYckhLK+9OZ6G8GI+19cITOFYg0pphBKpELOjaIQOIuGL+Va/hquwV8QLI4ttHXGyzooSW3wmAZ6xuVWG4qnlSxCB/hHSWWvfeAbIHb7LQDFEPD0DmlPmPKFKWDot0gksQi4WvHz+zEvZYQCTGQgOCXpihH+J/KQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 12:09:38PM -0800, Andrew Morton wrote:
> A thread which takes a userfaultfd write-protect fault can be left asleep
> after UFFDIO_WRITEPROTECT has unprotected the page.  It sleeps until a
> signal arrives or that address is unprotected or UFFDIO_WAKEd again.  A
> monitor which only protects and unprotects, and never reads fault
> messages, never wakes it.
> 
> 	fault				UFFDIO_WRITEPROTECT, unprotect
> 	do_wp_page()
> 	  sees the uffd bit
> 	  drops the page table lock
> 					change_protection()
> 					  clears the uffd bit
> 					  leaves the write bit clear
> 					wake_userfault()
> 					  nobody is queued
> 	handle_userfault()
> 	  queues on fault_pending_wqh
> 	  userfaultfd_must_wait()
> 	    !pte_write(), so wait
> 
> Unprotect leaves the write bit clear when a write must still fault: a
> page which has to be copied, a clean PTE in a shared mapping, and any
> hugetlb page.  Before v6.3 unprotect never set the write bit in a private
> mapping, so there every anonymous page is affected.
> 
> userfaultfd_must_wait() and userfaultfd_huge_must_wait() re-check the
> page table after queueing, but they test the write bit.  Test the uffd
> bit instead, as do_wp_page(), wp_huge_pmd() and hugetlb_fault() do before
> calling handle_userfault().
> 
> Fixes: 63b2d4174c4a ("userfaultfd: wp: add the writeprotect API to userfaultfd ioctl")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reported-by: Pavel V. Panteleev <panteleev_p@mcst.ru>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Mike Rapoport <rppt@kernel.org>
> Cc: Peter Xu <peterx@redhat.com>
> Cc: David Hildenbrand <david@kernel.org>
> Cc: Kiryl Shutsemau <kas@kernel.org>
> Cc: Lorenzo Stoakes <ljs@kernel.org>
> Cc: Shuah Khan <shuah@kernel.org>
> Cc: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
> ---

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

-- 
Sincerely yours,
Mike.

