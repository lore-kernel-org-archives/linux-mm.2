Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39C49606A325
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 12:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dmvdmnrC
Received: by kanga.kvack.org (Postfix)
	id 5E9866B05B1; Mon, 30 Nov 2026 07:26:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C3706B05B4; Mon, 30 Nov 2026 07:26:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B0426B05BB; Mon, 30 Nov 2026 07:26:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CAE586B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:26:30 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3195FA852D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:26:30 +0000 (UTC)
X-FDA: 85491708540.16.2C56CDC
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf14.hostedemail.com (Postfix) with ESMTP id 3768F100014
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:26:28 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dmvdmnrC;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796041588;
	b=N6+HMy/PnFYnRF86JgKuzXxovL8vA//FILjOwRZK/HzW0shW+dHB8vykpAVG5+g2/iibtS
	STmo+ezuY3yG47X75zp4se+lm5IXxmL/ywvLdpSkXLtgsRsbW4kqWJE5rTM6s/bOUD8utF
	ytmDqfKYw24B0ckUR8CFPtquZlJvUzs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796041588;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6XhfSs/dFL4395imBk4YwENzOA1FDVRFW4wb+onuz/s=;
	b=yfAN3ag4EwRx0crOhXgxMJ+uyH8/X+gV71SJf/LVBsZlTpCAHbTlvyVeg1ApvgZ8tP8z0l
	K3nJWb/WOeUHKIVpovmhWZkWaHVNzqpH+6B829C3V39MUXSbnfkHKjqsa22uk+cPH0Rfib
	RBtJ+uBLfWC+y8xszZ2pk45oc58z93I=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dmvdmnrC;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4b467581b98so97249235e9.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:26:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796041587; cv=none;
        d=google.com; s=arc-20260327;
        b=UQGesz8bmDKDrO7sGK5ygpH0R+3JBPZme8Zxf0u7BQoHsc3x0aqogT6PjwnnqjyMun
         jobsNDkojBrj72L1kb7RcyrRAd2M297G793wLruobVrB/62DT28bLrDZKkdGXAWHv0z7
         oCSksRHbO/L4HWM2k4vXjFtYbsiL05Cj7mEmvIXrnseaxPcq9/KWYkmvEVdFIR884aTp
         bmKHlV4+soZFxNUGbbXeSqv+LeAF+67hGh2xQe4Z/61M2XIrD/K2zgm4xjLh0a7syOjR
         4V1bgs5KC/6czqtwSbUFDZElEI5s1nIh09EydqIdaiYgZwR3brMHmB+na2s21cyowGWz
         4iAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6XhfSs/dFL4395imBk4YwENzOA1FDVRFW4wb+onuz/s=;
        fh=jw8LXhRovJUmk3P6y+mWKSsY7ou+XZTECv2Wa02DI3I=;
        b=MAI8Cy7yjDH//iNYjtduCsM574ZT1IhyV6QpEHyh3reyGKkRlQHfWo6lwKKO7Dbzdx
         nE26RA8kTsJ9NrCFEpkMfF5mE1rMoar56JVkVRbOiHSBUBhrf3G2EyPj/Hi7B3lyx/As
         +p8ZSXkoH1GNjn2wq8EgXtckKnP916wL6VnWjaWLd/g+vEJV+KbGjnPF9H1KIjBcEOsw
         36eMhEG40hwQyZVFjrntoco9snHa/c3VEd5LvD2KUfST4duIKgYEuVoAPFf5hTAf/1to
         K3Kpgg6VnbltXfd3CnfgkdKoWJQbH32tIcNq6cxlOqzZiOdj6kZ6NZepKx1y8Gewm8n5
         iIwQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796041587; x=1796646387; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6XhfSs/dFL4395imBk4YwENzOA1FDVRFW4wb+onuz/s=;
        b=dmvdmnrCHhNo9ib1jhBZu1cnvkzkPsREBZnzHnu2cS2VGCC/d1zWzaQk08fOEWNu32
         UKDLRoBaDNAC1tfoPdweJT0bHt38ocx3JMs6XiWAqRncPW9u7LdXBU3kRAaR5gh5/gdZ
         7pUBSx4CH6GrYwC8VQ3F0OyqaWcWI6luQVFc6ne9ZFoLK2EpVrhrz8LbI7myteNq7/OQ
         YP5bFmqIN0sf6KVPoeEHKNGjgXpksqVc1c9f4Ih0wAlGXNaxYRz5EMa4BbSJgVBqorST
         S6ZdY7AaVrEdvLK4oDruPxE6OVsVyl3TC2WljnwGkXhJHCHYKclU7M6EW2ci7HSVR6bz
         3pKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041587; x=1796646387;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6XhfSs/dFL4395imBk4YwENzOA1FDVRFW4wb+onuz/s=;
        b=SpvR2FJEx2sX1P/fg5OxKyFj3Ds9N2kdyTVKVVV6F8rgGjtEQXvKQXjNOS7SyiyTSm
         0Sc5yGCTw/ztN7geivw8aJK3h8Ce1R3UejyN+cYSpF8kInXiSVwDPNWb3TtWhNrGAiWR
         Yn56Scak1DtGblIVxP2lfrVar3jo9d2mUYuDl14Yrn2bEAmWi4pBRYlE8jDL9i+leRs8
         /+UMGbqUfGTRI9G1iTSwXoPNcvTkfpsjKweTLupxx700oyKyEwO7hZO8o/FoUXeWhYoh
         rP9qsVN5mX9dCOhzzeJP1p6lAr6lmkGzGZaINTKlN/DBi0zMqy3l4YVnONx+Y/FntkzS
         A+eQ==
