Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E91B7606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=g8TbQgaE
Received: by kanga.kvack.org (Postfix)
	id 1697C6B05B3; Wed,  2 Dec 2026 20:59:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 11AD86B05B4; Wed,  2 Dec 2026 20:59:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00AEF6B05B5; Wed,  2 Dec 2026 20:59:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D27526B05B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:59:21 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4EB8440546
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:59:21 +0000 (UTC)
X-FDA: 85501014522.12.9BCC7C1
Received: from mta0.migadu.com (out-24.mta0.migadu.com [91.218.175.24])
	by imf17.hostedemail.com (Postfix) with ESMTP id 367DA40005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:59:18 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=g8TbQgaE;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.24 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796263159;
	b=eq3UqDnBbLCGG/GvOjXYgoSK+GVid6xiCkSEaa+zlGzHwlX4jRT3bzZDQ1rLJX7i3RN65z
	y8RH/HyKm7K5blkhWFUiOnTnJBTMeqWma2veMnd3O8wIYdOISi7qcwk7KLTYXq+NacsI8E
	lN9sJb7uXm0RhWGdG/IqC4VR01vuhQ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796263159;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Rhhm9LJHxw/M+ez9zo82aSj8KKX9iygJbpofcPf/6+E=;
	b=WdhIVuUdqCuLEvXSwjz5+5jCEPu7eHrewAqTxmLyI7b2ueZZp6jHUK1JKjbha5Kb8tLAAy
	9YTr7lCTSGYuRmpd3Lq34r/Jb4te2pqiBZ8oKAe0aRhF0vyRk/T6bjazi/Yc141ZHUdNog
	FFI4afCGUdFfIGVIZEjWlFIJiZgl88o=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=g8TbQgaE;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.24 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=YcAyuHykk3NM6I4Ft1ytGK4u7l1sTCHoNqdfg+9SV14=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796263156; v=1; x=1796867956;
 b=g8TbQgaEdJjb+w3YEkh6r6nvP64icUU4XYdgH6DIU4HqEMsdBcOPyH15UMvBOMrzXyE9MHGw
 qd2mBGOZX6xTUelDHIV5xnSvYwhVasGK6IJZlvgPgvLl81BiBBtH3Tz51Xv5BNI5FLBITLctwyz
 x69UWXDWRmHdd95i5K3t/YCc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7bca58944be4db63;
	Thu, 03 Dec 2026 01:59:16 +0000
X-Mizu-Trace-ID: 7bca58944be4db63
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 3/7] mm/sparse-vmemmap: introduce
 vmemmap_optimizable_pte_populate
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <axCiCut6xqnljRq7@chrisdown.name>
Date: Thu, 3 Dec 2026 09:58:57 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 linuxppc-dev@lists.ozlabs.org
Content-Transfer-Encoding: 7bit
Message-Id: <5886A604-7E20-4F28-8CAC-6ABBB2AB8071@linux.dev>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
 <20261201115651.3400202-4-songmuchun@bytedance.com>
 <axCiCut6xqnljRq7@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: jwmb3comnxqeb9oaewrtfxjxiz6b6yjw
