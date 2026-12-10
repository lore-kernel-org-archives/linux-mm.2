Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A9EF606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It6CwZcO
Received: by kanga.kvack.org (Postfix)
	id 34B016B08DB; Thu, 10 Dec 2026 12:10:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 321E26B08DD; Thu, 10 Dec 2026 12:10:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 237726B08DE; Thu, 10 Dec 2026 12:10:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F2A846B08DB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:10:19 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 44B33160794
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:10:19 +0000 (UTC)
X-FDA: 85528711758.22.79EFC5D
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	by imf18.hostedemail.com (Postfix) with ESMTP id 5A93A1C0013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:10:17 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=It6CwZcO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.42 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796922617;
	b=2ZtOH72H5H/gdt5Ro6FhTI2HdmfsVDggAxzSQFiC81ZlW+xNutzTcolUprfavmPs9Uet6W
	Gpp2EiQeIrpaQ5i0KTxxgbXL1ANbiPXlHQO0oHIPZqWZwov5sSFS4wa8QJsfe9WORc2fyI
	h9aQOON0vSXnA87awcq9FF5p8HSG3q0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796922617;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ASSewHaq0M9kun/y/V8Cy0eNoU297y4doxlVQ5EQE+g=;
	b=TVVRm04oddGph4uctTNmXzrgO62cVkxAX7Hq1SPXV7TdZkb9aPcKFJ1riIYe6Kiy7oaObr
	nZ9nWFGgfp0qxXNf+8aqAiAzmghmb6qXJVLBmmrPwWMbrqW/AKyKthzOsCB07awGwf8PiG
	YteO+5cu+UBNZMgjAvm0OOSV6TXA588=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=It6CwZcO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.42 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c530a7692bcso5137266b.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922616; x=1797527416; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ASSewHaq0M9kun/y/V8Cy0eNoU297y4doxlVQ5EQE+g=;
        b=It6CwZcOcJz3nJgP8dkdvOh4dXl4jFMLcIqTbDdWDPnlEArnweHnW7WGyiIoPSVM5c
         ccPWZNORO0VSa1dPgDCTlROF4KnptWJmrRYakeoV5BuvOtfb4XgqizoIkUUZv23SUxyv
         T7MwStrfHUcbvv5+FWOIaH8mv2BNyftWA+gpQYiGuqSc3fIYqKhBjXXNj1xWGkcjAVxU
         GuUEmW+YQ+IRrBpS2D5bLGhq+tJEI4PlOKiBPjL4xa5CsAw1h2ktbgwSo+OYIViDoe+C
         nNXPFjA4rv66sKc6NOVEZKYMRedBDpd7LOtwINLbIcFnTaBL4fCHdKK+aBg0kJ6dJAB4
         +WSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922616; x=1797527416;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ASSewHaq0M9kun/y/V8Cy0eNoU297y4doxlVQ5EQE+g=;
        b=f3ELQvcxOFPsEQYob+Bweu5+eRKGglA5Toy9M8QV1xPDWqC03vZIyYQUcbfyCWclW9
         2zDxkeGRSsZzcSsvODAVdT73LJFfrLC7nJPMv56dzdrGo2CxafmybN0xVsIlXJkqfJtg
         fJJj7CGkuaFyxMCbXA07LnE9VdFYWU5hUYqaSUKBfQU84idmEz0fBu5N0Iptpjo4SFhL
         PpxoaN0bVbqSP6rKft+HGKZvaR5807tQF9mrhe+1Dc4ufO8ztCEUqC6L9Rk7Trlu4bPk
         fBBP3GyQyb4jCioeqYNpRqzeqr1gc4ytLBXwd8HYVV1/j2L5tTjxEP/LuHAo+zyOiNnA
         2RRA==
X-Forwarded-Encrypted: i=1; AL+hErH9UPdemPuO87eGhjC84bEM0VSAiVYG8b/+QdgoaltpEthiKSikTeHN6MvBWJ8Tkq/o4Gen+w5Zbw==@kvack.org
X-Gm-Message-State: APuU4Z+aA2+If8xTnNg9o2DmdU9sXaRSSBFIXn1H9qTqF9pkx7V6YPaC
	tS0+f4bvxORFfjTl3ilnsOKCr5uSqLjmLAWfv5W1S0YwEHNsOcTEIkXF
