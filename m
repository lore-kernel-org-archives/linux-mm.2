Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 649BF606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 12:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxluMm6u
Received: by kanga.kvack.org (Postfix)
	id 6DD036B06F3; Fri, 11 Dec 2026 07:23:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68ED76B06F5; Fri, 11 Dec 2026 07:23:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5CB5B6B06F6; Fri, 11 Dec 2026 07:23:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 265FF6B06F3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:23:40 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6DB771609CA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:23:39 +0000 (UTC)
X-FDA: 85531618158.25.2A61048
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id AEAB3140002
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:23:37 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AxluMm6u;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796991817;
	b=1KJvevhxHIKK6DOJZOg+t03XfQZQwd/RYr/O/DM8rgnQTL43EKe7/UCypsnEk0PwqGyNRo
	tGvco4oSnwB0a0zs3HYedlsDiFw2USKusGoc+kjYpBYWa0msGO8Hj4DwlwFWsZF550z5be
	duN/Ab5rW0fTU1w2etxTeL3NNGVqj70=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796991817;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L/P9zPFCekV8n4+oFiTNwprkdOOUd3O7bTuUsz/wuRE=;
	b=xDFv2VtK01Y0Uo+r3ouHVshXtXNgoH1L9CGYdxz76TtqeNRWamb/fXHRcxd7zpNFyc7lY3
	j3hFkN5b4VFJPJMnBPT9Cjt55dtaHLsRQHEBQaChEdq9sesfj4fuuEfqiO5yHfz5jCZ7Dq
	wpDWkRJ7Z8j2RimMVg/3nOrEJckFPbs=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AxluMm6u;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3664360EFB;
	Fri, 11 Dec 2026 12:23:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 765361F0092B;
	Fri, 11 Dec 2026 12:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991816;
	bh=L/P9zPFCekV8n4+oFiTNwprkdOOUd3O7bTuUsz/wuRE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AxluMm6u45Rrsxtpg9OpMqu7Ml/7XI94qVKYMiyu/utX4j2rKfYxYpaNSaJCbn5BT
	 0q6+goMQIA9NysRL05+0mHoHkPTg/o09uHIOrw1iHQHVCd1waWffGprASmOU5AOgmY
	 L8ftj7vuU2+ZObfeb1GLZKHb1wD7Hi2C2pZq0VMvmD85zDf6pt6R5OlQKmKU/R2QBr
	 klf4g9O7hQN/3EsQdDxZZ5QIyLNo4UHDlAkS9/ye5w2wJ80uTqllwT4SaEPaWC31/W
	 vIajUHmdAqieR5FPDx+OXWDBKUCn9RzpzrzX1U37rVI+ncDlaDGNmB36FnbnAx2kR2
	 qK1und3CUTHCg==
Date: Fri, 11 Dec 2026 12:23:34 +0000
From: Harry Yoo <harry@kernel.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Christoph Lameter <cl@gentwo.org>, 
	Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: Re: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
