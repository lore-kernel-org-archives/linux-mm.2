Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C2E1606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6Mr6TWt
Received: by kanga.kvack.org (Postfix)
	id B70EE6B05B4; Wed,  9 Dec 2026 03:03:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B48066B05B5; Wed,  9 Dec 2026 03:03:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A84DA6B05B6; Wed,  9 Dec 2026 03:03:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 89BC26B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:03:00 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 22E4080340
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:03:00 +0000 (UTC)
X-FDA: 85523703720.26.1184214
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 79959A000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:02:58 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a6Mr6TWt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796803378;
	b=TFjss0RV1y4uVttTj0XguOU9JN/wc653aqCvP+c5vzDqJSySpAkf6vEPEjcdjC52u6IOza
	7aTYhLvrSNFulq08+pBOM78WOWV7NFS2xolDAtA8StIgCxGW5fGQRsTksUiNEb9WAYNsbf
	b5I6+jkHYYoOULmJfQiW4pBwOR/1xqM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796803378;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XG3SrYrmGJuEmrdNPbZ/Y7gUJEIMCYaear0HL2h4jIQ=;
	b=MJNGg4+fSwPKmIXA0+HU0VmAkLE8h159epFskPHTuCvBe/BQ7a1zLrlvYVxCQ8K9YruAC4
	3D+i1wZ1dmN3QTdabRpIOTAb/JmCgdNOkNVhZ9Cg5rI558L2PnnOGvOKw6M60BX+x5chrt
	Zou6oJywh1g1BPFWLUwgtnjKGhbqK2M=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a6Mr6TWt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E24E06060B;
	Wed,  9 Dec 2026 08:02:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33DCB1F00936;
	Wed,  9 Dec 2026 08:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803377;
	bh=XG3SrYrmGJuEmrdNPbZ/Y7gUJEIMCYaear0HL2h4jIQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a6Mr6TWt8yoxTaK2gYiMyT5rPUXoY9ql3CPhCW6U7SkBUbKEdKi65DPWuCa0R5l2Z
	 IC0u6ngShdEOjEnBgEDmeCmOad2csOQd4ChhP6+oJRcYFd2SDpi0Rz9Nk8iWdGNE4q
	 uAbDl8bmCuxMhkC1LmYDEYPhtvKwljRioPKtsrmhKLsUsjNaFJUy/k37fAA937MIUl
	 nOUsPTw71ipZwdGYF8VmWOZ6RDUnncdnljyhAkFeG61o5cZolxlvVEmADI/3L+XkA1
	 kEB440cgw2jxLzvnffHhClT2d1ErpQN/klTaqGKdJU/m5zpowwlvletbscj3RH3lR5
	 hiYZe47VFWSqw==
Date: Wed, 9 Dec 2026 08:02:55 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Alexander Lobakin <alobakin@pm.me>, 
	Mel Gorman <mgorman@techsingularity.net>, "David Hildenbrand (Red Hat)" <david@kernel.org>, 
	David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Usama Arif <usamaarif642@gmail.com>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 3/4] mm, page_alloc: honour PF_MEMALLOC_PIN in
 alloc_contig_frozen_pages()
