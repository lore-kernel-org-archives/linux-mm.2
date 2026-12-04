Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36506606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 14:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARmY7CDZ
Received: by kanga.kvack.org (Postfix)
	id 3C9CC6B05B3; Fri,  4 Dec 2026 09:15:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 37AF96B05B2; Fri,  4 Dec 2026 09:15:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C0C06B05B3; Fri,  4 Dec 2026 09:15:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0287B6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:15:43 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 48E6A1C3C24
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:15:43 +0000 (UTC)
X-FDA: 85506498966.02.9E90FFC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 9265C16001D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:15:41 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ARmY7CDZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796393741;
	b=QUjFISe4IgcjMY97aEmQV4f8/Wpm0nN9szwW1771b2mtX+SNtK6Z3gp1urTL3+em27Cnrk
	AqcUeMA9gVPgdLqza5I58sZY3l+LXj1P7C+aoLn5fjHwgthaj7b8jjLiYaQC75vmC0b61X
	1cdO853L4G78FTsNAoG0jfHODljEyYs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796393741;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gtHBviXIVljwJPO7NYi6Qr45TFKvfw4RO//epcUPOv8=;
	b=kvGHmdfwaYurpB3pYZs/BcD16a2ndtXHwu4Zy6k2xZxaZD4W+tvL16vm3ZfdlgP47qL7C+
	f+0dcFivsqwa7HTWqUD3yHf0KO/r9zg26i3H7t9ZKiyaD0pzd7A4HNmxGUh26sch5Iw6P+
	xubPTfR4rtC7YnsJwmCG+O0rFVjXdeE=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ARmY7CDZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5BD2462F75;
	Fri,  4 Dec 2026 14:15:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CA3F1F000C2;
	Fri,  4 Dec 2026 14:15:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393740;
	bh=gtHBviXIVljwJPO7NYi6Qr45TFKvfw4RO//epcUPOv8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ARmY7CDZjBuIPEbj1iwsqtRnI0WZUG8M1SL72nO2glTXgzcFkuELX53xNog1qhoq9
	 wdg0Fa145HKbYegm4RRucZf43rJsgxxUfhgP9dCFMd3IEvVFOAb3nzLTX0tsTnKDrC
	 aHQWP6bih4DrA0KUNPG1lRA1Jm650buQcc6B2bYOwpvh4hstSl+akI5mhT7Bhl4G55
	 KBOy0feqrt84+I847qy1eef0IH6A7yP607+Zj33fNG/+MjdWXhzzqnsFImnmJ+MXK+
	 9aIhgFM3paHMzxB9fbRaPujoZyU8Eb2Olc4bIPDT9FvePqJFoXPSeIgxwnTwIV5Yts
	 X+w2352Idpewg==
Date: Fri, 4 Dec 2026 14:15:38 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, akpm@linux-foundation.org, cl@gentwo.org, 
	rientjes@google.com, roman.gushchin@linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] slub: avoid duplicate trace_kmalloc() in
 __do_kmalloc_node()
Message-ID: <axK_39yW14OtEADn@thinkstation>
References: <20261204042323.94164-1-hao.li@linux.dev>
 <61f7fd6c-1799-4bac-9a56-40197bacd376@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <61f7fd6c-1799-4bac-9a56-40197bacd376@kernel.org>
