Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0F50606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 06:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpghLJ9c
Received: by kanga.kvack.org (Postfix)
	id 894EF6B00EF; Tue, 29 Dec 2026 01:53:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 83F1A6B05B0; Tue, 29 Dec 2026 01:53:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 754EC6B05B2; Tue, 29 Dec 2026 01:53:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4D2366B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:53:11 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C8E041C42F7
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:53:10 +0000 (UTC)
X-FDA: 85596103740.25.91440D5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id E5636C0003
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:53:08 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QpghLJ9c;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798527189;
	b=Oon/Pr0Sdwx+e2UUpMe2gA70AcQ/uu1qC+UUgK60s1w9ydRhrCDv9m25NesqHlqymkHUn3
	cKOiej55NjMHFKw2alAysphkTV2hqUM7Mo2YkcAHSu0WzgKWaONSNA4DTYuUvPvzKCmnu7
	WeSLBeydX4wfD5wlQicpyv1TwilSSvY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798527189;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J22/BvFZW39FN9r6ydXYcV/9JV6QchRy2uQS1gIYj+A=;
	b=Rjt2eWjm4nJUo01x4YbXGHz2gWzYcRGTe/Him9ZI4CBdV2uFmKDICYOyS7A2OT/3iNocms
	sCjvEF004ytCyeCbEqkYYby9CPWnS/N/thW1PL/4yWHf4hGhTCLskL7HhpAelzS35+ypV4
	28YL0MfIrnCYK+D9vwedjf71PGP0rB4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QpghLJ9c;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB6A040D98
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:53:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F8AE1F000D9
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798527187;
	bh=J22/BvFZW39FN9r6ydXYcV/9JV6QchRy2uQS1gIYj+A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QpghLJ9cihlixg+joJ710Ewx+qvXHm5wgp6u3tb3OvsD8ip3nYHKhzk2R/duvr+so
	 q7Z4ci8hPhdsaJFUKu/KONNi3bClQKGpkuK6mcUqI2NAG3hamPD3bhAcPtdlLLucfH
	 4jCF4UU43E40rfOaRmfY/53etu2mnUyKpAvDP33d7wj+qGpjrEdETdsSM4hn69g8jS
	 Vm5+vEYihmyx0cvLfQf8zPs2HPid/EXPROv1/IbkIXjOK9lAxzh9avsNkOAqmGI26O
	 xDxsmBfHozieanwrI+SAlwWEUblhQ8OhCakW0Xfz7PmNgGQlJ3HZGyFCkzbI/7TK99
	 Z3OXftPFWNu2Q==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9525216ba0bso746058785a.1
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 22:53:07 -0800 (PST)
X-Gm-Message-State: AB4q+uF9Jf2RZODqdcp4IkvhHBg6nBqCbnSCZth5bZFw+rbU9a6SKcQ3
	zEw8wt1/Q4lO/8LDx8ydA0UdaGBJuJCMXPxqhPHc9ipU71YfCqSCi2h5bUReOEwP1X89Abt3biD
	TnXqQNrPksSn7cg0dHLz1ayi6079QiNM=
X-Received: by 2002:a05:620a:489a:b0:94c:bc1d:3fab with SMTP id
 af79cd13be357-9562b26e8bbmr3731048285a.13.1798527186845; Mon, 28 Dec 2026
 22:53:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127061630.11290-1-baoquan.he@linux.dev> <20261127061630.11290-2-baoquan.he@linux.dev>
 <CAGsJ_4yokTDkw4zB9z+ezvqPADB2egRyZ6FYj8VEs5Ruh+h0Dg@mail.gmail.com> <azNPIk0xq5F5ZhRs@fedora>
