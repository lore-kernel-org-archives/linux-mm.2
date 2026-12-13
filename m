Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D3E5606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 14:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AjUQPpHV
Received: by kanga.kvack.org (Postfix)
	id 28D6A6B00EF; Sun, 13 Dec 2026 09:55:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23E9A6B05B1; Sun, 13 Dec 2026 09:55:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 12C486B05B3; Sun, 13 Dec 2026 09:55:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E65656B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:55:47 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 72DEEA0BFA
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 14:55:47 +0000 (UTC)
X-FDA: 85539259134.15.95940DE
Received: from mta0.migadu.com (out-141.mta0.migadu.com [91.218.175.141])
	by imf27.hostedemail.com (Postfix) with ESMTP id 373EE40006
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 14:55:44 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AjUQPpHV;
	spf=pass (imf27.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.141 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797173745;
	b=JS1UUcjekBG6eaijR2RlZ+r4GbccvfTwWjmtu9Blo0hrEfTT8w2G79FcfPPkQRpdwwCg91
	wS7SwixiT58yU1TG8FngR6pu3Y+NooDFcT+QS+V9V/rB/yIwBzzmKXQl7jrcgSNHndtNZP
	Gn7ehIw4q7W4/0vUkb480urtNGG6/iY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797173745;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MyQMxHcUukm5DX3nJ9lQbgCJCvUJ0i0gqi8gHGfeILA=;
	b=XHHAQUWJnHy/eOYQ34NoTwcvP3+fUkJ8ItOFuDVpGaXUDmIr+hun1i/2PspXLQ+9kh7dcT
	de/g8tyzV39nifKBeyOrlVt7tD1xTbf0bfU4awLepBNKX1KufZp53QRW6X1JcwBAlrZu49
	5TSzR2wVq6R9PzfiobFANA0UzqbnKDc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=AjUQPpHV;
	spf=pass (imf27.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.141 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=NpoeChnlBwunNcuVO92lXjjVWmy2LcvYKS92Z95iKNk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797173743; v=1; x=1797778543;
 b=AjUQPpHV7yzxBEboKvEJSf5anyEEfc9ERLIE6C6YFcHQ/Ym/fUzdDGEoXhc9/mmt7g3q+i1H
 Zs2h/TfHM+C8u7/LHeRLyHKiUMS4NhO1C+fYsERZdjr5+PIYtn7M1QAlVQ0astV8qmuk9V1q8gB
 f3JRqUME4WNutOOl+I8QrNHQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 2955e5e87dafb1e5;
	Sun, 13 Dec 2026 14:55:43 +0000
X-Mizu-Trace-ID: 2955e5e87dafb1e5
X-Migadu-Flow: FLOW_OUT
Message-ID: <c6554952-be0e-4a6e-b4c3-a5bb8f060e25@linux.dev>
Date: Sun, 13 Dec 2026 22:55:35 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/hugetlb_vmemmap: disable HVO with KMSAN
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>
Cc: Lance Yang <lance.yang@linux.dev>, Alexander Potapenko
 <glider@google.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>,
 linux-mm@kvack.org, kasan-dev@googlegroups.com, muchun.song@linux.dev
References: <20261213104508.883929-1-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261213104508.883929-1-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 373EE40006
X-Stat-Signature: g3ykdsshgn4in3izwt1mf7pc5rbu1674
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797173744-880306
X-HE-Meta: U2FsdGVkX18kV4lxcBjrza5afdXDk4m9KOY7QFoNnwVyRoIb6SRw7F7RDqk/IgyQXeDF4dlbyfkHFNKRcUxVnHWo13lWVC93d37m13qys+ke8POAdJDxkDqvohhJ/Qsji/WIFBjtVI2YDxvqM4M2dgCeHnAJkR6uLVmsL0BPA2LzM5qtmk44zeYY5QKe2Y0cFjYguDGfkImB1MDP/ryLUd7PKhkuNlcSNnoO/sM35H/AhsbEHxKiM4EMBsF2j5Ca0c73IelI18kasB9yMqgouYAQ3laYoP5qRYlnrEExosZTsMHRtuCDNsV+Zu4rHqwYjl10qX1W/e8j4vaXnqgZj4P+qzGTHXdrzfLJwWxbqKPg2TnXDBa+Np4bK1MMYJtSCb7yCgnHjx1qKQlZJxYLGpmMQ1ZzEK0djYubrprXd5MhCNcAxGNJ1Njf2shMGx1I2Rks2WpKW98WrUxkcVhAmcvj0VLdSoZ4XFgNUBcSthV9mCofXkjOhGQyoNCjJOWLaGrfoNNv22yLggf8VYqnur0n2oOzZ4Sct+hKrIAzcEPHmvLIKnIDRVqbYngCdDWH/mERFh4OI8110dZxGZ91zEBWYdE/wNsO+uYd5/lAVnGBuioOID9yD1IHG8PQ49zTQF3SPDhmDzVK8ygW2K5M14wAIesT1o32cImImDeWRfeCXbzT0OHfT1kiHpMIdCYMK+k8cghAawxgrLoLsubl2U5uSXnPz9DbfWZhSQgHFup1Rx0iYNjuvLiLonJwvsjIy5qznCOLKEete2oKKIqj18aXxYfCaPZ9kxr4eCx6/ig4ZEqhym4gB0cXHm0ebFpmeeGAhbWb69CC7SffDKmKPOjAHXISuSobgltZTM83F6wURPueYk3dNHwpD/8H2QLM6EysfCf36uxeuBsy8f5WMJhFhqOmL3hlurczsM4ShZ7pzyODxICUY1n5PcFTpcGncngoWl+S7QHCB+CnmWC
 yU1bvX0h
 IDM8nSK33Zb2P2RP8TlkMs2x73x81FHdYNVua5du9VWvUmv0eESI5bSUQ+tfVOQWbKB+NpQ9DK+qnKhV1lQbyIAr5/br1wLFw+GOStun7gbEeDWMIqXKKqxxRATyJpFmRqyPC1D+UjUv3d3qcdgbh75m0czzxtxxEK4dTGZGkjV0Mh9qBKEnu4xvlSV7LHcrg6VmD62/FCK78tmK5QstYqLUQcvzV+aKXaQ4+FUDuwmRs+WZHj33yLlQ+qVXfJ3nizRTjmPRdUn/s3O/1lt8n0assDh8okbFJldtAXm/bL9cQ2unlt/fgsX03MCmm+qvtN7L3DlxcHDEB5kdwB7UVOfXTNEMqeKom4yq2pV5fzDHNXGzJ/YWaq9R9DfTIlbImi3LCqIpbl4szqn7aJ8hu6uBVsVZjUVaStt0RHazRjaC3py6pS0jCwLHUOOhpLbEKR8OJgzBDdm+i24ts+NYU0YNl2JutFRGRzYMpIr85AS75vbL2bL9AwVm+3tYdrvJKGYSIA2Iw0AjkpBi5qQLjD7NPER5fFAeDWFHDhfxls311GqkNwUsb+I3D8Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/13/26 6:45 PM, Muchun Song wrote:
> KMSAN assumes that every allocation returned by alloc_pages() has
> contiguous shadow and origin metadata: kmsan_alloc_page() looks up the
> metadata of the first page only and then initializes PAGE_SIZE << order
> bytes from it.
> 
> HVO frees vmemmap pages backing the tail struct pages of optimized
> HugeTLB folios back to the buddy allocator.  The metadata of vmemmap
> pages allocated from memblock comes from
> kmsan_init_alloc_meta_for_range() and is not contiguous with the
> metadata of neighboring free pages.  If such pages merge with adjacent
> free pages into a higher-order block, a later high-order allocation can
> overwrite memory beyond the shadow and origin of the allocated block.
> 
> Keep HVO disabled when KMSAN is enabled.

Simple enough. ;)

> 
> Fixes: 4fae1d21a54a ("kmsan: fix metadata loss during HugeTLB struct page reinitialization")
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
>   fs/Kconfig | 1 +
>   1 file changed, 1 insertion(+)

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

> 
> diff --git a/fs/Kconfig b/fs/Kconfig
> index 70a1d0760d28..67aa455d01a1 100644
> --- a/fs/Kconfig
> +++ b/fs/Kconfig
> @@ -278,6 +278,7 @@ config HUGETLB_PAGE_OPTIMIZE_VMEMMAP
>   	def_bool HUGETLB_PAGE
>   	depends on ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
>   	depends on SPARSEMEM_VMEMMAP
> +	depends on !KMSAN
>   	select VMEMMAP_OPTIMIZATION
>   
>   config HUGETLB_PMD_PAGE_TABLE_SHARING
> 
> base-commit: 1bfff9916632e78274678a161cd701e73af2957a


