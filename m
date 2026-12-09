Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A74AC606A329
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bzKKwzEH
Received: by kanga.kvack.org (Postfix)
	id B51406B05B8; Wed,  9 Dec 2026 16:40:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B287D6B05B9; Wed,  9 Dec 2026 16:40:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A65456B05BA; Wed,  9 Dec 2026 16:40:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7EFA96B05B8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:40:32 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 014648057F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:40:31 +0000 (UTC)
X-FDA: 85525763904.30.0E6BDCF
Received: from mta0.migadu.com (out-157.mta0.migadu.com [91.218.175.157])
	by imf14.hostedemail.com (Postfix) with ESMTP id EC8AF100005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:40:29 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bzKKwzEH;
	spf=pass (imf14.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.157 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796852430;
	b=5c1sLE7LFgCuLaurwoefPwOM/YR3+43jP6KeD/DenSXoosfa0pUu7CK7UvxP5IRQB2r21l
	r/jQAnf4B+aWICOwu4AHXXXbL0zIuoQssvbhy18qbM/djYsChgblVXK0hqdzDRcqY1vofl
	yi9EPsavJYUoRiErw+xZvZzxQ3X03ZY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796852430;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jbCVA105WcY0lHQIWaZ577P728x4aim9Acz8/eN3Sjc=;
	b=soatycfXXUZbJBht6Nzf+JEn4xbDQJ20uBCEZR3WI6I+WOgE16B1UtRNcztJwL87Rny3OK
	CC2a+jfUP4qohrGe9Jyd9TQLR5wdkicagbkZvld/9491J/d8tCMbxnJWjmSey8k5ED/5ur
	4ki0bjB4zfDVXIqUuuai+rKQe5r1BP0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bzKKwzEH;
	spf=pass (imf14.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.157 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=yWj7G276clce/CGQqf173UEFVGyzA0qGmrd1ZoeIHKE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796852428; v=1; x=1797457228;
 b=bzKKwzEHNIQyKMGo+krGSlSH4gCjzxx6eCqcLPlFRvHVm8ypBwRuVRDgly/X+yjBnbkdYlmZ
 OpjJlbiD88qA2dLlZC7wvVRj2wmQHna6+KhMOBnu78XMS6thdddITNY86U6ePSvcR2kWM9nHio5
 c2X3MbU2pbX/ZZYzbhwjGCSw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b78676df26992601;
	Wed, 09 Dec 2026 21:40:25 +0000
X-Mizu-Trace-ID: b78676df26992601
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 13:40:21 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Tejun Heo <tj@kernel.org>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com, 
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] memcg: charge kmem pages through the objcg stock
Message-ID: <axnKrYbwepLo-cVT@linux.dev>
References: <cover.1796765403.git.chris@chrisdown.name>
 <615d0ab8e0c059511a173a73d7dccfd66dd7eb89.1796765404.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <615d0ab8e0c059511a173a73d7dccfd66dd7eb89.1796765404.git.chris@chrisdown.name>
X-Stat-Signature: tc9g43de4atywcon9jzeaffos4mg6pwg
X-Rspam-User:
X-Rspamd-Queue-Id: EC8AF100005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796852429-612512
X-HE-Meta: U2FsdGVkX1+E1cQqmBzRhtSoOhW1FaOLQyQJsqa4XAPQunKLDqARtfqZkaO0jsYteVQCRJVUMTUcqlQlcVVn/LC+10zANLtri/b21xn6JaCBYLUvJdJLB/VehqeGa9U/BenB20H8jvDd586txQSu4sgCFOVv68oCcOdpagNnR8eIdHOQ2zCpy3UG4s9WjXjsfZNXQSlBjIpHnTT1XhyhHgC+Nk9p25EvBAGjPo1Irz6j+Ts3svTy5od6ic5iSN2Ed1DXkah2MTGIDiD9KYPV1krNB5DlFcLDzDxMav1ZPuRoR9TMf+hz91PJ7o/UA+4JLd2/HjsgtRxe4Gbnps8Lgz486ZuywA4tvmSPIXR3dPm8UJyq8decbmTo+GUK8btJYZzSKYYdlJyHFJ7u/Z3O+SdcQrlERlVgxe8XUImy8G0PLtHTJr+xnRb65v3OgBTocrAnwzre0diheIBoZfLWbGqlzLX3PnVTdJsKRfcINK6DVW46ASiiup8ikWsK1NOAG8niYkd3kRbBXOCUwMWdm848zIJNdzOpJNxJg6k0Mn9ka3trzYP+aGwVNTFzX7kPSBzoWINmtSVz8ORVgg5dnZEYO54GgVdKqdBnBwXMwpq7tbVwcHL3Z3hl27Qkyqv3df8BIs66VXJodKGwog+WPxcnpCW1HmfGAXE2L1zF4/D8SfbSr/HVg5yay8lvqu2UmfP1Wqzw4+i3+Sdqc0/qrh/tzCgwx4iowYQLdpp0qIM5mShGKx3cpSgbkk47cYlIdFE/mI6WssRFxut6ZKAFAqtrpIXdpm7gB4gZ2rkQw0q/l1pXeURb3MrN8OPijppnBNy5FC68B4Gi9j+Q5b8dWQuYz4hFOD8rm/SmTYm1NVAa8w7cXcAgYwmLUe1iA0CHeVKPqeWchXZC89VEzsevgLmcQHm882WTDao668HT5rM0mLKmTbWY96WxFKQEmGzvJSAI6NjvCtHFkgJBpI0
 J3gbKd1L
 xHWyQL/NtLpxEZIjE/zhyvzxWa+9ji8mzyDnfskRRnB37de986N9rp6bWcwmC9Snv7fzaXIhkoN+XpmtmM3NSPvSRvJzqCwgrHGZ4HVhJpxIZ4Il/LrNQEvaU2Rrxdw9L+YciDopfYxWAE9+VoAaxxD++1uc9nH3Dhf3gvAm9H4Ff6jbj59qmT1cZ8trJA6+80d2H6LEaieKu2I6KJecF2ALAyS6JTDnFlcdStRm+/o44wpjbZqpcTK2BIG/BSTYZidF1dhykY3oMKyC2uPqB48T9rwZpZ4L3V7dCCROT+Ai5QnVym1/pu7y9XTAw8FnrHIMYG0EcaAF9adNNVxVpFx5wRDfbRpqQ8yhVgE6JZ0Mg/sdaJ9FCFN2CalUCl9TMv3wiHk3lcAaYYtiybjHAdicGcglpTUjX7Bs6kscOWDF9UFjCCe4mYoWc8DFDtYfZDlIiufWrS235qTvHxa7CFI7hw1SGLpiVIwrJdkljLS6rf8Rjfdc6qQhpp8Kp99YWVTBPsVB7WtPw6sfuLZh+A5vZC4Q9vj9lwXd3RbcfV2PrLNPyH/LJqbcXEw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:10:08PM -0500, Chris Down wrote:
> On every call __memcg_kmem_charge_page() and
> __memcg_kmem_uncharge_page() need to inspect the objcg's memcg, take a
> reference on it, go through the charge stock, and update MEMCG_KMEM and
> the rstat bookkeeping that goes with it.
> 
> Now that the objcg stock can hold whole pages, let's charge and uncharge
> a kmem page as an object of PAGE_SIZE << order bytes instead. That way a
> freed page leaves its charge in the stock for the next page to pick up
> without having to do any memcg lookups or twiddling.
> 
> When more pages are allocated or freed in a row than the stock holds,
> the rest go to the memcg as before, except that the uncharges are now
> batched.
> 
> A slot that goes over its limit is trimmed to OBJ_STOCK_PAGES_LOW pages,
> so an allocation of more pages than that would usually miss the stock
> and go to the memcg anyway. Let's keep charging and uncharging those
> directly.
> 
> In the same setup as in the previous two patches, in ns per page:
> 
>                                        before  after  unaccounted
>     alloc_pages() and __free_pages()      117     78           60
>     16 pages allocated, then freed        110     72
>     256 pages allocated, then freed       109     97           58
> 
> The 64K pipe test with one task also goes from 9686 to 10583 MiB/s with
> this patch.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

