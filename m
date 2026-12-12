Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C969606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 04:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIKDPfEh
Received: by kanga.kvack.org (Postfix)
	id 8C4AB6B00EF; Fri, 11 Dec 2026 23:44:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 875266B05B1; Fri, 11 Dec 2026 23:44:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 78A326B05B2; Fri, 11 Dec 2026 23:44:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4B4B56B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 23:44:41 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AC8D71C459A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 04:44:40 +0000 (UTC)
X-FDA: 85534090320.10.663A17E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id C3E184000E
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 04:44:38 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nIKDPfEh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797050678;
	b=G1CJLAug78twKnWkrPI7McbFVaxPCeC5Tw/W5T2XiegTVKZ+eYiX5MeKjG5gctFlQY8FWQ
	Buds5eZRilXbEz68GXiNjqoIGzxmeW+WYsfsyBJ4y9VDbcf5PG2vQFwIKzF/GVzpnEmGJ/
	mYPsBSy87gaH3vaVG5mdFiFtolJDwk4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797050678;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XSEPULP6xD0OOqvIAVM3EIsFfXjgYLVzLSrQ/YfSkO0=;
	b=SKihgPlTBnQPP3uatQDW0u8Y9L+QIPNrMriJJ6KinNJfmCKi5PNPx1cW0moXPgsHeCoz1Y
	GS0IbdPzD1g31++2o1FP+NoY9tRjOdCATrRHSQn2UBMMjLQVX9ux0je+Qxi9KoMPnyL2q7
	HqEE5fzwsW96FaXuWqh3dAC/EY0zHho=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nIKDPfEh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B42BE43888
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 04:44:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97D271F00936
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 04:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797050677;
	bh=XSEPULP6xD0OOqvIAVM3EIsFfXjgYLVzLSrQ/YfSkO0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nIKDPfEhwSRyw/1Bo/fhL4awynuT49zARIXhx+sz/Orsti1zvNwLO7JZO3X4gHzGq
	 nBkPuVst+qN04gS0XPZI86Ws4Wpx+gqlfirlmoI2Q5Kujx5nEGyw4HQ8/lBNY/hSx4
	 8VNChNPVwx0wYd1CpAv50+9vWzKey6y+iMmuj70NSWx0RdEPa4qBop/pEOtl7DIQ/H
	 QL3Ma1FCHBmGK3BYvClyIKXo+KPxQ6D3xH2oU7D1KiBYqC4Fp8YVkYk17z51IFO/q5
	 mhdAHpo5+LBEkLzZ3n+NPDGoCDuqJrx/zXjjYlUl8zGUvvC7u/aHsxaN+aZ/27Pwbp
	 t1vp9YrSu4vzQ==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55ceef2408so247794966b.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:44:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGQoYuTk4F5OrjZKnDCBJz9dKZiYdWClQ40Yu9vqBI/pMqoyzpIyc/Vrg+tXw4eXCO3xDETn/QBlA==@kvack.org
X-Gm-Message-State: APuU4Z+ZFmoXp0jbeK5fH/sNe2bxx71Bv8mmPkykCT2nJ4A8SP8SOaVL
	f4QDnER8lsyN0d79gZEUaMa8v1/m7x6o3OqgLLZlR1R0vQJ7IkANmmKaPMzrcxNaa03tQPFcZF5
	6J81LFEMD1BCzCyKAszRRExkLPrRydM8=
X-Received: by 2002:a17:906:7310:b0:c52:750d:881c with SMTP id
 a640c23a62f3a-c55f3bf1f61mr557466b.42.1797050676558; Fri, 11 Dec 2026
 20:44:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210083855.482119-1-hui.zhu@linux.dev> <20261210113941.b2315ed4d0c5de07b380d50b@linux-foundation.org>
 <5DB37449-98A0-4755-A3E9-0BA487BED23C@linux.dev> <20261210192531.eab18d91d2400ef411dde389@linux-foundation.org>
 <CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com> <axykLT7fJrLzXBG4@thinkstation>
In-Reply-To: <axykLT7fJrLzXBG4@thinkstation>
From: Yosry Ahmed <yosry@kernel.org>
Date: Fri, 11 Dec 2026 20:44:24 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOgdV3QqVncehihF7Y7eXU8rD+5O-oBrhaBrD7noyr+nw@mail.gmail.com>
X-Gm-Features: Aa3M54q7C_o6S78AbOlYLfC60vs1zUum3p4qrmTt-ATUIjB0oyL-GYVEELTsbug
Message-ID: <CAO9r8zOgdV3QqVncehihF7Y7eXU8rD+5O-oBrhaBrD7noyr+nw@mail.gmail.com>
Subject: Re: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is
 not dying"
