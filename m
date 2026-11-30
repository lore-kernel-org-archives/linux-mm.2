Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C99AF606A331
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C3O28DJm
Received: by kanga.kvack.org (Postfix)
	id E66A16B05B6; Mon, 30 Nov 2026 10:31:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E3E826B05B7; Mon, 30 Nov 2026 10:31:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D7B226B05B8; Mon, 30 Nov 2026 10:31:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B82156B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:31:34 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BE5BA80A15
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:31:33 +0000 (UTC)
X-FDA: 85492174866.25.0926ED1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 240AC12000B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:31:31 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C3O28DJm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796052692;
	b=J3ECFT8lYSc302ZnzSvYg6TBiICNm1xsEGyZpPV8Nn0E2H0ikWS8THyMtULn2J4pFEt3of
	6+zJVhqoXuATIB6+UbDiZvikIn2gzXIFarNquJ/YnOtIptyDMfX/Z/9uZQ7Y3Z8h20pcsL
	IycJSGgUkwZEoq7sx0XdWjDPv7AOaVk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796052692;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wz9lOtFC8dKwhFObUGqQrGXXzKXNF7cq9KS3o2rO6MI=;
	b=NfOSYqIuq1rgUg6Qw9ZrweKlXtP1HQHwWhjAAHI99tJBdhTdACnjv4dwmYkP8D384Ychr6
	+LKOzBa9tExbwzUwIyQK8ZmJk2syvhEE3FDbSQXDFR0+UMmMQaHr9/sp24/JlbJlGmests
	R6rf0uuwfgtSFRg2BsuhmdUZ1F8Ykw8=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C3O28DJm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A16644121;
	Mon, 30 Nov 2026 15:31:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 337EB1F0089A;
	Mon, 30 Nov 2026 15:31:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052690;
	bh=wz9lOtFC8dKwhFObUGqQrGXXzKXNF7cq9KS3o2rO6MI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C3O28DJmHBZbtE/pWbL85N6IhP6FV+U0ep11R1kDYf/5isr7yT78gFF5LA1mGkUGB
	 SAPCg7aYtw/NjCMn5H9QiA7g3xf8+l8+AaGQESh3Rv7DL5uvGEWh6TKwG/nEktW4O3
	 PZaJ9ioMSNLQ8VtxDjJ35/zBAWHo/JaxsApWCn6HU0QA8gSOGGSIM/5tyugKIdGUfM
	 CeVia7rZpU/UjqV4iklEk/mWPAYWrDCLccceCLkD3e2Un5QG8hjbeSseOEvJOXzg4C
	 B1bldm2EsFFMSS9QdZyXOW/FpGaZGfTH1AnJxD77WqAV7xZgY8dyR2hgpxY1gkcaDg
	 cA40xuwLF3W8Q==
Date: Mon, 30 Nov 2026 15:31:28 +0000
From: Harry Yoo <harry@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 4/4] mm/slab: clear stale layout values in
 calculate_sizes()
Message-ID: <aw2VqU98l6TQoQIC@thinkstation>
References: <20261127-slab-ai-fixes-v1-0-cf13b6be6692@kernel.org>
 <20261127-slab-ai-fixes-v1-4-cf13b6be6692@kernel.org>
 <sashiko-outbox-238287@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-238287@kernel.org>
