Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53991606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j/LtBnqp
Received: by kanga.kvack.org (Postfix)
	id 5C5F56B0852; Thu, 10 Dec 2026 09:22:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59E806B0853; Thu, 10 Dec 2026 09:22:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 48C916B0854; Thu, 10 Dec 2026 09:22:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 129E16B0852
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:22:37 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9BC2AA8312
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:22:36 +0000 (UTC)
X-FDA: 85528289112.13.BABEAF1
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf06.hostedemail.com (Postfix) with ESMTP id 8B2EA180014
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:22:34 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="j/LtBnqp";
	spf=pass (imf06.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796912554;
	b=YIkGPuEmC3IOEPSmBkGS2tMRDne7+iZnBx/rAjaK6YuUr5/xYkw3r4kTMivAYw4tXhqsDE
	XjoWgIRpiZ+USXomoXRR2+wpTrvJkTR2MU/GDjlkjgnkUQi28bsTi1L34oVwGWR+PrT28C
	/lV4b5JikfuVWFFJ0C8DuxX8N0RgD/w=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796912554;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5bta2uNcoH1qS0Q7T1pI8otFcNlvkIx1CCV5Qvl/Ugc=;
	b=KNj4A6VndtqWnrO8l/xFP1ZgSen897AI+YMyPwLK98yoBC+0qQEkxYi1S3Xpf+u1HkcfL5
	GJ9NPByzgAPX8RGCDGOKQBXNNoLw6b3RlRRZloGdHVQirut8kj6fF+RDj2eaORTm1qKtqv
	LfEC4DLN8y860inRxv6ti+KQNU183RA=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="j/LtBnqp";
	spf=pass (imf06.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a9be758734so1808070f8f.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:22:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796912553; cv=none;
        d=google.com; s=arc-20260327;
        b=ptLeVXN29RWr7hf+2pcD+a9dgwYGt1a3cHiPWWV5GM9VfyjCajguyc7L6Ja4exzYqv
         nL91Tx8mAMlsA0xHrBkh2AtYNCEn7J2fYmaPXNSLsOratME0jHiYw5thYjS3Apmt+q+B
         DrvSXWHbPfTAbPD/Y6OJzuiZ6DX22E7EkkY4HTKWY7nKPb8cYv7tk1XPiEcZNUDUAkBg
         Izyt1itmH2hJUt/WP6BIUoGX1VF6JzjUTVyyHiael+xZL+qDi8HPYkWOs4t5EimbUCS7
         eM1dxlLPQ5JTNCU7GaVaEl/wyUK/L0pyBN7ixhro/32eIAunLoxQm0DJa/stlPJkwaG7
         UYRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5bta2uNcoH1qS0Q7T1pI8otFcNlvkIx1CCV5Qvl/Ugc=;
        fh=elKWGxHABcHfXrdb42Zyg6kA+slHR/di/aqZ6MbEbIc=;
        b=QCuOTwB7nbCHGmc0O6AC6nF16QsFTwMWBWStHJx2KpoOl+EVSN0ANMPQC9KS9OPgbD
         R8dbu/v6hJ4SMz/g/rQ55x5+ZsBmA/c/WMRgpr6sHZj9ildGYqMhrl2cd84q49lCc1G+
         KdiG/aycT2PuaZ+rnJJTfHKK8pEH9S4/Y3C0SGQWRHOi1r1OxzLBc0oHgHYHf2B8Y9pi
         7PkcbOzZd69G12lghMUlffCOOJpp2Ld54klOCOG9vUEESJx87D9Rf0bEIHbYcU7kZsFW
         5CNJaZFh9AW45pxIskUVvrOzFtNnEnrElEsOB7QlVKyeYSugxgmu/hlIjXdyRBt2GQ/M
         hTGA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912553; x=1797517353; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5bta2uNcoH1qS0Q7T1pI8otFcNlvkIx1CCV5Qvl/Ugc=;
        b=j/LtBnqpPFhI7gNlYh1qBwOUyUKDUQOZ+jIERtMRQuwYiRXTEpa0al02GRfWnv9xhi
         RjJYQhxgFbeN8Hl+MpWEqwEhtNfekEhZ/wga113GjKYd+i9f2riEpGzKgOVpGj1UGQtz
         Po/AsUOgL1gdOXtRAfbyx86FPqS8CU00X+gnsP6tUZANbme9roCDjPeeDsYxQuKBqoVP
         fnWY81UvteSUarpQlwespNraDEflOFBC7yAHzuuSy1O5MbnhEYHiHMp33n0ecyRZQroz
         iyYgbe9m0RtCzi/LR0DNvlQ0sjyVg8DVxoPjsM82VcWTixW+u2QEJhheKhbrVcw65X9w
         3P/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912553; x=1797517353;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5bta2uNcoH1qS0Q7T1pI8otFcNlvkIx1CCV5Qvl/Ugc=;
        b=rc3T6yqNhF+yOjOlVmX1GhaEefw35DTChdGP9Le3rb7BDBUAacdUg4g7mMIzFrZN/y
         PlJzZh07AXKsRcHkTtwhv5MMY/XtmFaV3fEKfhhfzYsqPSUt147yB3irXB1GuTFyG4se
         BHBFj2APcr+5HkZPODTN4Yl+S7Y/YiFKfHsW2WblToqgTHc/MzHni1qVv070GTaFZb8F
         GfSXjukduO64rAoAqsIsz4kkhED1vfvghc7EQTqiX8RAytzw5/sALLOwvITpNT2ts4wq
         8Jd3PZbhUUffjoMdITMOTlMJDDu9Q6KAa4QdRyqgkaDs0zxWBlilB2St3XNiQl4TKbHT
         XU8Q==
X-Forwarded-Encrypted: i=1; AL+hErGnxIkVIpufwP5MDpOy/PcfPx45f3mcXGuyH+/W2vfHMdItsOuld8m3bttVZ0o7QKOsCSv+O8RFsw==@kvack.org
X-Gm-Message-State: AB4q+uHEzjRYE50Fw7tVMlv/7IbGjinMmTJhq1jHpV8o9nqf+9KwxFGs
	EgZEa1hVM6MIGVhaaAOUwlUvQaZANb7P+db306iEmd62G2OHrWg5SBClZ3Wwva1QBE4nmJ043be
	ak0loBsYYx4eFSTr0i44oEStq7MXqTlc=
X-Gm-Gg: AZFdTZceIvGdUvQqJUDESyAqwTqWgi71MA59kb8NulqPJF7mU+BZUw7c21m+1pjMSyS
	w9qz6z1ucG5bBwmHctvG1NjlJFn4+g6Db+jFqvLxLG7pxdN7oobjmWAqaH3aMAURwcEtlTXdhnk
	5gN0RTopPdPP4zozcEM5Q95VIH7xttNwmzCiuYcTYWvn0g8ax12kwhbDRLwhcQEIqyqEidmLvfR
	1F8h/cVT75YZONhycwm3ztHBae/AxRAxrOqVLoo6FnPujBFW/x3APkhnuUcAuGSCn5s4ELFJ1RX
	OZItM4wvy0PI5uozVV/2pv7Z0WtgdN0ol61UdEw4jQZXH9Sshza22UwuIF7MDWP7hDy0XRqrdoF
	tKWoVqLESwBzDZWHiSchA/sIpIvr97MP+HMoUIcwQBYcItbjUjTrlcaN2ONf+QzH9EtCGf5UqD2
	4fwVZ3tyc74iucup/K02fC2yt6Wuy+t/K1owcl80OUEVee6E9TjMyd
X-Received: by 2002:a05:6000:29d0:b0:4d1:5412:fc56 with SMTP id
 ffacd0b85a97d-4e0453c7313mr7921509f8f.12.1796912552421; Thu, 10 Dec 2026
 06:22:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <awfLp4H_pyefSM5v@fedora> <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
 <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
 <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com>
 <CACePvbUtbMyqvVtTa4AdyiTqHfSUekv1FzHOAKPaEDh6v-B4Lw@mail.gmail.com>
 <CAKEwX=MK-YxFNhmTB2j=LtKq+DLyPiMpPvAjTD2YBAAnYsaw3w@mail.gmail.com> <axqHN68Kjq-KuSau@fedora>
In-Reply-To: <axqHN68Kjq-KuSau@fedora>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 10 Dec 2026 21:22:20 +0700
X-Gm-Features: Aa3M54rUscZ76rAHHBImIyuA45Rx9w7vDB2ZUMWV5isdQJFQpY0eEUnQX1vwy48
Message-ID: <CAKEwX=Mbx-cqvJjbDmFG9ZRUEfJ5NtfF2_FxxmRhUbK20K0uzQ@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Baoquan He <baoquan.he@linux.dev>
Cc: Chris Li <chrisl@kernel.org>, Kairui Song <ryncsn@gmail.com>, Luka Bai <lukafocus@icloud.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Barry Song <baohua@kernel.org>, 
	YoungJun Park <youngjun.park@lge.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	"Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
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
X-Stat-Signature: 68fyae5hwgugqmsnexk15i7rh1y9zua5
X-Rspam-User:
X-Rspamd-Queue-Id: 8B2EA180014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796912554-263552
X-HE-Meta: U2FsdGVkX18Q7y2erDKP1DyhD0akPgiERU6C/wjmMYFA0H16Cq09rHIjFmsk8lR+E7/3mlHvdnQKDatQdZz/g5v8mamcz56K8obUiLPYz4zOOK3yS02swEcuJZQx2AmdGn4ayufZ8DeWdWBOIGHB77aY+1zXfYaQHXWLz1AIUd8MBBC04iC1T/1fhB3odLGPr6fDX/ZaWsdGdXCd8Yh7do4f5z6O896BqB3NmG20ENdYCe9jpZk2CbsW6kyJyoggezoNYdw1+Pa+/6RyJ6cAn4ImPv7rOA5Z/jK5qYISGmwVcfDqF789BKYGNcHby4gAHT5W0gyh6UKGfF4uS+YejVsMtV69ETk2yfrKi3zerLo3FiWaZAqs57dWWlm3eDH8gkYfVnPwSV/aQIF6ZZzdH89l/7I6Ps2jKsseMUX7/KpS/I0ivxfebxT7g0Z58tU7WyxgtxErp28jb5jXy6teWxY6z1961P+TRj9lnpVXgSdInAHzCKymDB6yleRsZinvhESZISxUaxtYh9QOJHE1Hd4yMFW6JOrl2T4bRP1wPru1jGz9TS7X3UF1KFMAithMkHYLUEgeAcVhummCf0ETXrxeXvIfCOkhPRJJrOZsDYrmKgbfbXA/SOYeHkUkAMdiX3DsSapIwZPfw2FAA+QKq6cR7TSoGij9FlRy8XQOxY2UYAtF4CKzAHKbh+TzPTa6xP8jsR6IwFr7zo2vjMuOe0dn3gtn9fhofDxMAWiFfq6PPIS/gcn/HOz4wpTIJ6pnyaNS4yel6DCzCL1FUUUwpdsO0SRxGRTU1o3yIRnFrycaRGd+B7My4a00+H5fDy+8LfVAbUMzapX+yWUdx6jQ2Clu3ldtBQxfzGuzgdGgQapcLvh2Dj7EQ3NXiIfZgYWsUfOQ0MJuiUx0IiZOAWTAyotZ6lL3rw0EKsWuCYWeA2JzGRiXp5XpPl/vzAKPmeMrum1MwBHKFCmE4X/tH18
 ZDEOYZZj
 28ZWKPwgNTW/YJDo448GniUyXRy1lLaFJoEJtt3m1PuOA4lyCK3/qCYWTXBlikvbOiT0EiTSS11MkZYMXC3yziSt6wgxbwAhhv/NNC1xWU4ShtZ1XlTic71FJcQFHinijHcr7UekR835pwcWcdOm2HUS2tPIaky02PyROf+JFZW5h8qFP3DhiOyx+j/QxMgHoUl/M8G/xlatD1/TB3/aNMiUDl6V9YUNAFRtxTjgUeAghR1RP1/2Xu64p8QAFgPOmmJaz3UXdsO6LD7d+mKGXUyGYxZTYPauj67fwljDXI+B9LMLthmPBFYjb54uDndI1dJrOmuXV7/sFyELBR8C+zE0GA4RYqniTYXCrN11F1sdHKgxPPsmjTE40InRyy3jZBvQKIEmcdBBeVtloJqPned+i4a3E9vl80F6JhIWIoiGNgaFxPU9xfbbAG877oIoR4rFpPnYkBz/iCKyv2hO36dxct8fbJARBuDE108zMQRxVFx2vncrLBrGD92kBB0msXyCx7+b3W0/LRtrJpxWlmjZmP2DhY5uPBvn0ZYV4txpZ8eG5esTjdFpGR3wTT7kfXkSKFKWBNCI6Te/oyGDnQ11ZYQlW8OlmEzWG57cYeEHD9wX3IdflxrHwsxaKRYIPeHTOQLOdx58kQ5B8+SqXCgblCGdQ+UjqbFeuLEmY5LKTj1Vr0VEjM1SmeSkRGRpV6KKyESQSEq3D6fsf75yq802WXA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 6:04=E2=80=AFPM Baoquan He <baoquan.he@linux.dev> w=
rote:
>
> Hi Nhat,
>
> On 12/04/26 at 11:58am, Nhat Pham wrote:
> > On Wed, Dec 2, 2026 at 5:47=E2=80=AFPM Chris Li <chrisl@kernel.org> wro=
te:
> > >
> > >
> > > First of all, I want to apologize for the spamming created by the
> > > repeated event invite. Bad idea. Never again.
> > >
> > > For tomorrow's discussion agenda:
> > >
> > > Chris & Kairui: SEE principle:
> > > 1) Simple: Keep things as simple as possible
> > > 2) Enablement: Enable and serve more real-world use cases.
> > > 3) Efficient: If everything else is equal, faster execution and lower
> > > memory usage are better.
> >
> > Hi folks, thanks for showing up yesterday, and thanks Chris for hosting=
.
> >
> > Regarding our resolution yesterday to come up with a list of core
> > usecases and feature - I'll reach out to Baoquan to see if we can
> > build a consensus on the core set of features first, or at least the
> > non-controversial ones :)
>
>
> I am glad you say so and agree to collaborate. I am waiting for your
> message on the proposal this week, hope you didn't go off on vacation
> for Christmas.

