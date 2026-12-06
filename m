Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F184606A322
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 17:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=teVteHrE
Received: by kanga.kvack.org (Postfix)
	id 575436B00EF; Sun,  6 Dec 2026 12:30:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5251A6B05B1; Sun,  6 Dec 2026 12:30:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 461E06B05B2; Sun,  6 Dec 2026 12:30:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 258986B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 12:30:18 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 115851207DD
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:30:16 +0000 (UTC)
X-FDA: 85514246832.11.59188A6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 37E07100012
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:30:14 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=teVteHrE;
	spf=pass (imf14.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796578214;
	b=kNiCkIBymc1nNKPgCC9FbEk9BTJDwb0OPPZZWx3NDjlyF5TGWYrKE+vc5JiUzz39+lL11K
	0qynfXHUjrJzcSzOV24Il8N1awTIdyxyW7H9zP3KqtLdwCPqLogH2WbEZ9QDsaKDnphIaV
	mgLeoNOizLuD9lyKE4oxjDb0iCGLukQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796578214;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OVCBEUgJfyvk6nmoTpO9psOYl6wlUVyp3hNk1dNZKqM=;
	b=8dLbKbURyj4NWyxvVxP834dWf1NS1UIk2aTL/0e+pv7GcYFxoAcss1BuIBikJ7gYURRgow
	jN86O0qfT50sPmzefcJSIrhL6NqR/+YNek+huzwstFtHB+/GHYLTX1gK2P8tow+CTGD8R1
	Tcp1+4qpZ9sTXdraqCCt8D3KwieVhgM=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=teVteHrE;
	spf=pass (imf14.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 002AD41E4B;
	Sun,  6 Dec 2026 17:30:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A3A71F0092B;
	Sun,  6 Dec 2026 17:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796578212;
	bh=OVCBEUgJfyvk6nmoTpO9psOYl6wlUVyp3hNk1dNZKqM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=teVteHrEaJ2tBrFeNlFQQRfQi51mfexa2ltx9TjuOqp+j7gBtsdgibUtxkeAMji00
	 4yBqETZwuLmAYSO/usE6/ZVkrUTyRl2S4x+nH98FFJ0sz9ywsEykgdVMZgvdr1zbiK
	 eEFSkL88+PuJrIFAYDh4VsflTjwGG7wRfNbiIZpo=
Date: Sun, 6 Dec 2026 09:30:11 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Muchun Song <muchun.song@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, Muchun Song <songmuchun@bytedance.com>,
 Oscar Salvador <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, Miaohe
 Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org, Huacai Chen <chenhuacai@kernel.org>
Subject: Re: [PATCH v2 2/3] mm/vmemmap-optimization: track optimization
 state in shared vmemmap pages
Message-Id: <20261206093011.44538dcacf32b99293eb6630@linux-foundation.org>
In-Reply-To: <15E72DA7-F9BB-4A23-BB73-C8E4D799AB43@linux.dev>
References: <20261206081324.8274-1-songmuchun@bytedance.com>
	<20261206081324.8274-3-songmuchun@bytedance.com>
	<sashiko-outbox-252287@kernel.org>
	<15E72DA7-F9BB-4A23-BB73-C8E4D799AB43@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: mt6ufumojirub8jmq5czh9e999tqrxj9
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 37E07100012
X-Rspamd-Server: rspam01
X-HE-Tag: 1796578214-954861
X-HE-Meta: U2FsdGVkX1+VaFXGTfCIWCBU9yHDu7hZL7ORtZiIuw7z/UGzEGSsshh3U1rzWMzumAHpty6XGuiMYkijL2ajbSKH+QcTO81P9isQhcE5lnhoD7eH5kRJ3QcJzL//RJ6nl0eAXRpKXiKMcyq4c+kZvdZt0cu/cuDDIaSA/x0s9Mx2atwCN9U7tVxDSO0TOgLxJFDJjj5eQ/91GkKb9PzgG8oZUFZnbMWXg7ndOR57Tc9WDWVxnEL9dAy9HIVkBqzds/3r7MNFR5W50IM+fVpNpOm+gald2XtCv+GmqAOG/xnf/v2w7ye4RzlSscVQrPdOvqwiTL55CzIt17WuKfhhu38psATyZ/AdH0B0t93xNGxjOwnsYglJu7QocEp9LISJxGUnYNgnpI57hpEyAZgcqS/nC74aYcB1q5G7dpiV3THeEafEbbijoxFFT0CleBX4+ii5rEezeYasauYna8gjsfG+tDxngkuqHZg5+uXyW5az1pr8161Pms+Rj7JF2mPDnO+4/MzyqTFIERmPuoEodtxt9oLl7A010R99CfpM4pLQidCESVA2U9dr5HVOzp7viRXFL+2kWaymQTvKkazbF/kki1/PlNISYrJmRZZqfD7FGFaCRC4o6rcEt2oQKEjvu3irODlpraZpb3DvqgFHT//OUx/LpROuzHAoJpgbg9BPUBJTaJ+BjEpToG71hm5sXFFIPo5oV1IJaUJAsqm5Vg16DxB9RvTMzLyv66R7xkFJdRO3AvITOWziQklr2y31KtczRLrUImmgy4GoCfKBpVemUGmJ8hsmMuVaftRJq4Vr5ALQEWZkdBPOnL5CVpI1B23QjDtInremLgV7CqIPdWm9llsmIAdTXtGOGix4N7IahWiIMtRwXQkC4/bUfmE8y8wLzVwVMLTtzQiTUmKHSmJocIQbVH5SXYxSUVExpkRPYtHap0BfLB4P/qWN0GGtNp0vy7i+3yEdkt8cLFp
 pVXZQguB
 hd9rVaDFzwhQGwv8z/LjU44Znm4f3ySh+CJQJvw7Sobj8/ADeb4gPb/06P7WxlbMyRZBUakM3CCaJyOA//r5ndMVZY6XwJWwxoZ/jo/XCOvGIJ23RKfKUbOwJW4gc6X9UxNxRTJoNIqvjStBb9uUk2bp43XAeyX2+1kIuTiK830KlhI/ikmcHL+ArqAe1WMjYox2foGW/MR6cEwNnBw5VaTXQaJ+l3dC+2BxJhApmj4BNKwweP5MPr57UR3h3/Y2pHX8rzU2M1uH0lLUXemPLTRfUrp4TnfGcBX8GVNmCcpZ2V5XjHhLQfbPqahnzg4nD8eK8UCOqhmFMPzFNd+8d8AulHO4qDaI/DuW5rgMfqa1e2bbnh4vmMhcgfDvvps1vSuZFGyC75HkJ+n9O6EHMsUcCEBvKvAcg7c5DJqkQeaW8iRev5y0MO58A45nOiLNUTujz9dP4OeQvEiV9+WwCQ7lFJKUFxihcLK0dH1d3czbv+0eCTvtU+w64chhltoLY/c6w
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 6 Dec 2026 17:17:09 +0800 Muchun Song <muchun.song@linux.dev> wrote:

> > [Severity: Low]
> > Should PAGEFLAG() be avoided here so folio_test_vmemmap_optimized(),
> > folio_set_vmemmap_optimized(), and folio_clear_vmemmap_optimized() are not
> > exposed?
> 
> I had considered this as well. Initially, I looked for a macro that could define
> only the page helpers, but all the available macros also generate folio helpers,
> so I ended up using PAGEFLAG(). Nevertheless, I agree that PAGEFLAG() should be
> avoided here to prevent the automatically generated folio_* helpers from being
> misused in the future. I will replace it with page-only accessors in the next
> revision.

yup, my testing ended up in the same place: for an optimized folio,
folio_vmemmap_optimized() returned 1 and the generated
folio_test_vmemmap_optimized() returned 0.

Otherwise v2 tested OK here.  HugeTLB boot, mapping, pool growth and
shrink, demotion, vmemmap restoration (also with injected allocation
failures), memory-failure and the deferred free path all passed with
and without the series.

