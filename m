Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DBA3606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 22:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmwkdqnF
Received: by kanga.kvack.org (Postfix)
	id 2B2916B05B2; Sun, 29 Nov 2026 17:13:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 28A146B05B3; Sun, 29 Nov 2026 17:13:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A10F6B05B4; Sun, 29 Nov 2026 17:13:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7CA426B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 17:12:59 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CCE22C0959
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 22:12:58 +0000 (UTC)
X-FDA: 85489557636.05.9892FB9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0390680007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 22:12:56 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dmwkdqnF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of chrisl@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=chrisl@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795990377;
	b=jdPK/1gwMLAe8MOGXdawnvsbhDH4mmtTk8qyO/muZ87026fthhpQEDZDd9nxTpyZDmfZys
	JGHIbLWVrnbyL7MWwgBILQj1uCQJg3s4jPfnwAreRW2+UtjfrUxSJb2S1i9cdCEuFZJzjH
	DJqYTg5LllYQpyIlGYn4q/jj3usW0W4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795990377;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2py5Grriz8RKgUnBY+fkVBBh4YEi9cu14eJThwGtTDo=;
	b=R25MYC8WpirjLdQ/Zc+f1PdOKvueuIlu++H7UQlJxDg2ArMeX1dL51trCiA8W58hLTJCta
	RD7YPNnl8pxRqLPzkWrQEBcYDI39DSviB0tt1KHBQZufpJUImd71gHO1zCuo5TjCuL2MtW
	LJrTZB4wh1tq3VrooAhs+kfou+UZPiQ=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dmwkdqnF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of chrisl@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=chrisl@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1601B60D18
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 22:12:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC6791F00919
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 22:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795990375;
	bh=2py5Grriz8RKgUnBY+fkVBBh4YEi9cu14eJThwGtTDo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dmwkdqnFrjVWWkQU34zyB3mg/9AIXO42dZjtJootEW8yWJgLVTZl+9OHmv6puYqUp
	 L4Wgk7eNP9BiQrB7TzmLa0fQkGvhmXOgG2M8rTUvr++Q+LLW7lpmmfwkE8T8Vj/i5N
	 oWlBehthzBGieMxgzqApvgwo0ckrjc76IHQL/9EvePrBESyCv4VTIgUjVERL+NmO2F
	 HRz8BpOu13o2xQFIl3ztSMkOH18v/pmZSk80+dMZpbnDv2f8l+XNU98Bkf4BzJ1B17
	 fuWAW63Mo2gyNHSDUrdXkYtpuBJP989KZEUE/hFKwH9GMDUPfdMyMdObcTi+e6FNJK
	 vUJIevpl2lyew==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so9968134a12.0
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:12:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHLsvc6T2Oak0OsbJX0uOcLf1dPJSV0AZEcDD3kA0paykIvJ5AmvcFLtbTEjWZRIBpRUtLXVg7MOg==@kvack.org
X-Gm-Message-State: APuU4Z8Gav9i+1W5G8I7mcWxA/qL2CHi2hNwfC4BUwcg1J+SqoQrcOSm
	uXXHGCpvgmQfzteii/Gy2Y5RgJBZqFSfxb8a8YPSOVEjp5axSv/7ThuAEKlon5+61O8OL/Wt8O2
	ev3S15SC/xxbFwnzCq62y8HxMDQ6Ak5EQK3lwXb7yDQ==
X-Received: by 2002:a17:906:1103:b0:c41:1e13:4ba9 with SMTP id
 a640c23a62f3a-c513a52dc83mr1835465466b.6.1795990374614; Sun, 29 Nov 2026
 14:12:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <awfLp4H_pyefSM5v@fedora> <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
 <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
In-Reply-To: <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Sun, 29 Nov 2026 14:12:42 -0800
X-Gmail-Original-Message-ID: <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com>
X-Gm-Features: Aa3M54p4CoYpzCWzttfelWIfC5jkfsYxWoUPiYA9WWfDHsSgcaMxhkmLqxVAbnQ
Message-ID: <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Kairui Song <ryncsn@gmail.com>
Cc: Nhat Pham <nphamcs@gmail.com>, Luka Bai <lukafocus@icloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Barry Song <baohua@kernel.org>, YoungJun Park <youngjun.park@lge.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, "Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	=?UTF-8?Q?Suren_Baghdasaryan=EF=BF=BC?= <surenb@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, 
	Wenchao Hao <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux Memory Management List <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 5kewex77dgup1tsc587yghyxyotfwxq7
