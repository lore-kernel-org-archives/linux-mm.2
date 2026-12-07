Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF98B606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 07:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OBFYVz54
Received: by kanga.kvack.org (Postfix)
	id F008E6B05B1; Mon,  7 Dec 2026 02:30:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED7F46B05B3; Mon,  7 Dec 2026 02:30:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E14226B05B4; Mon,  7 Dec 2026 02:30:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B681C6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:30:48 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 47042140501
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:30:48 +0000 (UTC)
X-FDA: 85516364976.25.913ABAF
Received: from mta0.migadu.com (out-209.mta0.migadu.com [91.218.175.209])
	by imf11.hostedemail.com (Postfix) with ESMTP id 4C63240002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:30:46 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OBFYVz54;
	spf=pass (imf11.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.209 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796628646;
	b=b1YAorSMYyozEdWw4ewJQjtH9zkJwttK9vEHfYbCxcM9f2tdjsGZYqYbQBvmykmIXHYTWK
	DHJ7TYTQqQVf8/cKqnPeS1xm+xR3S9Shdx2jGx0UOUsceOlneztnnX/cugE07v1T7dDQza
	l0ZK3qvfvMDlayNSky1w05XzMhp5EVk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796628646;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F/2QME6xsBgxtKD9q9TY3o6IA9vp2ZV0+n2+FAfhIkg=;
	b=uRkUkBdilE2YYjbciP7fgGbE4hbmTNJhS5JIf3b9wzGbyvVWhsOPVK+I4eTCkYneRmYGZe
	qLdxMG/lP3rlg6gdt5YJRauGREvzftj1V+xI0PpbKtAph1w7um+a33G44ChqXTqUNcYPgD
	HS6EmciwzpG2ufipOC7Pz4Aqq9Hgdqk=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OBFYVz54;
	spf=pass (imf11.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.209 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=q2vbbYVuYdllN5RGNiM2AocBvnzRjIGeUA8UOHJ7BWA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796628644; v=1; x=1797233444;
 b=OBFYVz54yqxia5eAc0qURUjvMDCnpw2/KWQaBswro7JkDT9k0HMleCv1C6dEws28H0r8mVzQ
 8JkYv/DqxVeYbSjHqm6uUlBcQ8OX3UF0OCVQzA2+nzi+CJGiicrIjlVdjKpKgRjSxXelRNr6Bju
 K7blR8rSiarv3YgrB+ZnT350=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id c18c75bd3523503b;
	Mon, 07 Dec 2026 07:30:43 +0000
X-Mizu-Trace-ID: c18c75bd3523503b
X-Migadu-Flow: FLOW_OUT
Message-ID: <bf4a878d-edf2-4398-8639-eb58b248bb21@linux.dev>
Date: Mon, 7 Dec 2026 15:30:34 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/7] mm/sparse-vmemmap: introduce
 vmemmap_optimizable_pte_populate
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand
 <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang
 <lance.yang@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org,
 Chris Down <chris@chrisdown.name>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261205032627.4745-4-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261205032627.4745-4-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4C63240002
X-Stat-Signature: 3zpjhbks46jh1bto4bpwdpy3oxuf5ore
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796628646-947066
X-HE-Meta: U2FsdGVkX18q8xD4vjFWM+nR187so4AfQfqwMuo1M6nG9eT9tVpSAMWgIyuR6XzQGc15ilP37EDUTlRDf5nuekhBMxFsvUi+konuxcT7D13XpJQsd17GwNEZkyNkk67QarsZoZsBvJXznxmHcRvuKBqJ0IoMQ1eu4mjWgrYsuk9un0pYuVRMbmL0IeLj8J0aFPdw95vjoGPpOWzps5kBEuO+Du451PyySAFfinpNZl8uKE0mytm/StPQyK4JCqNsQ56SsnCGGvK9OYT/om0rmmivTjfiTJhwhBfLB6GWToJqKdlEQCxcniLGK1Nfdr34ZfsgvpchgphmyQYPmcxsz3xLVF/gSwxtA3coHJVmkDi6di6bGrH7uLGulDK273Vjfq4nky9ot4gE0BPnFJ4ftRc1gnrHxG7reNoG1Bi50eraJoGPMIZ8fATU5kss7w0lfMfcxCx9S4mdj77ghKUmBxbPm0eGs8GNqBNuUD6dcKN1iG0JULnuLx4WwIVb5Vr1WkyzSjNe6no8dDTFyIIi/ItutYBYAQzN0gT72ChJbgDInTge33aTbWGFVCklJsK2ahEmlFFEs7bpC8V45NJ3h+z2bakCYHf89q+jbTZ/xwGAaprE9kWHGmzPdmI1bFQPpGy725Wo1lk+f4chMToB1OwPNzFtZjocyhv6Xp57oe9NvlCFF2t4fxdkpeiAoj3gLo0xHo9JhlTiyfqWH7EkwC57bnzyUXnkxkskqPe5T9tOHeV/zUwmJW0GmHv2Dlqb630vq6C8/FAfEZ8juUedL5401AdwXK5oS6ofewvBD3qSJ01szyyKHQjPC5HZnWAAI/UHNWEqcaOFzNNAzJ3bmqe+kisdJLSsmtTM41PUXq+mC2c9zYCfOIRMASwvC3pXJS0unvIPjntfWDkKORbWEopDaA5bqlHXidR5NoY54uSKQf4PcHsaCVWTXJr2HlWbIFh238XtYn+SdLyoe/T
 qzTtAX+W
 Qs/ZyPYL2MzYIl2wfiSYOHvMHDFCln0rvKqkS9beQp1113I8J0VX/nUAdnaxlOB91Mww3Yyd9ZGm97ZuzUcDzsq9E4NdgiFYyc1JOU/V3sgSMW2ZhJjGV52PISBC2gzvG7hLrm3WPICom5XW5xK1funSPOjFTwmNF1k5aOhl/KB+hA6TJhX7P4hJZpuUQfRGDdTWEsbyM4M5+Wbv0gTxPYkrMdUYxXxzJQuACbShM7cc2+CzMXRod0W5EHjltKahMc/KOd9aaAWHX5lgdKBmza81gVKzNbwQJzfUSKcTW2ZHkkcrGl3FyNu/CivicQZFELkoLVTWdB4ONWkg0yrFlFrDszHjhfb9X75yq6zvwLTKSR1RImY2wuc90v7gsUwqU/zunhunXqUsNlm9QEdEpGuknJ4jPbO/AiMdwpiKi0ilEhXElKYLOnvVG+6Uuva0cxds6Q+LPpfLEEnMhSgaEcX2N9jwVpribO0WvW1GuYmVmah9OLQbqO0p52A83qbY8vzzsAn1QmL8/ICBKlgmek2KbmqeC7Kf0KZMvxe5RC2pIbjlzpJ0wjsBiFSHPan+9KMsaf/eqNjYE2TlqpIzQF/ndEiHRIK60xd9oTXsCf1/QxTQuEze9o1EOuPmLEIJCh8omaxfFCvB2HAVwCLnU5KvrbHsz4cEpM7ETMvlyw7/lCBo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/5/26 11:26 AM, Muchun Song wrote:
> Generic vmemmap population rejects existing PTEs in optimized tail
> ranges, even when they already map the expected shared tail page.
> On PowerPC with 64 KiB pages, multiple sparsemem sections can share
> one vmemmap PTE, so successive section population may encounter an
> existing shared tail mapping.
> 
> Allow an existing optimized PTE to be reused only when it maps the
> expected shared tail page, without acquiring another reference.
> This is needed before PowerPC radix can switch to the generic HVO
> vmemmap population path.
> 
> Factor this handling into a separate helper to ease a later move of
> the generic vmemmap optimization code into a dedicated source file.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
> v2:
> - Warn once when an existing PTE maps a page other than the expected
>    shared tail page (suggested by Chris Down)
> - Collect Reviewed-by from Chris Down and Lance Yang
> - Collect Tested-by from Chris Down
> ---
>   mm/sparse-vmemmap.c | 48 +++++++++++++++++++++++++--------------------
>   1 file changed, 27 insertions(+), 21 deletions(-)
> 

LGTM, so:

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


