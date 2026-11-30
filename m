Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63243606A330
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 12:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Dh3ajVOb
Received: by kanga.kvack.org (Postfix)
	id 5B8456B05B0; Mon, 30 Nov 2026 07:04:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58FCC6B05B1; Mon, 30 Nov 2026 07:04:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 47F2B6B05B2; Mon, 30 Nov 2026 07:04:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 26A746B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:04:15 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A43F740A26
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:04:14 +0000 (UTC)
X-FDA: 85491652428.07.70FF217
Received: from mta0.migadu.com (out-3.mta0.migadu.com [91.218.175.3])
	by imf16.hostedemail.com (Postfix) with ESMTP id 9D1F2180017
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:04:10 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Dh3ajVOb;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.3 as permitted sender) smtp.mailfrom=hao.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796040253;
	b=2MUPz79tCKybOo/+Kz3vSDgpaIpE2lwDzX2hX3szBJsCQBi17jaAI10pmiemXHJz4cWU2g
	Ek6ytzVw2FLh8eXZEKehOcQ6KLY4NXd7AioySW0AOpeBh844FBvccVvmT8CgI6MA9U97+N
	+B24tCQyCd8F+Vge/ll+L+hsSsRXodc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796040253;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1op+hQTq9CCm6PnSc8fZyq/0A0yvbWqkc/2uDInu3GM=;
	b=SWrUagI505nUynmzSBliOdSqTZjjZH+ZREi7Dcc95ZIm+Fz51QzQ8rAQN3qXjE6VgbIcxt
	kfVQWXLSKYDStI2MeKF9/4qUqYICZvR41BJAP2TmbdPVAr+Xf/VjFT6VBn4rS7FJW+DJYG
	dAcGNprSEqsiC2+5a12pGa+sSl1BhAw=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Dh3ajVOb;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of hao.li@linux.dev designates 91.218.175.3 as permitted sender) smtp.mailfrom=hao.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=QKL1ICgAofQbVeysANafnUnctPpVlCRJy+Nu7rlhkOw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796040248; v=1; x=1796645048;
 b=Dh3ajVObxbv0zUOKqGfy7VgZNtie0Jq3JbHAHCN4q7DVrjjSo84cJdc3WbLDEbpKBAX6zd/a
 Os4EkG+POIrjrkqREHjwrd7bTi/sScI3jXE3jlPaRAzugY70pXZpHQl1Ilj62NuJpoJZ0MTa0Pj
 CiWCFXTH6g1rOPEF/gL7iFbY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ad41fe9010971c73;
	Mon, 30 Nov 2026 12:04:08 +0000
X-Mizu-Trace-ID: ad41fe9010971c73
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 12:03:56 +0000
From: Hao Li <hao.li@linux.dev>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, Chris Down <chris@chrisdown.name>, 
	Kees Cook <kees@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] mm/slab: add own entry points for
 kmem_buckets_alloc() family
