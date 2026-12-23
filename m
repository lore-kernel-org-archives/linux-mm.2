Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34884606A680
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 10:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jU31ZIW8
Received: by kanga.kvack.org (Postfix)
	id 1ADAF6B05B2; Wed, 23 Dec 2026 05:35:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 15E006B05B3; Wed, 23 Dec 2026 05:35:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04D7E6B05B4; Wed, 23 Dec 2026 05:35:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B78626B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 05:35:16 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1BC9B120681
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:35:16 +0000 (UTC)
X-FDA: 85574890632.19.25C23D1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id F33FCC0004
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:35:12 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jU31ZIW8;
	spf=pass (imf10.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798022113;
	b=uJaKn6eaaWMaYeix//hL2zz7X9reEkSaAdNuJ9qrfqWVwOMAiVVG3E59lLaZiqyt+9f5ex
	Yqnc2OtgrjRQ9hcqkcy3tVL3PL4ZtX9Rdrf+H1njMOUPOklG84sHOgbRynt7NDBtbHT4qj
	1QUNSADmsoZOZyhN5Go8VW4u4f9Vm6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798022113;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=orAQcVrwk8aNST/gsADWFYkFphjZ1vkaaGnkEt4ijlI=;
	b=C5Trrc0JdfMPNF0aQEnvpikNx9LKmlfZ/pKMY0GTEY/s5jClA2REEDDvoBuo7cVEm0Tf68
	uiYG2Nlt0Z5m2yzSZ8hNJWHDbEJclrAFwVSdmkawMVj6IrcgdDdqrCVvwz312s7fc56vDV
	meeCOpsaFnRiazM2rLnpRQubV7vyVh4=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jU31ZIW8;
	spf=pass (imf10.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2239745083
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:35:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09D091F000D9
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022111;
	bh=orAQcVrwk8aNST/gsADWFYkFphjZ1vkaaGnkEt4ijlI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jU31ZIW84Lm/5NFeo4xN+6PpCQehieHrO8H/SYHyMBKBgHzMbyf2jTEOqhCCGczaZ
	 z5BbELTQjhtiHd3wbEU5kZUdlX5KyEiLoW8Z3y5NH3my29VR/+8O9T51DKwwNhgi2Z
	 sbjFfHfh7zsTgh9+ntLzbcMGIs22N5lR+YW/YrMpff4dbLytuhY5OkRAd64bwRH3uB
	 JVOmARm4iz0dnfK35R7i4WHJRwW+cMQv+dQJsumIZAKThw+P5oiU8+JB3N9yrtUInU
	 1cxOfFu9vFYMfW7leFSorOWFD2pQlHxnnOic16REHFxj/KMHq1aKXV64qbzcwUna2+
	 Ohals9mROeEvQ==
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921cf98f9e4so10553456d6.3
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:35:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH6h5cSZ73gFT9Qa8vINjvUPItmCFGoyzNSf763p9Bse5XYNGV0BilVQCzq7Pf7HKA4ovH4xtC3ig==@kvack.org
X-Gm-Message-State: AB4q+uEfU5GoAmqSnEyjAr9CfU13Ng58u5dRp4EbCN+0l1jQkrl4zsth
	OcywlgpxsQRvDQ09awtKYjpQlu+CG5pGNGKNBnWGiyMVf7Iqx0haS/xiiFRV7PaWjxKkDs/K02y
	I15urALPB0iQjEfujIEHUrWrj8aMr2fc=
X-Received: by 2002:a05:620a:4552:b0:94c:a370:37db with SMTP id
 af79cd13be357-9562e0f21famr876914685a.58.1798022109984; Wed, 23 Dec 2026
 02:35:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org> <ayPzHjoPXMe8kEgT@KASONG-MC4>
In-Reply-To: <ayPzHjoPXMe8kEgT@KASONG-MC4>
From: Barry Song <baohua@kernel.org>
Date: Wed, 23 Dec 2026 18:34:58 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zFXUzM2Y1y-eNYvRTBJYHmdoe2+g6+ukUXFm6Bnz3vxA@mail.gmail.com>
X-Gm-Features: Aa3M54oonLZ5VdipZSLXr1l4holFpD842zqaZ_AffUUAXAJnH1oxlPxnTtLJgKg
Message-ID: <CAGsJ_4zFXUzM2Y1y-eNYvRTBJYHmdoe2+g6+ukUXFm6Bnz3vxA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Kairui Song <ryncsn@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Chuanhua Han <hanchuanhua802@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Suren Baghdasaryan <surenb@google.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Michal Hocko <mhocko@kernel.org>, Pedro Falcato <pfalcato@suse.de>, 
	Jann Horn <jannh@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, Zicheng Wang <wangzicheng@honor.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: F33FCC0004
X-Rspam-User:
X-Stat-Signature: qja7r4n6gxwhayfiwhfso9k6fpgdsykr
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798022112-66948
X-HE-Meta: U2FsdGVkX1+ZB/iW+wqwqM16B+EvOg4+O6AZjUElNuDA5a0xWVMguxB/DDQGIHlwXqWGUbI1L7c6a3XLFO3tBqpBmQdj81Z6vZl6IHb0ZIrAC3ZoPQ1BlKX34PjtsHwmXPDfQy+ZHvd7N/F+7vje6+a5TK/WvFQEjPhlERfbCQsVUGk0HlTaXMJ+v8FkjLaI/1Mf49zcwUO0cXRCaYP1Lywbzxnn8iXSPvsuvHo7dGlwJyCKKrqsswaaj6gNjFm06Mcenmyru1hWXEDeYiTfclqztO8ecgj7ogIehRRBauh0QS1Qc/W+qjzJb4szvh6h7Zm5AXdIq6yg6beiWppHxjJz/Rrj6EjesbhKhjo7NsicZ5uZmmKP48XjG9GtW2PHmXLvvWk4ZVasO/8pxyUksK1ux8ycBI/bvEqTpGTpG57+SK7L+PPqrLv+UoU95cuwyrbN1WunOEIca3da9sGY7WdAw90gygvic0Q3LzId5hyMbq1dJDNvtEOAy9bL7LBKBW80GimuJsHnq0ddgDtnp/k0fEkfALAgCv3YTk4cR5TOund2Kq38ha4jNK6FGveu3DhjY9YkAeaxUS6faSnmw7LsjAE+u7ktt+JKpY17KdnqsA0iLPtNIciHHydynENERlULv5wIsyreV52QWB0lnoUwtJY9oCAVoi6dRKLVMz1CjkYBdkh2ktSt/TBw5UUlJZI22TfHaYaOYd+Ox031/1+A93Q9AcdzzFVSkRNrTsfkGOU12SFMvJIj3tQIcA6jkmOvdNhgzTMLodUn1jK5yJajO1AbSppned/Qvt3Yxl3qO4EBwkCRd8WrI9sFtfOsoiFfmz+fVTMXBYuPFk5aWxsrOBuHzQ8tBc61971m3WptUnaP0L++vdXhYjD/azXuyHI2Rv/G8rzChYHGyVEL0IqYHKK2NSuBoz5/P2wDjDVd+sZgqCpBISM26lb7luoJYEwJQmr72/0M5lljTKA
 xNJrqU+l
 i+DELhoJC8QcDhvYK6R5kvC4r2XP3G74M36Mk+ZX3rRCiVMiaNOhPqERTunzMn4rSTIJOZAamSCQYITHwcFyGFxNHueD2T7frZacLeMxWrBA+s3HedrC3id43FsHUgiyPQazvWGQbmvAdaF0pjo52SlR1/GG59lsRMZoucxA/YQ3/tQe+eduahq7/nZKBre4iwvvC0z4ME+/VEVmYOFzHcCIu6nKtkWWdrEJPIpMcK78IDLSEy+jNeTksMXWJFlCROuCPCiihST/0y3Wxg1FEtkI1+HS8QpsW5gCaJkmPp+FdGaIqDcB+7aH5H6gy4JnSifNz88p5LSTjwVefNnDd8FkxyOqt6hVdvbIYHZjc/3+nxsruOFuKdmipW1azcUu3Qcm4/vzHsaWJjqzFS8OQhXKyytmYpimAue0R1CJhdK5FT8nDQRY+ew+AEv2YQhKo6vUAA7FE4a11H9FtSNT5+SpmmZ/Sens3c2BHqYo2ZGoAnneFAB7B8XaxSRpeH/iQtBodZJp1paxeSPLK7PJ2OeQHMxqChWOaqQpYLUR+g6kl44moBLudZNqN3g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 12:25=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wro=
te:
>
> On Thu, Dec 17, 2026 at 03:21:20PM +0800, David Hildenbrand (Arm) wrote:
> > > Series layout> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > >  1.   Preparation, no functional change: should_skip_vma() takes the
> > >       VMA and the walk, so that the new walk can call it directly.
> > >
> > >  2.   Walk each mm under per-VMA locks instead of mmap_lock.
> > >
> > >  3.   Keep the PTE lock across a handoff at the PTE level, instead of
> > >       dropping and retaking it for each VMA in the table.
> > >
> >
> > There is a lot of hand-crafted VMA lookup+walking code in there that ma=
kes me a
> > bit uneasy.
> >
> > Does it really make sense that vmscan.c implements all that itself?
> >
> > I mean walk_trylock_next_vma, walk_mm_per_vma and get_next_vma_rcu.
> >
> > From a quick glimpse this is open-coding too much in vmscan.c
> >
> > VMA (lock) maintainers, please have a look if/how it should be done cle=
anly.
> >
> >
> > Last but not least, it was raised in the past that we don't want to mak=
e MGLRU
> > ever more special. What's the plan here?
>
> What I have in mind is, for the page table walking part, it can be
> merged into the generic walker, and optimize the generic walker instead,
> so others can benefit too, while de-bloating the code. I had a try locall=
y
> and it worked fine, with even better performance for some cases, while
> removing the burden of re-implementing page table walking in vmscan.c
> competely.
>
> Once mentioned this somewhere but not every one reads every lore
> discussion...
>
> https://lore.kernel.org/all/CAMgjq7DzLFcznTqVaRneoN+qa9StPTvcBwHMdLM52Zbf=
Z-ffEQ@mail.gmail.com/
>
> But I think it better be done after the recent cross memcg promotion
> from Barry and PUD filter from Baoquan, there will be a lot of conflicts
> with them, and the implementation may have to change a bit after that
> two series.
>
> Also add Barry, Baoquan here, how do you think?

Hi Kairui,

From my side, feel free to post the RFC without taking cross-memcg
aging into account for now. As for the PUD filter, I'd also like
to hear Baoquan's thoughts on this.

How to sequence these patchsets is a separate issue, but I'd be
really glad to see your patchset early to get a better understanding
of the full picture.

Thanks,
Barry

