Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD93F606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d2StH+bj
Received: by kanga.kvack.org (Postfix)
	id 444B86B05B1; Tue,  8 Dec 2026 17:28:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F5CF6B05B7; Tue,  8 Dec 2026 17:28:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30B3E6B05B8; Tue,  8 Dec 2026 17:28:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0FE9D6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:28:35 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 96B4340221
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:28:34 +0000 (UTC)
X-FDA: 85522256148.21.B13CF5A
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	by imf02.hostedemail.com (Postfix) with ESMTP id B078A80007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:28:32 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=d2StH+bj;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf02.hostedemail.com: domain of ptosi@google.com designates 209.85.218.50 as permitted sender) smtp.mailfrom=ptosi@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796768912;
	b=yBYyeJqK1FDAkcXUF1AkojP2uYcEV4UgOMxLXlytJx+8ZcK8s4nI3mz52dDPoB7JE7L7He
	RIxT9+Lf/mM9NSTUkgED4ZnZuacbvVX5LCzr4s1Hg1oM6f2Qmtb4PmPaSW+sMy5bYcLhRP
	MysIYCtFo1UHQHEpWM/CtLiHPpdyt84=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796768912;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y+klesjqG6C4/xzun9qXFrJAdLsPcQ8FYR2RHhyAZSA=;
	b=8O953LNLLBnl6p3MB8bOG0PQnMEoWNnDlLYfKPmjN5E39VerrxqDZhLQgr5EW1cVIbf+sQ
	uOMbc6TvoRJR6ajcbeUIR+YMkeZvLCK7pq+6xiM5rcSnus40cT9Es3DNzzlqwXnhowGjmQ
	HltRWGuZ2G/NkMTb55gl6Mv6/Q78+yE=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=d2StH+bj;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf02.hostedemail.com: domain of ptosi@google.com designates 209.85.218.50 as permitted sender) smtp.mailfrom=ptosi@google.com
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5552e47aa3so33200466b.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 14:28:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796768911; x=1797373711; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+klesjqG6C4/xzun9qXFrJAdLsPcQ8FYR2RHhyAZSA=;
        b=d2StH+bjMz4JD//znqVwPd6Jx0RRGaSQsuX7/fSvhZCAqyR3d/mZ0BtmssRqyOZUQc
         fVckj8Krb3gyKyXkuTsjQru0G9nolHxFb7odNlV8Xa9Nvb4YlzQXKn+Bh4bH78pD8xhB
         sLRUqgeVbXzb1eLYBv+JOmrRfF9TeZmJFRRRVoI6PBoD4wy0BBLbT2UPgwuMr6i8Aw4Q
         qd4pLWbX6gud4EjwHSwUYHP7whL4ueNYtROyghjAi9BdBZhZwBWRuuK3i31wJuwbrk2R
         0ulNXYx2+DAXv+63ljoiKWLyVDf0+Ukjk3xynqd8fwzH54G2XXoTfQnVCokAm6guhNvs
         zv4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768911; x=1797373711;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=y+klesjqG6C4/xzun9qXFrJAdLsPcQ8FYR2RHhyAZSA=;
        b=2nQd0Z8N+eWUtOEoKQqP6rBWe222CejomKsEMBPmOgFLXdPAsIzHkcurBBHR2UnMq8
         bEWFpux5kCWTuhEtD21v4X2VHsn9thHc2ghJKJ71zmtrVNVid0EJZi6Pc5+mN4AUL+9j
         auTFOS3R5tsbVTPb7r+pcSRqkNzglhaqNV6UFcJ+42aXXYfo2NxCLx/BxuQiN4zzzHoo
         nYgv90DzWPojB1V+VDKEL6dqVJb2icy+P5z7Zup0ce3i25UbkTQtw0CG+271n+R5Q1ty
         m0RjYxQxJSiCHCYn1i/BFt0UdengvaxbYBs8t0m43DWXKrNYhprrx4KzRmstpEU3bPQw
         /UtA==
X-Forwarded-Encrypted: i=1; AL+hErHWK47Ij3wavjcH9r4Z2WteoJ0Mir5fS0kaMmXIH8RYvwzUX4p6PltFSKklpM/hnqs1YbfE5mJWyg==@kvack.org
X-Gm-Message-State: AB4q+uFVWStCF5krVPNBhquhIqn7FtluXhL2GOQg0uL1RSLn7GVPHNXH
	fGChB8a2fD3/iJ9IjCG/MghlrCKp59mbEGAI+IKGVJvh/lwruqm3pJwsnGTrTMHXwg==