X-Gm-Gg: AZFdTZdFNIODUrzdmqrFbqeU177JFdxi2s1LQstyJBzBKCcC0B77rKh9O1QfCkUdBis
	vtk2+027BmeuNSeYlHxgkZwVMne5zpejfuLkyKSwW1Cf7PAOmxaoKj4z60B3f9IvlunaOsCl0gG
	8Bv+hO0ihX093HXH4VzsDM1uYbhY/wPitQTzN041DBWz5SxD7B+C8FPZ+ckN7O1aDevDrpycks3
	eJe2cI5qR03tNhvyBNFhywe74LMlOv9BkpKJGJvSBaKhVwJplv+b7pKE1eMQl3JLDfZ7fMxjp78
	/AbbeAb/ATsCIpp2C0OVzsKGOnGP7HFHtY3dxGEtp8u3CLIceEMofyCSVwJPlu0jBcK2385Q+eZ
	ks2PhZP9NsqG6YAnXJqiQi9STCoV3vIjfRTzYAQ5ohKz/PMcy6rHs/Kw02ZaG7xNm0VKhAbTxVD
	WwmmbiJ+tD3X1RLLcS1098rhdeAob+hl+/QMVrpb/hzvunxeULJJ9ubkmv3o5/SEUk+isfgfULl
	uCNp/6EBWinZRImcDehopZY3ww3EFM4KzqFS0IUdRKicFRURSi+2SvGnBrv7c/JgZBbMQ==
X-Received: by 2002:a17:906:3e50:b0:c52:4c56:bb56 with SMTP id a640c23a62f3a-c559609994dmr411392966b.29.1796922615643;
        Thu, 10 Dec 2026 09:10:15 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7a18sm213919566b.29.2026.12.10.09.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:10:15 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Thu, 10 Dec 2026 18:10:12 +0100
To: Hao Ge <hao.ge@linux.dev>
Cc: Hao Ge <hao.ge@linux.dev>, Suren Baghdasaryan <surenb@google.com>,
	Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com, linux-mm@kvack.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v6 07/10] mm/vmalloc: undo what a failed
 vmap_page_range() installed
Message-ID: <axrc9EENNEUQMr7m@milan>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-8-hao.ge@linux.dev>
 <axmSYSASzxsGQLou@milan>
 <2f703c03-fe7e-4eb3-b39d-2c80f79d0cfd@linux.dev>
 <axp9dfB6gVAGu0UH@milan>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axp9dfB6gVAGu0UH@milan>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 5xm5opmddgigiptu18iakm1detmr6wgq