X-Rspamd-Queue-Id: 0390680007
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795990376-609539
X-HE-Meta: U2FsdGVkX1/WDIffvGJheRIqL2WolwQFZm3Y5NZZ0E7i6z7I8xhXcR8QM7XMPh2boTAccvFk/Twe9DpJAF5BlsmG5RgDzwWEnPZtOS4M03yhyR+2sBgJz//LcZaMKKI29hAyiQQIfYSpcRvHbDYZPDcVkIk0RaUKBEC22Kn9/ch8CTmUDHvUGeHp1CpPCVtdla4heoH9iznXunmLoixWfVSTwz4DyT9fJX36D5XFJxY21bqBoG+iojEREs02U4K6mImoR78bR1dmBN8Bpiipf7Dx4CCilqKgV/RxdtFPuH3hR4Vkhja/K0uQ6oyVIIwOb6tusr5p2PkG2gntA3gKoJMcohny5QQCqdySfZIc4IMOOIaE6O4lDr/0hFQNZEvnDh11j6FcRwVNR7pmjdKS49hDLM0NhrBahLoFHHcWR0rXbK/8VRtWWF2n0npvzGKCFvaVRxdkGSaYz4usyoAd9/Baem8JglRdg8ORNnrk6v74l95yQci88ifDo6sYdlS6XTJUyJXX/7SOwhZteWHBOwGaIzbJxBpXozNNpiyorFZujKRbpipYR0FHF95THazPYgdIPBsSVN927i0XmZP5ajh0PIdi7+WTkajxqCb4aJ3KkpoC+O3FM8I+Ah7hGUYM7piE7meITtt9k3mfA/BEjuU/BSzo6DbHo0UXNzhAMpxWWfeNIQB5CmMISimZ5fzwSf7iysl4YMTzsj9XE9c/6Od4+5+fBM7n5p4pBVORBFFwbCJGJR9TfzUTOfjP5BC7L2CHnrbA5JhYeC1gxDiAXd9gaH61vdjAlaSSDXYEMa9YAvpsdbXcRIbQLsmI6OEeW0Ckk9xAUMLEceHcMz6qcFlzZTQtWmGFsLLJ3Ky5FcNAkFpTnZa1I60Z7mplFUYEi49eqmVguZTnO+x1Fvb5uWo+Y6paopWzotGDeVEVlOYIAb3vD1p0eIf8XxI+t6nFWEGipbUEFaVHecak8z7
 oFgbHNFk
 5ub4N12PTanBiz81r647e/3vO69GN9pcHLhFQSMI3EYVOoG52NrvTn0wC75CdOqG/0+ryKOUMV37pSyUfSCQu0jag1x/NwPsonMbGBmwDBRyIbloqEc+hjtUS22u0qr7HtKU/kXTdr2s5MObHqyLxS0w2WCQB6zVsLXs2By5jgP56+zvNAPe1EM31UCKtxl/2dj0C14hMI0LM0jAjpVHaK+403RFx3xawXUQvMVevWijfMQAU7ScEUSd050yQDoht088loKe50TFBlRqKk3ayK5xoHAB46WPYwlBlhJXd2Isq0pEsRV0DYYZIMp1UKzNoGH4DtjppxNLRMWpRN+RvwvSBQvaZGR/sjtX+hwxq3DRb5MnWHRNj+3pgoejRQAI12VxtwGW44TpLlnSWmS8ecELIpN4F3R6ORlNaWaHvZPXLfqapGyap8AaN8A1DiSku2j5BccDp1wBgNxX7UPFi57+hhUh3+VIygvHo+FDeQjW7E+BJZY7ujSwgPs5HDfWV0pu1dN9J/oyrGPbp9YPaj+/pQTeWFNRh6zSgt728KYHOJfGKaWrXth/QCSc1lnhjEchPhLAFNADBRRsTbaIw8B4rJ42sLusPrOSJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 9:25=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wrot=
e:
>
> On Fri, Nov 27, 2026 at 1:30=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wro=
te:
> > Hmm maybe I missed that notifications? Apologies if that's the case -
> > I do remember letting you in but I wasn't sure at which time. But you
> > were eventually in right? I remember you commenting on some
> > overcommiting stuff.

He was admitted to the meeting late, and the same thing happened with
his rejoining attempt from the waiting room.

> TBH It's unfortunate that Baoquan missed about half of the meeting :(
> , a lot of shared context was lost there. We can have another sync to
> get everyone back on the same page.

I took the liberty of sending an invite for this coming Thursday
Pacific time. Let's put some discussion there. I would also like to
discuss some other swap-related topics there as well. Sorry for the
repeated event spam. I will set an end date properly next time.

> On the tiering topic, we've recently seen an increasing growing demand
> for swap tiering, due to LLM sandboxes. This is fairly new to me too,
> I mean the underlying tech stack itself is nothing new, but the
> requirements are quite different, and tiering fits really well there.
>
> I do hope we can collaborate better on this.

Yes, the VM usage and the LLM sandboxes are something I am very
interested in supporting as well. Let's see some proposals.

Chris

