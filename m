Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3815B606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QCUZ3iYE
Received: by kanga.kvack.org (Postfix)
	id 63A436B05BC; Thu,  3 Dec 2026 21:07:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5EB2A6B05BD; Thu,  3 Dec 2026 21:07:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 501DD6B05BE; Thu,  3 Dec 2026 21:07:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E7DD56B05BC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:07:06 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 724DCC0257
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:07:06 +0000 (UTC)
X-FDA: 85504662852.05.4B2730F
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf09.hostedemail.com (Postfix) with ESMTP id 093CF140003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:07:02 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=QCUZ3iYE;
	spf=pass (imf09.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796350024;
	b=rX/4Xry4jwrWJtynxe6vSKoeFBi9Z2RQU5YFDL+Aqh7r1Cs2kuUj6+uq8l6BOzbf7j5qTn
	Cf6aMdp0VSlEZEcWvW0MHw0+l+52WqOLC2YTUBXi/QaFrQRrb98gmERfHEs9kBC5Kln5zb
	ZeSR37FmkfVjCNqYWEuca6C3Hu/cgxc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796350024;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hXPDjgLRqwC4Ei+sEtwqldFboTxIRukWuN3p2LdH6Dk=;
	b=tP3i9pZ/yVsWZppVcBNPjd6e7xGXJKZzzuV36G37IsPncIUv2BDe1botBDzCRWZqrM8wlK
	FGDMd4YpcFE2VJXp8Db3oaGSaz3QcOlydxNH6ZziRdnvFSoALDMKZt8w1RF72HyS6xei3U
	LJRHK6nqh2d9X9BS4ad2MCOIgyTy9zc=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=QCUZ3iYE;
	spf=pass (imf09.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=hXPDjgLRqwC4Ei+sEtwqldFboTxIRukWuN3p2LdH6Dk=; b=QCUZ3iYEv+f5usvYQyweoEHMK0
	uTUWnBFs3J6+61upnYaw7/ukNY4jK8TZJ9edmKxjxEH7HtUUMvOE7jiVo1Z7ZWSGnshH2iJYQTk72
	fP94wrAjPkcbGeImqra+vDnyz6pSmfBVLwhsB2YkILHjiJNvNPYENpH3eLXLnstJCyd8PdEtGUQQK
	xaqNdPz15gVI0141AwRbuwqz0L+d1jemYMwRjRbkcWz3Z0aPpbOumB+raT63b0RW0c5/T2GWN/Ib8
	UijkJcVz7JkzhWfHw3HOa6cNuHWf5l5Ad5epEextmAbTAHVaxPrm7yKz0rOa3SMc6qbdjKahqKvmu
	84nbd0bw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIhO-0000000GOYq-1VHc;
	Fri, 04 Dec 2026 02:06:58 +0000
Date: Thu, 3 Dec 2026 21:06:53 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH 1/3] alloc_tag: preserve the error when reserving a
 module tag area fails
Message-ID: <ntgn3m2h2t2m5o53axphkp37zyyliirk5uonie2b7ucl3bu6ea@k2dr65plr2oq>
References: <20261204015630.4095988-1-surenb@google.com>
 <20261204015630.4095988-2-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204015630.4095988-2-surenb@google.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 093CF140003
X-Rspam-User:
X-Stat-Signature: dh9pbh8niitgua8bk688aneuefpfzhoe
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796350022-631825
X-HE-Meta: U2FsdGVkX19DmrPIE4/f0T7qdOoXc/+exF4MA+yDLVFUyoAdMRQ2MHB5WWcDJoG4lTF19Vy+3VVtLHY5KS+rxxnboHAmI0hyGlbG2qd+byqmUNDUhuMUJ9mYjT7ycS9F0V2ixaJt4yyu8WpmfrhZAQpENcZZBycqtsIJCr0qrjc9hHbFfiM9ymbmD/Jljq1ziq3Zt9Cr1iPNqOg59tBXZm8OFvjShuyYi+Ce8HR49F46s3Xzbet2JHlmwo8YsMQEGFxBITpeFXjFuUjkUxJ++MTLSTiXFTef3r72XntUdwq41HnOR68TndUx7/V42TpVnLLIvZ6eEg7Cbp3oCbmJhhySjAZ+9IkZs0Sp0eUIiw3wxMAP0DcaDaCutgn0te7yFR5o5FaWLvDgMIliEs6LM/8gPaDsDa3N5wpJtug0l/WDjY5Y9s3RGOD4YHbdtbxG761ucotMGPbB50HAsdFfH8QAGMBdZEHgeHzSQrhaGGcL7YYqBu0S+OfyBST8p07L85B+vN/8XwGD1OwejP5R8AZmdg8hBC7xl/p7TShACfe0ga+DRvLGWoqU1KY/hsFpftnj7I/PzpSRaRmjsvKflXFlrm7Uahst/tq1oy7f3buRr717Li+kQdxq9v1oKDyOK7U6X3MquuulAgKRKsxInDqGkRWn3Bg37la5EgtR6QQTdHx1/W4uFbjvhskF0USEwWpl4BzgE8lN4OIqEvQfjr5D5T28EmzWr+pFzrFjMmVeno1Wt0VxSvTqDrNIENY8pOTuJpZ0hv5gm7NaoIVUqdBPajNpBH7Mz/xafR6BoWbc5yTGKFiQNDd6DpYPObkAoKv5oDiLbHyDdwam+xk4ghCaRgIxrh9sLZWjRuIj6Qe6/75/32wTgxJd4OQndIEE46elA5NoC3psbOE5MiOE9DT/4oDZEHfrLIZxzeREF0L48WgNvgJ5LQ+hivHsCMEhgX+1H8NU8Fm+LtrtyyS
 qsCqf9m+
 o55dDsbKQ7yDSczcjMrc4CxN1olGmdMulJnomwF1FZYORMxh7ojfqdXBTVoQlqujAXPsmpYOWWObW+J8vcnkXHfJ3SNxcZjCPhpCAWPPU8fkPErYwhPpudsXD5LPe5Y0rKGcUiNpU6WFpXwY3wzR/PCQshCjW62iD0KNJwzhrO+ylBkITxi692Yn+SDMsx7LHJUfuew8Eg9du0xX9E0PbL8n9rkk6BZUpsXLFk8o0F3HPpUfaboYRJBZAHEBG+WRhSKP7H/RrRZeT8vRCTK4uoRTHwXflRNRfs0xuUSbS4bhVaMWcclwjE4/akAtse18FwbfbBWVatXd9kj/gDias8fouURn32KuVJaTCQmkaqq/cgz+uc9t7sKnQk/KiaoYCWpPcidK27auLJ6YXnGaRayEJbR8ehlnjGaoeYQFZ07Q/HCrHt3Q10UZEMcNtNItCKKs3tY4l64ldLqCiF7Jhiz7E1zhT6HDs1dZ4Y6MqAlO61Jtqpl5GYCWp/CLkN5cskw2N5qZjxGUP6eR4UeCgBjI2/Bg342V8WiHf/fb/E9/Do3JeY9G88IFaqjmrulAeOHJY8MIQB4+mJpREiGiYBHID4cpWD+A9xBCW4IsBA9yd36Xvl80LCyKUakXx5tHMHJGgaqPd7CK1xNGuBEfx71Kx4s83izQhB4yq0glrVBg1Br2ZekOyFkNCQGNOCU0XMOlv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/03 05:56PM, Suren Baghdasaryan wrote:
> When storing the module area fails after the padding in front of it was
> stored, reserve_module_tags() removes the padding with mas_erase() and
> only then reads the error from the maple state. mas_erase() walks the
> tree and overrides the error stored in mas.node, therefore the correct
> error code gets cleared and later treated as area reservation success.
> This leaves the same memory area available for allocation to subsequent
> modules, causing silent memory corruption of allocation tags.
> 
> Store the error before removing the padding.
> 
> Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
> Closes: https://sashiko.dev/#/bug/linux-64e7eab3-9791-43b6-a55e-fc05f931983c
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

> ---
>  mm/alloc_tag.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
> index 18bec85b6220..b4e55bbf57f6 100644
> --- a/mm/alloc_tag.c
> +++ b/mm/alloc_tag.c
> @@ -1010,9 +1010,10 @@ static void *reserve_module_tags(struct module *mod, unsigned long size,
>  		mas.last = offset + size - 1;
>  		mas_store(&mas, mod);
>  		if (mas_is_err(&mas)) {
> +			/* mas_erase() resets the error in the maple state */
> +			ret = ERR_PTR(xa_err(mas.node));
>  			mas.index = pad_start;
>  			mas_erase(&mas);
> -			ret = ERR_PTR(xa_err(mas.node));
>  		}
>  	} else {
>  		mas.last = offset + size - 1;
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
> 