X-Forwarded-Encrypted: i=1; AL+hErGHd92uDsFOPcOaVMpoComzpgzsfu8sWuluGZmHJCV/gR4vMfszAfY3f3fTZu9qAdxzARYw4eSE6w==@kvack.org
X-Gm-Message-State: APuU4Z8fgvRnSIJNPrVGfGVJaLVbgUfuY2hUKRp7dxX5YmvN/Z5Cp3dB
	Tmor+elZm7bPgO/z0U47PKZGdixArAL6H21GvAd/Uzr6gFqYrSdnxZ5Yh/09mfnwlTDv3g/uaMN
	wtoS9vjn5LttJeaOChNVS9ropzxRwLnE=
X-Gm-Gg: AZFdTZe8p7RtRMC54yVh+DTgvLHv8RPD5YfPcjJBdanFHxrCMz6c2mteCMpItbhhE18
	6UmwC2Rbd/bSeijhmhNvbkOeCleRGT0QZxm8NKTByGFxlNs0U8qmDsbRpLIPou+hJt0NvsR8m+L
	jglMX9jY4ZI2ssQc1aeW29zuext0cO5HjIxsGeTBiIoZxDjvWXW96oH+Zk/Gn5zw1jMse4WT/Ik
	7EqBHWGsP+JEpTNYLavoOYukGczOoDnThG++RCdP03XVRAQ3DoIjILeFtXCzmGNQ1wZfoGq55t8
	JSYOUxNGoR7P6b/+QCL6mzTSZ9Uc99G7nA5yzAzhj8FjNIV1V5cUum5iQtk0aqHaEl3Afu3Ma5G
	jRigeAaY5uXbTALUfCnY1c6PgFHf2I5f2FShT0hTPIlMACe7PEcfhjwhmoI7M15znTs5HrW679N
	UHps43Msxr1+OC9ioCH/Te2BI5RyQac638ZA5FpednXKKZ1mVYzPzZ
X-Received: by 2002:a05:600c:4e48:b0:4bb:c507:3d74 with SMTP id
 5b1f17b1804b1-4bbc5073e19mr54482065e9.30.1796041586685; Mon, 30 Nov 2026
 04:26:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com> <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
