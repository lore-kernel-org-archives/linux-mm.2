Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 790DE606A32D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 19:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=E3lLJdHe
Received: by kanga.kvack.org (Postfix)
	id 92FA86B05B1; Sun, 13 Dec 2026 14:42:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8DFD46B05B3; Sun, 13 Dec 2026 14:42:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7CFDA6B05B4; Sun, 13 Dec 2026 14:42:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5AABF6B05B1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 14:42:43 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 50754400C8
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:42:41 +0000 (UTC)
X-FDA: 85539982122.20.93C04C2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 6C86C1C000E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:42:39 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=E3lLJdHe;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797190959;
	b=8EtpHQfiJrmR+gXso+mc5uYH8SWLRb4KJpb5heFU2BkViMN+yjE+F+SeGVKI9BhIMf1iHT
	HWpg4hTF42esWzJJCZReulp+6tjnT6U6JDBQqdZ9l2/L8kdGhqmuPh5lTNLf9q+3iHIaAX
	IgN64d5VDiPEyBgRgJ2VP7u+bkvwzlg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797190959;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8hQvx+DcvDWs6Y8KsOZhFpihPd1GHnQnCoyLLAFU9eI=;
	b=jJ9dOeKzzo9wdi/kbq8rO8F45kujA5KwN12ukOkmGqdTWCgFTKKfwfz/52fDr3whqOHTUK
	LFua9UW24NRlFUqy4E5WCkUOKSj/tzD3R9fgB/argiZrmknNbnkeBpQbLGo5KNY4B+8rXp
	K+GK2/GZ32RSICKFwc1WpzJG7tHf+0s=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=E3lLJdHe;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B493E42A35;
	Sun, 13 Dec 2026 19:42:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D51A1F01562;
	Sun, 13 Dec 2026 19:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797190957;
	bh=8hQvx+DcvDWs6Y8KsOZhFpihPd1GHnQnCoyLLAFU9eI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=E3lLJdHe9Y5nQwdnEvL16GQR/BCqssLJh12MhnRZIMzWqb6tbIvjNtIf/2qEDmCVs
	 vxf5tMWzReXVP0Kx4nt7RMWm132n6NbOJ7Gw30Uw9qO3Gp/0aX4w+Mb+SvwjnKyeaB
	 2IbWuP7LrOyzVkJhdyldViYGkn6LX7cKwHcs0Lg0=
Date: Sun, 13 Dec 2026 11:42:36 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Muchun Song <songmuchun@bytedance.com>, Vasily Gorbik
 <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>,
 linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, Luiz Capitulino <luiz.capitulino@linux.dev>, Christian
 Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle
 <svens@linux.ibm.com>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 stable@vger.kernel.org, muchun.song@linux.dev
