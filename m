Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4C4E606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 03:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q/WXCnwT
Received: by kanga.kvack.org (Postfix)
	id 8FBCC6B05BB; Tue,  1 Dec 2026 22:33:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8ACD86B062A; Tue,  1 Dec 2026 22:33:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 79BAF6B062D; Tue,  1 Dec 2026 22:33:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 481EC6B05BB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:33:19 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2323C401AE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:33:18 +0000 (UTC)
X-FDA: 85497622476.17.509A2D9
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf30.hostedemail.com (Postfix) with ESMTP id 19A598000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:33:15 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Q/WXCnwT";
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf30.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796182396;
	b=EqIs82QUonyKQWNeFAqsbXOoBsJIeqcVP4PA7X2Xzo8fzz1UF0uNVDN5e8CSwKjb/wpdhD
	565r/L2zqWSpINmMEdTK5LBRH14nQuw1LuvGLRRlAUKtAy71UkDb6T9QV0qdKt62/1IqUO
	ObUANd085J7ulMadHcushL53x0Ux2wk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796182396;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ns9ZvO+q2Zb0/noFB0eHGT3WTei+UyEJ0PT1Nvi3hxU=;
	b=uVSS0f8In9/WKyMC3I7DwwMYR+lu0Q5sF6qap+co9qK6zoGwHdsf0D6ol+tkOpvcLPp3g+
	o9qyhkFVL3oR3AtzMo9OHLObbqkV4499hLonE29e9ZbcMlxs3CHGzJwdhboxVoq2McjUep
	1Z8g+qwxHXd5+RtLn43ben0aFDbyTDM=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Q/WXCnwT";
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf30.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so108217385e9.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 19:33:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796182395; cv=none;
        d=google.com; s=arc-20260327;
        b=s6JU5OOjyyukJMEkgwrpjafouu0QqXb6locYqbHdnVOeS8QRSDk9hMP+4Mza3EZNlm
         RjfRGCyRZLMyck01yQNyx4qOdrwDuRLtX2wEEKm5VyRimmslldjFiGfpY/0wQbwleVog
         SC9uUu+77YLnZVirK8blZaI0hpsQYzVZv3juhnFHh9yecARbXyGYcqwyjSst8TDL2a+f
         wMx+RGy9z8elY5sqluaoFHqgcQNZt0pS2DiTq9Oa0LimNjXLKD8bg3M/G10Mh223gnrG
         Q/XshtdBRAXkkekNGIb62R/qkr0iw2SBFdSG25mw2Ewv+KGCHVcw5/BMd2Y0FgM3vSer
         JYcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ns9ZvO+q2Zb0/noFB0eHGT3WTei+UyEJ0PT1Nvi3hxU=;
        fh=mF8jCAyZNieLJXR/BPT9ks3VS8Ur5ASvoaMM8GpMNHk=;
        b=NKHohGVwKT6MoyRN3eNKqMIRFZbe1jEWwlbUSvGgag/F0nMBZ2MFvmQz6OwdQZX4T4
         JlDv7xmWl0QQD6ZDX3Gs/zx48D+NUGSamRYw13QrSOkLpJpmLLTs+RH4wReiLBYNtz7A
         u4oDpg0kwYumwwFFK2YMPVJm5tuDqajZrfBpMDDD/5yzgqhnWKx7nSMXIB+zckOlzacy
         UsmzrTsVZIxpXQNgDm0cSqcqsvtNDpZeEWFpsmrTivSQ6jE1HlbTmtD6EO76xhKZoukY
         5PnFlAIcEK6AVjamdJ+l17uI7jE9JXwlzv9kpVS7nRdy/T+M2wsq5EMaKVe7ByZbtx3r
         +VVQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796182395; x=1796787195; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ns9ZvO+q2Zb0/noFB0eHGT3WTei+UyEJ0PT1Nvi3hxU=;
        b=Q/WXCnwTW+6Jppa/E9qHmwZi8cI8xyz8Cp6VC91ipm9SXynFwLIl8d4HQgy2YnyJ9n
         G/ye1u0xPMNHJmAgppdT8uXrJsNwUb44Q/99XEyfZNckQKwFT2wOKEENXMItsrVxFavg
         Nrh0NQ/H37BIPZ4d/nAN8rvO+CfLO0imRxde8NRF9kvfk1TOKJVYmXOhCfs6tg2Oas1A
         IuxtQvAi28nJWTgmIPEv02+AKbCdb2rHTT2w39Bo5gN0oE96PrMpDwRoUbBpgh+UtySm
         3yzxqPgYMkLLPZ7fLJfW3FrH1ofenjTvb9oSZsjSr92DUgEnMYPnI8WgtJYYxAf70JUG
         KAjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182395; x=1796787195;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ns9ZvO+q2Zb0/noFB0eHGT3WTei+UyEJ0PT1Nvi3hxU=;
        b=IjXIdjxBSf72ETHCbflXVObcbYfgoRqa06h6PwozFGrG/0FvmuT4CeZowdDTn0DNaT
         oD5xqPUFO4GUWI7SBO5EwuGgO1Bi62PSwQcMC78e+3COTvpmiCVVhvbzYhb17+1Ie+iB
         52ahfuUIVMYGayaxdWrX5uVtVjWfHqcinft06T59B8wbujxSDQMxYUx9ZOOtUHvPpEOo
         519IIPqV07O2BlEDZkS+skV9d+qC9LGl3l6VcJesr7zr6fXphuMRQqI5WbcI6aTNZZEe
         rdz3kx0HjVo/b1KtAdy1EVNVTu5bQmdENmMvVx9rFgIxa1Qf0O0TgwoLp41l64ACR1mD
         dsmw==
