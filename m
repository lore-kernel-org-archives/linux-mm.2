Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6F3D606A684
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 21:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcVMZkyv
Received: by kanga.kvack.org (Postfix)
	id BB83A6B05B1; Wed, 30 Dec 2026 16:39:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B682D6B05B3; Wed, 30 Dec 2026 16:39:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A310B6B05B4; Wed, 30 Dec 2026 16:39:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1ACF76B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:39:36 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8A03EA0BF6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:39:35 +0000 (UTC)
X-FDA: 85601966310.18.9851858
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 9AFB91C000E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:39:33 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PcVMZkyv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798666773;
	b=mY9G8J0kTAr4uL+/JjnbyZbq5myn1CzMFA3AFWs6MgEuXEinvt6MGMPqt6t/ysLTnrlDD4
	hYZrDgNUSwEQw7VNApdqxtuqinjCnNtZ6pO1Cy4w4s/XjR+8gT/nU33+vdCGFjjw2dzfba
	Nk/GXmtO11MjkjwYZcBgR5i7TvTRJQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798666773;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RL07Lr+3ONRzz40u9+3ClAfWpA8+wlHjXpP0OESAtAE=;
	b=hnr0GosQ4HFqd/IallUybgWyLa/MzJJbgs2pzBeA/LvJ3EySKeeiNsHSuLhw4cKdci3YVZ
	e1s3MKUISzCT4PF7ig3dPYBBd45hKN8NPjEAtovDcG6o3fXDvWSnAnx6EPmpnyBqEk5Uxe
	/qGzVxdoQeNE93SwvvXiMgZJGBI6wYo=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PcVMZkyv;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 38427600BE
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:39:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56221F000DA
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666771;
	bh=RL07Lr+3ONRzz40u9+3ClAfWpA8+wlHjXpP0OESAtAE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PcVMZkyvP2Z1/QSIrgMpH4cbn+g25sb7OL/vws8Av2xuFhoYQ+o4Bv+6kYX5IyYVV
	 4VwsaORxbah3DDsyCjvH4uD9gmU7tPRTdY1Og/rJdBA1jUPqrdCGWKqvx6YaV90/Cy
	 2Y7ORIehPJL42UHeJU5paILrUq/sL09UTLNqZFgZfYB98yqz571qAtOQQBS+welR8f
	 ZKb4FNvdK0YEDsUgQDqXcafBzgoe8dvtgJnylKXdZM/Kss3zGoh3/ovBdeMVVVwZGm
	 w6DJapec/g9Uy3zMzthXAE5Mr9Yn8ztvlZyD0Xmzt7wy7wH6/sgObPO2bemKK0TXl2
	 +Pso2+uOfJG5A==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-953020da262so1132397185a.2
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:39:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFKCkxR/xZqvUgoT253lnx2rcwaP1i6yrVbGGxOemEsDPTtqV/jRSTkkBoOe85albGjtaGscW+QZw==@kvack.org
X-Gm-Message-State: AB4q+uEcz+zEBbPB1SBND8q0ro1O9p1uMxCiem9uss29slT4azQwIhOQ
	Lni1kE27X0deDCmC/IZlsufHgcVgKQIpgod02x+G9XRa73GxJPRNctb4xdkQBHIsBTFT+36T+eR
	x4JZbQJvegiRlmxQq0HOhNDh2fA4bIoU=
X-Received: by 2002:a05:620a:460b:b0:955:7e23:ca14 with SMTP id
 af79cd13be357-9562ad9215fmr5387033985a.41.1798666771347; Wed, 30 Dec 2026
 13:39:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
 <20261227122107.169580-2-matthias.goergens@gmail.com> <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
 <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com>
 <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com>
 <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com>
 <2b677de36830a90ad41bd9b105f9c38c0703d939.camel@surriel.com>
 <CAGsJ_4xHMBc1MWgCu9_zNB-Fxsu09bGsJm9Xc4AGxyv=hiOfqQ@mail.gmail.com>
 <20261229114348.262919-1-matthias.goergens@gmail.com> <20261229141539.721826-1-matthias.goergens@gmail.com>
