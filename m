Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8794F606A685
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 02:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ht7e8u+T
Received: by kanga.kvack.org (Postfix)
	id 68C096B05B2; Thu, 10 Dec 2026 21:35:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5EDA06B05B3; Thu, 10 Dec 2026 21:35:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B4236B05BB; Thu, 10 Dec 2026 21:35:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CCFDD6B05B2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:35:24 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3EDF21A03FC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:35:24 +0000 (UTC)
X-FDA: 85530135768.17.2C69578
Received: from mta1.migadu.com (out-103.mta1.migadu.com [95.215.58.103])
	by imf20.hostedemail.com (Postfix) with ESMTP id 130D31C0008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:35:21 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ht7e8u+T;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.103 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796956522;
	b=IIvzw95OsnxnHRaukqGb+lQkHA0Zxvlj8gegZbzcUnCkNMHRq0r0i6ombLWoqJKmAN71GO
	tVMZF2IACOgfpokABEMljztW5Q201MRilAOjFsJ7e/MTnDIQ/usDmsImo55Z6GOnjfWzWo
	6KnVSExRTfIrZe3LqcWCIWyxUZsfyGs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796956522;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ucLnEQRPfddLJ2Trr/zL1xEbp8oXLeF9qX0EikNb9l4=;
	b=k5bFGUOVEn7mWHZbe+HT0nyLK6x4c+hpRVfNcmPdyo4RhDwxMyXiLvvmfYO8EIiJth1bLH
	uT+lzbp38oG2KTO68B9syVBEjjV0vv5n76NnwZ9Cl8bCO/SJP/DwnBDXqcic/hjjI892lZ
	b5bG7qWzoAyYL2X+FW41+3HXSktk+mM=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ht7e8u+T;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.103 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=w/ryasNNOpfC6+nemAVYKlvoa/ERBGv2YBi8YnY3nFU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796956520; v=1; x=1797561320;
 b=ht7e8u+TsQc8wTWLD8gOp/tSSgCdqyCOrUya2iGuQBGuBG1ZQ3ldkHT28yJhJawjHHU4rlBB
 2UGpXHaLq3eDfI9cY5W7tRv3FEb0WQDrm4wX8Y/J02hMg7Kct3bK7oCF/NZmiP7xthZQVt6kTDC
 mlpxnrDEKssZRhKeHv+xS97U=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id fd51420720467999;
	Fri, 11 Dec 2026 02:35:19 +0000
X-Mizu-Trace-ID: fd51420720467999
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3] mm/hugetlb: charge hugetlb cgroup and memcg in
 alloc_hugetlb_folio_reserve()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261112-for-alloc_hugetlb-1109-v3-1-7a144510a373@kylinos.cn>
Date: Fri, 11 Dec 2026 10:35:01 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Dave Airlie <airlied@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Ackerley Tng <ackerleytng@google.com>,
 Gregory Price <gourry@gourry.net>,
 Daehyeon Ko <4ncienth@gmail.com>,
 Hongfu Li <lihongfu@kylinos.cn>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <D11A5477-E831-4119-AF24-C896BE3A3E3D@linux.dev>