X-Forwarded-Encrypted: i=1; AL+hErGmnu7xItmk1Ze6sCWo6mQoEAgSNlclSx2ca6kbI73KkPqLmKzQLX1KtgZ//4sZjM3sEHkZ4q/kvQ==@kvack.org
X-Gm-Message-State: APuU4Z96en8YHJKYHEkkfVttmvu5kTB0CtjcgcBGamKghyDJ6lhjgnzb
	M0yCfnVDrojHirTuO6cah2lH88M3GXHVCNu5ShdACxuUPVFqKS5sqMW4lmKhTFTnOJlTLzarEVu
	jsRHAvSVTAfka4nLWzSVpnJmxB8++wq4=
X-Gm-Gg: AZFdTZf2hsoamPEg8GoYLAeLWhpLQVfZ2xKeuT6LCQXHdPFtR+RVCs98OMwaan2XsJY
	KGA0B/0Lq50WWWJG85wM86sT/n4sSxjHN85oADhhHEE837L/khb4vP5TEc9SssxANQPCakwLL+q
	FcpM9wYW1Yx87uHusFFw3TcajoU3uu89ji+XTC6VKc8unhdTWthpR/HE4PKgI5uU8FYx7vHbsaf
	aHW0+ehJWS1Fk3/56tbl8oYRbNxptO6xwyC7LFgvC5htMOSKVlTonbkQ4GHzGHuGQ/0r4NFU2q6
	93Hnox8x4lPctcLFsIE65y6Bejx2Tf2L+fhEtdkrpdMqi1iU6zljGtSm7wDgrVy7fOtNQH0LZZz
	0arbEWmQgqpC106cQMVkuJHCu8OTeNcZY4BhJUqTIyQzewWuHhof7G58B95VY2EX5fjBOWd+BIr
	nkTh0bWnhyKauXSfxrp3ph5ODKuYiRIFjKbf93dfkSM+Ot52miZQ9q
X-Received: by 2002:a05:600c:4504:b0:4a1:9078:911 with SMTP id
 5b1f17b1804b1-4bb888284d7mr797283325e9.31.1796182394472; Tue, 01 Dec 2026
 19:33:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