In-Reply-To: <20261229141539.721826-1-matthias.goergens@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 31 Dec 2026 05:39:20 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4y=-yAX-uNpw5GHO-CV5X89tUEQUi5vo35Kg+K_Z4rW5w@mail.gmail.com>
X-Gm-Features: Aa3M54owR2uS26Q7O4CsImJducyVQugpI2DWvxZUZNjtwkp9B9CSGlPCtpBo4uQ
Message-ID: <CAGsJ_4y=-yAX-uNpw5GHO-CV5X89tUEQUi5vo35Kg+K_Z4rW5w@mail.gmail.com>
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
To: Matthias Goergens <matthias.goergens@gmail.com>
Cc: riel@surriel.com, akpm@linux-foundation.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, david@kernel.org, ljs@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, harry@kernel.org, lance.yang@linux.dev, 
	hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, kasong@tencent.com, axelrasmussen@google.com, 
	baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, minchan@kernel.org, 
	oleksandr@natalenko.name, bgeffon@google.com, steven@liquorix.net, 
	suleiman@google.com, yuzhao@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: s4s4e63fcpq67jbpf6ew7gkor89wu3zs
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9AFB91C000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1798666773-208922
X-HE-Meta: U2FsdGVkX1/PpNsBq1XhHkTrVciiMPaIiwvJQkOI7bykbLHJnJHk4rPhV8MleRg48qrb7aLGdllvoUl6noRIRMdxVxca7rg1SWxaSOeKsmAD7N/PpfFI9rHsU3JxOimOIInOCYus5HWwFCuEhGwcqNwqjTw1DizySfPXPxJsQc/aCdaLgsxiU9xytCUeUIndRjuYSyWwMst/k3CWy0hZ0gpuNEIdS0nNCD9x/zSFqcjwtwDNjGstokBRxcr/0e/MYlsNzTG/rnjlNE75tCwEyOziJxHIQ8G/oRQieLdYCiZxl4tx6Kc9b05DvSiUQ8WNj3T9W1A9yiwWWmeoAeeMv0NK0jcqgzyelvqRSbG6OU3hztlCn0CaL/FiSxJiK/0eoHcSlVa878GYWuUf/v2QJa6MyXOjkVdzYzzL083h2/wxi3ZnVjPTeIXynDYZgiuwecDdr3gHfORpubjCdi1mj9DTDm+U6TzByV4l3Xic4skb0qaOhWqT1ab79dq4+Tqhvqpgfwlw2LhcfM6lV6FCB0TDB7w6MRC3MSpkVBNvGRaLFcYpNY/ShfbtrhiVnF6i/05Ivwx5me0DyMenB7Co0IHwcaeK+N12gzJcXEzUBq2kIulbteQTefXYSRMvEna32UBbDfZgEFG5vE/wUaaugp0XCphAAoIoU3UIqWLmryasvoYSKMhlzklrUngFUvDw2/EmGxTFh7E5+3dXU5gTmxSzWbW8zu3oVTh/UXgx+hmbIznMpSylRUXWGweF4ycjeAPOJBr2AgoHGglx4+quIKjAtMmsDd3MGnQGKRnB1GbpiOdfsnMv+IbpCQ0GW7THiLLxjXbiQ+8YGMAk3bKOdRR2YuzDnU3QXGFcavazbI0D2KrRe7SYRQYAKi/PBP49usU0N9E0A0fVpov5y07C3jJ4JxxDlCMrFhbgtRHn3oOcJiZNQaHqHNT6Q7KvlMtA88M75y4jg3WrQptg/4d
 d0OJ5kqz
 DK3/SjHbnkGNANTZoTgMfrWuu4v28QaS6iQCoj9Hmk5usSeaX8rj0qeXIdAIEKxHHj1bjZwefam1zcDD//SD4VplXKACIqkA5yAdjmW3XtwBg/dN9vtf68yMqBN4D4tv+cd0xUvDe1k/ZXZ1JQOx3oRgxy/VYXoHVCJICszvwE7USECx1E3uY9Vsztm0mSsXVNERywOuuwgTVX76JVRV7Ypb4NLdKDVPcW6nQ4XrpT+zZEKca+HTpym6fvk6y8MRSOpuOzNmep7oFcgCL/9J0IEi50aGH4Rtra06ZhDPzwyyD2LDIF6v8zp0eWBXIPsVBDOqds09VoVy0SIrEkxDPSMKmQSGDpxzcwzapnmYTU8XlH3CpGOzwVQ6tNqnO+W9WBpfNPfUWHJb7LF4PF7/82DNzPXZnS4fyVYn5dD/hJmnRhMPeZ7bAdFvSnN71MniNJGEEv4hR8u/spPQB8BTEN8r9KFuGunR79ZugxiMPTWI6gX9yplMTwlWuSh1pvFS/3XP23kv89kSAi6zdlsfU0tl5cMNlq043l1FCwi7o8okURuc7kdZTU8duBn5Frp89b+8FiwZ2P5Cxa9uGtSZqtRBV5NW1V5eqTCw2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 10:15=E2=80=AFPM Matthias Goergens
