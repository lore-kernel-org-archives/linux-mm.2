Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B5A0606A33E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aK+Y0nEe
Received: by kanga.kvack.org (Postfix)
	id 84C1F6B05B2; Sun, 13 Dec 2026 21:24:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 824446B05B3; Sun, 13 Dec 2026 21:24:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 739036B05B7; Sun, 13 Dec 2026 21:24:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3D7BC6B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:24:09 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9F83E12014D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:24:08 +0000 (UTC)
X-FDA: 85540993776.15.57F2A18
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	by imf08.hostedemail.com (Postfix) with ESMTP id A7E7A160009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:24:06 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=aK+Y0nEe;
	spf=pass (imf08.hostedemail.com: domain of surenb@google.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797215046;
	b=ruoub90zDhDhdtgW1TDYPWSUto4qwJM7CXlHV/cY3gIn/n9rK/bbKUpsuy0xE2WHGtW/1A
	bDQtxGO83T2v9mzSvK+0weIMXdRqZ0fLJ9iLxuBedrLq5y5q1rx3Cjz35vrkZuMjHjRFaq
	6eoAftX1H2s02IzelpSlHua1xZqQpVM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797215046;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ERtVj+wL4b3dHMqMGNrWBsPgeLPKBB94L02ocVtoOs0=;
	b=UFji38Z2EPFb85oFZazQ6P+ZDjJSJvz7JdOQUAdnWKtA1T28zaTk6v6GXty1r+YofrmyzF
	yjJFzrIN2SDH1SpYTKBgXagn1YyfvjcCpSi0qI6xTcdoS7htbJn3mGySq1655qg++tz6KW
	VdJ6jr6P9kY0hp1NF+o+My5YkgiUiBI=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=aK+Y0nEe;
	spf=pass (imf08.hostedemail.com: domain of surenb@google.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55df91cf1e0so244781cf.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:24:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797215046; cv=none;
        d=google.com; s=arc-20260327;
        b=boDRPmNlQA+PTOj28MgWYt5LL5riy5/bfhNPrSKfYsOn7ARQgzWKI9BLXNBxsmsETj
         8ZSaXZPNW56h6N4zY1jVoFuIopxmZ/8nRaJ5iG5wWJHEIX1jNJV6Rp8u80MXb7TO328X
         RbY8isTl7unMxApCnhUl2eEpKxD4vzCZZNxr2Bh3UzSxym1TIcC7DjEJ1HmjV6ZFtWMW
         5ZnKC3IklcQJbHUZPBYAHJ/TOoGUKs6iFwGqH8NfLoMNNQugq2GXFf/Pjtc2GabrLtzv
         EEYXtBnQbpk27naB3N2CeMNFxmLntcppjUwc/eX+IPOkgObDiu14fgE/cOQBnDyrcIrE
         V95A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ERtVj+wL4b3dHMqMGNrWBsPgeLPKBB94L02ocVtoOs0=;
        fh=C1oRJjew5epOu8CPqE0+8FcvNHdW06M2CU9QhjUAF0Y=;
        b=XlSN1wtplNT90oIZq8Kpd2/YG9etgMSrSxn7dTwME8WbSwpzphbgfx9hcv5N9hAewO
         T3qj75qfPCZUu0ulIHDpjaS2p3X0SBXshZFONu1GOo+6kp6AB2XgbWhv5s1oZVzpCGOA
         92K63MmawfIqX5vHsZXfhYMl1oqMLl7ZE202F2jHIJ+kqnhAiOz3JLXbzDyzkxW3/Axb
         +vQCRzp2FreFplmiIv3FoTWAE7VQVsVIHODtw5/kTf2s612j1AFUpJTO3cCx2/Oz5axA
         0PVKnpBwggQWKTind1HHYqwHsZ0E76ZX0X1Y9CJAm8T4cp0C/M0op1rTIh4p2kvpKluQ
         k9nA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797215046; x=1797819846; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ERtVj+wL4b3dHMqMGNrWBsPgeLPKBB94L02ocVtoOs0=;
        b=aK+Y0nEezVfrQXrVz69RxvKmj+TS+E6x1VPYT9OxFlXxE4Rl909nVErdqHueeHkQ6E
         jprko8fvBG3kGBuRvtFlyj0lB95ayQOltgEmUn5NWd0I6E93rBbmkNBVIWRFIfMsDM3w
         M+8DpFUMEToeugIGOwuQRRGDR3iNVbC3IxLDEpMwUAS2CLGcVHEwWOhn/sivsziQoSFp
         bC4wAC+2uqCpoKtmqgKJF2WqmIGPZZ20h5Hm+JSnXf7cUlhmAtFbGle9/vdJ6RXP3vQ4
         1plWY5me0zB9+mf9o/p1a0hZ6FFi/6PuQ3d1sUWwC8hSrlD16pzxALIpE/ZVg0uolmY1
         L9qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215046; x=1797819846;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ERtVj+wL4b3dHMqMGNrWBsPgeLPKBB94L02ocVtoOs0=;
        b=PJZMiz6CjlpObkTTQAWtSPAA40rUYSArY8wm9GTQqwZuYeq4bWSEQLC9LzdASRsEZG
         GP6UF7x6e4j+ZicGWG689hsqtwikqifVLn4eE8etEqnteneckwjYbihYUboiGLahIndY
         20wDvDsEA+MXIP7ZDXXl686XaafNOBYaS8IIsSGw4eNe1x46sC81QZCwO6BTKL0NbU+t
         nIWywEQ46mc7lNXFkgI/di9Eq1vGmDrcu22FW2SPhIbe+t+NyygHhxYun8zhNKUTPZIM
         IExP//ty04icW6KpgARXvLfTm3JAklvZtrio6ptmioh/YymTzZVLOplnFwgzgB3SB+Ho
         O/nQ==
X-Forwarded-Encrypted: i=1; AL+hErEoR9VotXj+EAzcEEjKXmwjI4jgN1Pn17jfMAORG+r/z4gZPmSeVc1nfz1fdeLKYrx+kFWtRcumfA==@kvack.org
X-Gm-Message-State: APuU4Z8X9mUUNQHbh9f4PhpzeLDCIT7jHslEdlrimctLaoL5e4jcxZ54
	6v6XlD91GGXnKhy/Jbn/twLB7xz6TeX/2kmHi8VPMMDPESlT91LPHljelgBJR/Eib+7extEcmZ9
	a1R+pjnqf/TBRTW/Dfbu0TzShMS+pQnvEtlSodyNT
X-Gm-Gg: AZFdTZfsfhAnXcbIIDsJXUcYDYod+4KEiWf3W6/zfJvKn71TI5Rgx/SwudG14ZvBZBi
	RzhZWw+1AQsAeB17fkbKFueXGbDFcIvzlM3e/6ENYuJUJjgofgd5kgjXne9Dqxm8cegDvFBx2o5
	FtC8bJe7kVhkX9W+dO69G51RybbLukH7CraUIBsauKG88nr8IInr7Z/f9cBoqkIFvXQm84Ad5MF
	bydX8YLWjqOt6yO1JvGFlckNJyO0LMkhvDuGmFS3red8r1vvrsbm2JplbR3suvy/Fm80m8Sv4pI
	XlmSxKm6LBOfQSAM3iq9JnbQVefDtegaf7Wa5JHilER1plKnhgACbSVTE6HF8RlHrnp1fRc+LFQ
	IIYKAsbyR2Jyynr4DeamHVO+Pwv1FOlPdqD5FRjOLLZTaQdWdRCk2PpyRTjisYwAORDgC276aDB
	luMm96RQDhyKCRuhdE
X-Received: by 2002:ac8:614c:0:20b0:534:b7b2:634f with SMTP id
 d75a77b69052e-55ea58b63d7mr14683591cf.8.1797215045363; Sun, 13 Dec 2026
 18:24:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
 <CAJuCfpFJszXAKgoHiAVRGrfC5A1Gi3f-OqgqSdepgpArX3vqJw@mail.gmail.com> <CAD0eUra-8mHoKF3H1EsKZfisyGN_4UvGpK0_twJXfCsmDkMsbQ@mail.gmail.com>
In-Reply-To: <CAD0eUra-8mHoKF3H1EsKZfisyGN_4UvGpK0_twJXfCsmDkMsbQ@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Sun, 13 Dec 2026 18:23:53 -0800
X-Gm-Features: Aa3M54pPMCG9VIMUj9NlxSDjEXKWhLOt54xYK_9Gtqi5ssx1YPFTrp8SoTh3j58
Message-ID: <CAJuCfpECdVhtnyqXmKmWqYB1pxiiVL7qSV6ZgbMKwk45HY=agg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: add try_lock_next_vma() and use it in the BPF
 task_vma iterator
To: chuanhua han <hanchuanhua802@gmail.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Chuanhua Han <hanchuanhua@xiaomi.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A7E7A160009
X-Stat-Signature: yzehqwwtz3mrcj31mzazuca7tzy99493
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797215046-952923
X-HE-Meta: U2FsdGVkX1+an/nnIorc2XQgS3bYvYHVLUOFRC3r5SS2r9yLf8e7hv6eO3rH2tbSOpPu5CJ3icfaNWsGc0mSKjjyXcKh632gnF+WDmTxkEOHrDw7got/yvbzvL7GEoxFck3OHKPJi5cBp5H+ODqwAwFYCcxTfUZ6m2fhG/fpwK1LX486qFBfT9mcfp6OY45UAnzpqKqm5o7nLXfQYgukAmvBqB/4XNNBYkQ7cryMYEYhIhBtFB7WgwWg/h+Ni9U++xfE2kpagEwwGCrtjYPzJYnj0rKRvL1lm5mYvEMfdxDPls1VKE4kD3DfAlt5iaJzXpiZ13BfjPKbrIg7FEBXyV6ppScKd0V1fJpMRonTHIzyMqyvOuxB6fBTJ9Jh5PcJjGnM9A08f6rg7Mg1oqmJZUq8g8rrY8ttP02kEm2r2nuXXpdIOctxoU6DaU/FJVc4KAZMzux9rzARggAgcTxwV7H+BfCq7oh/sUXwrMwtIZngqtB9WfgtPxdnAwEqnByqv6eVwygPKF0G5aIz5YB0g+FZvU/eGhnfLnY3VVsfDRBJCx5yJb+znIEOrd/PTsxYCzvAXEuQ2PEg2ur3aOZgSBKzV5/BN5eOUPC9hTPEwinhfSTD0yzsUhouQZxvV9HHhuRDd+eB66Qu5WsjvZzHdqIkAmWoEKL2BFoJLfWrPjbhk2Lb6zXUe5rryFFcyt7dhuPCvDhIc3Myt3pkIkAtYoJMK8zj7LodZ2vRW44K6R6ROaNv9KqBVt+AWDBLxHMPkQEMQhu/WDwUPyJVWlyTxk9vqaRFR6/FdktPvjbK8P4ikhvXnwYx89QfsxW3U5m8aJABQIa9o2Vu37N8F/8kM0N7nayrokGEo0Rb+Vb01oA5SZyhz/kRmLPTdamnYdE/EYnDD0ff2kDZ9cRiMchwJfDdpRjY/8/Bcye7ZWivDhaOzZV0HTvv/jupSnHHXq/IPMEfP4Ku9OjcP8+yerH
 WHQsmmiN
 9aVlhSdkGGE8k50IROIH7g+UcLwVKDuvmRbU1hkCBbu3Ukmbdp6yq7mRg5xAzmnOMGHuUygSZUVp540q8l6m9bq4YvFBmc4DKcy6PbZ4rhk5OKndZ2wJJOGT8VP3xKqcozhyD69WF6dNJwj8JDanGgIHdEfOIaLRf2qNdScXUsp72+Ag2oSFtdBztQ96H+POboPx+xI3b7E/7N94PvJiwkg6SGmUTjere8YHTuwNMt8hJkge/CacsTQRvUHo7k0nhLIkq5L9xWEQngupcGTF73ZQrrFvXgnXiUavaRGLcOquCudElFue+5+FwpgyKASWrLdLYHn0jnFkFgX7SZRGetyU94/Arns4OPtJnsRsUeOkDB+4bMGBDRYqap51yS+tHRU0Q0s2HySY9NgeN3uhwf9Effpcm9zyvgd6t7UiN18b2UWoHVFlmtkid8589al+lsIsE4PV6qtOGDDSTiEvZ/kN7Cc3bm4f9BRDTjNYQOAOyMPHZdzSiTyjgqqikbf18JJmdfx8iTKrdSf7VvRVbrTeWZ+3D3N01kMx65kK/TFrUWIlpExjRkRjjvN6XNLLTBH/M1RM4J31Zm7k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 10:14=E2=80=AFPM chuanhua han <hanchuanhua802@gmail.=
com> wrote:
>
> On Tue, Dec 8, 2026 at 11:20=E2=80=AFAM Suren Baghdasaryan <surenb@google=
.com> wrote:
> >
> > Hi Chuanhua,
> > This is very much in line with my planned refactoring but there are a
> > couple of changes I want to get in first, which I think should make
> > these later changes cleaner. I started the refactoring over the
> > weekend and I think they've come out quite nicely. Let me clean them
> > up this week and I'll post the first version either late this week or
> > early next week. It will include try_lock_next_vma() function which I
> > think you will be able to use as is.
>
> Thanks, Suren, that's great to hear. I'll hold off on a v2 and wait
> for your series, and I'm happy to review and test it :)

Hi Chuanhua,
I posted the cleanup at
https://lore.kernel.org/all/20261214022125.150073-1-surenb@google.com/
Please take a look. I think you can use trylock_next_vma() as is.
Thanks,
Suren.

>
> --
> Thanks,
> Chuanhua

