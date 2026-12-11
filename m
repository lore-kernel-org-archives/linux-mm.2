Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86499606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DS17dogS
Received: by kanga.kvack.org (Postfix)
	id 58C7D6B05B6; Fri, 11 Dec 2026 12:42:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 53D666B05B7; Fri, 11 Dec 2026 12:42:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 47A126B05B8; Fri, 11 Dec 2026 12:42:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 28F276B05B6
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:42:30 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B0056120B0C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:42:29 +0000 (UTC)
X-FDA: 85532421618.27.19C77B7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 19592100008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:42:27 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DS17dogS;
	spf=pass (imf05.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797010948;
	b=vkQiAfxv0Zj8dNf9ymMLoGS0NC+pYpUuMJ6e6I89vYh3G+kUaZS4rTzGqj6SwZkbuJV7/c
	8cEGuINdwF0SAuOaMZiAwKt6ZOKHPlWi3PbZ0abryzjgdgZkBeg75WrgteBihYCDUZh/ge
	seHk2OcvVi9ihwRMQWydC/jDAMGtzVU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797010948;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A1AvzgvoPIL31cHNtwlTQ6GvdITIi4nYGcMtwp9BOKQ=;
	b=mYNHNHoF5YAq72EUt5eiQKJYdNovlXlefN5aKjR9tl5PltgK/Psv6YejdoEEtQeYdACiAU
	pjsN7EvzNvfK4g7XgBv4m8XEjbHs/Q2Z1cBadLRHvzaRmDwEBQPoiLK9cNfy34N7jXQPUT
	NNTPT68UdqpLcmjZw3YVTEZVFzGs4gA=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DS17dogS;
	spf=pass (imf05.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C32941381;
	Fri, 11 Dec 2026 17:42:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D36451F01563;
	Fri, 11 Dec 2026 17:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010947;
	bh=A1AvzgvoPIL31cHNtwlTQ6GvdITIi4nYGcMtwp9BOKQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DS17dogSd34XXXcuff/Gt+tui1ubOMj7qBBNSb3v+yYyJeQ1hgrNCuy+RpaRZ8ZoT
	 ApJSMOiduibK4ygGgSE5Bm8QSOP5t0PArrzcYVhTbIF+vainmAvfyo+6p77FuB0ZAi
	 Xb7KBoYuOF3NBcofacpw+SLosJeh4t9zxFrA4542kTEDX0pblY6NWEC7UXV5vVTGeW
	 wAU6DIsUwStQfYWp5Wj1YvBZs7aC7uG7jrHlokW39O9dHGqsdaRZW2LIxqtzO7ynee
	 ev6fKWfh76Qo/+YfNCS315T4JPbLuX/pbX/hetQofVVRye0BISPYqA5ZVKV7D+rUOr
	 Q0v2aHGNpEsiA==
Date: Fri, 11 Dec 2026 17:42:25 +0000
From: Harry Yoo <harry@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kernel-team@meta.com, Sang-Heon Jeon <ekffu200098@gmail.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Michal Hocko <mhocko@suse.com>, Danilo Krummrich <dakr@kernel.org>, linux-mm@kvack.org
Subject: Re: [PATCH v2] mm/slub: copy only the requested size in kvrealloc()
Message-ID: <axwywTIDfWqBZ7cy@thinkstation>
References: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
 <sashiko-outbox-264122@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-264122@kernel.org>
X-Stat-Signature: ucz38s1eyr5zzr8o8569qapa8jiihkpu
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 19592100008
X-Rspamd-Server: rspam01
X-HE-Tag: 1797010947-414654
X-HE-Meta: U2FsdGVkX1/jALUhQDLUirRjkCFsCEJEvyA+PadAOCAo8qr1rYNUyORtaoI8McdzpqxVTVmQQSE0QostkSTrwTLjgM2LeI0V693V+5A5hzkKNoo6T+RvJP6glhsSJh+fHn/MZ+sacpBY9q577Z/3lmjX75qu9fNpEa/iwfPbpJLLqBqofKvtD8PJZdulXaeJkmeAyUqlfWTwX7enx0cgwzQ9GsUtffIldwzjdcljQkuKgCV1tp1emY4cgKdsS+qhAYhgmClMsotI5VQ/M4LwJ5r2INiRZVMhffoSmQxyk9BjerDwMwqGiW/hi/YXY808hvkX/2hPQ3g7vWMvgZRUygDo8HaUnJQxrUUh3KmPV1hWsredXFPcxSV96tt2tS/Q6A9wkx4u9riMkiyQ57Ebe1aHXtECwiVi/AUecyhO7W/xJIyxqSZ9rkFJ/RHpGzVSEst9nIT4Aw1CXjZDIohScY7GG8Q5SdsMQaedOFgO7ygyc/5lZ+rKafff84UurwwYVF4oKREi6vQlrSZlM3h7rT30gc3G0n6oWBo2uTqjPltJrhljpVVeED8M+uvNzdlBGXJIyG9IWpIKiNkhfuMP2LdsZstrslCRadTSnOCXTQrJ0a4EZg2BsRXwc26R1YeiTw2+c///XEXdkL91WtW4wNj/XBQmpLVAYNXctbBW6ULEiv2dpOWEurooMu6H4jC569NJ2LZI+FCWGHvrSZaChY0FjtjyAcrJV4Yh0ttL4iJj3mavWEvBujc0QyflxVABND28XpfgymFUYxG/IJ4ODsTa/uY1gfTQvIxgHtYpLItF/PJ9wBK0ZnZxAhjWgbEeMjASaLREmansLPGur4cSzCo4k9zuZfFeqMZjInUo8mm2nqlGSFq3Sk8ApD7b4ln12rMLsEmXWSiOrhH8V0MRPdyxlDYPoI/Ey/dioAJRFEWkZua+msZs/OBylZfRImFsjkc+bCOVS1YWWP1MAtt
 Z5SJkPK8
 zNCu/xTp7qPgiLcDpZHHoq9FxDeZ0Zr13cJxY6zbMjoF7IgL2p2X5QwQitymt4/bf0Y5XCuNbBBXaIW8ta8gryKdB1vWnJ6vwr+xnnoK5pRKOnKCYMSstIWWE2JHFVfPT92TAJFxEePAgybUnZEwSyRpW1vn6lflDwJLC77rskpJdJwxiTKsKMR/mABSk+E0Ik+pdiV0RrXt6iH1gGlEJtB69QrLZmo4bCULmifJ2juKEpU5DmJ15mgkuBF00e5JU7UaxSF+HHU7kzpIpnUjt8ItyymbcEGH9e9UNioY9VWAg3GZLpKUXCVyuSZ4TcgGVqD3vGyFmFormIpr0WTQD2CrzE4opRVf3PvrWpUuSJ81Hvv/vZja8Rb3S0dIC61Lgg9bKHJm4Is7OF0yriSDzAKN6mhnTmFm1euK6QrzH9+yI/TDv4jk7gEBLyDSAVjzwh1xRm6cw5fI9NxL2u+TLVPmEpgit2/Jy4Kh3oyx47JAJBiqwxzUKrDMSidGTCRUr7NJ+SU8H5LiGbitwrxGs4mNMYg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 05:28:14PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: kvrealloc_node_align_noprof() drops kasan_check_byte() on
>   fallback path
> --
> 
> commit 2a320e25555f1a5a94d9c8f6e4c6ad16b610d9a8
> Author: Sang-Heon Jeon <ekffu200098@gmail.com>
> 
> mm/slub: copy only the requested size in kvrealloc()
> 
> This commit changes kvrealloc_node_align_noprof() to determine the old
> allocation size with page_size() or get_orig_size() instead of ksize()
> when falling back to __kvmalloc_node_noprof(), so only the originally
> requested bytes are copied.
> 
> > diff --git a/mm/slub.c b/mm/slub.c
> > index d4a5985e8356d..e27a3f00a2951 100644
> > --- a/mm/slub.c
> > +++ b/mm/slub.c
> > @@ -7249,10 +7249,19 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
> >  		if (!n)
> >  			return NULL;
> >  
> > -		if (p) {
> > +		if (!ZERO_OR_NULL_PTR(p)) {
> > +			struct page *page = virt_to_page(p);
> > +			struct slab *slab = virt_to_slab(p);
> > +			size_t old_size;
> > +
> > +			if (!slab)
> > +				old_size = page_size(page);
> > +			else
> > +				old_size = get_orig_size(slab->slab_cache, (void *)p);
> > +
> >  			/* We already know that `p` is not a vmalloc address. */
> >  			kasan_disable_current();
> > -			memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
> > +			memcpy(n, kasan_reset_tag(p), min(size, old_size));
> >  			kasan_enable_current();
> >  
> >  			kfree(p);
> 
> [Severity: Low]
> Does replacing ksize(p) here drop the kasan_check_byte(p) guard on the
> fallback path?

Yes.

> When CONFIG_KASAN is enabled and a freed or invalid pointer p is passed to
> kvrealloc(), __do_krealloc() fails kasan_check_byte(p) and returns NULL.

Yes, krealloc does this and kvrealloc doesn't.

> kvrealloc_node_align_noprof() treats that NULL as an allocation failure
> and falls through to __kvmalloc_node_noprof().

Good point.

> Previously, ksize(p) checked kasan_check_byte(p) before reading page or
> slab metadata and returned 0, so memcpy() copied nothing.  Without it,
> this path reads stale metadata and, under kasan_disable_current() and
> kasan_reset_tag(p), copies freed or reallocated memory into n.

I don't think it's particularly useful to address in this patch as it
requires KASAN and e.g. double free to reach this. And not copying
anything in kvrealloc is not going to be fine anyway.

So I think it's fine.

> Checking kasan_check_byte(p) and returning NULL before falling back to
> __kvmalloc_node_noprof() when !ZERO_OR_NULL_PTR(p) and size is non-zero
> would keep KASAN use-after-free containment aligned with krealloc().

I believe Sang-Heon is looking into follow-up on this.

-- 
Cheers,
Harry / Hyeonggon