Message-ID: <aw1ciiXYI06gegvd@fedora>
References: <20261124-kmalloc-entry-rework-v1-0-37b1631a67b5@kernel.org>
 <20261124-kmalloc-entry-rework-v1-2-37b1631a67b5@kernel.org>
 <awzs9-yvJGGPHQwO@fedora>
 <ed04e064-2f64-4b5f-a69b-0edd699838f1@kernel.org>
 <6f13cfd3-29a5-473e-af36-8f7b8ea635f3@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6f13cfd3-29a5-473e-af36-8f7b8ea635f3@kernel.org>
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 9D1F2180017
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 9s5fgh5ecuh9oj65uuuskkjbqpoegqcp
X-HE-Tag: 1796040250-55286
X-HE-Meta: U2FsdGVkX18n/cPxvovq5J1P+TpS0J6tAKJAWSZaYjQ+Pj50u3PFMGYS26vuvClh1HiJVjo8k97rpQqvc9MAgqiLSDuKfDJOCBL9aPQAHbyB19KSCVfYweV07qOmp6AMlKOX4AwhxRu3bzg/1CDlw0fTKMEvvYfV5lN5TsBwHdBPyCEVXJzP0FfGYk51sJy/AeEJ6Ez93Y95WMRt668rELKezz8INYopefP6N0aZJJ1cCZPCGe0iXse4Vz7e772l+msVrFHBxpFA5fnJ5UohTl+9e34YVBmEst133yQX/WVdmqyzMRR+wAkGtscJHtfnBhKVQGrNLMVf6mc5HwY6AmCjnWOMyvc0dimB7GqadCXhS+kGOtYmmv48qj3qgMttr6AhjTI045HANn+PQRwZPUG12UamDOx4M9ojZR3AUWY5KZG3BHAEAA9ineHtBDtehzXEtf/W7F09815LkcKoLwKtrJG+PZcNPzuOIDi5ukf86TygS7oUpGDiZvjH2SvPcoFcXAUBWZjOW0EJNSu7J6rW5d+XHPfX769dSoopjCyzK8noZ4D8mG9bNWoKo5t8lVkFAu9U3AmvzBQ6s1Lqb4x9unXFlZmB5pYq1LVw35e3Jvg3lnU+KbyzJ2KCOrYbZtfZAPMcsrvzl6IwCwwabUWhB7p/o89fTjXXNZHaYBJPS/g5PtzGcKiU4QcIpVlpZYl7jpVQ4KSmsuFjtzhMVEUjFypTcnzMIbsVr2jkbUtmdnw7vJ988ZMhOzdMsjYGrOSHGncrncJzA0CX1Gnu0BFe2S2XlCM2tVTDf7CbvRGnD80WHZxtFgIA6JwAFOidJMznyyrIKTGS47JjR9wGMgVckkTg11ycjRswGUY9KrTsqvZ8ccg9LpEmTOKb7PgyG3UjE40P+AIBMB1/pSbFR5KBr2mHfIoOgD/w2yptxy7w25JoNnP6VBPzjbHLNAacxCAxkK9VwfLTDh7tL3i
 YAZE9oil
 Adfrx/zhX7m0FTnIbv1M1SeAcexIoquPL3VhMu2SXbUXUqwFWlZzoGUr7a3nVceseN1HoIl99SR12wK6DmLGXHAIWRjqejZmLUxB3CZIk/d25vvQ0eh2wSUxGtzKCxU1BbN7YsAQIUmn9vLgCQP1NpQteteC5KEijM97QrmdG+8Ik7T9DP+nfIQzELqjIbpdm4WCzSoZPcfdYeal7T9kAdcxPM+405we0zPHEkvhpGi+5M88sobPkoBddqhOprFQ0E6F9SKjpoNAYr8Z3jjq6WafmAvsvultoIXA7fhhFqXAN+np2SqWhq3JfgQ5Yt9GFo2SsK2HTvWC3gPHrj2Ml3S6Yv+PLf9jmQDmn/mOOyfa9QT2S8thrlo2rbu5kwwsujSa8IaiUYPC7Okl1fYFWdYLt/8fMDgpN3iPbTJiNTHSDhkQigj+Bho5TlbqU4aJKa+6XsSr015yEMn8zCxDCVCTSlDsULRjTljQH/81VbgSb57iKPx4fcBJHV6bx9dlXPGgypUlr+oEA2aNxTOH7OA1PAA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:38:03AM +0100, Vlastimil Babka (SUSE) wrote:
> On 11/30/26 09:31, Vlastimil Babka (SUSE) wrote:
> > On 11/30/26 04:34, Hao Li wrote:
> >> On Tue, Nov 24, 2026 at 05:30:03PM +0100, Vlastimil Babka (SUSE) wrote:
> >>>  
> >>> +void *__kmem_buckets_valloc_noprof(kmem_buckets *b, size_t size,
> >>> +		unsigned long align, gfp_t flags, int node)
> >>> +{
> >>> +	void *ret;
> >>> +	const struct slab_alloc_context ac = {
> >>> +		.caller_addr = _RET_IP_,
> >>> +		.orig_size = size,
> >>> +		.alloc_flags = SLAB_ALLOC_DEFAULT,
> >>> +	};
> >>> +
> >>> +	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
> >>> +		b = NULL;
> >>> +
> >>> +	/*
> >>> +	 * It doesn't really make sense to fallback to vmalloc for sub page
> >>> +	 * requests
> >>> +	 */
> >>> +	ret = __do_kmalloc_node(b, kmalloc_gfp_adjust(flags, size),
> >>> +				node, (kmalloc_token_t){}, &ac);
> >>> +	if (ret || size <= PAGE_SIZE)
> >>> +		return ret;
> >>> +
> >>> +	return __kvmalloc_fallback(size, align, flags, node,
> >>> +				__builtin_return_address(0));
> >>> +}
> >> 
> >> It looks like __kmalloc_node_noprof, __kmalloc_node_track_caller_noprof, and
> >> __kvmalloc_node_noprof are exported without any module users.
> >> 
> >> Could we unexport them, or do we need to export their counterparts as well for
> >> consistency?
> > 
> > We must unexport them before hch notices.
> 
> But seriously, also we should be careful. How confident are you e.g. in the
> case of __kmalloc_node_noprof? It can end up called by anything doing
> kmalloc_node() if the size isn't constant, or the compiler fails to
> recognize it as such. But I think there are actually many callers that are
> not constant?
> 

Ah, you're right. My brain blanked and I only checked direct calls...

That said, kmem_buckets_create() is also exported while the new
__kmem_buckets_*_noprof() functions aren't exported, so a module could create
buckets but no longer allocate from them. Since no modules use
kmem_buckets_create (I'm more confident about this one :P), do we need to
unexport kmem_buckets_create() before hch notices? ;)

-- 
Thanks,
Hao