X-Gm-Gg: AZFdTZf7jQaO1Hxffp3NuM+dQLzp6Xc7D9xJ2a7sycPvCFfNpweyscwPx8QaJDWbw8w
	KiuTZP7IrqGco9RdVeUhh9EPDmj6bQApwi7nVoJZ3u3pr4kwAN1RwfIi/0Zt0xwkZugWJ/V1B7/
	8Wfd3dtN5fuala7xHH5kmAuDvZjcSUYkNGjo6Gy/zxXw8CmBi45FmqB9MD36QVSrZupgbAC5bqB
	Gd51IBpcJTmWA9Pj1KFSX0sL+boIGUELx+T5zRls87+1XrtxR8q3gu1OsqELroQQtd4xmwLJUIr
	d3UtE8+rcLJvpDlhWbYgNJHYcgbdnMr+gcTV1E4bsc9t+ZqXwF5+2KcC0GlzPOO6S2efbiYx0pd
	79ii3mVq6k43QPQvc5AGAF8miiTC5MEP1KTnJx8/xBb+K1Hndlmm51F8tTapJmhgug2CAJG4pWy
	5T2RV5bl1AnYCWcvi/SP68zCMunn0BEPsM3rt3L/MaELmkdqchREUCwmb8CALgoterYzsPu5OeE
	asEUDb34um5RcvVAO2Ab6qoAnZqKbj+r28uiiJOWO/QSn3P5hXDvpyMGIWPKlQ0koZrw3zgNFFu
	THc3tFg4VKsHvlTsBNzhtCJ0w3zAYQbMBYoS0S8CrrPHLNsWK39+i8DVAUxw//WF2MryWJTjLXv
	3dAqq4mjF
X-Received: by 2002:a17:907:7917:b0:c55:66c3:72 with SMTP id a640c23a62f3a-c5596236af8mr67897866b.11.1796768910732;
        Tue, 08 Dec 2026 14:28:30 -0800 (PST)
