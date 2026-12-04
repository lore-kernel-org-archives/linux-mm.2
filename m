Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACA89606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HUaN2/53
Received: by kanga.kvack.org (Postfix)
	id 7E9536B05B2; Thu,  3 Dec 2026 22:16:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 798C96B05B3; Thu,  3 Dec 2026 22:16:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 687FE6B05B4; Thu,  3 Dec 2026 22:16:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 462306B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:16:22 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CE84A4024A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:16:21 +0000 (UTC)
X-FDA: 85504837362.20.EFDE619
Received: from mta0.migadu.com (out-141.mta0.migadu.com [91.218.175.141])
	by imf23.hostedemail.com (Postfix) with ESMTP id 9B32B140004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:16:19 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="HUaN2/53";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.141 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796354180;
	b=IWWbZ2gATC26dVmLn7CJ+mRkTrTOGPiTze25nkqMUVHlWZ94pWyIrCKzFwvsHVYpxhX+xd
	At8QPDgG7ZNHSQwUWDxvLIuU30MxXo5E2lOmKaDwLDNNfFv2b1b3APUbaSHNL6KuUAsWoe
	0e+1ucOVsDvY844k746GuwVMNjWqLLQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796354180;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mnioRUFfdv1kKStqgAfiEZ62noFga+Mn80U9zWXDVoQ=;
	b=tEBxnyZ2CP6kWfIHqIzNDg0mQx7ojHz/ZSiVBP9Lg/HQugE/y5cMZb7DWoOnVBwtizcd+T
	1EVNvJQGWUHfDs9swbYnog1fTDLA3KQhO6rKlH3oCZ0yH9a+DNO+/Bc4+JMZDHypww+0S3
	B0q0qL4YRNxXYWb/5GA8wlf8defy3PM=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="HUaN2/53";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.141 as permitted sender) smtp.mailfrom=lance.yang@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=4QM6xVpX+MTwBBGQv75CFVQudiYXVpdvnXWDg9JhaSs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796354177; v=1; x=1796958977;
 b=HUaN2/53lCc2J/xEzBLUnJKT4/YRCX+ACeg0oCf+gNFNuIRvn/5rHYuVvzjYWlMC6nynCeak
 weF1E2/HXmiOaMTA1RZ5xExGSAFatwgfH51NcpgxFdN1Rmzs2luHfIRw63OVz8hRuS7QWC5DtCL
 ZE0xyCzYmeTJYO0tqpWfEwxU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 124c5a4128913f7d;
	Fri, 04 Dec 2026 03:16:17 +0000
X-Mizu-Trace-ID: 124c5a4128913f7d
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: alex@ghiti.fr
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	ljs@kernel.org,
	surenb@google.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP MADV_DONTNEED