<matthias.goergens@gmail.com> wrote:
>
> Hi Barry, hi Rik,
>
> On Tue, 29 Dec 2026, Matthias Goergens wrote:
> > - I'm setting up Android in a VM, but I have no numbers from it yet.
>
> Here they are. It's a virtual Android phone (Cuttlefish, x86-64, 2 GB of =
RAM)
> switching between 12 apps, in 10 shuffled blocks per LRU with about 8400 =
app
> launches in total. The kernel is android-mainline at 2b61eb911346, which =
is 7.3
> plus part of the 7.4 merge window, with my patches adapted to it. I made =
it
> report 7.2, because Android 17's netbpfload only accepts kernels before 7=
.3,
> and turned off PROVE_LOCKING, which would distort the timings.
>
> Share of direct reclaims that got to each priority, and how often patch 1
> waited:
>
>                          direct     prio 2  prio 1  prio 0   waits
>                          reclaims
>   classic LRU
>     without patch 1        17340     1.4%    1.3%    1.1%       -
>     waiting at 0           17176     0.9%    0.7%    0.6%    2690
>     waiting from 2         19149     0.7%    0.6%    0.6%       0
>   MGLRU
>     without patch 1        30305     0.04%   0%      0%         -
>     waiting at 0           32038     0.04%   0.01%   0%         0
>     waiting from 2         29601     0.05%   0.01%   0%         0
>
> So Barry is right that the classic LRU gets there on Android, too. MGLRU
> hardly ever does. kswapd got to priority 2 in 4-5% of its rounds, and nev=
er to
> priority 0.

Thanks, Matthias, for setting up the environment and running
these tests. You're so productive that I'm struggling to keep
up with you. :-)

I'm not quite sure which Android version you're
testing, but Android is moving towards a per-PID memcg model. This
can result in many small memcgs, making CLRU more likely to reach
very low reclaim priorities and perform a full memcg walk, leading
to extremely high tail latency in direct reclaim.

>
> With waiting only at priority 0, the median launch time was 1.00 times th=
e one
> without patch 1 (95% confidence interval 0.93-1.09) with the classic LRU,=
 and
> 0.97 times (0.90-1.03) with MGLRU. All but 2 of the 2690 waits were in a =
single
> block, and each took less than 1 ms.

So rmap lock contention doesn't seem to be much of an issue in
real-world workloads like Android, where we have a large number
of both file-backed and anonymous VMAs?

With MGLRU, we don't put contended folios back into the oldest
generation, which may make us less likely to encounter them again
and eventually wait for their rmap locks. I noticed that MGLRU
consistently showed zero waits in your tests.

>
> Negative results:
>
> - With waiting from priority 2, launches looked slower: 1.12 (0.98-1.35) =
with
>   the classic LRU and 1.17 (1.02-1.47) with MGLRU. The patch never waited=
 in
>   those runs, so it can't be the reason. I suspect other load on the host=
.
> - This had no vendor kernel, no real flash and no heavy apps.

It could simply be run-to-run variation?

>
> I also have to correct two counts in my last mail. The ones for Xiang Liu=
's
> fix were from halfway through the test. In the end, 0 of 400 guests panic=
ked
> with the check, and 26 of 400 without.
>
> His patch doesn't stop all of these panics, though. In newer, shorter run=
s, 2
> of 100 guests panicked with it, and 2 of 100 without. The two with it cam=
e later,
> after 8 and 12 s, and almost all file pages were still mapped. I think th=
at's
> the problem patch 1 is for, but with the i_mmap_rwsem: my test also maps =
and
> unmaps the file all the time. If the vCPU that holds the lock gets preemp=
ted,
> reclaim finds it contended for every mapped page of that file.
>
> I could reproduce it in emulated guests with Xiang's check, 256 MB of RAM=
 and
> one reader, by letting munmap() sleep for 60 s with the lock held. Withou=
t
> patch 1, 8 of 8 panicked, again with almost all file pages mapped. With p=
atch 1
> waiting at priority 0, 0 of 8 did. A sleep of 5 s wasn't enough in 2 of 2=
 runs,
> but emulation is much slower than KVM. With four readers, as in the KVM g=
uests,
> 10, 30 and 60 s weren't enough in one run each, and 240 s was. I haven't =
shown
> that this is what happened in the two KVM guests: in 48 more one-minute r=
uns
> each with and without patch 1, none panicked.

Yep, i_mmap_rwsem contention could be another issue, and your
patch 1 addresses both cases.

In real-world workloads, we tend to have many file-backed and
anonymous VMAs, making it less likely that reclaim gets stuck on
a single contended rmap lock. So I suspect this is less of an issue
in practice.

For simplicity, I still think waiting only at sc->priority =3D=3D 0
is a good choice.

Thanks,
Barry