X-Stat-Signature: phnt8iickwem3fkpd5wqj9fjepog8aod
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9265C16001D
X-HE-Tag: 1796393741-759357
X-HE-Meta: U2FsdGVkX1+BxdXetPMfSqLBAZ1kJl+r/WL0wMmLUHJmoRJ+nSmA8At+rn+NJVAPKEdZG1oSterfAgmJrtMZGPfoEF35J20K0wck7wvvNolPskOHYIPVSCi7Tj/DR9T2d91ej9/JhNvVXI/Oy4KsCf8FCPjppfRIayyBxBHMrQ3GAsa3+6ISsFr4r2JsgJ+QpLTok5Q/+KzRfEeMt26zBkEixN3uvF25flWE5HuOQ+nuGYy3DsLsjRhJxYtSgmm+AxVkeMWR7o6815CKEo3nWPfF13SCHENZv0eniIurvi18fUo9+MXBSpqK2JAZAlCLbZQch1VK/whc9AZWQSRI1PMBrNVAzTAK33GSMiNa/L0bKd5rjgRu3xvixyz+/k3tchTTO9YtKGjBD2Vayklb3GQuCrn3Ck6gDRLb5xib1mvQiCMYj1uHq2UygrBbobHH3QqJ3fgExN3Za4GToc91PeMxksx80V4NAHLNvPKDEko6pCOUJWBsPAe89EmpC31d5DjJiZYPkrWjwRaqwsX3m3+k6mR9LyRtA7uc5xmyH7l2h3dvUh+0Fy3UreOpBbzk0Wzy2bZGd6F7M82W8RozwprhFS/g5kKAVFWtfQ7OCQ+ESs5acRx+/sEJC4BUrEe8zjWJFq+ikDfWu/gq1wUcJfFKFAq2U3uzLgEjXyk7FNLVbx/9zWznpr1TvJk0aUfM6z08AXY1DtO+KTiEQzb5byZhzOeL03NZvyZjij7FC16EJuPjz61kTlftsykR2XiFkNuxnsQAbF2lmwTcOl5/U/LdYUSZgkYj/FHkoxxC4nRmdOXx8yyW+xrGxS8qIIGwKRAJrbPMiQ2kRDWy7+EXI2YgyINkaES06mM0wXr9nPKxXlx8UOvHAS0z6p0qLmI7aKGvXPaoJDdUaWWeb3xBBINTIgC6Qzx+o8a0vZrtRfiqvDQ+L1z0jVXd9gopzt9kI3AZOViyEXPhqLaEEA0
 reqrYWJa
 n/ecfszBgBtQJmtBd1p0whwdnCGAJ/2UjCEem3Uk0oztIi+YiKq3uBNwR5S3ODa2Zui7mGnvCcflK5vW5L61aXokPuQi817a5xJaR31hH3fO8WXQOo+cnU7Hqlluk/N7uRRhFWw7oWHwyB8T6XukYdj/8twO7MpEF33R5jQthLpEidiNTzsRPmGjdrWViCsAj2BlGCzBQFaXyHUyNOJHZIqj9ke7bCqyMUwpPeAnQatDyKBj49ZhxVSJxzotO4lTsgm/RHt7S8GriXMxwGkoHriXsytLCmU802+Q5j6MpwZtGVd6dqh7uOkyQl1Vp9c2n6r8w3JJTuLjEY02HyaCGmeDKD+ynEXtQXZ0gQuTpua60jC0Njjf5H1OF8ROInjCMKgpeYsaU92TVKATjx7aKsV1r9Hd6L/7PAc+0J85uZaTyjQrGDofIFhHc1faRM3KLErKPnTw/7fSA40O49FHV7pEp318p9dkjJTfRfU/qd7C3VVNTfdxXFeFqrCmcBQX7cfCap2sIxsNNJ/LK09mQwUtSaNf8NejrMMYwWA/NFW75gN7vUMcFGiqhxSMbQzjRtsARU5hnUkzRFUI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for catching and fixing this Hao!

On Fri, Dec 04, 2026 at 10:39:38AM +0100, Vlastimil Babka (SUSE) wrote:
> On 12/4/26 05:18, Hao Li wrote:
> > The call path __do_kmalloc_node() -> __kmalloc_large_node_noprof()
> > results in duplicate trace_kmalloc() calls.
> > 
> > Since __kmalloc_large_node_noprof() is a thin wrapper around
> > ___kmalloc_large_node(), call ___kmalloc_large_node() directly instead.
> > This skips the trace_kmalloc() in __kmalloc_large_node_noprof() and
> > eliminates the duplication.
> > 
> > Fixes: a0a44d9175b3 ("mm, slab: don't wrap internal functions with alloc_hooks()")

I'd add Cc: stable as the patch is simple and it'll look like a memory
leak on some tools as allocation is counted twice and free is counted
only once.

> Closes: https://sashiko.dev/#/bug/linux-a862b54f-88e8-4e5f-b187-67f23315c7ca
>
> I know you found the problem independently before that bug was assigned to
> us, so just to complete the metadata.

I'll add it as I apply it, thanks.

-- 
Cheers,
Harry / Hyeonggon