Date: Fri,  4 Dec 2026 11:16:11 +0800
Message-ID: <20261204031611.7827-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261202102818.1317130-1-alex@ghiti.fr>
References: <20261202102818.1317130-1-alex@ghiti.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9B32B140004
X-Stat-Signature: 4autbre48i8q6hmzutyr1tztxf3tfiwt
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796354179-413604
X-HE-Meta: U2FsdGVkX19XPsbEUH+VosepK7eQ3b6g/tt0Sn1S7IaNb9OukMAgQdbg6p/qdADletbFmvAv43rIjlSa4QXTPy2OsbEi2Er4lg4pTF+wWyuuWkFNDE8FxYiZ6xOE58+u8MsxtInRojkBBOuJFbVecimf8wwQRQHrIiADjaNacgPgHjUNkfyS3qHlx+EvhCwSMtt39mcv+nSvtezj8iQjtpML9t5wGFWIfNhUQ4IWdusQQeHvFnkZ2X2p/JLvRnANMJHVqpMSLyTtC4YyhOvR+WODlz0nCwIyuDS0aJhgjzh7DQj957PTx66+VzdHX1nh4t9/2XYxZA5jLU3a4spzc6b3Ke7fGoEFtYm9Ja3JIhngZUdUTp/M5IixRbGUCV1TPYWMVSrEcEYMXuHU+b+TaMepd+4fcacXTQiLQMNt3ZbEbeFaxtCvzsY5Al376eOVGKpZxqOCyN9GzB1cEzKmIubUQb6EiPqFwr6Lyxwsvpb+/rhUofwgjrqhRHaBoY+1uYfE3JnM0WCPwe+Ca7J1u8JTZC90A2bSejez8wHXI1t6TD6zTZQxEUVB5pijEWIZOJCJAQcxOtDvLnJ8q7ln8h6Bx7eL2R7gBkaSr33N4R9tXJCjpaJHoPx4m1tx9Eer7jC0L13+4dTH2yBYavTsLpv1S9tbNiWzgjui6yba++gekOILdyhR0qjj0sFDOtTQpzSMHUgR6G3XjoL1t5b1EqgkGwV2v7ut0TeA1mnljp374AUJ5SIuOOmwHqjgvRs8NSIcWzFvJR1sYks6PzLvzGzI8SqFQCzjT0EpLbP3dYSlvCJFvMYb9QxBIXRgVwflve9jZg5+Qy+Pv+ojZcFlpCcwMPCYJN9TIJxeRdvVGHr1w2l+ac2l5AVzSsb8sJxxYBXR0QamZj67isyu8pC0bgciSv7vuY9bnmDUhc/DSfLlwHlIDBaeLJZxKubudPSD3oppaY5TmGQ6kjePtSI
 eWlHMDzg
 3FSlCtGMq5/vyDWFNDnQwooQxnESlIX8drAp3BnrU9UxAL5KBiwSYm+GTruIXxVThlGEUNl+t0hzNGlNvoQ5J/akNKzX4q62r1bSF/LxONdDQFhmZmtqTRSnuIIZEF1TyTewCdE+yt3YPv7XpX6k4aVt2VhXaGq0TqmCyvKGqv4CYovkzuTlkinfTmaXhwNQ7h2s3BZRXfixV8bx7iWdCfwvU94ZNx4j6yYcG+l4cuuKVTHRJey1EpsuDjvoR0h0tLY0QDKfwjjoXYUo2xWaWeH2keNYUGuCFlOZiw0d2FQO6zIapcf0BknSOG0AoFElnHWB9Eephc/V9N/J1gWdfP8mviZtx/ZP0Ti2bleD0cQANurG5WXJyGIcQX/GJuckPaRmvBXYGwvkoQ+JG3czv2yyZX1Vubk1+aJOmaZreH0C7m02y83sDoer6v3jvBeJnfS1Jpgb49IMFqiWSTCA4E7oAsMYviD8ECNvNs/Nvbkv+5ap/7qww7umdgw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, Dec 02, 2026 at 11:28:10AM +0100, Alexandre Ghiti wrote:
>MADV_DONTNEED on a range that covers only part of a PMD-mapped THP splits
>the PMD and zaps the PTEs of the range. The THP itself is not freed: it
>stays allocated and charged as a whole, now partially mapped, until the
>deferred split shrinker splits it under memory pressure. Until then the
>process has lost the PMD mapping, and the TLB reach that comes with it, for
>no memory benefit.
>
>Besides, a THP is checked for being underused only once: it is queued on
>the deferred split list when it is created, and the shrinker drops it from
>the list for good once it has found it not underused. A long-lived THP
>whose pages are freed later is never looked at again, so its unused memory
>can't be reclaimed.
>
>When the underused THP shrinker can reclaim the range later, zero it in
>place instead: it reads as zeroes, as MADV_DONTNEED requires, and the PMD
>mapping stays. The THP is queued again on the deferred split list, so the
>shrinker looks at it again.
>
>For an exclusive anonymous THP, MADV_DONTNEED on part of it thus no longer
>leaves it partially mapped: the range reads as zeroes at once, and the
>memory is given back when reclaim needs it, once the THP holds more than
>max_ptes_none zeroed pages. Below that, the THP is not split even under
>memory pressure, where the partially mapped THP used to be split: it keeps
>up to max_ptes_none zeroed pages, the waste khugepaged already allows when
>collapsing.
>
>The range is zapped as before when the zeroed pages could not be freed,
>e.g. with max_ptes_none at 511 (the default), or when anyone else may see
>the THP, e.g. after fork or through a GUP pin.

Nice work (looked pretty good at first).

>Results on a large production workload (THP=always, max_ptes_none=0,
>allocator purging with MADV_DONTNEED), same allocator configuration before
>and after this patch:
>
>  THPs and memory                       change
>  ------------------------------------  ------
>  THPs partially mapped                   -97%
>  memory mapped by THPs (AnonHugePages)   +29%
>  underused THP splits                   +145%

Emm ... some work may shift from workload threads to deferred split, I
guess :D

Afraid overall host CPU usage could go up even if workload p99 latency
improves ... right?

>  PMD splits                              +10%
>  workload anonymous memory              +0.2%
>
>  Performance                           change
>  ------------------------------------  ------
>  p50 latency                            -1.7%
>  p99 latency                            -2.3%
>  throughput                      within noise
>  dTLB misses per instruction            -0.4%
>  IPC                                    +0.2%

And yeah, I understand why you want to keep PMD mappings intact. Some
workloads may already rely on MADV_DONTNEED zapping mappings (a partial
discard splits a PMD mapping into PTE mappings).

FWIW, An opt-in flag for process_madvise() or a new madvise() advice might
make more sense, just saying ...

[...]

Cheers, Lance

