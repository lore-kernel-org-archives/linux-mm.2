Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8190C606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxYQrNb+
Received: by kanga.kvack.org (Postfix)
	id A01F36B05B3; Tue,  8 Dec 2026 15:19:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B30E6B05B4; Tue,  8 Dec 2026 15:19:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C8A06B05B5; Tue,  8 Dec 2026 15:19:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6D9EA6B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:19:00 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EAA49401EE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:18:59 +0000 (UTC)
X-FDA: 85521929598.24.2437477
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 0D20F14000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:18:57 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IxYQrNb+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796761138;
	b=O1TQtaFaA5f1THlVjZJ+wi6ZUkMMWhXiSMJ3gXKjLz+9oUBDi/q+1eS3pv9lER39yGXxG2
	aHax/lC7xwwR/2Z4BeBpnRzr5SQYQmnnhQsO0f9a+E8WCQqi5FFOOsmAQZH+34ichvPumn
	SXvTqxDuZzMW+gZ6Xn+HN/WGG9eHn+I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761138;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R3a4dqHu1tRUWPZ3Ca0rNUALWypiFkaWdsjnyseC6OE=;
	b=NlPGduVvEEJsT2u5jjBOLoyLJxsoVoem492P6gcdgnjpdNrsiYVla5/0yykELo2uL1S2Do
	gnlJkmiM/8Cwl8Inm2DWavfJc5eZEjhU8kosVbUKWYl4GDRj8m6VGXDFSObh0vvxoldEEX
	dQivMjqX9TXqimkpuH3WAKZtsIkdjKE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IxYQrNb+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8606E614A7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:18:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E1511F00A06
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761137;
	bh=R3a4dqHu1tRUWPZ3Ca0rNUALWypiFkaWdsjnyseC6OE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IxYQrNb+NpVT5jeEykzdAVmtXLlPQ3+0GEjFtnO6HEIa4qbxDZA7kI+hZb4Z8TAdp
	 QW7CMeWvYpGEqQbf/88a/Tox8p4QnD9b9EXzBtR1vzkPYjcIe/kxgZWBOlevWw3jVq
	 6b+rpgpQSTztdu3Cr0e30XLSUZbtwMQzjNi7cm0V6wYYv2H/Xc4j0UFsv7f3nJAsvt
	 KA9OMlSp6Cxk8EiC40uhqq4UOq487uFc7UQpo7FVMqYamq5sB5m1x+ith7qDaqJ+wY
	 JxOiDEX/KNePpa77qDQZaj2wbRWnc5YytKkoyNik3vYPfFvbDYKhgYwLt5yC65BGg4
	 RwxQw0tabpOtA==
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921d556c05dso16232606d6.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 12:18:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHwxhRl9iui9QgHmuPKYAj41+4O1xaet3P+UBFXeKZE0ZcfRQ03e/Sm758wi/DG0OOGl0r+khd2WQ==@kvack.org
X-Gm-Message-State: AB4q+uF41iRdGVUZk982m4br80kH2iN7XLGt1yAeiasq7gyxzGyPEDT5
	dIQchReCP1qsY2m+uBJIVczJOyoEPNrLVlrhgrsKmV5ZuLSLuiVKrCfV4Uz3T7KSczIH2JJcRa6
	NKstVyffWefTQKb28sujX6eb4mLcECgc=
X-Received: by 2002:a05:6214:1c46:b0:921:7c97:3f9d with SMTP id
 6a1803df08f44-923b48b5099mr55138476d6.15.1796761136532; Tue, 08 Dec 2026
 12:18:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <CAGsJ_4yLKOUsYWuDekqLVFcw9_W3BRqYYaXrwdvXM9UoABHi0g@mail.gmail.com>
 <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org> <axezbfycwzxsFa87@KASONG-MC4>
