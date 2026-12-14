Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED713606A33E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8zssNfv
Received: by kanga.kvack.org (Postfix)
	id 1B7526B05B3; Mon, 14 Dec 2026 03:07:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1867F6B05B4; Mon, 14 Dec 2026 03:07:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09D386B05B9; Mon, 14 Dec 2026 03:07:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E0CDF6B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:07:02 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5CDDBC02AA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:06:57 +0000 (UTC)
X-FDA: 85541857674.11.2FBAFAA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id B2B0B18000B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:06:55 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j8zssNfv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797235615;
	b=txx9ztIvNvXUOKRzC1xCYDC2koJwAQemhmJd7GaafGg00/4wBL+esPqhukyXDsavhHDlbR
	rfRd8TKlC6Jr4mjDwzfpf8gDzpyZOidqF4om2y98C3tyP8X3BIsgPVZ5CIUeGOIRmz1FwP
	verFgqbJEq1G27LNcV3XBh68xmXSDnE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797235615;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r+v1qxayP09xDEQG7rt64MoDJVp182+lUdJmBxVD134=;
	b=SrJU2cxUPpDyztj8Qyz4LeOFGXppJEzI4Ebuu14UpVBbrMr0LbUF0YnpKBKwme4cAfF1i5
	aoOSaGVvHdnXPo4dWiMmDNBOs7HpdcSZAuAAFoQ4bWIQLZ3uMBkekWllUrLIotRyB3qL1m
	ZDmbiotZMg86oT/hZ5rKq7JbumGYIWY=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j8zssNfv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D47E440F28;
	Mon, 14 Dec 2026 08:06:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5A01F00936;
	Mon, 14 Dec 2026 08:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235614;
	bh=r+v1qxayP09xDEQG7rt64MoDJVp182+lUdJmBxVD134=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j8zssNfv5/68r8WuPhU57NZrNVDSjYeWx2+4NHdwIm1AyYVL/OeFwr49bzZphUTH2
	 dGeaSLLlB1IbpwHm42Q4SwTQTTM3jwTC9smnGlwrJUgzc1fz+wrRgB9Ng2wdCjaP+U
	 9Ii6TlUdcyZTCugxkqAIjslSx5jUMW6hECyVwBJbv2mH/Obfn0/YoD+uDXc7F88Hah
	 ws+qUrjmRWUoW6LE4cU2hhsoGtXiEGi211a+jMnXN1OLRPDQtQHkbOaB7Z2HtTOEDt
	 zT2l1zNG328VSMhJMngNVlYNGGWDRRTq+zv9Wn/MVf/5mTPbCLQ/J3i/AEPS9zq5oO
	 favVMjjC3x07A==
Date: Mon, 14 Dec 2026 10:06:48 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Peter Xu <peterx@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	"Pavel V. Panteleev" <panteleev_p@mcst.ru>,
	Shuah Khan <shuah@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH 2/5] userfaultfd: don't wait on a missing entry for a
 write-protect fault
Message-ID: <ax-jmOPKrfMS2ZOt@kernel.org>
References: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
 <0fc41fa96449475ba93e5606298fa1a9.2@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0fc41fa96449475ba93e5606298fa1a9.2@linux-foundation.org>
