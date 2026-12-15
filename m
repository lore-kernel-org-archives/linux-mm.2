Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4474B606A68B
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JScg+7oD
Received: by kanga.kvack.org (Postfix)
	id 511F06B05B4; Mon, 14 Dec 2026 21:26:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C38D6B05B5; Mon, 14 Dec 2026 21:26:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D9BB6B05B6; Mon, 14 Dec 2026 21:26:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 11AEE6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:26:57 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1D82EC03AD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:26:56 +0000 (UTC)
X-FDA: 85544629632.11.C8CB08A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 53DE3180003
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:26:54 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=JScg+7oD;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797301614;
	b=xhMsWatKsnQRjPXK+OO0BtZm31IYjtLPXsZLLs/I63Oj4snTPHosNOC88H0F6eu+EIn5gK
	WtA9IQjEVGttP+GNzmU4x5un6i01RyC0ukrhHnhV5p2mwL63jGs1G4rjhw6QuZ7jZdD/q4
	cJ33D+xPCDxRbjdQWKUsmrxjcpWoyWs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797301614;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vRdqHV4+7+GifLKe4t0W1cT8VY5NqOByXzKdjxCAacg=;
	b=WQzGg3LZM42WFnIM0NTX+Oc/5le+uMmroXhfHXmEvw+tcxeT1lGR3Us9aBa4XfkCKqJVKX
	zPxSYSXJbOMZVNDaSPD5uQLI/W/TAwOSmue1PfrXFCrl9Ub/oQE97k9zFLXZGt68Wg/VRV
	26bXi3pfU3fKlS7zJV+VPP/iln+IqEk=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=JScg+7oD;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3CA4244195;
	Tue, 15 Dec 2026 02:26:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCBD81F00936;
	Tue, 15 Dec 2026 02:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797301613;
	bh=vRdqHV4+7+GifLKe4t0W1cT8VY5NqOByXzKdjxCAacg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JScg+7oDGsyqSSZu46FSiiQvPdWv0DIl6WW0eh/Av7o3Kep134ezXUOIBz68DA7La
	 h68ZiLBqzd7pf9ZMuZwpRXWC6ucsiMPzk7O3I+6rh2yLRdd/uR5ah6Tr1Zl+9Lrk5j
	 OAGw3p+SJqp4N6RGNAfD9a1Wc6lziLBHhmM1F+VQ=
Date: Mon, 14 Dec 2026 18:26:52 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org, Adrian Huang (Lenovo)
 <adrianhuang0701@gmail.com>, "David Hildenbrand" <david@kernel.org>,
 "Liam R . Howlett" <liam@infradead.org>, "Vlastimil Babka"
 <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal Hocko"
 <mhocko@suse.com>, linux-mm@kvack.org, ahuang12@lenovo.com
Subject: Re: [PATCH 1/1] mm/early_ioremap: remove unnecessary KERN_WARNING
Message-Id: <20261214182652.42592ea3f0505094046cdd33@linux-foundation.org>
In-Reply-To: <sashiko-outbox-269815@kernel.org>
References: <20261214021320.315-1-adrianhuang0701@gmail.com>
	<sashiko-outbox-269815@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 53DE3180003