In-Reply-To: <azNPIk0xq5F5ZhRs@fedora>
From: Barry Song <baohua@kernel.org>
Date: Tue, 29 Dec 2026 14:52:55 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xp5NgktPhuyKENsj8jde=8=oPpsnTawXLCvob=Nh0JxQ@mail.gmail.com>
X-Gm-Features: Aa3M54puw4TP-Pzn5FJJXvW1GOQNGuqBUuOnozJnDCrq6c4BdLLVQ0FaCQY_7kU
Message-ID: <CAGsJ_4xp5NgktPhuyKENsj8jde=8=oPpsnTawXLCvob=Nh0JxQ@mail.gmail.com>
Subject: Re: [PATCH v6 1/4] mm/mglru: add MM_WALK_EMPTY stats and tracepoint
To: Baoquan He <baoquan.he@linux.dev>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, david@kernel.org, 
	kasong@tencent.com, ljs@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com, 
	weixugc@google.com, baolin.wang@linux.alibaba.com, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, riel@surriel.com, 
	harry@kernel.org, jannh@google.com, lance.yang@linux.dev, hannes@cmpxchg.org, 
	Baoquan He <hebaoquan@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: nsrgyjotxtzt7973fxbao8mekqzimm56
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E5636C0003
X-HE-Tag: 1798527188-760713
X-HE-Meta: U2FsdGVkX1/pvlkV30Bcmyjhp1cZSK/T108GTzSkfI8l8s9nDYzBt1kZXVG/uQNKPcGsjapF/qjR6x7Ni6RO7a6ha/DYqEX5NSMEsA39y4niCXjLxkUP1RMSS1nZqDTvbmYrAkDo2akbCSd0mkma7j5FXDSs8s3apEfgnwJsgP5UGE5syEXzTAkIBBzvPEmCZzi5Gma9nG8pvXRbKUwQoElxYz6eoRJTfgzZST3MLh+NT+eWCYfpux/NHfxhW4n9gOqNbQlM0J1DN2Y37+cmy2Y8caqProbmkzivOA6OQN1Bpw77SaMfgfYVxSI5bFs5h2wWOnJF3IeesKv/HE8E5jkoacOCrysBCqsyR1UBpEmqXNTQBHZQrVDuhSCtUL+JdLrPSZk81KEw/K0Nc0blqD3OzJQCIzaH6kY4UWDcpSAJdZUIblSuXdXTFjA6NG7/Sa/89SB7YAnjfppB5UgNzpHvKzqfjnUT30eNXPzLk7U450C0eqMqCaBqMjFD3Wl32kMfQImuEfmWpOuAVnog3L+vjUupMtTwSHWAiWLBT3LYhGOOjnYTyhwxbN0ebgK2CxHYMoIGOPCdwBYJYO4rUbK/EpvSJ4jYImqPcaXaw+WiDxyE93cWRBxZbanr5ymnnEXErSWBCWrGygH+HjFuy6G2KyTnK9o4vN9nsK8RsFBDVlyLXqDsQgWIjutMiSQjLYl/NupxgVogokxlo7Adx8uQcNdOu+0Rn018AUcVCyuQuB+iqj6hHuU/k9ZmGG+r6/z2SEtgNjRvSzcJ5UNMo70heUp57LXmdqd7c5YG17HYeZyIzlq8nsY17N1ipNgL2tkSVPzyptHuBJo/TerTs93gOBxI2v1hglPYQmKGAnlK+4G7cNNjloUy1jKQEpgTjyLpErSyRJv4EPwCYt/bxkzC41dK3MXfcTkOQXxnaRdFiV2d8d9hsRacX5JrWXnQhuZF8b5LdSyv7r9NkoS
 ft1j3MS4
 ayr0BHq1f5x14RfhXo8VB6/PX2RBNmsR0EKNyZ6Tuiy1IlJaDmsDa1DstOp7RNimufqk6tv7cmLewNmFDOW93rTW4RT1tNaxyvMpmaHCS1D1IotZeR7mBgx66eDM49+VfBLVXecmC/Bpaz8d3GZJftv/WTF8r1+8CWDKTtebmWEQQemcxPBwK2LytL5KqrXRvz01cL8JmZ2pqqYlhjHf4sct8pVWV7JUasP3DeVRvhl1cf4FAwlfjBEk2BYHG2F85+CE1HGE9qhM80FDV1/8iLMoDn/B4V71Ec+AFYit8EZneHvFByykd589GrIhPrRgFJpKWETe5d9HE1MHxmfyaMZiWbT26IKlVPxY689dk1SFnV4bj7y66Nd+Q7H9NtLFB2u8ort4Z6jEpKDcwSTYuekn6zbMFkthWk6i5fnNV9wQNQxcmgsK0bETnztkiWFhcL21jMQs4Gz+rTlZQV+gRIHcZwJDXmPBWnTdQ/5iyQhSAUZ+IIq9W/cbSp5phlggxPQW4j9KGTTw5NEnFDTb1QVVumHR5dg+P0+Lhb23ubOl1t+hx5QwG3lk0CPzJqQUrA7eLpz1Kbp9J/ZxME1f+0Mf4n/saM7STBiq9CCGSBkAfGKU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 2:11=E2=80=AFPM Baoquan He <baoquan.he@linux.dev> w=
rote:
>
> On 12/10/26 at 08:56am, Barry Song wrote:
> > On Fri, Nov 27, 2026 at 2:16=E2=80=AFPM Baoquan He <baoquan.he@linux.de=
v> wrote:
> ...snip...
> > > @@ -6010,14 +6034,14 @@ static void lru_gen_seq_show_full(struct seq_=
file *m, struct lruvec *lruvec,
> > >
> > >         seq_puts(m, "                      ");
> > >         for (i =3D 0; i < NR_MM_STATS; i++) {
> > > -               const char *s =3D "xxxx";
> > > +               const char *s =3D "xxxxxxxx";
> > >                 unsigned long n =3D 0;
> > >
> > >                 if (seq =3D=3D max_seq && NR_HIST_GENS =3D=3D 1) {
> > > -                       s =3D "TYFA";
> > > +                       s =3D "TYFAWEE";
> > >                         n =3D READ_ONCE(mm_state->stats[hist][i]);
> > >                 } else if (seq !=3D max_seq && NR_HIST_GENS > 1) {
> > > -                       s =3D "tyfa";
> > > +                       s =3D "tyfawee";
> >
> >
> > This is definitely not your fault, of course.
> >
> > These magic letters have been driving me crazy for quite some
> > time. I'm dying here. :-)
> >
> > Now that we're touching this code, could we make the output
> > a bit more human-readable?
> >
> > Anyway, it's up to you. We can always address this in a
> > follow-up patch. Or perhaps we don't need to expose these
> > stats through debugfs at all, given that you've already
> > added the tracepoint above. That would also save us some
> > memory in mm_state.
>
> Hi Barry,
>
> I am organizing this patch series to prepare for v7 sending. Thanks for
> the draft patch for the human-readable mm walk stats. I'd like to include
> it as the first patch of the v7 series. Would you be okay with being the
> author, and could you provide your Signed-off-by?

Hi Baoquan,

Thanks very much for the kind offer! I'm really touched by your
generosity.

I see this as part of my review feedback, so I think you should
be the author. Please feel free to add my Suggested-by.

>
>     From: Barry Song <baohua@kernel.org>
>
>     Signed-off-by: Barry Song <baohua@kernel.org>
>     Co-developed-by: Baoquan He <hebaoquan@kylinos.cn>
>     Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
>

Thanks,
Barry