X-Rspamd-Queue-Id: 240AC12000B
X-Stat-Signature: a7ibcxg7c4ry4j9ufe8zociccmkpur1k
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796052691-49084
X-HE-Meta: U2FsdGVkX1+VcxZfI9VM3rRPofvf64+2wA8blbHRPlAqRJ3wpueXwkkDlbQQBaFORPf2Zh7NbQAhCATR6ytrNkoB1DnzpNWkC0Tt36HP21ZOTvcXmMsujLplsavXDQTAZzOfFAWgXw5Jo4GaJG8wUL8SrXpQMLHrdtFJSbRiFUOKT1VrXNx7ZvdYhY7WFrNFAy0E9DBflluDLZ1KZ0rY28wCD6nFkyLwBXPLMXM2MbsrswwtSsxoQlKmngCLe7iAO8IU4ikMkrSHr/UfvlNI1SyqeMQkmEK0QR/J9sAG/kIXqlLU321iaIatTrAxr/WiVGrcg7in0+PeGXEvObGLUuW/DheuVYRxdafP1To7rZCfIP8XIwib885w0ETmIFUeMDWeybDg8Se9Kmv4pXmodEK9zd4DIh8/Ig0hictmWHXdmHVtCKQzjPPQWO2yR4X6a3cPUjVeH9JI4kSw//NVFngnrlMfTPGIBt1OK4O69GU2E3vO59IMEDXkJQzq1ymthnQ7+wbKcehsNgHT0za2ChBKCJgs5pow/yaVYKz8ZiOpNnz4EEXeNSrZZSF83DyDdDnrtWf7RMOMivUtHXmOVh6mNON13sTYQbKFWwQHoiTj5A+l2yoQ8uWLFElplYo+QcseimmVsBNPUG5ztn3WAXDH9O6zWK2JhCvm7u8xjLFYZYimojHPJZOjIWR2O/u6pi3hJ2WvVm3swARJf3dp/7janYuQ2Mp6N4QwrgCz1RG6+D4FC/l92ZWYIwpOn/lguQeC3c9gZF+VGinxGhUmwfrRMxkBe6ovkqlhYWJ17yXheP7yzPnHJIex52Oag6SR+KF8k1HjEpYYVdV5XqINYoC73MFdURY1oFq/4fwHdtSNfc73fDCrThl4sLJ82IVfOXik0vqH9le/loNZBh2Ck6bEMDpU/6UK53TYC1JA1A6bEQYGm7OKSPZzYIOlHUuiW5vk+o9QCc2i+uf7qoT
 qmoeBzgW
 GeAew6fg/DH6yAiEFci0Z6x84UMZEfRfUbjgMAMBUMoCSG5RHRiDJPfcySnDbhvRNfSa+GBYXZAPWuxxzOhaQQo2OgREMJH2GKjdQLAx2GOH7jhdVdlxkntyACtjDp4e2uRCmFpXa+apZLftSoUAhv6bvWRjBavk82zodxIuEEKRuQ6ZyVHmZj8nPm7W3YXmnQXTQJxAJj0XamC0NleklQy8A6K+swBbVyIwip9s+QudY8ceBnNvJNEbnWiLkpdPjWZc6O7VooFD3KQqD/3j/+/vaCeciHJ8vbPPJGruOswQwsnlzns8lNeTOHKNA3TtmPXwjoIXhTsJYGOTjTZDf0qW2HIawqqdtL/Vihk+TH30hCabnxglHSOEJcPd++Uy43sj1UBHRvc/JZm2Q7OFqhcfSC5uVlAlV/LR5qw/1ZKzYL8S2VAMBHe/r+5qRR5CA+XGqd1WZYq1L0ZFnRHwK6bHznYIZlsmNjI6rYtBczeQZrL7ZW2rRq3k28NDeBCvSmV3RZXDpoC4zhjpekoAwOul8i4/ftGhrZqrRTSw3Awx6YjU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 09:16:00PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/slab: late SLAB_NO_MERGE in do_kmem_cache_create() skips
>   obj_ext in object
> --
> 
> commit e36d70bf4b2fe1e8cc089823e91c1a5b0b9817ea
> Author: Chris Mason <mason@kernel.org>
> 
> mm/slab: clear stale layout values in calculate_sizes()
> 
> This commit resets SLAB_OBJ_EXT_IN_OBJ and s->red_left_pad in
> do_kmem_cache_create() before recalculating cache sizes when debug metadata
> flags are dropped due to an increased minimum slab order.
> 
> > diff --git a/mm/slub.c b/mm/slub.c
> > index 9bb031f9a41fd..003023b6f8dc6 100644
> > --- a/mm/slub.c
> > +++ b/mm/slub.c
> > @@ -8860,8 +8860,16 @@ int do_kmem_cache_create(struct kmem_cache *s, const char *name,
> >  		 * order increased.
> >  		 */
> >  		if (get_order(s->size) > get_order(s->object_size)) {
> > +
> >  			s->flags &= ~DEBUG_METADATA_FLAGS;
> > +			/*
> > +			 * Reset fields that the previous run may have set and
> > +			 * now might be different.
> > +			 */
> > +			s->flags &= ~SLAB_OBJ_EXT_IN_OBJ;
> >  			s->offset = 0;
> > +			s->red_left_pad = 0;
> > +
> >  			if (!calculate_sizes(args, s))
> >  				goto out;
> >  			/* Created as unmergeable, so it has to stay so */
> 
> [Severity: Low]
> Should SLAB_NO_MERGE be set on s->flags before the second calculate_sizes()
> call rather than after it?
> 
> calculate_sizes() only sets SLAB_OBJ_EXT_IN_OBJ when the cache is
> unmergeable:
> 
> mm/slub.c:calculate_sizes() {
>     ...
> 	if (slab_args_unmergeable(args, s->flags) &&
> 			(aligned_size - size >= cache_obj_ext_size(s)))
> 		s->flags |= SLAB_OBJ_EXT_IN_OBJ;
>     ...
> }
> 
> For a cache that was only unmergeable because of DEBUG_METADATA_FLAGS,
> clearing DEBUG_METADATA_FLAGS and SLAB_OBJ_EXT_IN_OBJ before setting
> SLAB_NO_MERGE makes slab_args_unmergeable(args, s->flags) return false
> during the second calculate_sizes() call.  Even when the non-debug object
> layout still has enough alignment padding, SLAB_OBJ_EXT_IN_OBJ is not
> re-enabled and slab allocations fall back to separate slabobj_ext arrays.

True but I don't really care TBH :)
It's fine either way (to me).

-- 
Cheers,
Harry / Hyeonggon