X-Stat-Signature: kfo14qu6i4e1oayg9914k9banxut3sf7
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797301614-592918
X-HE-Meta: U2FsdGVkX19VumCd9jVi8zRUta+DTibFJg5eOsvYpg1+MXX/OXGusw5oMcyzly6M49szQF0ahdA/q1om/p4Ltl5vYnP7o3mMTIG/phDKyDx6mAi8BUhx86omHfs+gRlQ3GTwNbtw/HS9d+IvNXHRYqoxYzSNbqZaKFeHAhJC7oDnGaiO8L3pzn7XV0DUe/TuG0EgtRXRGisAgKu4NuLD17QLEvjB+WGymVJIAkvdOeob6StZncMfaFMmpQEfKiiIu7S9NgeKtOoKhZNLUFgr4IelqDNbY94W0aHRS6MCsHt44DXal17QDKDlX/sli8VKkBVo/QybML+W2tkHA6wVCBnYFEH4Ec+zjLHVxwg/TP/BEWT2lqFiYu04b+VNMTgz54Y4MhuWBmnGVKaMTaiFvDfnd2pDzdYyWk8NWmGdY0He/bDnIKw+zQJAe4n9G7sbfeICKdAogbSW2d6hL+MHMwLMIFCuA7PvjVldBqXDgsZXrBJrcOZucbr1ajUQxgvDFP30cWOkzqX5kWU2k7/h1KqWOPPmnS0y6H3xf9CNF3VEw/s23Ndt0GADOQd8iESF7FOsSwJKTkhgyNgOJXHfovfBFhXkNgeiMxylqzuzBXGpNwoHfJbHLJtH/Q2lFujaCgVIcIYKN9JypjwFEzNNagoAPQWdIjTuKuUVBRUTknPRiy6aapwtjc1P81FMPtNx7js14dp1qPfQ4Ocsa2zY0vrBdH0cvaSCRjY+u6vmOH/hqPqRJtDkrFviGG7wGTCOtYwlc7uSwgfS86ks/MirhY05YCf2SRWN0bPi9nkkU51CxhW48ij7ZtX0uWpdIcqFirpmfs9fjdp7vW9Cm+EQRX3NgBPAidJB2apV9ibu4fp0hVOSIV1EVpEfrCgdxFJij4k0VaPIg9p4zFkxLU1F6l4X8Kg6Zcr0kjvHajYMMR9k/1rAIVe4MNL0MFgaF4/6qMIeLKncmw9ry/onQE3
 bs/jKAPa
 d7KLWoOUfnyhJYcPfKyTcWYr2/UK3KtZOKaCsCtq9shiBYfVyNUVrimdCjWisS+VR7mzGLlgYIFBrO/paIwoWxR8s+M8i3WRIEKDSbXp4omdCMdFxMDdPwb6IJYpMcCrW3yzAG5982RguQljqxE799y9uVLKX+Oj5RNMoiUpxlfzyCKAkaCGuLVMrodQTxAbrRw5jvHzN4VbkSvD91Mjr098TWBp1WCgZPxOj/SfnX43FCo1xeKc6AmLTm3zHPfes3gE6d+XCL4K7s2sl7L8ljEE0PS257pey5t3967zktMFbgOCLq2uSubeGX2R0k3+GNggucAnE2wVpu4BTAlDjWYF8eyp146KhufgN986m/3MEecYXT3mQBTfe6VpGCuyDe1Is5Ha3YjT1WbWwG1Uq+r7h3w9uThRcBmWYx3HS8nuCHNTLUTaTR5pa20EM7VJFCVuRvD4pJvCVvEtuzC6yt1mB8jEdjlLY5eAm5qCGPzSyBSw7hZTQ5lzEQLgts/CTI7V9oGgpPUhvXuupwUxCPS6+3A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 02:14:01 +0000 sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: check_early_ioremap_leak() WARN() loses KERN_WARNING log
>   level

yes, "Low".

> 
> commit c9d9b751ff43478bc7ac322ecb2a5272b5f6429a
> Author: Adrian Huang (Lenovo) <adrianhuang0701@gmail.com>
> 
> mm/early_ioremap: remove unnecessary KERN_WARNING
> 
> This patch removes the KERN_WARNING prefix from the WARN() call in
> check_early_ioremap_leak().
> 
> > diff --git a/mm/early_ioremap.c b/mm/early_ioremap.c
> > index 6215b90dfef3b..70d63b7a0c18b 100644
> > --- a/mm/early_ioremap.c
> > +++ b/mm/early_ioremap.c
> > @@ -99,7 +99,7 @@ static int __init check_early_ioremap_leak(void)
> >  		if (prev_map[i])
> >  			count++;
> >  
> > -	if (WARN(count, KERN_WARNING
> > +	if (WARN(count,
> >  		 "Debug warning: early ioremap leak of %d areas detected.\n"
> >  		 "please boot with early_ioremap_debug and report the dmesg.\n",
> >  		 count))
> 
> [Severity: Low]
> Does removing KERN_WARNING here drop the warning log level on this message?
> 
> WARN() prints its banner with pr_warn(), but passes the caller's format
> string directly to vprintk() via __warn_printk(), __warn(), or
> __warn_printf() without prepending KERN_WARNING.  Without an explicit
> prefix, vprintk_store() falls back to default_message_loglevel.
> 
> On kernels built with CONFIG_MESSAGE_LOGLEVEL_DEFAULT higher than 4, the
> leak message is emitted below warning priority and can be filtered from
> consoles or warning-level log monitors.  If matching unprefixed WARN()
> callers is intentional, the commit message should describe that change.

hp2:/usr/src/mm> git grep "WARN(.*KERN_WARNING" | wc -l
19

There's some fun for someone.

