Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38020606A332
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGtBUtmE
Received: by kanga.kvack.org (Postfix)
	id 69C336B05BB; Fri,  4 Dec 2026 06:12:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6737A6B05BD; Fri,  4 Dec 2026 06:12:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B0466B05BE; Fri,  4 Dec 2026 06:12:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 38E416B05BB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:12:37 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BBF1C160328
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:12:36 +0000 (UTC)
X-FDA: 85506037512.02.425B5BD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id BAC221A000D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:12:34 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dGtBUtmE;
	spf=pass (imf19.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796382754;
	b=gdXE/9cAIe4V8LSjCt1xcAJKBB8c1erUn/ZS28v+eLmvlaOa56u86FDkTcQsJUTqKpeg9c
	d0kiFz1IOyT3uNChn8JOsNqatFzFuVIMHoui39jzAbf0ummjwJSVu9Oj06OEeCMwVHlPpS
	ABWHS2AvsCgTK9ST7tauehwCcT9HXDY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796382754;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3wav0nsM4BCr6qKYtZ1YHbON65oYFcvcRgLj65yQpzQ=;
	b=4Pc95H5JcDIJnpLWOi+2G0CzACEUIr4YcwYSN+1xOr5cFQpq//j+wAIj16WmfK7jqt7kbI
	K2iy883NfvBP7T3gfAVF2jTUyJ3jyOvrLhhRe3I45a5TVfwR+WRy7uFtZg8v+YHvFrOJK0
	8qwVW+SUXF4t4bIKsZQN+ulpXMl0K0M=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dGtBUtmE;
	spf=pass (imf19.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4237B62EFE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:12:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F6BA1F00A1D
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382753;
	bh=3wav0nsM4BCr6qKYtZ1YHbON65oYFcvcRgLj65yQpzQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dGtBUtmEpwoiFW38AWdGzclePu75N0ERqseqYP5mV5M+3v+GE3i1vJSYi3clOXNFI
	 34OxfFyIu5WtEVzAAP3KQhhB47JxFync7Xb49TAzI4znVvU72YJuVENezviodfJxjh
	 DnTPJ0UoavP3Sbrx7YeTxmFvIAwW3N4TafwOmEygbjBp76d6nVRioxVmwT5pVQun5i
	 Sx9OG0j0BSLVAjBWdUKKnw6xN+pMAqy/PH+ApQnmUd8fzUYrulvupI6TwCUUIbrlX8
	 VIZ4WNWmDrkpBz/NZaXdZQFFKZdCijkt2Uc5H9JzWrDQVt7fJHvlbV6tRMuTKzZzfn
	 DzgHtUcrnxxWQ==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-93f269e335eso96188185a.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:12:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE4Y455HMq3IT7n3txodq9dG5VpDJf5NHXpPIY4Xta8QacQbsUbM11rofrKZK6ivYacqbSvTVmI2Q==@kvack.org
X-Gm-Message-State: APuU4Z9AqLGtD/vhmXuRhIPps90ObTVgDEw2eP5xQld0u7eKdRcsXmpb
	Hnzs77hQdfhQ8CQCR2pnUxvxNwqvYFXJifEkU7xWTKGeNaw4CG/D/RtwgRHYh4EBcueTtR6PJoT
	U2UUhm+crdaox2EFSU82zebZIB9M+0lQ=
X-Received: by 2002:a05:620a:44d6:b0:93f:11ee:ba5f with SMTP id
 af79cd13be357-94a82f410a2mr223965385a.79.1796382752873; Fri, 04 Dec 2026
 03:12:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127060315.1119672-1-ridong.chen@linux.dev>
 <awnYv_mxag0b6Dny@KASONG-MC4> <42195463-c50b-4f80-ad2c-ecc106e4c2ae@linux.dev>
 <CAMgjq7BPMcW=F6KtMZe05Nq4kBqQp2Pv991YOt2qv_OLhkbsCw@mail.gmail.com>
 <ac71b91d-22ed-4209-abcf-1476dd0837d6@linux.dev> <CAGsJ_4zOQQn=Gjxnam+A5w9ufNHEBxoB+KKLvcEP9a_378DCuw@mail.gmail.com>
 <e4597f98-912f-4feb-b61b-cbad651a3c11@linux.dev>
In-Reply-To: <e4597f98-912f-4feb-b61b-cbad651a3c11@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Fri, 4 Dec 2026 19:12:21 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wVFdhpeBfuvk13dQWi2N2dsXDEv+RY+gvevS1p=zoY6w@mail.gmail.com>
X-Gm-Features: Aa3M54pmEHObcHUbyv3DC84fSWzNKUiOguaAHViC-XJHFlUwQZg3bHkAWG6oZNk
Message-ID: <CAGsJ_4wVFdhpeBfuvk13dQWi2N2dsXDEv+RY+gvevS1p=zoY6w@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm/mglru: shorten the lru_lock hold time in scan_folios()
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Kairui Song <ryncsn@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, 
	"open list:MEMORY MANAGEMENT - MGLRU (MULTI-GEN LRU)" <linux-mm@kvack.org>, Ridong Chen <chenridong@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: yxp6dnd13qbfpwie7pn8q6zmyzjgaqac
X-Rspam-User:
X-Rspamd-Queue-Id: BAC221A000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796382754-494355
X-HE-Meta: U2FsdGVkX18FhMc7zH6v/nq28GdWZPkq8y0F7Vrs3fHEDfNPdSVUiCzMym484ISUQzoDeELojeX0jRxORGyH75ZuzY2P68ZzM38Abt5z+7FetpbiJOl8/bFmxfAFjCEXVm6lCHaAIEPdGXrhcUr6HhhKMYR0C1FKrxt/lqSDdxIQes9gxL5Qt5UHOo+BJAE8V+5Gf84//KkZtwFaebYX7yQciyY0XkWC39+amoZX8uyJDEhli1eEnA22WcH4axWqZShpl3EIvCt04W+0aLK/o9uNQiqyqnk/c8Fi2qljts11uBpRTx4BU7SAb+Hz6JBwqc9iOcQiGDyCXu1JY55KegObUMXIKlFnAWkmtfMfcR+Wzw4fPRsXFUURQBpYJdn4S/CRmavkhjayhLw/CguxjpDMvM40MCCaKaIVbuoTz01QesqcmQxr2Xls3eFbZ9q2y5H1qX43QnxOsbRErNTy2vRLhdwfWoJZsC00MQAbz+k1STKbbFLsNTwK8RNVjH/CC40bioqy8AoiPv6fMRHDtOPWb1tsXuy6Jv4tbw98BzIcPyP3oLYATAfsPSPNxXPyde+oTJMYqIQ2pDU6YAS9OPi112GzQ04Z8e8pIwGeBC++7I0TWs3h42P1nDIx9wUZ2xdV0CiXzeNB7tiGbPBhsBTFnnkC/xOAee9YlnB2hwzWVR7U04GtHHnDHq5ohhDrYc+CIvrwyZVtFVsZJ8oSADJHpoSCPQmowPRqjNn+EYqHeJT4FQzfVZSfahQS2hCLDE7BWj9u2c4Qy+i1KNDZbmf/wECvf74xskk0Nsnt17288PNN4s7eAnyLjHUtauX+mtbTzK9lomkEJq3aABjEgiXznKBxnYBFDvQ14gbzJ/QqQj95hnNbIgVqoy0yH4qjQOUfINcBEou38Kd79PIiVr8MtTXtjeEQLI6eKf7QE9G+WS5E+PuQLvOiHHLuxuZDeLcTBGnbOR16dEP1gca
 l8C8H4UL
 llrgTnB/LzhijtgQG9dqnYoGOOR4yb6n1DIf6Zr9nECUwhX0vgHhJ470TvVk9u4MvX4GOZSn1qNmtJ+hGJxqgdJ7hyQqm+tY89tGMKSv6btWphk2SlBCk5BRzv52jnNJSGAfvFO/YB5wfY560LLdRl5CgJ1z4b8R+h/sRA/wJe4QaIXU69GdBSH/6aiw046fEA2ITW7iqvRx0SWDFmIv9j3REA2UuQxSCd9agQ1qnyM0rQ+G+nMVjOiq/8EFGCbyQRqo/b9HSvoY4mCFhe2KqVNcDlUnGopznTqrbe/NRUN2wvM2OS2a4Hksu+z+iJQiyJhRxEt4g3F3S5ZRXUStRKWQKZdi7Cv69Lgrsi/P5tglYpIcLFiSkzG6Ai24GExGizDN9NLQCoINas6icFV1WVqOael5IrCl7z/2STQUgqo25oiO5PynmHlPDfFK/E9msZuIITYxz0d4ZlVEcJeDuj+L90NB5oL4BBQ5WtmEYePcWBI4oIwE305ef7YSs7l5mR0oJ+WA22Eo9gRe/1BNcrVV9aQk8lP3luC7L8VPzGI09dC/A3S41/NWSxA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 7:00=E2=80=AFPM Ridong Chen <ridong.chen@linux.dev> =
wrote:
>
>
>
> On 12/4/2026 6:51 PM, Barry Song wrote:
> > On Fri, Dec 4, 2026 at 6:36=E2=80=AFPM Ridong Chen <ridong.chen@linux.d=
ev> wrote:
> > [...]
> >>>
> >>
> >> Hi Kairui,
> >>
> >> Sorry for the late reply.
> >>
> >> I've been looking at MGLRU direct reclaim tail latency on Android.
> >> When many tasks enter direct reclaim at the same time they pile up on
> >> the same memcgs and slow each other down [1], so the time spent under
> >> lru_lock matters there.
> >>
> >> To check the prefetch on arm64, I ran the same kind of microbenchmark
> >> on an 8-CPU tablet: random 4K pread() on files 3x the memcg limit,
> >> one thread per CPU, all threads in one memcg, base and patched
> >> interleaved in one boot, 5 rounds each. Reads per second per thread:
> >>
> >> threads    base     prefetch
> >>      1     180688      +1.5%
> >>      2     189663      +2.0%
> >>      4     181787      +3.2%
> >>      6     168018      +3.8%
> >>      8     146523      +6.1%
> >>
> >>   From 4 threads on, every round was faster, and there was no regressi=
on
> >> with 1 thread.
> >
> > I think this one-line change is fine if the data supports it.
> > Usually, though, this kind of optimization warrants an explanation
> > at the microarchitectural level, for example, using the top-down
> > analysis model to identify where the CPU stalls.
> >
> > I assume prefetching reduces memory-bound stalls, but what I don't
> > quite understand is why it provides a greater benefit in
> > multithreaded workloads. Could this be due to increased cache
> > contention and more frequent cache evictions?
> >
>
> The benchmark is concurrent reclaim on one memcg: all threads reclaim
> from the same lruvec and serialize on lruvec_lock_irq(). The prefetch
> shortens the critical section in scan_folios(), so the gain is in how
> long the other reclaimers wait for the lock, not in the reclaimer
> itself. With one thread nobody waits, so there is no change. With
> more threads, the more of them wait, the bigger the gain.

Makes sense to me. So, in the single-threaded case, prefetching
reduces memory-bound stalls, while in the multithreaded case,
shorter lock hold times also help reduce lock contention.

Perhaps you could use toplev.py to measure memory-bound stalls in
the single-threaded case and perf lock contention to quantify
lock contention in the multithreaded case.

I think people would appreciate seeing these results in the
changelog. Personally, I'm quite interested in microarchitectural
performance analysis using the top-down model.

If collecting these data doesn't take too much time (and I suspect
it won't), I'd appreciate it if you could include the results in
the changelog when posting this as a standalone patch :-)

Thanks,
Barry