In-Reply-To: <axezbfycwzxsFa87@KASONG-MC4>
From: Barry Song <baohua@kernel.org>
Date: Wed, 9 Dec 2026 04:18:44 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wRL6JH8RAr8Fd=Vp825LBO5FarHNu-E3cfsVRPor0ZDw@mail.gmail.com>
X-Gm-Features: Aa3M54ri8nYDtYWb6IVNNEgigiFLwLUibu8gmhla4E9N5FPyRv07x0iiqKwlsik
Message-ID: <CAGsJ_4wRL6JH8RAr8Fd=Vp825LBO5FarHNu-E3cfsVRPor0ZDw@mail.gmail.com>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
To: Kairui Song <ryncsn@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, "Harry Yoo (Meta)" <harry@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Meta kernel team <kernel-team@meta.com>, 
	Linux-MM <linux-mm@kvack.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, stable@vger.kernel.org, 
	Chris Down <chris@chrisdown.name>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0D20F14000C
X-Stat-Signature: ew7gwph5di1n673781dps93ukbhhwd88
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796761137-453299
X-HE-Meta: U2FsdGVkX18iXg5AlXmEE02+RXIS5Iqwpss87JOzW1R0OKUTDlL5ebImvQsaOh9Lv2l50dYR/YWwX8Nr7+HJHDga3qtVHlv5frOXaMBxFMZgKEtW1H/MymFgaeP/ehRbxzNt6gMI/WIxrqnO8a2ica2E6BRPVa3+84nGRt0pDDvhevw6mi5H5glo1NvU/pEHmWahuWCUt2sqF+ose+WhSwjK71B8Xt69em2jOTXMKErZnbesG6VHjlM4tfWtWM6JBH02ok0JoGLH9OAsM6Wnrx1ukL/kEoqf/UxAhPqjfnuLpzk3ylTuPfA4hfDE347SI5M6Yu+NkAgvuOczChXh998+mOYYFICrTQFUuzDjUiPDEm/iBzOl0mo+d5D+kenns6aSBqjATlLWEgrRh5+HjWfz9AmPffmMafs8FOcvQ7OQDHTeewb1Vji4H27elON6UN8QkV1rJW39KpHdBGJQ7Fy58n81Fj0hS87elKDwqNqoTIb0UHXsxKrptAUm6L3RCFnkR/xfGJdIqfPbd0MA5x045+Mud9LpQIzVIUXZZ0lZdqh8jRJr17Ga6fr7ZfKIkOTRsqp6Bn4XkmOlogsfzKzcGgaAtuXsTS+2S2HYH25or+CtlRJWZAwWbzXK8X7ThdJgx7Dpv3OWn0p3/v1/5GNGt6uTGvtAhvCIim5Nxhh3gxInbmthX4NfDIETjBCD3fQipbQDAcgl517rq+rfh9UvWbiSshaeTlJkNplww7aMu6gUC1DtxfO62Egr6YFWwdDShYsXFSzit9CKHPIMggNy8yZsbxq7sjyNRxNvT+98BDDTpP1/6FVVYKygmkjQmyEH4yPpe91XbIPTDTZeqyvHycphO3WC2zFBJnLf2HKPLbSLL73YvC+xmg6UIr3g6VuOkS5yxNrguYdWw+xVuPphrg/UdcevBEc+exyi2Kc4lHolvU44EC1jVSlmA1UTHHBW0rRkcHF1wF5XV9e
 43hy3/rp
 jx2MStsf8hDE8TIQ+6SIZXDvQqix2iTUj8UAFB8cpHFpu/0/Sxf4VfV/nIBvGw8OIhZELXq/aiOlZxcv3kpElxZdm34JC2IkkpVtra57ymOAvluMzEOyvupFC4S3BzX/USkehCoZhwbjQiTcQr9078NZoxsp8P4DNQfl9j3weJ0TkX7pSOByHBcV8dnTrzLt/gj3YdcXXd7Jg4JZ2DSvZlxo8CVWNFzFqfaIJLetTCJQl9z+PChJOgJ9rFV50XH+a0prQEcBTIXtcB2FwSZDgyX4JBi+VCBQ4Da9NAZNfGhFTqf6jDImaOtKZ/vjw+bckZyYbXaDcS0NKVNano0AnjUfLvxq0XAdhRhAMusiMZMsUJ8rLcZsaWbmIdJrtweYg86uD1akQGLkx98Eq6pk4RpqufsVK8C7A/4lOdwp8pnvWBaZswwavrJUsewJN5XqqWDV1xdM4oRoFP51zK70bgTr9m4XKuIu4OgV9NniOV8hJGre3WLUaEgN9kF3f8oNi9QjgEDC8TZa/ok3OP9ZRlVU8mvP6x+h7wr0vYxr5YMfI2iIcxWP/hRvXVMCfSwzSS4L9c91dyMzcSpbCuCu41iAZvSI6lAramj4xwg+5YTp9SFQo+PNDjIlsRBLsZykYdLA9d3RTjIPo1U8mNDKGaqaXGapUn83kllbodh0E+pkyhCmglCzNY6NQMw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 2:09=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wrote=