In-Reply-To: <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Mon, 30 Nov 2026 05:26:13 -0700
X-Gm-Features: Aa3M54qJCkmLK0C6hI3JjneNRVkUCDy3Z27Qn12-aMjC5nyFJ79O-MUZOyq2dTk
Message-ID: <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Kairui Song <ryncsn@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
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
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 3768F100014
X-Rspam-User:
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: c7c6g8wph7ro5yr3tcrzhpuggt58p6b7
X-HE-Tag: 1796041588-272978
X-HE-Meta: U2FsdGVkX18n4CtQEa5jEQxvyL0+eY7a9J6vGEEi7pYj/PkQYPfIkY3pD+mynvIoVfFJ/OeDnZhsBL6xiRDbq/XA4/ETqB+xUT/QddErvg/dv7tZri2TjgZIv4Vo/n0IplyzJ17MnZGLUeT4HmjKz1Hn2xUl+WvCnc7RP1LEp2n0QZE2xg0TowZWl+/YZmXrStXUn/0NKRA+WETwnG6tewhXKSWiZD85CDAtkXS8GOrdWcNL6Ko1DnshbgbBxqEDvpV2qXxWpKcw8s+EMB48U0pgV+OfNEJ44BSiVKJRNDBI/ZyTQuaCgQuHtkd3/ccljJmOnKTSVC5NHH3J1S7A3ROl/DgX2SG6RueCpas+i+liLFcFlDUK5RU5KpEdqoAvGtlFmfeSgzanBQlPF+olxNBXxg7qzlT7ki++qO0d6PZMMSPu2HiP+X9IvE0d9aO0jO3h95kCh/XriEFjAA3IShZULiOADZYjbzuhvKuSItp1yNhREM3rFyHiPF0DXoae/yeFQ/JXmMQKoMyCcbF3SLcnP9XebKa+cqN1aUzERU/yu6Ih45vzgsDddP0P825dhLvR3UZtThxK6C8d7PTAGH8fIkl3MsHnedTrDlIOY86yNw35svMLx8pYcJSWCXwbQMu/ecyHfd00WFEPpxFTD0+6Z3hEZLpmhDbR0w+9hfTK/EgM4NzrNKZVXetBBjHQWXWNK0YHWDOlbzL1mzz1p+XlqluCf9+AGhvy6sMCz6H2bsFJ79uPem62nAnWC3Zh0f0wgENeT9eRJQ9+HF8RQupUmXKrLoIPw6Y/wDHMDjFLgPm6apDG689e0kMlO8fjx+xICcTgF5FJzmKwmLq1SIXmxjql8Q1ucxtAr7aAD2TRd9lp63bECVXWpA7FElzsa/hZILke8FTsmtFBcmr7SlW9t3Ge26QjgSUyQQqRwZ5q68y8K3BlbUxyCzuSqRIHh/ItVyvnlRWWAiVI0fn
 sTWI9xwL
 ptbdMimUNJc+iq53onv1/5tvV1Og6cLciULwIwW55qz2i5MInwrLwXCHtJ2QEwZ53cOv/HW1z7Qn4DnPZrfWc/Z1AdiUvBM5gwSKT7nvW7Tc7EinNZjaSvuuTUWbFowZLJjo6bOog91bm/QWsF1V8BOo+EFhrbl2LiuhhWHhfJjH0Aca2yyx5BJnRWfxo1UA17pJHz3ar5W5vcXISGHaMIVVnfj+zSMrnSAwq7h98dunM7RX/pWx0iutjDwC3X1dP4A3dK59x4pGyXNKOKE6H2wWU057j2rguqb6orSWQxj+GYR85+uOMPEiXuDHDcI/du/38t/PK4funQLqPyjrAa6jjHECCea5OsrWEGpciCqZGXv0LMQtRDE6Ri/vWQtHv0UtaJ2AuJiPgPBD/EjYpiU8VzR0GFQZwxjyxhG45Z+n+l1aYE3CqPBY2cxavL1irnYnZPgZg+W7o9xDSCtJDvXUewIHMgKY8LIbfbNotHK93Gv6G8xPqUGJc79Abcu21tD2TX+MgG6gOoudUmUxwWs9gj71+BD0FZec8yE5mzrqIqcHQLXn6AJ9FI9DReEg6miE/+CUcz2tGCZRG++uiGgBMd8RFVeI4g6bxni/6Y6eWc8F+KFzczjt+VFoLXzgRNgvftUx6uhq3++jeEWa/jNu8uK5oTUosBujqxhOtAItGdcOTT5kpBREep60YSeqiKgqVKE0v64t2l3cdgzc5FrQFNw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 9:40=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wrot=
