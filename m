Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F12DD606A331
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 05:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8MR9MVY
Received: by kanga.kvack.org (Postfix)
	id A1DA26B05C4; Sat, 19 Dec 2026 00:16:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CE776B05C5; Sat, 19 Dec 2026 00:16:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8BE5F6B05C6; Sat, 19 Dec 2026 00:16:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 677626B05C4
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 00:16:28 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2BF221A0BA4
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 05:16:27 +0000 (UTC)
X-FDA: 85559572014.29.CEBFAF1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 8E46E1A0012
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 05:16:25 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N8MR9MVY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of kees@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kees@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797657385;
	b=LRmrAhW4I4e6aEOANvDlTR7khDMU5QRcqNXcSzhTs2VAQjbGIPS0HPSsVPLIFBET4D8se5
	xTZs+pzC2uJdgjnXgOfsdT3n4YOnk1ra4zUo5kffzLP/S4EQFTYmSRNeNPTk+xGDhqZHrX
	5VMEHhfI0U1dOHWFyhxb82efMTXbAOA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797657385;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U93QqmPxOGUPsnDTWljul46m/ZKGPd8mi92O8VrE2Hw=;
	b=o6G/c+BiPK3XabgQQKScqG9FCBhQ2z+pPbzH0muQuh1iSH7+kEsC1awTNbTLeshAuKwm+O
	8OOOZtTVa64LKpFY+XZlVR//qCB0y12sM6JgcjGLkz5ga391xB7EqDDlreNtLswSMCUCNz
	hZ93jAmNzmV+lNMCBcepYe1mKc6HSzs=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N8MR9MVY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of kees@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kees@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 86E7043712;
	Sat, 19 Dec 2026 05:16:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67F211F000D9;
	Sat, 19 Dec 2026 05:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797657384;
	bh=U93QqmPxOGUPsnDTWljul46m/ZKGPd8mi92O8VrE2Hw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N8MR9MVYpBu/mhW8ExqoAcX0+sOKqH0g9ANJrbRokeRaTfCoqkStiAnvk0F2dGyAL
	 WD1p3tg9/TqS64gJ1F2Ma+Okx/4rmco4Ff09wicog9e3A7pVkjJl1P2FEtZyP6NBsM
	 EBM6xxc2SGt9DLSmw9UROL5IifUdYUbvZldDgsdqczsdF75+fdLsHPh29W6fuStF1/
	 c6w5SUIDCQk1Cfyp7kohiamfEusYHyNEPDFWqqPoYzQAKmsnI3lKa1uNQcLv2CWOko
	 y90xCwr31b6Ne1g9H/zblao1+xM5ZS5rRFSkzTdSmX/M4zi3NriL4ShEnQPVyuBzYc
	 1+nTnWV/ubbUw==
Date: Fri, 18 Dec 2026 21:16:24 -0800
From: Kees Cook <kees@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Marco Elver <elver@google.com>,
	GONG Ruiqi <gongruiqi@huaweicloud.com>,
	Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/6] mm/slab: Support selecting slab hardening
 features at boot
