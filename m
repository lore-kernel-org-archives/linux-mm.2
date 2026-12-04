Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10AEE606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FhQSidL6
Received: by kanga.kvack.org (Postfix)
	id 2772D6B05BD; Thu,  3 Dec 2026 21:29:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 24E176B05BE; Thu,  3 Dec 2026 21:29:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18B036B05BF; Thu,  3 Dec 2026 21:29:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id ED0A46B05BD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:29:36 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 773AEA020D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:29:36 +0000 (UTC)
X-FDA: 85504719552.22.85B83EE
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf07.hostedemail.com (Postfix) with ESMTP id A33D140010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:29:34 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=FhQSidL6;
	spf=pass (imf07.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796351374;
	b=ZHB7gI0y9y02fALvNts7pS9UFYije1phaC2NDHlocJaU3I+osA5uzgFPwcQ/cnenExcPlJ
	isSf479qXQ4ZTsuVabnde2I93zdFsRhe0thGhFlGA9UgHZuXyiKo/URdJdtcGA51kXQbYA
	+sEHkvDgkys8Ti51V1MdDdE2YonD6lI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796351374;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mIvOkr1in5rKZLFVQijvUfqf7AyTXZaEUDOCcmEA3i0=;
	b=ZucoSdHKR2Nx+/zVLUtZZjLq7CEW4ECiKhiPy3hrfDNUHFJlcFRbD1ETcdhtzP9msLUFpH
	cVPr00KP37oo/eQpvTp8C2cMu3kuG4mXNV90CvXKk5CJGxQ3KELqalAq/5Lcvoj/IBwm5P
	NYd4Vf9sROzr6hdDjvntF8Q9k36KcC4=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=FhQSidL6;
	spf=pass (imf07.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=mIvOkr1in5rKZLFVQijvUfqf7AyTXZaEUDOCcmEA3i0=; b=FhQSidL6EeIU/Qr7LkTl0NQ+qe
	LYMbVJnghpmtV7zPvq05M397m5Wiw0XroVOYpOs3ZkL0fp83JHWf9NCWkUMhP/vHcj5UYTrEID6rn
	zAwmTeCP2Edt82vg34Au5kl8UNeg4k9lpkUQgEEEKrdeLvgTFtiK4s35DZByC5wuUF4P0h1dwNI+Y
	0uBlTx0zBH6nFb/bbKsXP8RBje8GSrltaaO1Ec1q34fkl2ZI2J1PK2GunPaHovqSGqyrEVOjzdlXl
	WNK49Z7qDU64wrlYYkFPfqEV3U8p0FpdYH+021kFJbNHFx/Q8kDj+yrcznVyOhqsWfY8fGHhn0xU5
	LenY7msA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJ2v-0000000GQPg-2yjS;
	Fri, 04 Dec 2026 02:29:19 +0000
Date: Thu, 3 Dec 2026 21:29:11 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH 2/3] alloc_tag: do not leak module tag areas when
 removing them fails
Message-ID: <2khpoan5dnmkx4iqlefg6ggyzce5rmw4z4k2adonx33auucawn@utrcbxrp6xbf>
References: <20261204015630.4095988-1-surenb@google.com>
 <20261204015630.4095988-3-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204015630.4095988-3-surenb@google.com>
X-Stat-Signature: ohff9fmmpn373f1m5u3a9ht51g9osfha
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A33D140010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796351374-682025
X-HE-Meta: U2FsdGVkX19XnQVwl/TjGzRkAfky6bl23XwNGcS94mgKgKX/0Qf0+HcKDIuz/deihQo9yKTQG13QLOZzvW/koRHeS3ZzDH3WdipiBUNzftTlDFq4njyQ5fRwtJMErHKPObQBX/ZzccX8XekCfeBt7ZwdF74xi8CKWfNXVXQqzy9eW0H6mK3Trc2uClsrKaDw2L19Di5OAMtRGRQ3z+qfCDHxUV2eLP2w1ljID/uBGOLjZbN/nU+7fQnNaCmd29t5DQk5hXdn8IzZ17x/P0KdAR3x6Qb9og7ra8tM7lyHVnWDKmMVtDp22j1M73QNso7FyaPjjWY+hNRNpmXi9OyMyaf9BtAM0XAHykOtbxnX46v4UHIub/9uLufHAen6qNVyBVpAjZaAEoRn8bLI3tUSlFnGZTepL/zPUlA78aUyoNZJAfHV8fg7raGVqmdFT6eTGD3RnYVH0bz7HA3VeiXo+Cm+7ONwjxR6mHT5hbSSZfh9ZCyGVh7s/CDCYPieSQpILUJ8qalbPAyeQHpgZpqL4fVJpFuXvMUSafQ+56M6Ta/KCkC48qMS+ZTlqSqHqAEOrhzOjXCuwdZg/6gpbZ7qeMGSP4sw/qSYI5qUg6qtUVUBIgsveaok41Cl58lRS+6yRd34flqOnLVl5b/5yDks2ymNsWTemXcmhAV7l6JDhO5f3hoTlFCecDFS3bE+n2DKj18QLJor3HPfyLgtTra+jvILr0ECctAd+IRzvpA7KO/JA0r86fv9xSiY+EOYCqRqSr82L9izLhDXlIUL86kFJa85YVTsvX50QDvN47NeI7+0E+B2Mbx/VzczXw5P3wfniDIuerHwnoHxLr4xV5XZESyPyPxN9ySPd/MEkwtZX9hZ6Hb4utDSgYhbsW8e7rMUZg8Rpqv6r6+Erzg1tC1eOyiGXSemQmITi6yxg44UTmkYDC9+lGO942xab0NyWYpAC/OEf1zrJdlTH8Pe8WM
 9aMahZnQ
 goCj8ZxlcmVA5VC4qsvU98sHFihodik3/rxB3GP8KEdtt/ti2AMrEPxiD0qfkaKTQcc9P9zf3GgkZVRz6/2izQmdCKhyziMjO4rdAgP1BKJ7meVeucvhuidSk7JbTYmzeqxmKdjMHfRKosEEdSfYsKH6b0I7Tr5UaKJLvSgm2GSn6mMMYcmtPfaubYmG//rikd5KMUW3hiK4hhX8yWg7Gf8JIRDfPx89GJBlnG0mzgDWnh3Pn/yqMA7LfZeHVc546gJm20QBMkT6ZzaL0rX5J+7+shESoLBcgjcWwi3uzHH9hH900XwwpQQDAN7TJZO7ev4VNU9mZfVTk+Aq8okVH2HuDHE7hEwOkgJ6NKpLIqO4nZXUFzNB2SDaNXxLSbXanNbjNUP2+OaWg8rlsptNYun4W9/x7reC7ZGo6+gNGIVXqFup5PpOBY5FIEeseZkHM0iQ8X5JwvLqSSSSQ/c/ftq+hv/nuned65fkZbzUX7GFL0OOFtsg7rp4jAzCzUckom8MleZJKY9hZgVPi9ChXcsuUwUvj4HJPGQ9z0S5pWKBHNd1wfSve4/Kxkw8/MsnGWR8B5JrN73DwX2oOl/j7/RFcSF1rH1NlZqIO3sC1YwDKRr2mtPbt9nriXuRnzqcurjPkLJG4+49kP8G1TcAwIPkjsADtULzd0nsrOoxzuC0xd5JMDyMuTRq4ONqbxtYOx1r4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/03 05:56PM, Suren Baghdasaryan wrote:
> release_module_tags() removes the area of a module, and the padding in
> front of it, from mod_area_mt with mas_store(&mas, NULL). Storing NULL can
> merge the range with its neighbours and rebalance the tree, which needs
> new maple tree node allocations (with GFP_NOWAIT) and therefore can fail.
> If the allocation fails, the area stays in the tree and still points to
> the module that is going away. The maple state is left in the error state,
> so mas_prev_range() returns NULL and the padding is not removed either.
> If the allocation fails when the padding is removed, the padding is
> leaked.
> 
> Use mas_erase() to remove the entries. It retries the allocation with the
> tree lock dropped and cannot fail. Dropping the lock is fine because all
> the changes to mod_area_mt are serialized by codetag_lock. Marking the
> area with unloaded_mod replaces the entry in place using mas_store()
> which does not allocate and therefore can't fail.
> 
> Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
> Closes: https://sashiko.dev/#/bug/linux-55c2bd22-02fc-49f6-9ee7-e43117224340
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

This works.. but mas_erase() will drop the spinlock and reacquire it.

If you use mas_store_gfp(&mas, used ? &unloaded_mod : NULL, GFP_KERNEL);
then it will retry the allocation with GFP_KERNEL after a GFP_NOWAIT.

The mas_erase() will use __GFP_NOFAIL, so it should always work.

I'm happy with either way.

Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

> ---
>  mm/alloc_tag.c | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
> index b4e55bbf57f6..7c12053445fe 100644
> --- a/mm/alloc_tag.c
> +++ b/mm/alloc_tag.c
> @@ -1087,10 +1087,20 @@ static void release_module_tags(struct module *mod, bool used)
>  		used = false;
>  	}
>  release_area:
> -	mas_store(&mas, used ? &unloaded_mod : NULL);
> +	/*
> +	 * Replacing the entry in place does not need new maple tree nodes and
> +	 * cannot fail. Removing it might, and mas_store() allocates them with
> +	 * GFP_NOWAIT. A failure would leave the area reserved forever, with a
> +	 * stale module pointer in it. Use mas_erase(), which does not fail.
> +	 */
> +	if (used)
> +		mas_store(&mas, &unloaded_mod);
> +	else
> +		mas_erase(&mas);
> +
>  	val = mas_prev_range(&mas, 0);
>  	if (val == &prepend_mod)
> -		mas_store(&mas, NULL);
> +		mas_erase(&mas);
>  out:
>  	mas_unlock(&mas);
>  }
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