Message-ID: <axvmBRqFQdi6CKmu@minisforum>
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
 <20261201165256.1286791-4-ekffu200098@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201165256.1286791-4-ekffu200098@gmail.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qnapuiyrcbp19pm4cjghze819qk4cy98
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: AEAB3140002
X-HE-Tag: 1796991817-929740
X-HE-Meta: U2FsdGVkX1+lfgnoYRAFiHZilq7pms0L+UIgOWN+sCzQSNRnfyX10oDjO4oWGAfQDsIU9ayJ0kd7VsnYsplLCf1fsylFffgGKmWlSG/bEfFL7AnysFR1FKRxNjJtNkBP4TTrGiPvwO0gLx8wiQBtwoQQJsI4vsrkeQQxeXEi//8E/sw8pCyz3uSWi0QE9YMosy0WaSNjI1I3YtgTxvopMxRmWr/UArbRTPUkn1NE0p1niv6HguITwhByGUrRWwCyEZqecOLpPT57HjcrsEAybv3zmMmkHEFzC/2kLd5lOI9XXHFogx1n+Wed3E+F4qpKZup/ibKc971wQD8mLu9ocbuMTp9j4mjjho3V4AJ28034baSOymgOYi6xnxd4OE0A6JsP9g93/b1EbwJ1koIl7gza0DaqDEvia9q+cWM/8L9ZwGWuAJvnmrvSU6He8hskkuTascGt8BuK2lBuJVfJX9f1WWisqyCHeMnTS7MDOZyjH3WWkqXWmx43mhjg6k7aEJeZHopQ+IPkJwlYi4orzah3xvjbXlJ62PmE4MXiN5P9Xbc5cGSsv7GbVnX8UV9hD3hTZ1eZ9m80Y9N38oxO0X2PbjT9JJY2uvslgdmZA+aYSC33KDMsP+UTJ4D09woRpmc8VFCt5ETF5FipBLQCuqS++hQo/QBGxcKZLxEC5gr4eBEjUGC9l50Au47/YRDqPlPFjIt0yYWPURgP/yMFAhJ6yo413KCT1KDzxFsEVAUvtC8fUwtw6jzR7A2T3X8jEg9lBc3leYCu7ei38cyC+HtVRwL4o792qpf/M3A1spYPO/hlDX8zkqedjW3yJFlGiC+yoAMN+fTyBAfZSGJIFDVD7yK6OvaRH7bcONHfRl4X7Tq3ongL63QUYylSODsRVx8jqQMU5rmzXnia3rmpkaZxXgx6zeycbOFA+U2c9pOFdb7esjrXA7ohnjwIRDqs4iYt7gnCO0pYVVA1uht
 Xmxrzu+U
 8Bp9TXxAGiciPBwx0R82dadq9wGdSb8gSaj1BUfLSlpWqwVEWxbCSKX0Tq3eNHR/0sojWunpFsgA21S0QgqyeMpwl2WunkqWd1Uo+J+UNXmm0zhoBDJqncDQi3Xl5Rw+O8mkD5lg9Lj8oc7rR15dWaI+e9FmLcAcS3PlxzgMAC0zYYDIzILOKsNTyWXJSVcJTPonzAeWEOGNfs7uFheEtjHsZasWKrxFT01fUwRR5nUq0UkWUhjZ5B4zGRcHdQR/WDfUV9QigkLLv0Jrelk6wESjGlC1A7yTlCPoOnoYOG/b6WWtY2kPxcuqqOqFoX6c4dawPuw6tq6+avWQk6H3VLg31ljOIruPV6jNq+g093PWLQip1p1RSYauLFt5sgijSdJsnOU/SRJoJEdah4UFHoKC1s36MtifLVf55e395wieMce/FtrXFJDcagiR+jVUrVqYvx97vssJ9gIpN7RAa7QK9crlJkqUIc2hytwIxvIe4aCs7Ua/nVWSmv1sLc1cPtU0oK7+8hMWwQQ8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 01:52:51AM +0900, Sang-Heon Jeon wrote:
> If SLAB_STORE_USER is enabled, the requested size is tracked and
> kzalloc() zeroes only the requested size.
> 
> But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> the requested size up to ksize(p), which might be non-zero even if
> __GFP_ZERO is set.
> 
> So copy only the requested size instead, like krealloc() already does.

We'd need Cc: stable I think...

But looks like backporting this automatically would cause quite some
pain though :)

> Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> ---

FWIW,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

with some comments below.

>  mm/slub.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index 8e6e900fc39b..9742c2825a06 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -7272,10 +7272,18 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
>  		if (!n)
>  			return NULL;
>  
> -		if (p) {
> +		if (!ZERO_OR_NULL_PTR(p)) {

Ok, this is to skip ZERO_SIZE_PTR as virt_to_slab() doesn't work for it.

> +			struct slab *slab = virt_to_slab(p);

Slab objects and kfence objects will return their slab here.
(and NULL for large kmalloc)

> +			size_t old_size;
> +
> +			if (!slab)
> +				old_size = ksize(p);

so this is for large kmalloc.

Hmm perhaps page_size() (or large_kmalloc_size()) would be better?
(It's hard to think about all the things that ksize() do and we don't
 need that)

so what about amending below:

diff --git a/mm/slub.c b/mm/slub.c
index 947cdc1f6b4f..7f37bb7464e5 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -7305,11 +7305,12 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
 			return NULL;
 
 		if (!ZERO_OR_NULL_PTR(p)) {
-			struct slab *slab = virt_to_slab(p);
+			struct page *page = virt_to_page(p);
+			struct slab *slab = page_slab(page);
 			size_t old_size;
 
 			if (!slab)
-				old_size = ksize(p);
+				old_size = page_size(page);
 			else
 				old_size = get_orig_size(slab->slab_cache, (void *)p);
 

> +			else
> +				old_size = get_orig_size(slab->slab_cache, (void *)p);

Slab and kfence objects will return orig_size here.
(My previous comment was wrong, get_orig_size() handles kfence objects)

> +
>  			/* We already know that `p` is not a vmalloc address. */
>  			kasan_disable_current();
> -			memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
> +			memcpy(n, kasan_reset_tag(p), min(size, old_size));
>  			kasan_enable_current();
>  
>  			kfree(p);
> -- 

-- 
Cheers,
Harry / Hyeonggon