References: <20261112-for-alloc_hugetlb-1109-v3-1-7a144510a373@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qr57fsw6hcbot9skqhn5z447nzj4tgrj
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 130D31C0008
X-HE-Tag: 1796956521-990666
X-HE-Meta: U2FsdGVkX1+uPiRlh7y0uuCJxbIMxahmVLob3Y4TOBxxZhhQnuqpiUhoV/bi9z8S54uOen2JMff8CS7X8K72zQHT0Ooq+jHvGqT4OR4RPX4UAVQunj5PGlUPqOyygjDyoiL1TkNzwT15zV4BqJ67mBPO0gYcctYQIkW6PI8ueueCQXfivNkUjJZuDnQmV7D1mruY4tKxi69ssj6SWEpxU87sfePU97NBULIudf9drQ6iqx09+YMi1PyapRUvxLWucjq7ZXZZLIHK+XggDx+UJhzwpZ0ceS+isEnLyM5cffz60+1g9ba6ZEOi9+g63GVQFo93na2ny7mSnIyMjtPjybj491UcGIY7QPT+tlQPa5HJGn62QJByBZIDyLgoAz2qUH5zjEF7RzOMWNZjlN+lDknnnSkGtZVVHw6jNBKJEfZitUG/bktTVkysh81m9+aYp503xJfHxegDhYpfV88LfyGS6fnz6D0AUOvbl4Oz+pYg2KP0K2pa/MNvygQYikiaa6bBH+xH0H6Wc7pJ9wMTLdfDEz/sBegCA4nw2USzQQs/Xpbktk+9FrIPH+6wYkwR7DZeaG1gJ5rNs1OlrDyqgJitOglFwoO5r5L+t4xh0QuOVHud63hNj5UbMZRb2N7Z7H5blC9oSczvtO9xVeLiqu4BgDG9wyZ4G5Co4OHzhY+tdhj70QYL9PQyHBOmd7R5x1z4iIB6xQZblaeUiNuUD2GL7Tf3NXGMk64D9qeW5zdIUNpWmUinHpultO90ZjZ0mJhcsDHKbRhyYKmXt2Y9oz4w6Sz3yOrNWmjKTmZc7pbAg3IBrugKh1thqL4i3Jbp3pEtY/WuLaY/DJ6hdboy+K0KgBYOPjB+HaHN+8OVRIlJHc521nNA1tPdgY2NrXlva2EMNas1kFho7Ccm/KOAxe+nQ+Okm0S6vuCkOAlzbA+rDVo0USunBnFsXsajaQW0jcGu82uNMjpexqpO75n
 Sz+ZwETu
 XDoM0ebEnNkes5kSL5pHJcJsjNKKww+igyM8/Ec0u+hYwF+bCBSFFiugdHAfFfPtfMDRNQZKbUSVzJWYXtrxLzicKVNpcrVVJbH51EZRj46w21UKEBY26GkZQBEERH7BXaXBWfxMaYCrN8GQKFaOT5tX6MS0P2tvs5Ohgy6w9i+MbAi5qyGa4wyIzGnHnERZ8pjbXXy8QUUCnluGYusP436jdAsl8PJMe/IfR9i2XsJ7V3aut2kJMfV9m3plxjJc2lfoWt6smVKEz4vmFOcB2nemg+BiuSaxIQfwvsLu/vInD4YccqDEbDYFhXhRvEwGIxnUpACmMjHCpYg15RHCxumahfNUf7YTl+aQoKrM/koMATEkKtOIMXBSOmtuIDK/1F76HluOICX8ia9Mpwu2vrn2GAcEy3giV/OYF//PJxXumvUBVY/QO5u9X7+19ldUVQL7/56p5V1zUpczEF9MoeLa5L5Isylxfosi0Ykapc5TNHZeVAy66XYAGbUMJe7pHpJJiiFk5MAXWOoYSzvvOE9KQgVAPY9z8jKGuGbVTf3ghVqjbu48ERWte7ca6M9lwPDhQjOHdjAV4lNMwqIy9BslA9ejcwDk9h9tR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Nov 12, 2026, at 10:15, Hongfu Li <hongfu.li@linux.dev> wrote:
>=20
> From: Hongfu Li <lihongfu@kylinos.cn>
>=20
> alloc_hugetlb_folio_reserve() hands out a folio from the hugetlb pool =
and
> consumes a global reservation, but unlike the fault path it never =
charged
> the folio to the hugetlb cgroup or to the memcg.  Folios allocated for
> memfd_pin_folios() through memfd_alloc_folio() were therefore silently
> bypassing the accounting: they are never charged to the hugetlb cgroup
> usage counter (hugetlb.<size>.current or =
hugetlb.<size>.usage_in_bytes),
> so the limits (hugetlb.<size>.max or hugetlb.<size>.limit_in_bytes) =
are
> bypassed.  In cgroup v2, with memory_hugetlb_accounting enabled, these
> folios are also not accounted in memory.current and are not bounded by
> memory.max.
>=20
> Charge the folios to both the hugetlb cgroup and the memcg, just like
> hugetlb_alloc_folio() does.
>=20
> Test with a process that creates a hugetlb memfd and pins pages =
through
> UDMABUF_CREATE. The counters were read while the folio was still =
pinned:
>=20
> Before this patch:
> $ echo $$ > /sys/fs/cgroup/test/cgroup.procs
> $ ./memfd-alloc-folio 1 &
> $ cat /sys/fs/cgroup/test/hugetlb.2MB.current
> 0
> $ cat /sys/fs/cgroup/test/memory.current
> 1351680
> $
>=20
> After this patch:
> $ echo $$ > /sys/fs/cgroup/test/cgroup.procs
> $ ./memfd-alloc-folio 1 &
> $ cat /sys/fs/cgroup/test/hugetlb.2MB.current
> 2097152
> $ cat /sys/fs/cgroup/test/memory.current
> 3313664
> $
>=20
> memfd_pin_folios() can now fail because the memcg charge fails. Two
> tasks allocating concurrently against the same memory.max may see a
> spurious failure. That failure frees the folio, returns the global
> reservation, and undoes the hugetlb cgroup charge, so no accounting is
> left behind.
>=20
> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning =
memfd folios")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


