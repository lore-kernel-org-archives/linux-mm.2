Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E216606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 16:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnlB0kKX
Received: by kanga.kvack.org (Postfix)
	id 4D12F6B05B0; Sun, 29 Nov 2026 11:40:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 482136B05B1; Sun, 29 Nov 2026 11:40:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 370256B05B2; Sun, 29 Nov 2026 11:40:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1427B6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 11:40:52 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8F67D1C4230
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 16:40:51 +0000 (UTC)
X-FDA: 85488720702.07.3D72F5D
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	by imf06.hostedemail.com (Postfix) with ESMTP id 925BF180005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 16:40:49 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wnlB0kKX;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.49 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1795970449;
	b=ch3kyzrhDt12Sb00UYSjtlGl2SsC38//b0PKpyluA8WuZbKyoo+7hVKgTrFmaanEcsY+wP
	OFIKa4a8vTyfj3z42jxBEYSWc/kfPSu4cDinVfwZfsKLXYPtpdlArfIMWF4Nd9akgON3rK
	BLUBsc4srnigHIXIxFJN0t9BqIK6Rfs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795970449;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bCWHsCPTsRCw3NGwCfQhnHkjrjUnt+fuFiHzQb1iAr4=;
	b=4f73chHTqkO8ROFzVsmFsJyttpelxVjoXk7Qjq19cuMav8ICG50JxZe2E1r6+TstfjybGq
	gQPMf0k/n0XEanDe8NjdwqgkwLXZkX9Dogh+zCp1b2sHAqMV8s7aNJ1ic5yfwYvwsGYfkB
	hYuaAK37H3nO2THsqFueA/+vkFV0KjA=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wnlB0kKX;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.49 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c511c0e2826so1106462566b.0
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 08:40:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795970448; cv=none;
        d=google.com; s=arc-20260327;
        b=l8n2wIApsWFQAHMw0gA2BesOaI7pJVMNs3X+/AvBcQH+fIZTbx9yu9YuE6RFiYls/q
         deMpZQAe77jq57A1rOfA4i9XXt1YD32bpVJKyoTRW5jAIG+kZOWzTkowGFMiJi7e0oDU
         uprIFVoO3GkxJgIvLGdu+4Pzcctqyu6P16qtJmESG4mwgtEYYUVCWi6qL2meX+AcWo2m
         kWXjbaTGN6Ef/g300sw7QSvgLt0a8pS258aihH/XRyODMM3Agm1qRwdTNj3uE0SOu3su
         mEnGzgBdD1+iZI+rfyXSO7m4inEINMOravhSFtltxbgKkZRE7maU+UeiQi65ynXv39aC
         afkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bCWHsCPTsRCw3NGwCfQhnHkjrjUnt+fuFiHzQb1iAr4=;
        fh=ZwYApOPI87hotja7FSjetTWBoFIg2dhgNUpPOqLPcDo=;
        b=rCaSzDxngiQhhMtaT2ZVUCw/KcJV89ykvl/2YQ63884Rk2M/NmEMYxAIYO1ZMhIgm/
         I/drFWZ0gEKRtFRghHKpv1yUCOo9+bgdpwqMyLaD5/gLcvjxOMnX7KkcUIhgH8O9392d
         I9TJWweWaQfpvWx3tzLCnIFmXYLGWpNsmcjo+FZnsTVPeJcwSyzfLj+03bR2JJQsyGWC
         Qe9pxEhGtqH1cUDJpjHSobxyYgYkblL1C8/c0Z30/zg7y7jYIhZofPOmXmbzBUJUpF2I
         hEGahITcoV25EEj6B9LulEhJwR0/nhdyQLgmEk8PwJeTE+VD6GSeiFuTo4hVpFTmzg+I
         MUdg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970448; x=1796575248; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bCWHsCPTsRCw3NGwCfQhnHkjrjUnt+fuFiHzQb1iAr4=;
        b=wnlB0kKXi6zGk8GMbMDpt7Q54q7oAw80fVbyFi4cWxSIxhLjb4jW8GxUiRnbJhVOyE
         19U0dVudIvwZD4FBmcd5g6IMND+9/s4+XFIxs+0seeNG4fvlRJGFViSrdUKHTesdiqmm
         K9+mEEypsfoXxpRD/G0kVYRc6FvALh/RwYFVuof3UqoLXt0E/iOE0NO8XBTY1dQ/Qc8K
         sJRr5NASrq/W8qBXdoJf1r2otMeUxkZNGy0gxwRw9zogI9xdq7e+Q62226mkQ69g6RWe
         O/81rd1R5GNz2tzfmanVKSum4lk/YrcOvzCkn/t6sGl1Rf/0Y050i7ki+AeI7VDrNCll
         9LLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970448; x=1796575248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bCWHsCPTsRCw3NGwCfQhnHkjrjUnt+fuFiHzQb1iAr4=;
        b=izMy+ZCkq/5aqQnFp3e2EeDvqhqzI3z4hOVFtTi3wtWjyp+AsaQNjR1NvNDONy+zrt
         OI9o5CIgCr0SkvJy5L0h79/C/KchPdCyXSWUSWbrA2joM4YDYZ+rtLE5ra7N/kNkxPOY
         AINBAHrdOYm1ZbGlS63AgjZaXwck25zP4JMHJjZVNKl7NW1/Lm1XceEm55IM+w2tD4hY
         Vp+1jRDnjyg+YFRiAZkERd0++ut/oF0TUiBCOwri+5YqJBMopZsu+RU/K4qt95EHe+Ie
         7rwxcu79ck79+3scLQ363LFL8M83JO2W+A9zIMME4eNzXPBJIVNaJty2VtdUg13qCK29
         wQbw==