To: Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Muchun Song <muchun.song@linux.dev>, 
	Hui Zhu <hui.zhu@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 7sck6fpc8r1q43d5yn79x1uh4tqcfu87
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C3E184000E
X-HE-Tag: 1797050678-826553
X-HE-Meta: U2FsdGVkX18u8INzzokfFNPbXJB2nveA11jjObao7Kg1P5WqmagSRmcvxwAQ489EDGMuCXg/o/JSeJtsVU9DMhTVscIDRwJQqEe6FVHQQHQ5MAwdca833gEsUp/dLpmVr9vrXhfp0taGVFi30ndSdJzXNcIHWE+4le7xk7k1hh4emvmCKwS0+bLUBWeckHPFOheqplQRDTgwUwY7lwIrXc7N5fx0J0vbZ4OkfsDDkF0jLE6JPA5/iobNtaJazJBwRn1CuOSOhxh9sNX0dNsChKcN/AT5CAOZnmo8SK/92uUEaPasiB1SxsVOxaZ/6+ZFYWPVrlPWSc0wKwYbkXZIyXCMO95Atgp08f6+gcWRI+VODByA+8bB6yw56KkV232BbHk9uQV5itovkrioHRxOlx/3/OrWcnsGPsQb4qdPKvCijDv3cO3q/+i4KwO07TflXmO120gSCeZK5/88AjUADPYwnFsdjfDO53MZ6P8jk94OuBg/QrZx09l3womh+As/CV+KGrsD0tw+zJBmdmYNEwqGjqONCBsVYdP00aTqNMwULn7kibT4pGtTxaAKpS0luzCoV4/b9NFCLKO6XWJw1Ang70PsCOESgfO2GZrBB71HiYlOINS9cByFeIS2xLBQKgxhJ1dVcOw/XrNV2rLvqSisEV+6DdqrZwoeipdUfyCDu2MZmnHqUnSDMOKSnJX5rfE83PltvP52jzuGxeieO0IoHZ1cQMj90XrRydT+6x3dCwL6+eqhWWoNKIOHuiuToq4Y9jEXiGkd4D7WSzuiCP0sWAb0NN13t66CTT+ePWwMZr5Lhl9HfVebT6m8BCG/rb9tw7ygOBw7Qd5q8WPhBB8EhuT9yLWrH+WaDPYRSV5hnk1JqZYPTAZ3YM1Ujj/NuYjrRJheWNvc5YixB2SX43xz1SeTfcY5wCxOvqQ4sbjGjXyyKqIfvduw8d9hK3OGkIiXhbsW+ADwRVB/dxd
 /Q1UHV6h
 cOPPtIrEEpjO+TwFaMJvsB3S77trZMa9ZlrYw2xzoSlNSc68RVGpz4cXI+sDFxLlxVz6SuM1M30jIdS+sivLhPeqO3aIVI8U49YZpBwBSu9xOdgk8heJKToSxoJEQbwpZW79I0qT2toUOJ7HtfpRq2iMBnBKjDq0qmMUr7XcszGts1ENdCIPaxwlWBZ2ssukBXLHe6a91v6sZsOhPlYu9TIoPwsca8G9NwAvcLXyDNX8p2GRe+p5SJOz13xYccJo5xkAue8JJacjGb5LKceKYTZ6sDGTfI5hipsgBj7K2SD8Bj9I4RDcSDYdhjfxuE0pPoDhfwkCnCHjSS3GSvdkd2AjR4UZd1GUrRNY1Qt1Tj3NdoI+WMgVifJEGqkNovefSla/yaAy8CFLQtDZYl+264dNyWS0N4NVyOxOcs7RDJZI5wg5o8ggKGnCicM+EMzp7j8yYi9wV5fztxhzWzMVDAjSU462bF22yGGx5lI+MlZmkkDIoDxifGvG9TM7VRVcdXRN7RtjcTJd4LBENMN8kV31LcYN0lNl5LPyWrv1BY7xLv835A2G+GISRgg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 5:43=E2=80=AFPM Harry Yoo <harry@kernel.org> wrote:
>
> On Fri, Dec 11, 2026 at 05:15:17PM -0800, Yosry Ahmed wrote:
> > > @@ -915,17 +915,6 @@ static long memcg_state_val_in_pages(int
> > >  static inline struct mem_cgroup *
> > >  get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked=
)
> > >  {
> > > -       /*
> > > -        * Fast path: the caller holds a reference to @memcg, so read=
ing
> > > -        * its CSS_DYING flag without the RCU lock is safe.  The RCU =
lock
> > > -        * is only needed to walk up to a non-dying ancestor, which
> > > -        * happens only while a memcg is actually being offlined.
> > > -        */
> > > -       if (!memcg_is_dying(memcg)) {
> > > -               *rcu_locked =3D false;
> > > -               return memcg;
> > > -       }
> > > -
> > >         rcu_read_lock();
> > >         *rcu_locked =3D true;
> > >
> >
> > Do we still need to keep rcu_locked around?
>
> No, we don't need that anymore.
>
> 7ee68fff2ba67 ("mm: memcg: redirect stats updates of dying memcgs for
> all hierarchies") made it unnecessary.

It was still needed until this revert, right?

> Sounds like a good follow up?

I would honestly just fold it here.

