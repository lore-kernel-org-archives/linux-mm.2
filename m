Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDF9E606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oLb1kTyZ
Received: by kanga.kvack.org (Postfix)
	id A17F36B05B4; Wed, 30 Dec 2026 03:41:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A1FC6B05B5; Wed, 30 Dec 2026 03:41:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8686E6B05B6; Wed, 30 Dec 2026 03:41:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1380C6B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:41:46 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6AD8180AEF
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:41:45 +0000 (UTC)
X-FDA: 85600006170.04.626E4A9
Received: from out-140.mta1.migadu.com (out-140.mta1.migadu.com [95.215.58.140])
	by imf27.hostedemail.com (Postfix) with ESMTP id 5ADDB40005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:41:41 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oLb1kTyZ;
	spf=pass (imf27.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.140 as permitted sender) smtp.mailfrom=hao.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798620103;
	b=amFDxy0TR1awmp4dtMFB1d4EgEBhBDV9SzEHFNKLFqqdjBOgte7Ed4IDatdFzbox7prXFQ
	alfDgPDZDBR3Xa8dok7qF07qdUXHPYN54xTbrEVmofigSt8SRgJj4UyrUfX7lfWbgQV/Tr
	18HD++CAwlsD+u/t11ck8zwi6SAWwSw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798620103;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F2dj9viqET/3oXokQyydocZpL944u29Alqg1LDmVHxo=;
	b=um3Gz7NRKj/m9c3ti5v6ZbRgGew3h5TArCKuBa9JiJPfr7fspz2cYBFZI6CwVN5BBrorMw
	+bMqWdZIqOP8XeZy1mJ5eW2khCyX3m6r8Ga7T9mRtqOvLFZhJkNdmNqOSh6PXI0VGjG4sL
	LfVZU3XdriBZMs4P0Xgc3vrR1tq4P/M=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=oLb1kTyZ;
	spf=pass (imf27.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.140 as permitted sender) smtp.mailfrom=hao.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=7rhxAQ3XsZ7jSaZg134EaOFu0oIjU5uJMFNBxVtmigE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798620098; v=1; x=1799224898;
 b=oLb1kTyZ0b8EamC9flFqNXUQ/txBz0Aeim58hV9VZcepRk05OKIx3q0K05uuHjyIvsrmWaVq
 ZWXXHMvWzbJsvZfGXs5BEHbHwgeZa6mttsnhjrtWCrFoxBak4yud6RPKYmgXli+zYaJVBQmLWDB
 LcPYWOp+v8/v6nM3Yntv1Pe0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 2fd0956c0947de4b;
	Wed, 30 Dec 2026 08:41:37 +0000