Received: from google.com (202.70.147.34.bc.googleusercontent.com. [34.147.70.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c98646sm17510066b.79.2026.12.08.14.28.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:28:30 -0800 (PST)
Date: Tue, 8 Dec 2026 23:28:26 +0100
From: =?utf-8?Q?Pierre-Cl=C3=A9ment?= Tosi <ptosi@google.com>
To: Andrey Konovalov <andreyknvl@gmail.com>
Cc: Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Alexander Potapenko <glider@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, kasan-dev@googlegroups.com, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org
Subject: Re: [PATCH 4/4] kasan: unpoison vmalloc with page-granularity
Message-ID: <axhwxRrbALCq1Zto@google.com>
References: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
 <20261201-kasan-poison-pages-v1-4-6b262a1e4c2f@google.com>
 <CA+fCnZenGVUkpvcn6PigumRk=aAG3CnZTRZnFHuFj2bXsOn8Cg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CA+fCnZenGVUkpvcn6PigumRk=aAG3CnZTRZnFHuFj2bXsOn8Cg@mail.gmail.com>
X-Stat-Signature: maynu7pa4hcsqgeuagsam19jc7snf9qf
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B078A80007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796768912-664759
X-HE-Meta: U2FsdGVkX18kVL+pntybson7sjxkvcOOsJkCYcMue/6BAw3VE3aUOHGPHLI2irdljDVYujBtVKpwtB7CAJrYVfI/1qlJWNPu0/Zc8DZFuJm3S9qUuZ0G69V3faDxPzLxSPC/TXWQtofCCUUmj573tV6QwrpcUogVrYACi132NBrh8sVurzfoHEJd0dVOY3HgNCFWraBm29C6VbDsu4fhkIU22+vFNcktuFroRbsd8EwpRAAU+VPaPWnqBZ6fryWU5SF9DcPUseG2jcRe95aoy4WMNA28xzVWPCJVljTHHx7k5DCrNRb6u5JI6cimC7DgWU95C76cR9w24pFekZOAehfPKo3C2wHUojXRl3P0+r97pJIEZadjiNrrEJGP9BOEnP8nrBr5r30q3vTgswcVEhNsHRP2KCSEu1zx6RublpvCKKqWbBTiO7vdnlnfxE4+5i/E6YmEsaOX22bmN2+CE1yHX1JkzdGn1sAnlXmQpOQEYcHKhp+j0v+S8Q+i/fmJh1PX7OoZ1ck8s7HIhchZrfII0DJE4+9CFkRpMvBqfHaSZZOXfh7hz0sU1npj/3cUt3kxrRQr7KDkjDYr4iHpL8Vijwez087FwqCR8GlmQA9MlQuRus3I9E0sf8G04g20K0Q0O44/ztmeFbDP0DxLoS0Zdjq8LNh9JRUYguuSriT3ZBp3h3KNNZgheLvnkqUUdBiyDnCc+LMH+02nO7meE1DeQ4ATsh9dqmt41LZQ/Eaw3HmV1dbruT+a5Pz52u4U0U08gWc+pSMoC1/Te7QdMaM9rQ4ZB8AQuRY5EH/iq+QC7p/xLszKSudqgl2Lcmylczc74gqktNxUWPj7SIXn0pQmvW1PyFQKdqRTuVH/ZtD6T2ytru5PoQAR+tng79GWBy/fVDNv/lFLcPATEG1qBtfoX9oyYTt7aGxs0XFS8zNwQ4ftBEc998O5Edc9fjpRJEWd+7THmCK+Siw9ggz
 MhBsJskk
 WNizoPS5MPfPDBg8MYYyLXVzk+Ok4C4oSm5w9ealB05H/xnk8wbWgniX0L+IqvwhaBCNwCLvWV2+eakP6VkUjBnZJRXfSYmj6CZgFZVBoZwskTnEunspq/vHwU4tfN7/FrCNJmDmxrbMcdAq3kuOUnbD6jbWS9KXJnDVMMR3tY7KPbKv1Sx5FiVzqww7zHndoz57t96zokqUcX4zQYVIyfIUbGXZJuaU8738Z4kwkulz8NngSlZVzbzxpuXRROCVKtgVH/CCaMT6rAC96vzXmc6KY4/6oUzrRhw7KtnlPBYtk0GQs6qaaalJZ8pmsbZZ7M6mqTCGEZ8Q6c388C/6/6BAn1rwfWsS2uB4gBBLYmrIS/zidsG/nKwdAYhS8IXwWxGELFpDEEhs46qEdsEiNFFTNkcqc8CvC1lqu2PsQZMfrgQIqw7iEgIpgaStTxwJ/YrIFvD19VTLoUIoc2T2Lms4CSPEVzGMxenk4lpy9uz4wdkhVdTZ671XhABVxzdie8jaogWF7eeXMYH70KhhVYtifgYJFKA69s+Sc0VUYAJ0b6FR/XGWSKFK8kbgWrlqQsR2O87Tho+Kn2G5yAJOGIHbFcId2iUPHiEQfntHfk+sL0qPMdAAHh5R5+F847n8QVXW9QwSnl4GUwk/5mKxvBIVg7982dZm0Arf3OiJBthBZ+aDZ361chRVxx6kQKQRBmF1F
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrey,

On Tue, Dec 08, 2026 at 08:50:38PM +0100, Andrey Konovalov wrote:
> On Tue, Dec 1, 2026 at 5:00 PM Pierre-Clément Tosi <ptosi@google.com> wrote:
> >
> > [...]
> >
> > diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
> > index 8efe6b1f88a7..c25268b76569 100644
> > --- a/mm/kasan/hw_tags.c
> > +++ b/mm/kasan/hw_tags.c
> > @@ -331,6 +331,7 @@ void *__kasan_unpoison_vmalloc(const void *start, unsigned long size,
> >                                 kasan_vmalloc_flags_t flags)
> >  {
> > [...]
> > +       if (PAGE_ALIGNED(pos)) {
> 
> Do any callers pass unaligned start? If not, shall we WARN_ON() on
> unaligned start and then always do kasan_unpoison_pages() for the head
> part?

Yes, unfortunately there is one corner case: __kasan_vrealloc() on growing
reallocations, which calls __kasan_unpoison_vmalloc(addr + old_size, ...) so
that it skips the older allocation while unpoisoning the remainder.

I like your idea and this motivated me to look deeper into __kasan_vrealloc().

Specifically focusing on HW_TAGS, I note that

- its call to __kasan_unpoison_vmalloc() really only needs the kasan_unpoison()
  call guarded by kasan_vmalloc_enabled(). The poison_[page_]redzone() and
  unpoison_vmalloc_pages() that follow are wasted effort because the first alloc
  already poisoned the redzone and marked the vmalloc pages as tagged.
- the shrink case calls __kasan_poison_vmalloc() but hw_tags.c makes it a no-op!
  As a result, I think that OOBs could be missed (TBD if that's reachable)
- the grow case uses round_down() instead of round_up(), I'm assuming because of
  the lack of a kasan_unpoison_last_granule(), but that makes HW_TAGS re-tag
  what used to be the last granule twice

I was about to suggest that we replace the common __kasan_vrealloc() with
"specialized" variants, like we already do with __kasan_[un]poison_vmalloc().
But I'll first address the above issues in a separate series before introducing
the variants, and then rebase v2 of this series on top, so that we can drop the
PAGE_ALIGNED(pos), if that works for you.

> 
> If unaligned start is possible, we can still use the optimization for
> the middle page-aligned part, right?
> 
> 
> 
> > +               unsigned long nr_pages;
> > +
> > +               size = round_up(size, KASAN_GRANULE_SIZE);
> > +               nr_pages = size >> PAGE_SHIFT;
> > +               kasan_unpoison_pages(pos, nr_pages, init);
> > +               pos += nr_pages << PAGE_SHIFT;
> > +               size &= ~PAGE_MASK;
> > +       }
> > +       kasan_unpoison(pos, size, init);

-- 
Pierre