Not yet - I'm indeed travelling right now, but I'm still working :)
Just a change of environment (and time zone).

I prepared some generic list of features to send over to you. I was
polishing it still, but for the past week or so I had a deluge of
incoming patches to review (with LLM, everyday is a chance to look at
new issues :)) I decided to spend a bit of time to clear my review
backlog before it got overflow and things fell off my (mental) plate,
or at least triage these issues by priority. Vacation season is coming
so getting reviews on urgent stuff will be trickier...

There are still 1-2 more patch series I need to take a look at, but
I'll send you something soon-ish, definitely before vacation.

>
> (TL,DR)
>
> While waiting, I spent half day to adjust the xswap interface as vswap,
> retesting the whole series. Because you said that's very important to you=
.
> As I's said always, adjusting interface is quite easy, now xswap is
> created at boot and kept always, and it's 8PB big.

Thanks!

(Btw, I'm not sure if you saw my earlier messages, but I think we need
to cap it at 8TB until we fixed swap memcg refcnt - seems like Kairui
is working on it).

>
> As David suggested, we two will work together, so I reset some patches
> credit to you as author including foundation (phase I), writeback (phase =
II).
> I believe nobody knows xswap/vswap better than we do currently. Any issue
> reported to you or me later via patch contact, we can take care of it. By
> the way, I set all charging patches author to you, and I own zswap removi=
ng
> xarray part (phase IV), you can also take phase IV over since you are
> zswap maintainer, I believe you can handle it better.