X-Mizu-Trace-ID: 2fd0956c0947de4b
X-Migadu-Flow: FLOW_OUT
From: Hao Li <hao.li@linux.dev>
To: Jingyi Sun <1045704958@qq.com>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/slub: use div64_ul() in slab_debugfs_show()
Date: Wed, 30 Dec 2026 00:41:18 -0800
Message-ID: <1b670bdb-3eb5-42be-a242-38c39a91f76d@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_9CBA4F1536425BF01C68AC2D07A760EE9908@qq.com>
References: <tencent_9CBA4F1536425BF01C68AC2D07A760EE9908@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 5ADDB40005
X-Rspamd-Server: rspam03
X-Stat-Signature: ucak5cawt8733bd5qxjoqdnxpz1p7cdg
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798620101-412182
X-HE-Meta: U2FsdGVkX1/kT/W+8D2nIa/pyASZWjiZbp3+q68zenFmklrGnaOis6+CYnfEn8k7513qcleXvMWRT9O5+AazJLsgc4YF4bVFgdu4YNXGRkHPM0s/uED1pU2WvyWzJeh6DoGt57H6HXB8ZVQlvNtUPwWG+d4FFe42y9wM+YyH+RDts5Ip43jmHoiG09rVzfgErRNKr1C+UHkmvOWKfxSbDsSi1DrlBZlH3B9PW4/Rm4TeDyap/YWq0bkqeRzewM+nq8e/75o7Xf8ZTt4bXGWk334Riy2YY+8fDwMV60swR2RCqqTFNSxBCyuQgQ7FXYR8z4CKP3W8Ila9PzQle5KIWyPZRSi2AWY4VbgYJLsAwam217gLX/jFBK4AdI8n7QUDOQgSm1ed4yghwwuNyfDucdEYWROjczZJQQVhXPoMqgSiDq4gu9TO1z4FnBb2sORgod3hEh1pgu4T+UZrjLpsq+Gx4cwdzt/46s7SlGu4sAY8F1kd0SqsxCb9T9t2JLsfeMQP3MVrkHUK5Oos0Ixe+vIAy8IaE/UiiAwKkOHRP9hJ1DI2PbccUfY/cua4ZX4N0sk45tQoZET5s5gD9ZKSxPunvuOcc80P44e32prh4kzt7N8/045wDAqOGWFwkWIIGC2NJCBEzTw09rGdzg53OPpZKuRUmbR5vtA+rOHi/HrQuPvtiWyC/W65b60WSO52ZQcJ2w53X9zw5kVFMI/VK9hm45FrxNrG7ZoS2U+1ee1sBNAIjglyHX9u2kK22iZ8b/6PjUWMFzqJnRE/DSefkyBdvUQLQkBbGP3iZqLIBPM/pTBvAhx2UdFFAWIkasC3JsDpYBsR8LhEbHsckW2aF1ftuZUN/qcELCAgTbfAAOZ2DgzY0dYnoBiTnv2gzbOxzN4s9laXU+ACQ7Ol6EzKa8zsn2ZoPIzayo7uXdJvOzyc+T3rsm46IpdysDIn338VWjxjeX9k3EKAISD6LUn
 qPKDBGgy
 0P3QtflWqrE7Qp5NeYPLtFgeTvcEFXJTyCnjxySK+4+gWDhmd682m5/tnPOSwBrJuNBPltoRR7XYHX4AkNwYrbguE0p/lUKfmYENkMquBMmfm9TCWIuRjE2slw/+Oslhk+agoyG9ZVB9F3+c2O0PFUpceWAuNiTFo2mJraRbTBU+xs2FMqS6gXI0yGSM6fxFZan0DdocoTzC5xLjqVmjXKozcRnE7GdF/RhWeYcibfhxJNbYdjfpHt+WNlmeGNh8Ez7yHTbpz7I2zrX9jAq+b+loW2jRehpakernXYBQjzrD72oHnFiwz360XqxUcDLMpuzUOJBCRRQNUhcJUM8h42mwRn2MXd2hbxR7A5fQNQt5/iGyHdEGKnT/k+Y22/R3gp5otgU2FlFagV2HnNgfxC/aVwxoX+1PvgyIfrd/mHUaVC80L65euLZtOujbQLMfN8RE7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 12:46:29PM +0800, Jingyi Sun wrote:
> In struct location, count is unsigned long, yet slab_debugfs_show()
> passes l->count as the 32-bit u32 divisor argument of div_u64():
> 
> 	div_u64(l->sum_time, l->count)
> 
> On 64-bit large-memory systems with SLUB tracking enabled, if a single
> call site accumulates >= 2^32 objects, truncating l->count to u32 prints
> an incorrect average object age and triggers a divide-by-zero exception
> when l->count is a multiple of 2^32.
> 
> Use div64_ul() instead, which performs native 64-bit division on 64-bit
> architectures, expands directly to div_u64() on 32-bit architectures
> with no extra cost, and returns u64 matching the existing %llu format
> specifier.
> 
> Discovered by a deterministic static analysis scan for 64-bit divisors
> passed to div_u64(), validated by code inspection, and compile-tested on
> x86_64, arm64, and 32-bit ARM. Not dynamically triggered with >= 2^32
> tracked slab objects.
> 
> Fixes: 64dd68497be7 ("mm: slub: move sysfs slab alloc/free interfaces to debugfs")

It seems the real commit which introduced this problem is f8bd2258e2d5 which is
very ancient... Back then, the function name is list_locations.

> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---
>  mm/slub.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index b7ed6a8..daa9529 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -10100,7 +10100,7 @@ static int slab_debugfs_show(struct seq_file *seq, void *v)
>  
>  		if (l->sum_time != l->min_time) {
>  			seq_printf(seq, " age=%ld/%llu/%ld",
> -				l->min_time, div_u64(l->sum_time, l->count),
> +				l->min_time, div64_ul(l->sum_time, l->count),

LGTM.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao

