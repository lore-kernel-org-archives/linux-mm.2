Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58906606A333
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZgpxQqQl
Received: by kanga.kvack.org (Postfix)
	id 649DC6B0602; Wed,  2 Dec 2026 15:43:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 621646B0647; Wed,  2 Dec 2026 15:43:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 536A56B064A; Wed,  2 Dec 2026 15:43:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 222076B0602
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:43:13 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0322180485
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:43:11 +0000 (UTC)
X-FDA: 85500217824.23.A5EF2F8
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	by imf07.hostedemail.com (Postfix) with ESMTP id 428004000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:43:10 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ZgpxQqQl;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of 33IIQawkKCIM0hy1uzho1nvvnsl.jvtspu14-ttr2hjr.vyn@flex--tarunsahu.bounces.google.com designates 209.85.208.70 as permitted sender) smtp.mailfrom=33IIQawkKCIM0hy1uzho1nvvnsl.jvtspu14-ttr2hjr.vyn@flex--tarunsahu.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796244190;
	b=r1Ixt0do/1R22NUFwe/jQipmVwC564QVVkSexfwG6KxhsQ1Pn1Ws1rJZy0J+odbRsjmAP8
	l9ObPirZFjX0UISe3lO1+n2W0OHgt5pZbtMUX1OV3nleg/YTbbEVknM8tkn9zKRHlnp8Q0
	3MJwbq0D1GYc2P0yc3WUQjUbGuwFUR0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796244190;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
	b=I2cO8yeFcucNh08Z+VKcMktFTcFAOdXP6gYbd/htjVudwfgHVzx4yTyB6a0EHJdz0dqSLr
	76jUtMSbOAeIPGWjUacOTXWzjbhM81OU3oIZmJmEfmK6cWtBGwK8r9bVSRcktYIBjmhBeZ
	Y5mK3HlULvbAwhT6/BXy2ZyW4w7nkAg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ZgpxQqQl;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of 33IIQawkKCIM0hy1uzho1nvvnsl.jvtspu14-ttr2hjr.vyn@flex--tarunsahu.bounces.google.com designates 209.85.208.70 as permitted sender) smtp.mailfrom=33IIQawkKCIM0hy1uzho1nvvnsl.jvtspu14-ttr2hjr.vyn@flex--tarunsahu.bounces.google.com
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6bb082d3146so1478564a12.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 12:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796244189; x=1796848989; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
        b=ZgpxQqQlRYXB9v9JTVlPJRaFbkAKm4X811h+gTcWqLjXLz85rBSq1ASjFZZ5ep3T3R
         iQNdPx720L0xmR7mlnQRP6fQD+xSSHlG9rW0Hqh065kLLTYVhFalb6CbP7v/E87BIRvr
         eX+ckO9vqjUbbCEZBlKeK4SquW5PE+rfaxKuceRn9BmG86tK+TWz/DdMtqm5fsErXPaO
         QNMW+u05xbBYhrZfXHMrnUU6+FmQiNMwUAvFGNejaz7ahsHdllTAcRn7YXVG5jCpairM
         w5TszTigk5nZ3ELTaXMSBhbSgokUuG5iihE4lAzaA1kFRmdSr6/K63hUwc987EudiFme
         2s2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244189; x=1796848989;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
        b=sEna9L2wuBQvVvnQW81/GAl8Ps/GN2MdvoyKGexv6Vc5HuGEVoai7YXCixT4kKRUJo
         TLRScMawGFy6IAvTecqOtCmFVCqTacksW4OBk4egJEDAfRhv4f3k8k5tvCQKF6wPbzsf
         KCw0HVY4ggUTL/KJQayuFWO8qGQWlHYDW5WDQD3nsAIHhgnJwH/Q1xLmgJtKc7mhdQHi
         3asf+cpsaXaBots2NsHFQ+eSrht9xuH2HDwWN0a0IE98yw7oCyPS0U+BeRNArbK9FzNu
         NTz48jDxHe5BMRee9i3bvLAKGXMQRNpCVeHNPGcOyEe0E2gnDfb4OmOWE10+3DLHiwu9
         0aNA==
X-Forwarded-Encrypted: i=1; AL+hErHZJ70VO2IhGVnfpWOlYitY2eMwEjC6r2+3M/i4kqKK6voWuIekzdOneZ8BXVfaNe2UT74UHW5PXA==@kvack.org
X-Gm-Message-State: APuU4Z+4ncTaa0lihD6/bVNLKYURZsw9zOCAvaZ8tYSRrB4SDcxXt0ya
	n5Z0TOZ6f6aa+rAtZvTv54Ze2MD8S74vAflVgM0RqeJxOnF8kDWKdaXU+tTk45RLIglTfh5daOF
	Q+VpoyOLBPf/ghlSigw==
X-Received: from edew5-n2.prod.google.com ([2002:a05:6402:a205:20b0:6b8:785c:1f3e])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1950:b0:6bc:31f7:146a with SMTP id 4fb4d7f45d1cf-6bc31f71491mr5776591a12.26.1796244188486;
 Wed, 02 Dec 2026 12:43:08 -0800 (PST)
Date: Wed, 02 Dec 2026 20:43:07 +0000
In-Reply-To: <2vxz7bhrvrx1.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-6-tarunsahu@google.com>
 <2vxzo6bbwlqv.fsf@kernel.org> <9huzse0imhob.fsf@tarunix.c.googlers.com> <2vxz7bhrvrx1.fsf@kernel.org>
Message-ID: <9huzjylro1lw.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI compatibility
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	David Matlack <dmatlack@google.com>, Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, 
	loganodell@google.com, arnd@arndb.de, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, 
	alex@shazbot.org, gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, kexec@lists.infradead.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, skhawaja@google.com, sagis@google.com, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: bmudk5kqbkcsde1jsm9kmm9jbwazi8f3
X-Rspamd-Queue-Id: 428004000C
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796244190-574194
X-HE-Meta: U2FsdGVkX19NoP6Acd5ueCWsM6fSr/CteQEQMz4GgSK7/rylOfruCyJFazL/lpj3O8GqFsIXR1/jWQzzdYNlOzQ7KdVjJMXUbB/Vk+Fo+pe7q6J/nBke4J3YGOq4HevANyNyHiaNxj/mNCibmTjQbucEbw8glHcc4B6VbTQb36ivHeZ5Q8SdNfRxrUMYp4DpBA7Uci0Y5wSsyFTCZ0X5dKFwDg402Jb3nKv7pux4hfdGd+zzXGRjr9ZJy8WGyhQKRnWKe7dQqHuhi6RIr/eOs/gVj0J3SMz5G3b/LX6iJ8n+jV6wDT94Rme8VBPCgDJvwHIREktzuSjatGG6y8uBlFs1igp0wrjYm/XikdlVpo50X1bPLq028duvZUMcnYD6jwLxLtLP0ZjLc6UOd6KAUJOEICCbL7/0rWlFLiMpF54zMsx91M9vH7BhB8yU0y4olfHZz6wfsoE9LwFOl+MHFNXi1WXnbu1Py5Ybdk7Atd+qTeMIA1RxHQ+7g7IXnq7MoOEyzYi/5nigDAZ1SWcjAshBQ28f2PDzk8qRixTGPGHCJRv2QK2adfMU1n002Xro9GqZ5Is6qgEsfUjf50jXe1vStcvljb9aB5VX5+l9UDMiYQyva29O7l00no4K/+/zQFxdhhxxNvWzlAeivlpXRC1Vcd9t6XciLugshkSuejEjxDkyxbiLOUjJ77jEIYC1W1nFRspIkK6zk135HbnN9+zQ/D5j/p+YlFUe/cLKg/0NX0Cmx2z4mQsE2FE4Ifu/p54genJ2Eh7jXu8bUB3jDYb/1f2e1uKmnEh1ei8uY/cRqrPlZ3T9OIm/rqC0oBpYx9vV7wEIoC9yp2LPutr110QI53EpkyX7l5mUnX7y/gmj/gM68vQ4Rt7vd/iigE0GiA7AfKBp/+wkdi9CQgcLtylwkKCn1jzrTUeUupK7zohL2vW/RwvKXaOHQ8pthc/wd8t/eZ870NqE98KNMKm
 oT5DWhNK
 j/GtC0nyWqQXEvtoRwOheaB2EGkoh1JU7/nmW8AVuBxxv6c0KCKMOW7v6X5IEZTfs3rUq0jKit3SJYIjL9kxdIubXNhgCm44JNjuLF5jFwTAhQ2tIXIFXqIm72faV3oa1+20sDTf7qHRFWrKzP7umWMMAtHramJfiy4o1lJxbuAXJzpHw1JAOe3kEkjZG+kwHuMpRIyjt3WTN6VyPr3HURfH6werekeklNb1sPG3039NMn6+KQ9op83kFP8ckUmyYe8DEP6JLyR4FXWwZQuqUgSTOY3kuBHLdGsMVYCUFt4iUx6LtwFfCOgS4iaysK6tGTMpK9/SEcVSku9auOz1mlVWoRY4Ra0mynN0Dwjp/gqYNKGByCmDT0x0p4W30QvVEYeWlA3Md/QH0dhHz5RZDC+mOJ81xFtyfZFP8LY+Iyg6SoF+ECciRwFlXwww++5+2Ca0wNtjh9iaL8c3HaDLg2DuzLIawldn30hk5hDGscATahdkhYWgTlDjg2CMnzrPt1kJKideEE5eC2oM0AtN16lUJm16yUwSo2FpaCtm99v3KdxjIiombDTyrlXnWNIkPjiNg2HpDCfeHXbP/aWSp/aAPSk9zSL7M8RznQ72S9HPiRkD+8aUraY+hgSKYMj6G1A/niKYT8cYVRIbZ8f+rIjphA1h1pN86nh5P383gulY/TwPxrkGNGsDJE1BaeRq8HGvXvPpuSZexLQLMqfVwzQWKKPylDZPLuXlLXzmmnrhCj4hCU28NSS7ahZVu8CCTj+h9mZ+Bkzx8fH9k1viJNukzLfp5tbfI15Q41BiH1EY4dIc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pratyush Yadav <pratyush@kernel.org> writes:

> On Mon, Nov 30 2026, tarunsahu@google.com wrote:
>
>> Pratyush Yadav <pratyush@kernel.org> writes:
> [...]
>>>> +#define KHO_SER_NR_FLAGS(nr_required, nr_optional) \
>>>> +	DIV_ROUND_UP((__u32)(nr_required) + (__u32)(nr_optional), 64)
>>>
>>> That's not number of flags, that the number of bits in the bitmap.
>>> Reading KHO_SER_NR_FLAGS() would make me think this is just nr_required
>>> + nr_optional.
>>
>> I could think three name
>>
>> KHO_SER_FLAGS_SIZE
>> KHO_SER_FLAGS_LEN
>
> This one sounds the best to me.


Just to be sure, your choice is KHO_SER_FLAGS_LEN, right?

I will wait for others if there are no objections.

~Tarun
>
>> KHO_SER_FLAGS_WORDS
>>
>> which one is more clearer?
> [...]
>
> -- 
> Regards,
> Pratyush Yadav

