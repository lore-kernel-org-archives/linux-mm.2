Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF55A606A687
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 13:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpIVWN5l
Received: by kanga.kvack.org (Postfix)
	id BDA136B05CA; Mon,  7 Dec 2026 08:42:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB0FE6B05CB; Mon,  7 Dec 2026 08:42:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AEDFA6B05CC; Mon,  7 Dec 2026 08:42:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 906716B05CA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:42:09 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 359D1A868D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:42:09 +0000 (UTC)
X-FDA: 85517300778.19.36E9C51
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 9583DC0017
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:42:07 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WpIVWN5l;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796650927;
	b=RzU72qYoe/SklfJ6cvKeNW9dJpTV3HswqsFaTxMWee/o7oKeL4Qe5oirCUdITU54aFt+yC
	xUeGZWuABRA6X6c5uZdCQn0jgQEOa3CrsZRnc8+LXJIKNG60Ltqpk5WzuDDIfBom91mN3r
	NJqALvELrOuTgIOFxliJPrAlBNLhc2Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796650927;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=abVnnc8x0R33L8i9T4GQnPfM28H00Rk7wD7/AB++dwQ=;
	b=QXIvp+VJfrCXH6kvViSD/Vpe9mrmlGxB3H7bPufAWm+LAuENPmJvxl/uKAqGc188YdcNR3
	FmGiGViMcAniU0LRF3MwoPPQHkeNANA2AHidz2/WmP71MwRW/+BjLYEDcOh9HpQNoJnSll
	Afu7pN/pKpk0YLYBPjoyl/QY3UcP7bY=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WpIVWN5l;
	spf=pass (imf10.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B956B409B2;
	Mon,  7 Dec 2026 13:42:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259901F00A07;
	Mon,  7 Dec 2026 13:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650926;
	bh=abVnnc8x0R33L8i9T4GQnPfM28H00Rk7wD7/AB++dwQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WpIVWN5lBmaxgHuSwjGDck2gikqQJ8X19MkqigF3533trAz8DEndIHMxF8C2DH2QR
	 VY2MaCezSqChxFTm0HNBQUEmUuRjmTCtKsUZYVfXxsXRJW6TWRpc7MGmPLAhOngrUN
	 Rg5iD+8vdl2SqboHSDBi7iTTSjYIIcD5+Xg5oixyuY0ZH35EQp3qqonNQvEblIbKYX
	 7WU5++XVK11brStJfViGXb0QtiJKHcfAy3GiLJTNFSzeIsONRoPcnhoW8/EwGhn1nI
	 +dFP+12Mq2/364Pjn2YqOFMz4Z96PFX8nJtpsJEYNYJbNyxSLW5K1YUw2J4PKcdppf
	 dMnQWs/HEU02w==
Date: Mon, 7 Dec 2026 13:41:59 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Hang Zhengyang <hang.zhengyang1010@gmail.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, 
	Jann Horn <jannh@google.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kefeng Wang <wangkefeng.wang@huawei.com>, Usama Arif <usama.arif@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/mincore: check each page's own swap slot in a large
 shmem entry
Message-ID: <axa3WDXLyaHJEngw@gremlin>
References: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>
 <20261206202147.45452ba4fe03ab0cd5464718@linux-foundation.org>
 <axa2X6pE4bNgAqWk@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axa2X6pE4bNgAqWk@gremlin>
X-Stat-Signature: 3qcdcksirghrcr5so6ty34rjjky1hhgi
X-Rspam-User:
X-Rspamd-Queue-Id: 9583DC0017
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796650927-815869
X-HE-Meta: U2FsdGVkX1/5dWI9F1dTwvEM5DcYoo0M2S73PEsHfU+txxvKtkaoVI4ne/hf0U3fWxVLKp37N6ZqPvpi1wKjiNLwwq0d1OfTDWZosL5VtLnzQw15Mn6wyGMrkYk8ctBiF7XQ3kIA/U5PdTx/YvMe5vDlvYnYiZPgRR41dmEkUnjEZ3NEzJO4c/7HEU8gvA+10gBeK4TzbQ9rAIp14rj7V77TKQJTdLNWIwuSe9/BYmtwWPCjs7hTB5TG6/myCgUQ25XELJ0JnOgxFd1K+GxvqHd1AeDROJo7XRKuVNj4b3GaOCdcQMSVumKMFExA7GmQouP4Vx2B756Gp+Z3yTsG2oJDOkzZ3ewajk9gJwyqHvyGbIji9Az/jgnBMKVnLQDTVRilaX4s0KV6nRXT2KRzGR7IdFrADPHRJHxZ9q4bh+5QteLXpj59MPdlqVwPp3Lk4SaEm/JAupE8u7Ux2WApi+uCACGJpsLQJ/T3Hz+/4J4zHpmsnGAesnsAZPbocthQQ5dFJ7UzdOOTEtbt5ghXxw8CG0Ak0res3eaXNaHViTfFZTvcInhPi3Q5RKK1FEGIdROcx3R43g97fNmfzWGdwpel2zaNnPtkIYe9tCefuUyg2CH/phiX2re78aml/iFC3NSTZiRsGw9xFZnDfd6YK4+CeSI9oQSqQ+nK1q0tUEA5qsgZEOnfqp2hSlJ5KpGEzjAgzqgKH5NE8eMDTQ1QI2OmJsU0DzYilEztCaCYK4Vk9Bdkj0IACErmtqrE0pE1TgvuGF5axQO7iK/q9t00BFIG6YacsiCuLb1xGRjr8KjS4yMf7JygyfnUdIPKS4Gc5aUtZ/26TAmPr31rRTbw8ZygwSUtiKhq9qPwcfEdJ3JFO8BTp2rWbhB7Ukm1cMunn2OQyTEtlRSyE+UChAyWQcU2OOwMPAAfSU9IFcgMNSmx4wUAKgLhJM6td0vBDsrntqtSXuVgKzIBtgFqN+9
 00MjapPo
 6yRVBSSARMoSDZunHUr7SXETFdePSuK4jNeGXZnODkGH5yY75sEWdZIyf1lDSNzfA9Xnv8byKZBaS4vEI6Z6rtMt7l3GjAuPafsvghW3bDH7snbfUixn1Yblfg8q2bCy6+8eoIbL4LlntzgKjnk4jik2unS7jKWI12kmgroC2pT30S/5N2ai87oZ+cuZrjNcDi3J8UXSrelgh5itpaBD/E13vdTRnGRffPQP5GZKIQTXuUqvO93KCJqP1UC3AdVDll87EfIS4n2vpPP4lkcwmcWABnkK8tHkSHD7anD85Axy9Nq9LLR0ZlGYK60HrWYQfz8MorWLvxEKPHAwAVbvaVDwnan42gNXAmtkfnoiEUtxchOVqyFvc7Ggdzk8p/4IbSoUWDMoC2JvjlY5964UXvVX9B2n68KPcqx/ePnYZm5hB0gTFKhU5KtZzsoqAaYW/oEMSAI46pybcY++kwGXdVwI/PHdmJgytZA+TFYOcF3g1mhcnLKu8MFfPyaSMIDXN4Eu23GlhCk8yJJOWVkg0yTF/azxkFVxje2amzGlFQVfi4t/8m2Cwouq+0w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 01:37:24PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Sun, Dec 06, 2026 at 08:21:47PM -0800, Andrew Morton wrote:
> > Your fix lgtm, thanks.  I prepared and tested a 4-patch series:
> >
> > 1: add selftesting for 2
> > 2: add selftesting for 4
> > 3: your fix
> > 4: fix MADV_WILLNEED
> >
> > I like the selftest to precede the fix to make the fix more easily
> > demonstrable.  This does create a tiny bisection hole but nobody will
> > care.
> >
> > The MADV_WILLNEED fix is somewhat partial - it brings in the memory as
> > order-0 folios, which is current behavior.  A later optimization could
> > make MADV_WILLNEED use larger folios.
> >
> > I'll send those out now - please review.
>
> I don't see anything? :P I guess got delayed?

Actually could you hold off on that.

The submitter has flooded the mailing list across multiple subsystems, and I
don't want somebody who does that doing backports for something I (it turns out
:P) maintain.

I'll take over the fix.

--
Cheers, Lorenzo

