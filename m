Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8A4B606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7WvKwXC
Received: by kanga.kvack.org (Postfix)
	id CFBCD6B05B1; Thu,  3 Dec 2026 03:29:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CAD426B05B2; Thu,  3 Dec 2026 03:29:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC2836B05B3; Thu,  3 Dec 2026 03:29:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 986B56B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:29:02 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 328901205A3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:29:01 +0000 (UTC)
X-FDA: 85501996482.28.761D1D2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 55D4E14000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:28:59 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J7WvKwXC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796286539;
	b=MOzxZBhJ8GlSLOissi9XH6FgQzHFHX/X49NBwFyZoQX0O9uKPHFVa8aXlT9WFs11RRRv40
	bMWDjxeMA+OzmGUwGRqQLIkFAugKPkI7yKF9pbiP3igST23uaB+7obg58pqne0e26IwytE
	JktXfwdA8UBfc83bQFXstRASy3w08ck=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796286539;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=075sKbqPIF/q3mRUWx2XFli4WWnLpemUvJpNwn6K5AQ=;
	b=BOI+OUnaDhqv0MXa4qzYYe8Xdne89NuHJePZt3VcG4WMScxGn1FDVPNt9e0SBWzLnUJBHi
	ePYVLxrBhifcOvspoexNHJRe0ZeEcKqqY1rmhUAiD6TtfVFUn+UH2heJyIL4k1FQ6w661N
	dPzBk8x7xKuOjVlEOkEfqrShpmf9DnA=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J7WvKwXC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BD62E419E8;
	Thu,  3 Dec 2026 08:28:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B45C1F000C1;
	Thu,  3 Dec 2026 08:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286537;
	bh=075sKbqPIF/q3mRUWx2XFli4WWnLpemUvJpNwn6K5AQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=J7WvKwXC5lYQgJsq3tAdrGsQ5zRhpNxFTvYkhZ0ixwhracQRupU9sZ1WRdP0OGtSf
	 M9YRDIChxe8VRa17FWPCBnNcWwH7XK8Qm0ih2FBPVA9gQR9wnhN6vsqcNb5GZuyAfi
	 w0P43JOzsBq1VzeBFaiqU8rV6zaaf4O07/Ea5B1AAh6u7xAa6sq20cXDZsCiviSEI6
	 U8wM+EvY93cMy5V3uN2DIVIgQiOoKZhDHpIgZXr34/O8NrJXOq2pVE7Z5Up04FiyVB
	 gWTpCM5z1kA2YWWq7ov6HhQj1WE6qQWuhEgpHNva89KPNEHP+1OUG9KMUfjescFUsj
	 X+0aeNQTezk6g==
Message-ID: <ad76aefd-e24b-44f5-9b08-4981f01fbf1e@kernel.org>
Date: Thu, 3 Dec 2026 09:28:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: ANNOUNCEMENT: memcg changes will be routed through a dedicated
 git tree after 7.4
To: Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org
Cc: Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <guroan@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, Shakeel Butt
 <shakeelb@google.com>, LKML <linux-kernel@vger.kernel.org>