Message-ID: <axkKol7_i9faeAlj@thinkstation>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-3-ee7f3bb197d4@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-3-ee7f3bb197d4@kernel.org>
X-Rspamd-Queue-Id: 79959A000E
X-Stat-Signature: jnhg5eu5yiuth5he449exm5inodxyxku
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796803378-143554
X-HE-Meta: U2FsdGVkX1/0ALEZ1U1xJfF8p77RCqHVCWBFatKoRNhZOOs9425SYJ3fm1RRja/gNsDKg39iRQ5b9h5CMCsluYYop/QJcfOzlFkxngR+dUC0ilESUguqkUQTD059H1HYLvDeJ6p8MxDGA1zNR4MYaDfsryf7uxVCp1D6Bf0WoYtSqjApjgWqzCHUP8WEgYLCaOKd+4w7rZJntRXEYmanLVqVQcZjD3NFCPf58vMZqg6NWc1baJW5yKXCigJIOUeNUUulE7yKNERHTCOWQS73e8+C72erI9k83xnenz+fTbuFtROyKjnPHTx7WlfmAs5bsulrybIbzY6n6nyLWoIuGkk8/AE/mlC8dfjj6HTvQoSJrH0rGxGIiWP7uajBq7nSj59POm5mCSYPDfAM1MMBbkAKbcKIVU3L9ETpEG9AqKioP8FEiveF922271tQQ1kLBfzjVTSKFSKyn05Zf6jT/HevvB6eGj+LaYQ0UdKik9zpkEIdZi++cxjETHSpn7n9YMfx+UX5kk3dMFhlvMZ+dbq0hK6QeZol3V8laAuod6lc0IQDTyM/B7pqGjZUSsldlOcQbE+QOrE83RQ6DocoyCFNTvLOv/vg9fJ1xbaV3pQQFaNJm8NyNA1MVB97U9WZ7UZNfgTRxWmj8yZs1B9RZyy/3/BcJ2+yqRtzac0cyaGpbY2PFvD80VVtA8zOc+O0r8g3mcBWAX3wQpZJrV/n5ULgfLHb1CCyi1ozVIK/NQ5oXdoPXnZkZ2aOlcdeGkEbiSN0JcSaPzF6p2ElHhbqTXpDk1d9m4+MSdbFSe0phUZZYQkTwrT8Azq5pa9CaBIug7uGzb7nFSVft29aRg8xfI+VAVVDHygV7bG4ILoPfce6f8fC0NEEUXmsSnA2uzretKXz2mIkMi9K8/8aBfIcsSJR5nWq37p2M7VWH0GdtfhwwBEQj1/HBMVorrnHOxhpHpTM43eR+U02ErUfwid
 3Bb/HVe4
 fZ8K4/o2U9+G0YznTmDRdQYXkkgKJURRLAMri23EmQEBkGv8DTPuOC+QtbY8vcY2bIAH12S0bfILgS5FaJqwkffHWGIP1pNnbyu129Dn6TMfm0iqne9IPnUeLWn+8CjxUZbS6SPrczwJKlyJLGQ+7BN8Ag43YUlfUGpJSnMHdejY+BfJ/6HtSzEdqEjW1CBMChYoxg5k8VMfi2EMSMVPAeTcBOP+JtHjFIRMNWbmaQb3fS03oYqLTVw1G0V2lsvu0M80pqeTLILZC5cMATqNHCaogj3qz4n5nKw1xBIfe5Yoeiyq24baTKHUGaCmaj3ay+rLhKMY25nKcxu++xx0eyb/14tIBbkWn25gib/MozOJvnNPq6TULFGG9cjBRPGpSivXJJzx5RXT/YX5dNXa3Hfe7jduktzfdwcHxvHDNhFHU09tMxCXhkO10uUCp2VNF6VJrvPcVZWnfVs0K5hFrTSLV62+/K48G1mgtggGIeFUpX6GP76ZZe/Dpe0BkblfNhgzsb5czKz81wXVFtbTFZTJnHYU2//WGnRUTqxJjBzkPqnZY03w2zTH0OgjAsImVgwDgyT5/cDJ2en5yvU3pebaJDZ61wk6tgFxKN2PAtYF2YuI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 07:12:03PM +0100, Vlastimil Babka (SUSE) wrote:
> With ZONE_MOVABLE, gigantic HugeTLB overcommit, and the
> vm.movable_gigantic_pages sysctl enabled,
> alloc_contig_frozen_pages_noprof() in mm/page_alloc.c ignores
> PF_MEMALLOC_PIN during zone selection when faulting in a gigantic HugeTLB
> mapping under FOLL_LONGTERM.
> 
> This can lead to allocation from ZONE_MOVABLE and later fail
> folio_is_longterm_pinnable(). GUP would then try to migrate the folio,
> but alloc_migrate_hugetlb_folio() does not support gigantic hstates, so
> the pin can fail with -ENOMEM, even if contiguous pinnable memory is
> available in ZONE_NORMAL.
> 
> Fix this by applying current_gfp_context() before gfp_zone().
> 
> Fixes: 9e80e66ddaf7 ("mm, hugetlb: implement movable_gigantic_pages sysctl")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