X-Rspamd-Queue-Id: B2B0B18000B
X-Stat-Signature: sge3h9erkwjifueceddzgbu5pb7afhs8
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797235615-844022
X-HE-Meta: U2FsdGVkX1/wXFYW14B4s+BVUgWJUIh49SPPEvUAU3Poqj9KpbuHxnYE0TIhlw5p9dD3E7Ynyb+NQWLHeiX+goYNLfqnoILR/3f8G7oHWfJ2wPTXNC0bD/xCxeZJrA7mTvDEkdXtxvJe/xouVi5TggIS3Ya9LyWz786YrV5FftT6Z9qFa8XiPh4UOjrE6bPTJBgeX1a9D378wASiuZeCMGHXoFj/5nivqZWpX5wGqDe3fj0uQ0YEpryEziyl7kCekZFPZIethgLIeoeXHXvRpwP9b/wcKSxqdm8etV0C6JKsYrpz0x0mYbh4FBQjf3UpxcFwZ34W0ROHdnUc7hycpnwnzkHnkLNEhphlFhmYCDpDXVEwDKucGrOtc8n2qLWJyRGOsOUO8+9yhUAioWu2kg/KeQEYPHASYzIfx0hyBLhgpdJucbXgNeqQ8RAbwMeXl/gN4bGkKcS0NGG02oviVBqnSB2ZlfiaecK+XLZZV+z/f1a1MAowBpYkeG7QHe8FU2yxCKyfMRHB3KWUoCZxgJXRi3svkfzMLNY97VbQNZTmSpaTq4LD4CEd+V4Y3cmXt4RVwbbr6mmjf5FN78Azt63u4j1pvwqr+SvOUOzCI7pV4qzvoDsUhNt+ihlhgP0xBcCPhwHtmab/wJYvKvvbJQ3yWKb5oWdyFVKQoiz+ZaE2pfSjEAdRmq5Aln+KFRHZXLSGHHQDvtGp9ilykhwuxPSxKSkK+bZHEpRoXWmV53bYfOzpgHnGwSRNJ1UdFiw7+Dg30Paac5kU0dTmpcN5kbDPI0Odl4B1MLmexX6IXrUrDh7eYy/tRjm7L+aN1aBo143oR3ms1XNzXoDnUSdD8l6aLKau4YX+AYpaVdyLJypQVOgf6x5/y9uxbPabY/GZA6GxQ2elxmlaC66U1DYVRD19+yKxEVe92/WuSTX+k501xfC8qJmq3IgG5qSR8pyvFm00Mt/rQklo8PHLjxr
 59lfedZJ
 QS0i0z4mrfLFXDirChJq3wqgfyS3nrcm1RFdiI0NVEwv0/SDGD/APLTICMd25GnkHd8XOd2iFcalcGXUjlTY3x4RL020TZYi26D/KYUsqJO2em2wMxXvVdqr2+WSqdaOgm2j+yAGhTR/JTVdnWPCep4lok0WwLBPUYRKRhgs47Pv/2EBzUtoudWWNGg3sV07ilQPcNhFIuIq07w6RXA5wy9TAbymDtNZlyY3zIP7BdQDuJqlU0lbSc17Opw06imm6TSKbXuwnap+ixzxdatJq9h07aSc5+h+/bfs4TjQrdCwzJj51ocbT8QgpLLWsat/ty3JeuYM8zyXHviEpatTFcGUTzm2KF1zpmWZ5xp6CQOirvN5zRT5KCduI8O/YiTwBBdaCbIyr7D6qX+zfswzaPuyWW8Wyjd8vMvJJBiaA5P2SnMD6wtaBlAaev74Kb1/9HgTVWicYYIh7GcOkrnS8qKNy1XHgOlUVYi5zHE7foHOR3A+Ifil2ujUxzYpnjKN+bMNDD3WTup+gNIGQCNeT0ns5ZcjFI6gWOJPR65zFaeqY/MupqGKOjMJb6j2Yzh8ZGdCSpXCjRcD9nt1PKmoW9AG6/w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 12:09:41PM -0800, Andrew Morton wrote:
> A thread which takes a userfaultfd write-protect fault can be left asleep
> if the page is unmapped and then unprotected before the thread has put
> itself on the wait queue:
> 
>   CPU0 (write fault)                   CPU1 (monitor)
> 
>   do_wp_page()
>     userfaultfd_pte_wp() is true
>     pte_unmap_unlock()
>                                        madvise(MADV_DONTNEED)
>                                          zap_pte_range()
>                                            the PTE is now none
>                                        userfaultfd_writeprotect()
>                                          mwriteprotect_range()
>                                            nothing to unprotect
>                                          wake_userfault()
>                                            CPU0 is not queued yet
>     handle_userfault(vmf, VM_UFFD_WP)
>       __add_wait_queue()
>       userfaultfd_must_wait()
>         pte_none(ptent): return true
>       schedule()
> 
> userfaultfd_must_wait() is there to catch a wakeup which came before
> __add_wait_queue(), but for pte_none() it returns true whatever the fault
> was.  That is right for VM_UFFD_MISSING and VM_UFFD_MINOR faults, which
> wait for userspace to fill in the PTE.  It is wrong for VM_UFFD_WP: a none
> PTE is not write-protected and the wakeup has been and gone.  CPU0 sleeps
> until it gets a signal or the monitor wakes that address again, which a
> monitor that never reads fault messages won't do.
> 
> Return false there for VM_UFFD_WP, so that the fault is retried on the
> missing entry.  Do the same for pmd_none() and for huge_pte_none() in
> userfaultfd_huge_must_wait(), which wp_huge_pmd() and hugetlb_fault()
> reach the same way.  A write-protected unpopulated PTE holds a marker,
> and pte_is_uffd_marker() still waits for that.
> 
> A none PTE can also be seen briefly while change_protection() updates it.
> The fault is then retried and sees the updated PTE.
> 
> CPU1 has to do all this between CPU0's pte_unmap_unlock() and
> userfaultfd_must_wait(), so it is rare.  It was found by reading the
> code and has only been reproduced with a delay added there.
> 
> Fixes: 63b2d4174c4a ("userfaultfd: wp: add the writeprotect API to userfaultfd ioctl")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

-- 
Sincerely yours,
Mike.