References: <axElxOlX-36DW-nn@tiehlicka>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 xsFNBFXLn5EBEAC+zYvAFJxCBY9Tr1xZgcESmxVNI/0ffzE/ZQOiHJl6mGkmA1R7/uUpiCjJ
 dBrn+lhhOYjjNefFQou6478faXE6o2AhmebqT4KiQoUQFV4R7y1KMEKoSyy8hQaK1umALTdL
 QZLQMzNE74ap+GDK0wnacPQFpcG1AE9RMq3aeErY5tujekBS32jfC/7AnH7I0v1v1TbbK3Gp
 XNeiN4QroO+5qaSr0ID2sz5jtBLRb15RMre27E1ImpaIv2Jw8NJgW0k/D1RyKCwaTsgRdwuK
 Kx/Y91XuSBdz0uOyU/S8kM1+ag0wvsGlpBVxRR/xw/E8M7TEwuCZQArqqTCmkG6HGcXFT0V9
 PXFNNgV5jXMQRwU0O/ztJIQqsE5LsUomE//bLwzj9IVsaQpKDqW6TAPjcdBDPLHvriq7kGjt
 WhVhdl0qEYB8lkBEU7V2Yb+SYhmhpDrti9Fq1EsmhiHSkxJcGREoMK/63r9WLZYI3+4W2rAc
 UucZa4OT27U5ZISjNg3Ev0rxU5UH2/pT4wJCfxwocmqaRr6UYmrtZmND89X0KigoFD/XSeVv
 jwBRNjPAubK9/k5NoRrYqztM9W6sJqrH8+UWZ1Idd/DdmogJh0gNC0+N42Za9yBRURfIdKSb
 B3JfpUqcWwE7vUaYrHG1nw54pLUoPG6sAA7Mehl3nd4pZUALHwARAQABzS5EYXZpZCBIaWxk
 ZW5icmFuZCAoQ3VycmVudCkgPGRhdmlkQGtlcm5lbC5vcmc+wsGQBBMBCAA6AhsDBQkmWAik
 AgsJBBUKCQgCFgICHgUCF4AWIQQb2cqtc1xMOkYN/MpN3hD3AP+DWgUCaYJt/AIZAQAKCRBN
 3hD3AP+DWriiD/9BLGEKG+N8L2AXhikJg6YmXom9ytRwPqDgpHpVg2xdhopoWdMRXjzOrIKD
 g4LSnFaKneQD0hZhoArEeamG5tyo32xoRsPwkbpIzL0OKSZ8G6mVbFGpjmyDLQCAxteXCLXz
 ZI0VbsuJKelYnKcXWOIndOrNRvE5eoOfTt2XfBnAapxMYY2IsV+qaUXlO63GgfIOg8RBaj7x
 3NxkI3rV0SHhI4GU9K6jCvGghxeS1QX6L/XI9mfAYaIwGy5B68kF26piAVYv/QZDEVIpo3t7
 /fjSpxKT8plJH6rhhR0epy8dWRHk3qT5tk2P85twasdloWtkMZ7FsCJRKWscm1BLpsDn6EQ4
 jeMHECiY9kGKKi8dQpv3FRyo2QApZ49NNDbwcR0ZndK0XFo15iH708H5Qja/8TuXCwnPWAcJ
 DQoNIDFyaxe26Rx3ZwUkRALa3iPcVjE0//TrQ4KnFf+lMBSrS33xDDBfevW9+Dk6IISmDH1R
 HFq2jpkN+FX/PE8eVhV68B2DsAPZ5rUwyCKUXPTJ/irrCCmAAb5Jpv11S7hUSpqtM/6oVESC
 3z/7CzrVtRODzLtNgV4r5EI+wAv/3PgJLlMwgJM90Fb3CB2IgbxhjvmB1WNdvXACVydx55V7
 LPPKodSTF29rlnQAf9HLgCphuuSrrPn5VQDaYZl4N/7zc2wcWM7BTQRVy5+RARAA59fefSDR
 9nMGCb9LbMX+TFAoIQo/wgP5XPyzLYakO+94GrgfZjfhdaxPXMsl2+o8jhp/hlIzG56taNdt
 VZtPp3ih1AgbR8rHgXw1xwOpuAd5lE1qNd54ndHuADO9a9A0vPimIes78Hi1/yy+ZEEvRkHk
 /kDa6F3AtTc1m4rbbOk2fiKzzsE9YXweFjQvl9p+AMw6qd/iC4lUk9g0+FQXNdRs+o4o6Qvy
 iOQJfGQ4UcBuOy1IrkJrd8qq5jet1fcM2j4QvsW8CLDWZS1L7kZ5gT5EycMKxUWb8LuRjxzZ
 3QY1aQH2kkzn6acigU3HLtgFyV1gBNV44ehjgvJpRY2cC8VhanTx0dZ9mj1YKIky5N+C0f21
 zvntBqcxV0+3p8MrxRRcgEtDZNav+xAoT3G0W4SahAaUTWXpsZoOecwtxi74CyneQNPTDjNg
 azHmvpdBVEfj7k3p4dmJp5i0U66Onmf6mMFpArvBRSMOKU9DlAzMi4IvhiNWjKVaIE2Se9BY
 FdKVAJaZq85P2y20ZBd08ILnKcj7XKZkLU5FkoA0udEBvQ0f9QLNyyy3DZMCQWcwRuj1m73D
 sq8DEFBdZ5eEkj1dCyx+t/ga6x2rHyc8Sl86oK1tvAkwBNsfKou3v+jP/l14a7DGBvrmlYjO
 59o3t6inu6H7pt7OL6u6BQj7DoMAEQEAAcLBfAQYAQgAJgIbDBYhBBvZyq1zXEw6Rg38yk3e
 EPcA/4NaBQJonNqrBQkmWAihAAoJEE3eEPcA/4NaKtMQALAJ8PzprBEXbXcEXwDKQu+P/vts
 IfUb1UNMfMV76BicGa5NCZnJNQASDP/+bFg6O3gx5NbhHHPeaWz/VxlOmYHokHodOvtL0WCC
 8A5PEP8tOk6029Z+J+xUcMrJClNVFpzVvOpb1lCbhjwAV465Hy+NUSbbUiRxdzNQtLtgZzOV
 Zw7jxUCs4UUZLQTCuBpFgb15bBxYZ/BL9MbzxPxvfUQIPbnzQMcqtpUs21CMK2PdfCh5c4gS
 sDci6D5/ZIBw94UQWmGpM/O1ilGXde2ZzzGYl64glmccD8e87OnEgKnH3FbnJnT4iJchtSvx
 yJNi1+t0+qDti4m88+/9IuPqCKb6Stl+s2dnLtJNrjXBGJtsQG/sRpqsJz5x1/2nPJSRMsx9
 5YfqbdrJSOFXDzZ8/r82HgQEtUvlSXNaXCa95ez0UkOG7+bDm2b3s0XahBQeLVCH0mw3RAQg
 r7xDAYKIrAwfHHmMTnBQDPJwVqxJjVNr7yBic4yfzVWGCGNE4DnOW0vcIeoyhy9vnIa3w1uZ
 3iyY2Nsd7JxfKu1PRhCGwXzRw5TlfEsoRI7V9A8isUCoqE2Dzh3FvYHVeX4Us+bRL/oqareJ
 CIFqgYMyvHj7Q06kTKmauOe4Nf0l0qEkIuIzfoLJ3qr5UyXc2hLtWyT9Ir+lYlX9efqh7mOY
 qIws/H2t
In-Reply-To: <axElxOlX-36DW-nn@tiehlicka>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Stat-Signature: t35e9tgmbwpno8pfi4ije4pj4asxcpbb
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 55D4E14000E
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796286539-288421
X-HE-Meta: U2FsdGVkX1+vpduPzI66XaH2NGX1hXQXF+cauZjSURvGAb9e3s6cQV3EIJRP1gBrDUS8511MhB+bh1wOi9VMZKF0grm7y5OLVc9THTDWe/SW9ngi8eN2vNF0RzUfzH8ThrUHxzKrrQlyrjaYXzbb98UaIfI15WpTLKvVa6iAw42HrLVvQ5TQRm7wBVCpJF3xiFVpliNnZ87JK4yMoWYvhNm5omklmn/fqajEfn/nil+JeaBVt9WCD0DTP5mtvYza2uqdmzdY4WW1Ur7ndwDFhU3VjZzf8SQQLIdHjgtk20Y8M3HZWcRKh8yVCQ8vhANSq8ygIqSmnRGqf4pcgVQYaZNyThiKMEUk29wxVMwHbZyFdOF3M3tdO7RNpowa+mLcl9xbYdcERh0Ly2Q19H7VJdGZ1uEr57TiXLM2M0W6tAIgn+izJHrNX5GPBSeg3KvZ4Dg6x3uRhaTIuMmfyTksNDbZKq8PoOY5sQ7b3S945F6EwGFhm/PgISBAgyfKX7rzPiwLJct5WTWQrtafLr6paELUhqMbcxxYwbzttW5vnvBAEJGQgNy4c9PZc1UdbYjp+53NAWdAF/5MP2MV1Dy2wKQW7XuFGEFN0j6pZ+HtKBZbsQoEzLdWntQCEaYlPsNM/caL9/oHNTFxSgn+Y6WmJTc4F0mDwcrIwaY8imy/67s8gYEw9U6YxXJtp11M7vrv1rJ/Jq5vHJ/q/ons8ed1zMUQs23R8LCNddHUI+yojyWOStTN4D/Jy09v75G9YA4nE+vuGbgSp/2s7wU9zV8yhs3AmaYD+g1V8ovgkoHaG03F/35dnYvnsWPF0UYN0o/fqQkl+qF7LR1IuAGoKX6uG/bJhZ+aI0fmU2pY538sW1ZQUvnPuALG3Hu2/3A5afOCdnimHO0pM0Ag4SfuVPbfKoOJSnK34vGrGEI3l0ADNBcl+t206L8g3PTjdQ+ED62aRjroM2FPPZba7mveq0y
 BssPU8XQ
 eJ5/QVJwsvWYf/B/Tn8WGuhn4Ldst979pESmBeKnt+ajEkLIQ7icyVC4vMTDr/lQ/pmDQhHbgW4GJ1dswjAIYcOwdXvnfJuBcJN+IcC9RrmEvl2oBK9PbBDLyiYfFABwL8pDqVKAYK7rcpd4ACyCCZl7Jem83l2g50Qh20YNOdacGXZnvgu69kUyzp9Eqe3/h3rHVqVponM14IU6ZZ8yYsppVrk93gJ07cQuAHP2BdnCBDLhGrVl9n1/EnTnjQoF8CXBvl1wk+FlkrqmcbF4ZYVxY2lbYPwm9XhZBifZTmmqPViqzvwEzfey+EQwG+sz1dCiIts6pL3czomKeU8H7FOkuNac+uhGJjEPb1eUjiAWE8c7TGEfY5aZeGT3LtvpB71Y/Rfd2QqohYP4k2G1VyR2U56ii8ZxwdANhef8Y69ZURCGlnRitCk/xeASUnqJfIAniDoVv37sGP+tP3KUX32x4b102xvCRt2fRNX3cXVxQI2ZjUSBEuEcXhhq9U9IVJCuNwYmRhclo1ImF5/XjPzVcZWT9ExWGZdmNlrPxTjlY0gDg7uo93/i2nQvtSJT4Mh2M
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 09:18, Michal Hocko wrote:
> Hi,
> let me announce that memcg related changes (those that are covered by
> "CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" MAINTAINERS
> entries) will be maintained through a dedicated git tree and all the
> changes later pushed through David's MM git tree.
> 
> I will send the following change in a later 7.4 rc phase so that it gets
> in through in 7.5 merge window. We will start collecting fixes for 7.5
> and new features for 7.6.
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 056408bc086e..3803c79285d4 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -6869,6 +6869,7 @@ R:	Muchun Song <muchun.song@linux.dev>
>  L:	cgroups@vger.kernel.org
>  L:	linux-mm@kvack.org
>  S:	Maintained
> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git
>  F:	Documentation/admin-guide/cgroup-v1/memory.rst
>  F:	include/linux/memcontrol.h
>  F:	include/linux/page_counter.h
> 
> On behalf of memcg maintainers

Are there plans of routing oomkill things also through that tree?

-- 
Cheers,

David