Subject: Re: [PATCH] s390/mm: fix vmemmap for memory above ident_map_size
Message-Id: <20261213114236.d927c84803683ed273442ade@linux-foundation.org>
In-Reply-To: <20261213174714.10198B51-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
	<20261213033405.3936029-1-songmuchun@bytedance.com>
	<20261213174714.10198B51-hca@linux.ibm.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: yfdmdm138ge33kf6xeficdrgwi6y58ay
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6C86C1C000E
X-HE-Tag: 1797190959-94479
X-HE-Meta: U2FsdGVkX1/N1ZRo7Fo9Eoc+qUbirYuUPFwNd+prgiSyDthoESP/khGkbXvfp/SuTN3Lh9uOKigQg0CAaMlqfovaxRdPKARdEv0uUkauWj+WdaxcMITP7L6l1E1k8YnpkoUWBY63Z20ll7Q4Q7SCKtbHcd+rtYRF9qXFiZFCqvgNkQ6TY+3nTpyanhJS4Ldx18U9tJ05U/MiUZGInSNi9D91LDuhTjfL3t5fU3ebijz7nDfxaCi701+nTXZl56Wf3h0lvoi3e27SFZRjHgPoGhsoYoPIuXu5GU+NEnNsHY4T2cSm6PQ4fJz3uib230BCOX0OajI5Se7srvzVtKujkGI75aJy5HYv2FioAPMVyQ8pSW8zI4ZOepzbunhl8DuklIiJa2OO1dnzhxafMmdHBYlA2Q0RoD9BRn7IUoqxaKGI4q3Ynl4V3Z1XQwb9xAczBNipIhFcdUtbAztod4a6SWLAOooLRyuDeqgV7Pm+/O3U4b+BIe1ouj2ZqC2fsGO13E2dx/zZa/CcyCsbOvpVSQO/y9jFBYqFHXCRu1CyeUkS9I81cgPiTz9Xzu3dc06YPwNvE01kmyrV9qygbHy4lPq7q11Q8pyaRdijwvbuVU9MDl4+iw2qenDVBCSKC+9kEnK1HqQjiTfEWjeuSPwWIkXEoH63iHUGFK+lpIPii+tWBds2i1LnjHvuoTe7Ha7lg7OMRIYbqk0JwE/blD8SmfnZB4QK5eQO0JlmofqzhENEc6nOE1LAC3su6MUBj6OtJ0pwJi72ikYWiKwPB0dOVuuXZv+OervwrnaGQdWLGyBpwjQs/52AbP5WXfOaaFEnMPkdktUdDWpvT1Hk5FykheMN/SBm7dxDGYDImbGethPNY5cIRwX/cm2oXypU6Ir2FTPZ4oB+gHRhRBAwyx44dLfCegLz8+7bnzu6oQUL5y3kQLA2irOP5tEzMVHTLP5++aAXNPGjqAUX+uc0SQR
 NPP9OK/H
 DNn1EiQtEb4Lzwqnl28V03NNDjeEKsEJSR3cUT6EcvIsf9FBvNZ88b8astnhtAN+uVygy2c5NizwQhnlRsTjAjsEicB12eS1qZ3lxx76VjZpWXZIwnYjNL9EzoSsxB8qovwbUU2MgDpaIqx/3Z23NBRR4Q9ojqqH0kMnzSuxk1xTgl8FulQ17+P3Wm6lkOcUdZJn8BQrksi2QSZOkBEajG36qkhyXc1RXN6XgDt1tzwefknghlDkyUlodkovaEesmevMu8XvzZ/tG/dEnLyGYauuo43JoVKoThetnZ3Z2Z76GdyYUdndSctRI/rFUSq2rJhAHfj7MD8rgRPrLPYuuZAu0/syLWwCo84UH4Wn2Pi8g9SrAi4FT/l8QNP7PqMEKZFkU8fnNaxVWHMOhpBPnL2V5fMIt4aXdUG3QdmzDol2A88iB/AcF8T/Gql5HeKD9noDNMj0+WNmcEwbLntHqbGgi00ALFOFTI/fWY+48TMNEvH8t6sM+IQEPKg9wdOk/cmLh3QDz4+CoLy/2Wu1lDUiKSoKgJkCLNyrCtSKL9LvRHcY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 18:47:14 +0100 Heiko Carstens <hca@linux.ibm.com> wrote:

> On Sun, Dec 13, 2026 at 11:34:05AM +0800, Muchun Song wrote:
> > The identity mapping and the vmemmap only cover ident_map_size.  Since
> > s390 does not define DIRECT_MAP_PHYSMEM_END, the generic fallback of
> > (1ULL << MAX_PHYSMEM_BITS) - 1 is used instead.  That limit can exceed
> > ident_map_size, so mhp_range_allowed() may accept and
> > request_free_mem_region() may allocate physical ranges above it.
> > vmemmap_populate() and vmemmap_free() then operate on vmemmap addresses
> > outside the vmemmap area.
> > 
> > Define DIRECT_MAP_PHYSMEM_END as ident_map_size - 1, the highest
> > physical address for which the kernel can create struct pages, so that
> > the pluggable range stays within the area covered by the vmemmap.
> > 
> > Fixes: 4ef589dc9b10 ("mm/hmm/devmem: device memory hotplug using ZONE_DEVICE")
> > Cc: <stable@vger.kernel.org> # afe789b7367a: kaslr: rename physmem_end and PHYSMEM_END to direct_map_physmem_end
> > Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
> > Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> > ---
> >  arch/s390/include/asm/page.h | 6 ++++++
> >  1 file changed, 6 insertions(+)
> > 
> > diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
> > index 56da819a79e6..32a13d6d4358 100644
> > --- a/arch/s390/include/asm/page.h
> > +++ b/arch/s390/include/asm/page.h
> > @@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
> >  #endif
> >  #define ident_map_size		vm_layout.identity_size
> >  
> > +/*
> > + * The identity mapping and the vmemmap only cover ident_map_size.  This is
> > + * the maximum physical address for which the kernel can create struct pages.
> > + */
> > +#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
> > +
> 
> Ah, just replied to the other thread. But I think this should be
> max_mappable instead. Guess Alexander can adjust this.

I'm hitting a boot-time oops in test_hmm (s390 qemu).  Due to your
[4/7] "s390/vmemmap: Use the generic vmemmap population".

LLM suggest adding Muchun's
https://lore.kernel.org/all/1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev/
to your [4/7].