e:
>
> On Sun, Nov 22, 2026 at 11:32=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wr=
ote:
> >
> > On Thu, Nov 5, 2026 at 2:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wr=
ote:
> > >
> > > Hi folks,
> > >
> >
> > Hi folks - thanks everyone for attending. :)
> >
> > I summarized the points we discussed below - please let me know if I
> > missed anything or misunderstood a point.
> >
> > * Control interface: Google is interested in a knob to cease zswapping
> > (which already exists and will still work in vswap world). Kairui has
> > a use case for remapping all swapped-out pages.
> >
> > Vswap currently bypassed when zswap is off; per-cgroup selection could
> > be added as concrete use case arises (for e.g migration/compaction).
> >
> > David objected that a virtual swap abstraction should not carry a
> > swapoff interface per se. Folks also asked whether making vswap a
> > mandatory layer would make the implementation cleaner (Nhat will
> > explore this direction and follow up on this).
> >
> > * Virtual space sizing: We discussed using vm.overcommit_ratio and
> > vm.overcommit_memory to limit the host's logical memory footprint. The
> > exact sizing formula is still unclear - Nhat will follow up with
> > Kairui on whether it is acceptable.
> >
> > (Kairui, if possible, can you respond here for your exact use case? Do
> > you want to limit physical memory usage, or virtual? My understanding
> > is you want to gate physical + swap, which would be closer to the
> > latter).
>
> Hi, Sorry for the a bit late response, got too busy with many other
> things recently...
>
> For this part, it's a bit tricky, it's the logical / virtual part,
> basically like memsw but without cgroups. We need one host-global size
> for the logical footprint, enforced by the OOM killer, I think it will
> be easier to understand with the usage described below:
>
> Lightweight VMs are very common and we have a similar situation, and
> nowadays they are increasingly even more popular for AI agent
> sandboxes. Basically, these VMs run without components like user
> space oom killer or cgroup layouts inside.
>
> In one of our use cases, we give the workload a fixed logical
> footprint, e.g. on a 2G VM with 2G zram, so memset(region, 0xff, 4G)
> will work, memset(region, 0xff, 4G + 2M) will OOM (NOTE, it's not
> about same filled pages, just to demonstrate the usage, non same
> filled pages with high compression rate are also very common. And yeah
> it can't actually hold 4G that way but you know what I mean ;-) ).
>
> The underlying memory can be compressed or swapped. That's fine.
> However, letting the app use a much larger logical memory size would
> cause unexpected CPU time overcommitment or hangs. And leaking apps
> (especially nowadays with AI agents :P) are very common too. We do
> want to kill them.
>
> With cgroup v1 we have memsw. With lightweight VMs + zram, we set the
> zram size + RAM size to a reasonable size to limit logical usage.
> memory.swap.max stops being a logical limit anyway since vswap entries
> aren't counted there. Alternative solutions like, reclaiming memory on
> the host side, is not always doable, e.g., some hypervisors force
> hugetlb, or we simply have no control on that side for some platform.
>
> Problem with overcommit_ratio is that it is limiting the mmap size,
> not memset size. xswap provided a size option here.

Ah I see. It's logical footprint, but enforced on an allocation/used
basis rather than mapping (i.e address space reservation, which
existing vm.overcommit modes regulate).

I think swap sizing is still the wrong interface for this. IMHO, it's
a crude emulation, with some downsides:

Say the desired logical memory limit is 4GB. We have 2GB of physical
memory limit, so we emulate that by setting swap size to 2GB. Now say
I have a hot file cache of 1GB, and 3GB of cold anon. That should be
allowed, but you'd thrash prematurely or OOM because you can only
offload 2GB of anon, and compressed anon + 1GB of uncompressed anon +
1GB of file cache does not fit in that 2GB limit. If we can just
compressed a bit more all would be good, but this requires knowing
apriori compression ratio to properly set this limit right.

It also limits the offloading potential of the system. On a system
that relies on proactive guest-side reclaim to overcommit VMs, we
could have offloaded 3GB, but instead had to stop at 2. This adds up.

Unironically host-wide memsw is correct semantics here: physical
memory usage + anon offloaded ("swap"), but irregardless of split. I
think this calls for a new interface. If we're going to design
interfaces, why not go for the right one?

>
> I really want to know more about the Android case here too, does
> Android set a limited zram size for a similar reason?

Zram just presents itself like a physical swapfile, so I don't think
there's even an option to make it unlimited?