In-Reply-To: <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 1 Dec 2026 20:33:02 -0700
X-Gm-Features: Aa3M54pbmkTEhEMTW5kl7DkpdS242Vwv8bWnjgnvROhTCHb3nffZ43WauX_y828
Message-ID: <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: a1nso8ryxk448xih5jmai4o6pdc3c4cj
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 19A598000C
X-HE-Tag: 1796182395-813209
X-HE-Meta: U2FsdGVkX18b3ASLLyrhd/QJPu7L9MBO2qhnCxJikqQvnwVGTHdyMh79ggXTzEacCFdkL9mBm/wIxDNceCpYJRHSioEhs/TLTsBI1OG0FwZ67JzdgFnwXDShcKjFUQKAU/MbYdFdYmdrmCYM9P0ZAuNWQnEm7sfH7k/DDNWZapf7+sGgeTMN76/botbGFhsmgH1bf/0IBFmtVNvzwG9pxXmpJ2QrTmoxLxTeQ6b8yGQETdCNxHfRnRP8ism993SMbLDkRzhiP60DYURQNJtjXGN9cGfleEi03MyctUOhIgsnZ01/KFVOltV2CzsNhERRXcDwOkktajlHh3zgk4KgFwQBkyBBVREmI+Oc6nzHJqcaEi70pfbGr8m31gjTwwOeg4djD/Z+89bINEJC7Pqufkn/0eZNFyq1klQqD/qY9xbv47/oxq2sX8Qb6qLVk3gIy/2xaqtJ7f/3GqVJWc0lFRCuRMfNVH1ssZ4hVFvVPbtMdv2OnHURsP0Azf1I4GW6d2MXmHtklUUjKUqmcXUiQs5oK4KHp/9Eh/AfFCymwpCdPGggT9B3h7onTna1mUxE9eU5+fG1ePoGnerKaK2DecK242CF3+NlKT9wds+aRtxzsBalXoRMYyAOzEbttD8fvJYKHW7kBwxhHQCgcoiJ395uLqAREuDDebpnCilJgp5D39oTispGu6RPREv5Z3hW5W+BYMZ/CYMiCLAtKCCwzf9h3XxUov5Ok3nip79TlP0n52I+9sMdjqfP/xIDCHjPlrk1setQLDgPf1vkwe3Fhu+A26yS0Ng8HgrbKOS1nW3r7R6jsPZd1NTmTgpDF3sqARTXcTkvU9GZmUKHrXeHKnBok5FVkd9sjRkCydbSdzJNT6Yq/FT+ZSJcWhgc4zSk30DSAM4XXSmnK/jmj66hvY8dqyP2RA2lQT2871iCkK/ygu7aQH4hh7LFsox91hSUsn5nCykNm7opCW+XxPE
 hlV/Anrb
 KzUe27s2ojm4irBlogMSYiHsnSgzD6o2V4926nfx9hd7ILeQ9ukHLksE3TMi0j9GTYWuujui07Y9oPjQKp/esbRvQrYloiwkW+WZACsTEzyctXbqhLp9g9Z6MsedemoIr1Xd/0+Oh34RwTb9d1aoobD6e5pEyYF5QfYbaPYhGofmJ+sBCXACo1TSjAA5jymCyzS/Xi9DS0bY6NAQrOmLQgJoANx1D3bX9mzwLWeZEWgJb2W0a83qbaKF4F3Vnb/XisAda/3MckG+rZvE7RpXERip4Ky5ZDCS8KaA4p785GtWxAyfYfOXMCEfzZui3KX7kUeSKUGu2oGMbb7ND2QQDmxa1sc79Yl02qgzv9rRrdWu77oKl6rlMQmyRwJnQwf+T7oUewTN0aWHL7kImMC+vcpjpGCwYcbn8e5YN/HZuTkV+8M59MR2mFYE4ZuN7Xqq5gcmyZdQWbHBOTdKTYcrh4VQ46XIZmCWKAY8uV9E92/NfIwmvvqNMUQqRRLD9UaWSvdqnk2CLYTgzMyK0h3CIAxyBfcQmiwMLEmHp+AMi3T6k87c9AbJVvnfajqw80T9lOk4qXT4QZjVewBFbmAd74s6ofDk0P3jFDjfCzB/t/JS1WVOz3CLMJKvYyk6SK7qfliEyDmzptVUl/rs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 11:17=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> wr=
ote:
> >
> > When an anonymous folio is reclaimed, workingset_eviction() stores a
> > "shadow" (the eviction cookie) in the swap slot so that a later swap-in
> > can be recognised as a refault and, if the refault distance is short
> > enough, the page can be re-activated. This is how anon workingset/refau=
lt
> > detection has worked since commit aae466b0052e ("mm/swap: implement
> > workingset detection for anonymous LRU").
> >
> > zswap writeback breaks this in two independent ways:
> >
> >   - Over-count at writeback: the shrinker allocates a buffer folio in t=
he
> >     swap cache, and the allocation path counts that folio as a refault.
> >
> >   - Lost eviction cookie at reclaim: adding the buffer to the swap cach=
e
> >     overwrites the slot's shadow, so the original cookie is lost; when =
the
> >     buffer folio is finally reclaimed a fresh, inaccurate cookie is min=
ted
> >     in its place.
> >
> > This series preserves the shadow within zswap itself, without any new
> > swap-table or swap-slot state. At writeback, instead of erasing the fre=
ed
> > zswap entry, the captured shadow is parked in the zswap tree in its pla=
ce,
> > so it outlives the writeback buffer folio.
> >
> > Finally, the refault evaluation is moved out of the swap-cache allocato=
r
> > into the swap-in callers, so allocating the writeback buffer is no long=
er
> > miscounted as a refault.
>
> I admittedly did not look at the individual patches yet, but this
> seems to be too invasive. I also wonder how this would interact with
> incoming vswap and swap tiering work. Seems like it would become a
> generic problem whenever we need to move a page between swap tiers, we
> have to allocate a folio in the swap cache, but we want to keep the
> shadow intact and avoid reactivation.

Yep. We rely on swap cache as the synchronization point, so
unfortunately it will be a problem for all form of backend transfer
down the line.

>
> Seems like both problems can be fixed if we can teach the swap cache
> about a folio being added for paths other than swapin? Patch 1 reads
> like it does this, but seems like we still need patch 3 to keep the
> shadow alive inside zswap on writeback. I think patch 1 only moved the
> refault out of the swap cache but kept allocating a new shadow?
>
> I wonder if both problems can be tackled at once if we handle this
> within the swap cache, and if the implementation would be simpler.

Porting this solution to vswap kind of gives you the generic solution
that you're interested in.

In vswap world, we add a per-swap-cluster array for the backend. So
instead of moving the shadow to the zswap tree during writeback, we
will move the shadow to that array instead (and everything else in
this patch series stay the same). That is plenty generic - it will
work for all form of backend transfer mechanisms that rely on swap
cache as the synchronization point.

(I'm not sure if we'll have enough tags in 32 bit systems though -
might have to add a type field for that setup).

So basically, this is another reason that you kind of need vswap for
efficient and sound backend transfer :)