X-Forwarded-Encrypted: i=1; AL+hErHV3/TryHkyr6yh7yws1ssvl4yyNA1/iYcesIuMzaScovbc15F0BL6AjTbv5EDE/nHDy1ykC5gkug==@kvack.org
X-Gm-Message-State: APuU4Z9wlohkJTvX2LHdwv6jHdbl4rt80wioVLon/If7QHCb3JKFnJWu
	8Xn54wa9FrspSJSqA51BPzLQ1sMIXW9B+Adb3pJBM1S0+nQLdzI19/oJuW4osX12KpXXetQynVG
	kMEZAGQd+4UHoNXoBTprxJKqoWM5KcGA=
X-Gm-Gg: AZFdTZcpwdac21eRc5ZAwhMjiQ4SMPFqNe8ikgs3fORoAVvmAMq1i51ohxBx8q+c+NH
	DP0NVMDqAtcg6Kd6Jtf/UJqvEOB7c4V2vgQkvqgaOatypLrgRY2Tr1SxkzjaDquj1ZSd/aKr7tN
	z+4qJ7b91huaVfP0Rpq+cdnJ7fVtglbYC4nZQUqneHzqeKaohdTzA9ozK+HBkRSqrILQMGEmTA5
	W7IU0/zLul7RiP5gYH0oXls2lBO6OAahFLXqYFhcml1mGKHKCTtYmHssqq1t5Dp6bQ05SZpe4aA
	8teYeWE0A314J/KgMEeKM0qfRwz54P5bl/t6yUC3wsGdQpg3eng5pXjaJD9Vx9wuFLJXsw+qGU/
	VizozVT/wyjS8Zz/C5IqqSFkbgco2dfWPfCUkFlNwd7kUyjWLV8bp6s3kn27bG/SJZTEF7q0=
X-Received: by 2002:a17:906:f5a5:b0:c36:7579:fe6d with SMTP id
 a640c23a62f3a-c513a88a87cmr2683371766b.11.1795970447824; Sun, 29 Nov 2026
 08:40:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
In-Reply-To: <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 30 Nov 2026 00:40:11 +0800
X-Gm-Features: Aa3M54qCaoEclHakOqlR-gWaTMJU0QgUzq6reSaqrVkHTwvXnkwH3bkytOH5c6w
Message-ID: <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Nhat Pham <nphamcs@gmail.com>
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
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 925BF180005
X-Stat-Signature: pr1jf836ufp5q9ee8b6uw6z1rpa58f8q
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795970449-844236
X-HE-Meta: U2FsdGVkX1+zQwlNZw8WNZpnE0FJU+Z+/X0DqfQQ9Ko2fntWoFz/fc1knK6N5JrKMScrb1HaUizX91l1KOdFBxv2D4vTe3OaBQiw1bNXOtQoTLR85IAYE2lFnrEdPOlYLJ+peEWFa++SB6v3x6dEBKLyYmB6pyFicT7rtg5Oy3h/IuVnw3h1+t2nSo5lHFXZ7vn/U81eSYiTlCu03QsoaZVNwQCoUlq+sRUEVU9MI9W8X23z/GOP1NpNEcaqiHF8UjYd7pGsowBYrqH808eVPHfo6nMhG1wty+fjuOjwr8GEnWWuvn76ue4LWWV7rXMVzD+4A/UNczlINC0wVY0ACZc7NtEQnsLkGfGFvRrvgDXARr2jcr/LX6qHs2/kW/WnQnAH2lj0GDq5++LrzRef69sXXw/W8aC9++vrBba8+vDnUXjHIGEfUYkDgcBa0ryGmhMsA7bWZC7e1Cc8Jf8Lbhh0ng//5Gdbu8+wIdDiTjgoHSgth4RtEs4fbD9Tkvul/OkLeklrUaduyoE86k0fV66eOJgXVlQWwxxVKvx63ftDy8283M7FDT7dqlArCULIavgyPh8cWq2xg/qW6cOQK0j/3K+q02T9lUgYSEUXIGWfcTj/liE0MGaquwRXFN0qdW+tQv4kXo3ZIHWA8KsJA3MOmoqvn9zXPMFo4flPMbA0cxs0NjiBzV6v7DC/H9Dny+CRvMyQcVXG2R5Fiql2AEN1u2f9zPW7UHUqosRdQZIFkdLy5dIUmmDGlcJxhYtE/ephFzTNQAkkbxlVo2f/HCZ6AyF5jCJbNTVSABPHhwbMOAWXb+mit68UBG4o3/Wh7KRG3H0vYueCDrhtshHc69Cy3LQhvcDX2FgmlrL/ytwJRKEJWgZXsTxrpwe7kyaMFNESyHT6EEwfQOjPry3CmLFxjD4qYhn72KOoN4wyEA3xu53FpbOhwU2YJAvVF2yMISwtdf2epwMGyUzt/gw
 oHRhCJhj
 mKj59gaGQ1IniBn35bNiVAjFeKVON/xP41ByRPd4KXvJMO+4BXech1v/4AWTy7Gzbkcl8MSEXP8NnhizIkdyEedT+67OINl0c1AyUSsrMM23ScyPLxZAZ+zWmE8h1N8rEwC0hUfrds12wGxGnCNe9uqrWFpfIjEfAx8XsQ/yabb7+BA/O0eWVoIYsAz3YFPxMSBxwPWaK58dHiJ/429943adVQq7Uo3dNIUiKZgBOufeZ5TxwG2dAaC0NNHRWjeEmip9DYc/bVo/nwOGQ/MBNJQ5S6+ArSR69PSqAhUsbhINJe44ndlykPQ71Obv1PIEtLn3CiGPK4+Q164zTj27mGAtQKdRMXY51SX93hYl1+PFQ/E9s4VEQGYzdp/XlhJikop+V9zoEd3CLdZQHJWLl5dP/T+niHHWHY4+QI97cWNfizMLU8j627TmMItJNjNLONQCpjEdWm1EgArlgJPRsOBGNqg+m2a4rUN1EDnHzNEip3IupxGV1lvJGo0z98pFxWvyzMxeJfgAajmSyevxIlTuwFxyXmJJ/ThB1IAOaHPkuMB/HIfElaDwO49F97+Pk9FEPpQ9Xmp3ge5xS3pq9Cqez3CKN07PFEPotLwqjrpGlV0i/Thy7kKjlguLtErjmPxnISgE4wOnqAWgLMQZFb9boL58PnESM9okkx4jjVd68CawLXUS+epJtJEmJQukFIosENTM7y7WSZngyblky0cvvcw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 22, 2026 at 11:32=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