Thanks for crediting me. I took back what I said earlier - this was
very gracious.

>
> About size tuning interface, I own it now, we can discuss later. For

Acked. We can always add this one later tbh.

> turning xswap/vswap on/off, I still suggest adding one knob for now.
> Because it's new feature and not so stable, porting it to distros or
> production environment may risk. With a knob to turn it off when serious
> issue emerged and change to take the normal swap device, that will be
> more helpful. And back porting it to my company's distros is my plan.
> But w/o a knob, either I have to stop until one year or two years later
> xswap/vswap become stable enough, or I need add distros ONLY patches to
> add the knob.

Ymmm.

Let me think about this a bit more. I started with a runtime knob too,
then switched to boottime. But Gregory said something got me thinking:
adding a knob means we have to think about the default value: when we
can default this, when/if we can deprecate that knob, how should we
communicate it with users, distros, etc.

>
> In last meeting, you asked me in what condition you can win. In fact, wha=
t
> I want to say is that I've never thought of a total win. Community collab=
oration

I think you misheard something or misunderstood something that I said :)

What I asked you in that meeting was what condition can VM_SPARSE
array win over xarray. That's not a trap question btw - I was
genuinely curious about the technical nuance here.

> isn't a zero-sum game, where someone wins everything or loses everything.
> It can be a double win. The approach I've always offered is win-win: I pr=
ovide
> the foundation which is the phase I, and you do the writeback afterward, =
phase II
> and III. As for removing xarray from zswap, we can discuss who does it. R=
ight
> now what I have in mind is that we can work on each stage together. The
> foundation can be changed to your interface, name can be discussed. I am
> totally open minded. I never want you to lose, whenever you contact me to
> talk about collaboration, this is my plan. I don't want to own this
> alone, we can work together to make it, it belongs to community. There
> are a lot of tasks in front of us, swap tier, swap ops adding, etc, etc.

Sure, thanks for the olive branch! Let's see if we can come up with somethi=
ng...

>
> Please feel free to send me message privately or publicly, I will be on
> standby. If you agree with my proposal, we can start now. You choose to
> take over which stage of patches to post. I have no other plan in kernel
> for now, if you do go off on vacation, please let me know.
>
> Below is the patch list you and me own just for your and your team's
> reference, the v9 code can be found at below. As you can see, except of
> three VM_SPARSE related patches, I leave some trivial patches and phase
> IV to myself.

I'll take a look at this first! Thanks for sending me this Baoquan.