Message-ID: <1797516472.c1ceb80ee97ecc9c@kernel.org>
References: <cover.1796415960.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
X-Stat-Signature: cj735pxhy69u7ds5oactwf7y3d7154ea
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8E46E1A0012
X-Rspamd-Server: rspam07
X-HE-Tag: 1797657385-553209
X-HE-Meta: U2FsdGVkX1/O1o11yJICj4/0RzHZVnblIjCU2AHf0q3M02GDsK6d4Lw2pm+OYK2OZ+G2QhGiltpfLbZoE73LUY7P0HkEUL+hDF9kDoaEx/5CY2p3X/q3cqjVb9pLlOE4WG23KtFo7nCqZXxOYw/0rNGghlrlGfW83E/B7swZN6YJZD3Emfig4Zd0FI7FemccNXIZV/8wDvTe1y3lNGNuc4GxgP2U+3hCdqZ62YKvx4ipj5sZivarBbHqsYUxx61GMbm54Uul0UE2O7GavWF7CfWnal5vbZPn+yLSTRe6BExhTe3UI9SyQW5Ru/f6IF0Vit4sjpCGIxppdOcnZLeo9J0u95RCrJvcFNL4INl0VQPsY1n4bztiW/a8qMG1JrLWRP+JvbamJFGDBQaxZ8PZUXKUbJPnLF6tkLbhnDpwzaqn+mL7rxvjcIvXsbphPqfPr0XSmhHkCVNZW6ih4NNfNIY26KpVNOM2BdqwIm7OiZmMGGPY1hbOi9J78YdYrsMbkBK9V0ojBLrOWlvJ/bZ0i0NB2VuAlUZkZSDbx3BSlLsHkXgGap3ZPUE4miVSfMKZH+KZRYtZSS/2+Hdo5STuk9aQeaimkhEaFmO9xC1q4b2vr6Nuh+5teEMnWRbr0/2ifao1Vx5K1rsdXodtgd3F5kz7PNBM14/fHFKEqQDFogaNpxxnzdFrX/prNT9MIS9QYEf9SSSkiYF5vDZgpglql7YbtYUnwWL0Xl5ZL5c6lYuc4oVRCzgrV60IDZpGTkNXf9qNK213nBV+ZKfpW2ughD6nkeWUiaYLVUDJWVRDbxVIt/QGtXcVJZp/O7tKyRlwi4cEBKvkKVXPO0SAcMd+KQMLq6MbOw9eR/qblbO6Z3lePOW+5aRASC8p+R4KMg8DDizXPKmo09B02vHlYwEizL1EXlvfiXG4jmjAHvCqsJWfKfaL71hpgbfFROf3QyvuaTsz5F/4r6eRebQI04O
 zxZIZUGU
 Pq5T++P23HioFtI62/WkOYANpZX02JZE8aqjt+BUMHoQzR41YdCFfihEtCu1kqlqqzgW9/HKecs7jQExT/LtfG60T462r69PhwMuyeENfnrFDq+FlEkPghA/1GCIb3jKDqeAINUUPg4xbwbF4ECJqb2PBt4pbP16XAOUVHy+P5gri61JoLsBHeqz6YcurEEib8Jan47lhUrrEWd4al5VknWyMy4nVHSRkNG6x38k9R722i9wjc9tIr3JUPXK65cRDo3m00NdRU9208i/3ZifOO5OzuN7/6hnIsu7/5k511vrsaJlAFFgyQLZUtgDTNYB9VnPYtrIZlYBZgMz0cIaHxaOyHgxSk7n8rgIM8oO5JLEcNQ4A/ULH3igM/O//JpKKzaBy0p3pqP4YWD4/ylEGcqt/rq60UIKt5klc6QY+TyF6PrKJfAsmzFya82vtIeEvGy4iiiFJwuQBOG5t+5tXaF5kWvXAKbfHvrJ7YzXBAEs0vG6+7GOPrLcq9Zl5jl7beOlT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 07:09:13PM -0800, Chris Down wrote:
> - Replace slab_buckets= and kmalloc_partition= with a single
>   slab_hardening=, which takes "on" and "off" for everything it
>   controls, and [no]buckets and [no]partition for each feature (Harry,
>   Marco).
> - Always build the buckets code and have CONFIG_SLAB_BUCKETS only set
>   the default, so that kernels built without it can still enable the
>   buckets at boot (Vlastimil, Harry). kmem_buckets_create() now returns
>   NULL instead of ZERO_SIZE_PTR on those kernels when the buckets are
>   off.

Sorry, I said I'd go look at v3, and then didn't. This is even nicer: both
flags are __ro_after_init, they're only looked at when the caches are made,
and nothing is added to an allocation. That's all I was after, so there's
no need for a static branch.

Reviewed-by: Kees Cook <kees@kernel.org>

And with the buckets always built, my kmemdup_nul() ones[1] shouldn't need
an #ifdef any more.

And a reminder note for myself: my skb bucket series[2] still
looks at CONFIG_SLAB_BUCKETS, to skip its KUnit tests, and to do
nothing in kmem_buckets_destroy(). On top of yours, it has to go by
slab_buckets_enabled and by the NULL instead. I'll fix that up on my end.

Thanks for continuing to work on this; I'm glad to have this all built
in now.

-Kees

[1] https://lore.kernel.org/all/20260521124026.work.036-kees@kernel.org/
[2] https://lore.kernel.org/all/20261006092030.got.500-kees@kernel.org/

-- 
Kees Cook