>
> On Thu, Nov 5, 2026 at 2:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > Hi folks,
> >
>
> Hi folks - thanks everyone for attending. :)
>
> I summarized the points we discussed below - please let me know if I
> missed anything or misunderstood a point.
>
> * Control interface: Google is interested in a knob to cease zswapping
> (which already exists and will still work in vswap world). Kairui has
> a use case for remapping all swapped-out pages.
>
> Vswap currently bypassed when zswap is off; per-cgroup selection could
> be added as concrete use case arises (for e.g migration/compaction).
>
> David objected that a virtual swap abstraction should not carry a
> swapoff interface per se. Folks also asked whether making vswap a
> mandatory layer would make the implementation cleaner (Nhat will
> explore this direction and follow up on this).
>
> * Virtual space sizing: We discussed using vm.overcommit_ratio and
> vm.overcommit_memory to limit the host's logical memory footprint. The
> exact sizing formula is still unclear - Nhat will follow up with
> Kairui on whether it is acceptable.
>
> (Kairui, if possible, can you respond here for your exact use case? Do
> you want to limit physical memory usage, or virtual? My understanding
> is you want to gate physical + swap, which would be closer to the
> latter).

Hi, Sorry for the a bit late response, got too busy with many other
things recently...

For this part, it's a bit tricky, it's the logical / virtual part,
basically like memsw but without cgroups. We need one host-global size
for the logical footprint, enforced by the OOM killer, I think it will
be easier to understand with the usage described below:

Lightweight VMs are very common and we have a similar situation, and
nowadays they are increasingly even more popular for AI agent
sandboxes. Basically, these VMs run without components like user
space oom killer or cgroup layouts inside.

In one of our use cases, we give the workload a fixed logical
footprint, e.g. on a 2G VM with 2G zram, so memset(region, 0xff, 4G)
will work, memset(region, 0xff, 4G + 2M) will OOM (NOTE, it's not
about same filled pages, just to demonstrate the usage, non same
filled pages with high compression rate are also very common. And yeah
it can't actually hold 4G that way but you know what I mean ;-) ).

The underlying memory can be compressed or swapped. That's fine.
However, letting the app use a much larger logical memory size would
cause unexpected CPU time overcommitment or hangs. And leaking apps
(especially nowadays with AI agents :P) are very common too. We do
want to kill them.

With cgroup v1 we have memsw. With lightweight VMs + zram, we set the
zram size + RAM size to a reasonable size to limit logical usage.
memory.swap.max stops being a logical limit anyway since vswap entries
aren't counted there. Alternative solutions like, reclaiming memory on
the host side, is not always doable, e.g., some hypervisors force
hugetlb, or we simply have no control on that side for some platform.

Problem with overcommit_ratio is that it is limiting the mmap size,
not memset size. xswap provided a size option here.

I really want to know more about the Android case here too, does
Android set a limited zram size for a similar reason?

