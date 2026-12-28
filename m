Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C354D606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 08:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aRLECges
Received: by kanga.kvack.org (Postfix)
	id BBC386B00EF; Mon, 28 Dec 2026 03:17:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B6CD26B05B0; Mon, 28 Dec 2026 03:17:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A839B6B05B2; Mon, 28 Dec 2026 03:17:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7B7296B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 03:17:55 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F25851A05DD
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 08:17:54 +0000 (UTC)
X-FDA: 85592688468.25.3ECB733
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1C82420008
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 08:17:52 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=aRLECges;
	spf=pass (imf13.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798445873;
	b=IC/OWeug3b1YG0EVRDxC3wS3nqdrPTyhbmVWfL/jFAPsKvV9SJ/pNjpW9LhO6bd/v9k0QY
	j5v8/kRDb1Vty2Kw9MVDEyCE7YN5hvvMGRV2w/r9HX61tbxiqj0Offw3GGkaK3krEiWHG+
	z1Z3nWKzHlvziYeKp/n57u1fhG4idx4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798445873;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z+pSPpICpG6TaTAuo+y0gtQZ2hM5jrs3hy4qHJ3yuXw=;
	b=5fteuTua9h9mag+7ixJQAeun6S32wejlLJWc5F1v32OMSaww92Bry3O7B1xeAEulwoDvsD
	wNpKOLuYtjj5x7ZzTvOJJlvrJpuqyMYqvgmfo+jJEPN9WHq6Uc16FATPfXxA796p1yZ2zn
	CAP3eWIKrB6P54JlFhMa4BUf+SHRcl4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=aRLECges;
	spf=pass (imf13.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E71DA4045E;
	Mon, 28 Dec 2026 08:17:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870721F000D9;
	Mon, 28 Dec 2026 08:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798445871;
	bh=Z+pSPpICpG6TaTAuo+y0gtQZ2hM5jrs3hy4qHJ3yuXw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aRLECgesBiGtUZV/v20i9B7o4mjsNsdZEaAMrBtvuCPlqjqYfKfNvfTpYu6K89SBA
	 s0fyUU2t6F01Pjd77pzHkhuii3QipHPM1AvDr8A+ncs8ukXX6ZX8FMm1M1o1btKaeT
	 WN9UQoImES4vb+ZypVMadu0Gv80m60HP0lWItGds=
Date: Mon, 28 Dec 2026 00:17:51 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Ding Feng <dingf3ng@gmail.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, Wandun Chen <chenwandun1@gmail.com>,
 liam@infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 vbabka@kernel.org, jannh@google.com, pfalcato@suse.de
Subject: Re: [PATCH] mm/mlock: skip __mm_populate() for MLOCK_ONFAULT
Message-Id: <20261228001751.8475955375cf7c3254e44738@linux-foundation.org>
In-Reply-To: <20261219133352.42019-1-dingf3ng@gmail.com>
References: <20260722125133.543441-1-chenwandun1@gmail.com>
	<amC9AO3YoSnKewkp@lucifer>
	<20261219133352.42019-1-dingf3ng@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: s6xkrddkieno7n74dim6qcssaian5r7b
X-Rspam-User:
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1C82420008
X-Rspamd-Server: rspam01
X-HE-Tag: 1798445872-548500
X-HE-Meta: U2FsdGVkX19F4RqVWI8qkGlg4Bp6IE+OnCv1u8Scw2H1rM0a355zKzFy7T9MaDhG1YFiBJ+F5CwEjOn9UiRojLSqdtb9QhVjQ8DS525Olu7N4tT7gAQUAiJNYusJn+Oc2hM2QTIE/g1CIX3PZRSNO6ALdAz7/D4hr2txpmzQYQZhCQZ0dn6CGhigV9JcB2rC1zfBUqld2y+pMHrUobj+9skQ/EDiF875f/O1moJiFwGLCCiJPSGSyo9Ukniwz6donR3UZen4m2Ri/vcCPaUVmDAfDpAXyk1snVAgf7372vs1XtuB9GwZHI7AzOH4a0Q+n5BdGRsVal/xR4Iy8ecq+Qz6ZLN+epbvtMQMJpchJbo9LKyLbkncv+RAbyvvISmOHJ6vLDW8uxix/Z2GGl33atlgKIGG3JviSVrsBG20ZnyBCl2GQGa7gtt70pWXmMNjEztTyxAsADSYO1kjmpW6V6u2p9hWaxdLfsQHu90yFVHQXW2iWdHB562p9V+Fuf01qDy1NTp7O+t+NQSy4DL+Cj6CYRBPORJ4U+Oef7BDVY7E/3IxdG7kncQA8/nWwxG2apmx+MVoHVQdx3gL5fiVZMnnC87nf+Wblsn49BW4OK9YL81sLafdN8w/RTpveVKTW2NqwcmTLOR2LtMLXwYSVjmkBkTE8C1/dS9Rw8LskxKW4pKyBSZ/kba+b3rU7zmPb4CS+bw2iYp+rJY7QB27ChvJ2+GbYdJERCs/jnYKHos3pxQ/px4WQbiL2OpBhpAHuosLOX6bEDHk0v67axUXpAVgfO3RNs+yGYCo9VTz+5R8bwGpShEib7FQOwhpbTChsqVE3RMJpbX9qU3WEXx6yxkzxRM/F6VDLMbn6oG4C+ruL+CxFhcRCB2Dn8kX9ReMFX2czXGPoZQFoJepIQWYxUN+FfM7IZsNiBIN9aoaJ1UHAN01bcHDZ1u3uXUNIJftybH1m0DHmOJmmYKaE2G
 bl7dbFbk
 RjadvZ5ONnsiYyy7m6EQN0WeEWLy6XgFnhU+QxDHv32r4+u+jBHoqEAak6lU3i2Qh0fZGj0Eig33p28i3NrRqvtrMF0aGRbqOmtLyj9N6NBjj3ey2Cv+A35bpgnuf2M5lPb7vrYOWyNrH0Ti/feZqvw7LcMhAf/Tx9jb/XEB/XQJJMQ011E/bByRMrKcD0ORIo+G+xilIeBC77zq7kgKwnbwFhgy8IjC38kGvoUujn60gbSiXWfyZvYWIfXSd2FUZRLhc+Pkt6LhzuOWMC7PuB+JOgLgIOQ09VuYsGRF6cmJNwT7ec6iLfR0/kh30PB+kamCK/AMtDQoR0X1KH/+JxOX3L/A2Xv97Xtj7xh8ptgFT8zL8xGbM/TygleI43Re7vNh6GUphQdasl4u7ZXyKpb2JlPIdcPqhqprvJhRku6JFk3HsWgfm/nL5DouI0wnXX/LUcL04Y8RJoA6eFMwML1lJcNRAqCvb60wMdt2AkEDa5+e7d6/37fG7c6FBwehr6pX6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 21:33:52 +0800 Ding Feng <dingf3ng@gmail.com> wrote:

> This patch also fixes a user-visible bug, which may answer Lorenzo's
> question of why we should care. We found it with a verification tool we
> are building, which checks a syscall's code against its man page, and
> then confirmed it on a running kernel.
> 
> populate_vma_page_range() returns early only when the VMA has
> VM_LOCKONFAULT. mlock_fixup() sets neither VM_LOCKED nor VM_LOCKONFAULT
> on a VMA that vma_supports_mlock() rejects (hugetlb, DAX, droppable, the
> gate VMA). On those VMAs __mm_populate() faults in the whole range,
> although the caller asked for MLOCK_ONFAULT.
> 
> On a 2 MiB MAP_HUGETLB mapping, the same on v7.4-rc7 and on 6.12:
> 
> - mlock2(MLOCK_ONFAULT) with one free huge page returns 0 and faults the
>   page in: HugePages_Free goes from 1 to 0, and mincore() reports all
>   512 base pages resident. On an anonymous mapping the same call leaves
>   every page non-resident.
> 
> - With an empty pool (the mapping made with MAP_NORESERVE),
>   mlock2(MLOCK_ONFAULT) fails with ENOMEM, though it has nothing to
>   fault in.
> 
> - mlockall(MCL_CURRENT | MCL_ONFAULT) also faults the huge page in.
> 
> The patch tests the flags of the call rather than those of the VMA, so
> it skips __mm_populate() on these VMAs as well. I have not tested the
> patch itself.

I scanned the open source world and found one possible hit:

: : This is more than an unnecessary VMA walk.  A reproduced hugetlb case
: : shows mlock2(MLOCK_ONFAULT) faulting in a hugepage, or returning ENOMEM
: : when the pool is empty.
: : 
: : QEMU's opt-in mem-lock=on-fault mode runs mlockall() after guest RAM is
: : mapped.  With lazy hugetlb backing, it may populate guest RAM early,
: : increasing startup time and consuming hugepages before the guest needs
: : them.  I found no reported QEMU failure from this, but the code path
: : is real.  OVS and Seastar normally call mlockall() before creating
: : their hugepage mappings, so I found no corresponding case there.

I scanned google3,android&chromium (which is a staggering amount of
code) and found 5 hits.  tl;dr this change will benefit a small number
of things, but the effect will be small.

: * Android System Service Framework (PinnerService)
:   - File: /frameworks/base/services/core/java/com/android/server/
:     PinnerService.java
:   - Impact: Optimizes lazy file locking (MLOCK_ONFAULT) used to keep
:     critical boot APKs and UI frameworks pinned in RAM.
:   - Estimate: Low. Bypasses redundant VMA looping during system boot
:     and app pinning. Saves negligible CPU cycles, but marginally
:     cleans up kernel execution paths during boot-up.
: 
: * Android Low Memory Killer Daemon (lmkd)
:   - File: /system/memory/lmkd/lmkd.cpp
:   - Impact: Streamlines memory-locking routines where mlockall() is
:     called with MCL_ONFAULT to prevent daemon eviction.
:   - Estimate: Minimal. Daemon initialization happens once at startup.
:     Eliminating the redundant population pass saves a one-time fraction
:     of a millisecond, with no runtime performance impact.
: 
: * Android Virtualization Framework & crosvm (Virtual Machine Monitor)
:   - File: /src/sys/unix/vmm.rs (in crosvm)
:   - Impact: Improves guest memory initialization paths when running
:     VMs with locked guest memory via MLOCK_ONFAULT.
:   - Estimate: Low-to-Medium. Reduces host mmap_lock hold times during
:     VM creation. Helps prevent lock contention spikes on systems
:     spinning up multiple microVMs concurrently.
: 
: * On-Device Machine Learning & AI Runtimes
:   - Impact: Optimizes model loading paths where large model weights
:     are mapped with MLOCK_ONFAULT to load them lazily.
:   - Estimate: Low. Saves a minor amount of CPU overhead when mapping
:     gigabyte-sized model allocations. The actual model file loading
:     and page-faulting paths remain unchanged.
: 
: * Sandboxed Container & Virtualization Runtimes
:   - Impact: Reduces mmap_lock read-lock hold times during lightweight
:     VM initialization.
:   - Estimate: Low. Shaves off redundant system-call overhead during
:     initial setup. Prevents potential minor latency outliers on hosts
:     experiencing heavy concurrent container/sandbox spawns.