X-Rspamd-Queue-Id: 5A93A1C0013
X-HE-Tag: 1796922617-84462
X-HE-Meta: U2FsdGVkX1/4mOODvotCq34FFrzGkgPnYstNDrhllsgO41VU4aVmISU9HOiXyqrTb56KOWKrr1zgWBJH85kozjHNtlazrLbMsC7Dscochab/1L6lj+QYQ+JzgOPfdDi4b12SvRWAgzwRKGFU4+K6LifkFoR5dSHa++7de0KfaPhq2caZnKl07J7dDdh0RD91D7UpEYgKV22HMW4dTJYeHRunMI3vpx1yQ7KxhA8oPKS2XtY1E2k4mNQIdAERHZbZdvzh4p78SuYm0QQMPbEoooSVO/BKEQDbHTl45N75MvQXB1v+EFL2oimwlr/J4ki1HS9t5HjHkkutGP8z3u0dvhNnsloqtfEZO7zSXw7qAVMNfUfnMT+LYlki2Y9lxr1Zs48MI9FXisaTNCyrYInMXujut6Z21g4MoyVgTNVIvgU+J0gAOVkDQH6WbfuwLmII1C4z/2AYOmpdcuS9u5tpuFTfyCpsghdoVa67aR5IKzaeMhWSFvtmK6K/KbJBPfOxqdEBAMsHRGzKspztyc6WXigWH/Akc2rQtGDYfSSrHIpiWWp6qeykrTYvUX7s2SptA+augvtecgVzYPzR/ehgVYcqT3ztukui3HRgSxJCF74d70TcxCtnRmwOIV/7eaZyV9TguOoqclDPaw0hSx8faGh6wTqmkz5Pim/Iv4OshxBomuWgbm717phypR0KfAD/CgUUE5OHgjZ3muoSs+/jGBpDcAXtMejgiRkxtpNfgk+LpNQwUd61xMlaRp/hFXv44+YY5bPdUffydZS1Bebj/elFu2oeWc8csKPbqNDPoke9mSpasefPLT12KpCwohecOJPz+yOBzo330G+1JHnMJ6s/OGItrI4x2k804BEA7HjYQUpzkPdaHjwIfF2uJ048qoknZpMUFC1mTHiziVcEVHga6Y2fHMT4TcA54tZHSyfe/bcx7DTel1KLff/tm4QoPAguOio3Rw//z4HYCAZ
 xZT+yJJT
 fUJeIKG+6A8rr6v2RHm9utKZWkpx2Dltvo5+skL9+qlBkWBDzsKf86BBEGShevEHP6sNmbM1DOig3cS+V6zO7dK/+UVhvELJm8GaXDQ48uybb2rj5UnB1CO8FRCTBxCy4H6sVAHuJZ1gUx0SjVot96p9HJs28aMDwCQ11Eizl7suGysllAozO4FBVmfi3Au1KOptm1A641Sg/r1OOGKlFbmi76olGRzXKSvuYJQRT1agg0yn28II0R0d9Ci98exP5KYtp3ugIdspcrB6e7Is9KouflemJKBLweB+9cVEvgeC+ESgrejKUEV/io5CEFtagsPpXR82m8W81qBiy2XHoWM4MUKF0DvXeNpRjOgxVK0tQ9FMdF5M3vdlm7PYPdV3frC9JX+DkljdeK5kCSoRx5jC5z1FsKCMtJwbVxpVvk4TOQeF+7DL/Y3Z3HWpMwTvFtVZUeNoffIPjRlcMkrBj/HV0oXh1fNNMlGNoF+0Ahg7YBTbvVvT2w9dfchFhFHwBZtTUX0kLIJIXgU2fUZMHH3X8HygLpJQiwhwC//83En0HoDM7tGVuMstfkoMVSCW0hKriHyahwfLuwBiMembdcg3n1nN/5DVtQDJgwGppHvQxdlJ3jFsOOyknNRjh3X0Zce49qDna6/sb9NJYqZa0SKUUS/OpHsVvz/oYYFKY5o4jf9tZJkzmsapwMW2lisM/vvJvFI+nbCDdvimUOMOqv+kZyArq0pI2gJiFF9grSf3b7QWf9/a0WfZ2YbSdHqwVHl3M7FccA21euUXb2Rg4ZMJVUXqSguWxfttzDOzoKwapPoRo+T2aiL58Q2ZtPm/V2Y0J
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Hao.
> 
> > >>  int vmap_page_range(unsigned long addr, unsigned long end,
> > >>  		    phys_addr_t phys_addr, pgprot_t prot)
> > >>  {
> > >> +	unsigned long mapped_end = addr;
> > >>  	int err;
> > >>  
> > >>  	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
> > >> @@ -372,11 +384,26 @@ int vmap_page_range(unsigned long addr, unsigned long end,
> > >>  		return -EINVAL;
> > >>  
> > >>  	err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
> > >> -				 ioremap_max_page_shift);
> > >> -	flush_cache_vmap(addr, end);
> > >> -	if (!err)
> > >> +				 ioremap_max_page_shift, &mapped_end);
> > >> +	if (err) {
> > >> +		/* Undo the part the walk installed before it failed. */
> > >> +		if (mapped_end > addr)
> > >> +			vunmap_range_nokmsan(addr, mapped_end, true);
> > >>
> > > Why do we use vunmap_range_nokmsan() here? Shall we just remove PTEs
> > > without flushing? Since the mapping failed and should not have been
> > > used.
> > > 
> > > Just __vunmap_range_noflush()? Why do we need to flush the caches and TLB?
> > 
> > Yes, the mapping failed and should not have been used. But we
> > cannot guarantee that nobody maps the same address with different
> > pages later and then accesses it. We do not flush the TLB when
> > mapping, so the stale entries stay wrong until somebody flushes
> > them.
> > 
> > This is based on my limited understanding; I may well be wrong.
> > 
> No problem, i also may be wrong.
> 
> We have a reserved vmap address space, i.e. via allocator. If we
> fail to setup PTEs. Do you have a real example how, when and whom
> it can be reused?
>
OK.

<snip>
5.10.2.3 Details of TLB Use
===========================
...
Subject to the limitations given in the previous paragraph, the processor may cache a translation for any linear
address, even if that address is not used to access memory. For example, the processor may cache translations
required for prefetches and for accesses that result from speculative execution that would never actually occur in
the executed code path.
...
<snip>

So, TLB has to be flushed.

--
Uladzislau Rezki