X-Rspamd-Queue-Id: 367DA40005
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796263158-688098
X-HE-Meta: U2FsdGVkX19cF/Z1Zj1j4uUKJ753szrxGRynLwiNuA4ta6g/yweFfzH7haHqMk1S3SeQvCbh+0GwAKGRWPcsVtobEY6kihnwBxSTFMlX47m6f3jbJFbB1sz8DcKeqmw6/oqqmNPyp+eZWRpyfAHpiBhVtNISWJGrhDhJ9QSSjDdV6W+zTYzCj42yNCnA86XOln9Zd19MmbSB4T4lKgQuqHLhqEMegFg44AFW5drwe2W0D4JawLq69as8Bi3xOnsO00GhNobqlmfHOgLoMCx4uELyPQD0Q3DIspgRBHAJObq/Kxpkvi5+totDAPa10xvq8PAox2N/T+/rYhOAYWV1svAK0Ok32c9iG+lY98HStoRrtrYTqu23loyHrIADTE+/9/UEha+UZQAFuhwBK8S+9jaWzPZp5Xkz4KqcQNKIw79f1vUGPolOmsGNA+7/3BCgZ9OJHF5EnH25dxHZQ8S+F58+IBJzZXW2kc1nwqg8ZpSFFyH0xnEI/D/lTXYuofoFw+nV5Zux7ixCvpN29MpNIHZOTvEVOiEHWEcdH17rxfDlYi9R54q7oJqyXkbnlNhr0P7EWr+ts4w39vhCbCIzTuG5BqJK/Dr6vgAXihLVQ8wUqR4l8Ti/uiwQdjIHl4GnrReQQiEqiahrx3uOlzSYEJnv2znjrXWxbApF1ugWKjboqe0oqtqiG8/aoCyuaLFxfvmtMXyagFHtxdpJrWrKYfYN8YQTTvLb4ELPh7dyv6IMe/+AvAf5/X1mox/ELxbH09mqdULXioMpBI7f6d3kwmEY5hSRWKQEa2Zh9wloJsmAH0/bK3w2NC4cc6S0Gr5otTaP5YTnmpTtX1PxfJfMauOKMr7xQgS0+fcQjDlY+cRCxMKsS7CqCyP5+sgi5bF1AU2MwjE57D40/wQhOQdGEaRxQRuR6ZdF9rWkX5uZ3HkWlKQGzFk0gdo7qxVAAFH3aul3mteNzGJLpAfyTvZ
 mfaUVhxK
 13o1BnlC+v5xDJaSvIrxdVPdI85n5AbnZFclVK6Uuo2mguUbgYvU2pcVTSxNMm4JDjXSW5+NTL+PqlPHKVKmXcYsu53xfp6sTTXjoeJ1d/U+gs+64G6693kr6jz+dyRq5xcdA3/tP0PtDZl9xjSm1oKt+kNyPIIpE7EYFa4Le77scQPLP8kr5c63ib4wkX22ky+ZJIsZwCRws+bpuZJNfOkSwc0UrAxUKvX8D4HRdpC/kHt7N3OtKQxxHzqP7Nqp8J8MDlRV3wOcU60ero8DLgs2OYgXyjAD1mUPZ+3YyAfuumJc3oM/Jr7ZvuaXN0HB7lgGByEjwpeNXSkhtAFX/Z3/6w7RMIW4Z4p2t2mulJrGvrMbez6LyW/98T7K2jLkMi1c0GMLIvuGMT4ZO0RyIyNg+QbhFodlZ1llT4nJJfRra03S+MxQ9Ds7vL4xUgsg6jSxNjRxa1ApatlOftNXCeJbj9kqdskho1pnf9spyDH4zf9SNcGL3xc/g7br2qbNtlc00bn3MmyCh3zA4I9V6nFxek0rB2H67nW5IZjInz8w5Kzqcwh9L26qQIhvHgmX+uBt2k6//yYug/kNoS5U/hiX2/BKainrn3BVm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 06:56, Chris Down <chris@chrisdown.name> wrote:
> 
> Hi Muchun,

Hi,

> 
> Muchun Song writes:
>> + 	if (!pte_none(entry))
>> + 		return pte_page(entry) == page ? 0 : -EOPNOTSUPP;
> 
> Not a big deal, but the old code warned when it found a populated PTE in
> the shared tail range, and now a PTE pointing at some other page fails
> silently. vmemmap_populate_basepages() turns every error into -ENOMEM, so
> all one sees is a failed hot-add with no real direction on why that
> happened.
> 
> Maybe keep a WARN_ON_ONCE() for a PTE that points at another page?

Make sense, I'll add it back.

Thanks,
Muchun

> 
> Thanks,
> 
> Chris