:
>
> On Mon, Dec 07, 2026 at 10:07:21PM +0800, Andrew Morton wrote:
> > On Tue, 8 Dec 2026 16:22:28 +1300 Barry Song <baohua@kernel.org> wrote:
> >
> > > > ---
> > > >
> > > >
> > >
> > > Hi Harry,
> > > Out of curiosity, in what scenarios do we actually need to switch bet=
ween
> > > MGLRU and CLRU dynamically at runtime?
> > > This has turned into quite a monster, with tons of corner cases.
> >
> > Very good question.  Claude:
> >
> > : You asked this in March [1] and so did Michal [2], in the thread for
> > : a6a8c087dce0 ("mm/mglru: fix cgroup OOM during MGLRU state switching"=
).
> > : What I can find:
> > :
> > : - Server fleets which can't reboot to change it.  Yafang said they ar=
e
> > :   enabling MGLRU on Kubernetes production servers that way, and want =
to
> > :   turn it off again where a workload gets worse [3][4].  Kairui said
> > :   they keep a fix for the switch downstream, as a fallback in case
> > :   MGLRU doesn't work well.
>
> Honest, at least for Kubernetes, using MGLRU is just a terrible idea
> until the FG series lands. We have disabled all MGLRU deployment for
> public k8s services last year due to the workingset issue:
>
> See some report from other third parts:
> https://github.com/GoogleCloudPlatform/cluster-toolkit/pull/4255
> https://github.com/kubernetes/kubernetes/issues/127844
>
> Which I also described how FG fixes these issue in the cover letter.
>
> Switching the LRU at runtime is usually a even worse idea... Basically
> it shuffles the metrics and leave almost *every* folio and shadow in
> a wrong hotness status or with malformed info.
>
> So I hope we can patch it to a actually usable status and make it
> usable by default before others :/
>
> > :
> > : - Android.  init.rc writes /sys/kernel/mm/lru_gen/enabled whenever th=
e
> > :   persist.device_config.mglru_native.lru_gen_config property changes
> > :   [5].  That is an experiment flag, so it happens on a running device=
.
>
> And android don't switch it at runtime, right? I think Barry know more
> about this.

Right. Android doesn't switch between CLRU and MGLRU at runtime.
It uses device properties to configure certain settings at boot
time, but those settings typically remain unchanged at runtime.

There are still some phones on the market using CLRU, mainly for
two reasons:

1. Some older products are running older kernels and have already
   been tuned around CLRU.

2. Some relatively newer products have encountered issues with
   MGLRU, such as insufficient anonymous memory reclaim, as Zicheng
   pointed out at LSF/MM 2025[1]. However, this issue should largely
   be addressed by the swappiness fix series.

Also, CLRU doesn't work particularly well with the per-PID memcg
model that Android is moving towards. Unlike MGLRU, CLRU lacks
an LRU of memcg LRUs and the associated rotation mechanism.
With several hundred memcgs, reclaim can become quite inefficient
under CLRU.

So I expect almost all Android phones to eventually move to MGLRU.

[1] https://docs.google.com/presentation/d/1hUogz6InyLn13c8CjHuvEIzE4rT7saV=
RUV6xpWZoNfQ/edit?slide=3Did.g3ddb7916804_2_27#slide=3Did.g3ddb7916804_2_27

Thanks,
Barry

