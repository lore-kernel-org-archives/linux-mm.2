Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3103606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoEco6rn
Received: by kanga.kvack.org (Postfix)
	id 5CADC6B05B8; Fri,  4 Dec 2026 11:55:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 57B016B05C7; Fri,  4 Dec 2026 11:55:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 443A66B05C8; Fri,  4 Dec 2026 11:55:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B18866B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:55:52 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2FABF1604A1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:55:52 +0000 (UTC)
X-FDA: 85506902544.03.D7E8D49
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	by imf08.hostedemail.com (Postfix) with ESMTP id 341F7160012
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:55:50 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eoEco6rn;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.208.170 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796403350;
	b=i46O+AvGFzCQG9y/9uYjn+MDp3PEPFLcspB4XjQJhvyg817YDE/88P2Lx9GSDq5wTXK+lF
	wJqerzv54T7zpyZqcjIbgO2LBepa3z1kilnkE9mlkQDY1o5DM5o7HMFppuB2faQaiMLT8z
	EJlSIeKXHQmh02pz1ILmZRdcJtHGVHs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796403350;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1DeAaJQI1P5ky655IFw8cgID6fCJWrrexZC3088NbrI=;
	b=r4LMEoMOX9CqKCuQGx2qMXEKUY+timzM0LnRZEklKQAekjkPcXOdiZa/s26+56w95u9Lav
	Wjcz0LjajmJ3F0y1EI+u24oHMxW/zRpYSwFRlassJUTPOsjzyM721YqWRhf4pyOYhUm+D0
	o56QbaVrWML4hwMlF9jgJWoQJ70Zuec=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eoEco6rn;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.208.170 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3aff61583c8so761181fa.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 08:55:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796403348; cv=none;
        d=google.com; s=arc-20260327;
        b=bi8LHUQEa50OMNk1+A3VH44L/H9axzvLoIn71wMhD3fdM88i63E3DAgSOCK4FuN/tm
         +tzGHw+qXxRBnyD8Ld9fAtw1w1y1zA5X21y1gS4m2R+sq1hy2L61vJt/paRJj0tJn1Pm
         SAdr6hvfR/elbhChAr11FJbe3qCNGUbP3pVz5xIiTWQsaZT8u+atjoVRWoyMH7aDhPRj
         sZsaeORsusK48SkjidlqNtlJY/gS2RXHPUg0H1UahzEGxclWSxq8UspRQHOHo+yqzAys
         33NgkvplaQpAjqY7srEeq1sY5k6kA6Hz5DAnhPI+ml2GEoWqc4MFvRZ/6RC7ZjrZQt4L
         leBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1DeAaJQI1P5ky655IFw8cgID6fCJWrrexZC3088NbrI=;
        fh=j1CAD1jkMfiyn4dOaEsP55mpzFKSt3b32NvH9L6VoBY=;
        b=fdXJdaRmwyRkhAdPTM877UF5as8rpDdHyNOh7Wc66VEWDy34zy+zzO0Dk25ARjLeZU
         MKM4kdb5Tb2qTTjRVeVtcNMY3o6u+CjdWJ426RAAhMIdExKcSyUJ1Akh86R43EQ7eDj6
         i1K4keILSWqmTAZ3gCrrd+blvI3r7JNjC9/2Zosq5G0X4NIwfrZpt/x5EKkDUy5g+WiS
         db/uQW6qaYOiuhFNf9Ee1evIufRZZTo+pms1SXr5hWT+encoRoFitmJGwO7O9f31n4zD
         920+e3Q10e0zlu2CA3GGh7oaJIIkzXww6AzsapjMyMMYJzItd2JsN2+YtuSIIiP/lsTo
         7eWQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796403348; x=1797008148; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1DeAaJQI1P5ky655IFw8cgID6fCJWrrexZC3088NbrI=;
        b=eoEco6rn4GynIwtZQeRGzLnxTCAQPt1zxu8Rn4iik4gnenL/aPXNvM6uTDaHWZtwvo
         vCqNF244kPzIcc4jhacLDSCzFTnByAujOCRh7LXTM2DhX/L4r6PkEoiksLMqiXhdzaQr
         qZ2a16TdALs4es8cmFxJE93ZTIHQ/ppJHC2/1+s0ijmbr3Ph7CQ3GXxt1ioRzEyVnpKX
         6sDDhNHF4t0AtQV9gYZ4OJgjo+zHVp1j1oIy6SoRPKAsPew/Wd9BStikZ3gXWBEJwMta
         MwgkxeJ8+ge0lUJ2O4Vcz023LoyP0S8Kx1kf4aq2dl2KIkNQDMErdmvr10LLYNQLzVe8
         ssaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403348; x=1797008148;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1DeAaJQI1P5ky655IFw8cgID6fCJWrrexZC3088NbrI=;
        b=VeBzRmef0QSOP8wK0KqyCz61Bnk14RrHqJI5nXQaQkAPTapYTKjFWcnejqGjqHSezm
         UnsfFTh3zgVN84uECGlp1cHsBLTn360EOg2VwZyZXNtEE1AqqPP3gux9o9Xqf3+uCcjs
         SC0olgHdrL2FYICAZWP24fRxu5gVx47aJm3wVURGQwn61nD2RBs2sL+ndqgbCk8S39NP
         69Y2DKj2/eUYF4AiI6eNfDJ9ns9gBQ20EN7XPzC92n5Ui2PsaCC8gWrSrTFVHJflOs05
         r2IMVZkGE9NtMF7iCxhPtQkoR+eFgjujaJ1v1+PWHeYZBs49FQrOzeyUioSJhbJgru8Y
         CsLg==
X-Forwarded-Encrypted: i=1; AL+hErEOChuCQaAYqWQXMec9oPPH5KE3gtTiJmIohyHY7+m9oZzztqUCcbqSFSL8SxweqKFo7OPrQOqUSQ==@kvack.org
X-Gm-Message-State: APuU4Z//U06Zlj2aHBRB/J/zs7BAwq8ERyMTG1vBhuMzBXz8iEUeCRv6
	1d48MKobV7WaOYHICvzATFh5PpPbi+BMgFbGd6bfg4NkzpnVexrK52qcdSm7AF/jEIyglOwH19p
	277URH3Fga+IoI26ncN1dhljJyEEOpLM=
X-Gm-Gg: AZFdTZeTkseRIt68blvkGOdP5v/9aOMlt6k8/RbOPPLxt4qFA1PhH4eRGSKtJHOTe+O
	qH+B6k1PSbJDteMrviuZPb1q/MjOLxN+AzlHjzSkO1unJXHXZC07LznNtfOFXKtOxeydAUiRkUU
	lge5fQ3w1VD8c/VavdVp7tRkAsNJ9I37Qo6lq7+19g0ZEQ1PVfowWoiKL+bhLMBh5yVHXvIoKId
	JXN0Nd/7F570tj+TomFFAwATikkGGeXUt54KLnr8mJ1JuYguzCmYkjejhER80UzUfFsQ2M1ULQa
	yHSYPogEhVTDVJOLeiw/kdMMY/Eppw8hQLHRn7CBmjZ6ssLs2SA+iRTsc6DHJOHho6/R4cc1M1F
	AhXYhOE71ponbSJCSgRNCLrFxWYBxB9Euz8pL4lZmv5Ui7ZMDqKCktlqPwPg=
X-Received: by 2002:a05:6512:671c:b0:5c0:b5c:4084 with SMTP id
 2adb3069b0e04-5c38ba11e8cmr95049e87.1.1796403348063; Fri, 04 Dec 2026
 08:55:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
 <20261204103856.71027-1-wangzicheng@honor.com> <CAGsJ_4xbvgmZ-prxJh7ejnPw1CuCpEMNE6FBD6_DV4DJyMRWng@mail.gmail.com>
 <axKhUdzhlqgs4DNY@gremlin>
In-Reply-To: <axKhUdzhlqgs4DNY@gremlin>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Sat, 5 Dec 2026 00:55:36 +0800
X-Gm-Features: Aa3M54pahp-597xAqJmdz7o1RsRLyqJKjM1XlcR5Ly9j98ETF6qktN9PdK-rQjA
Message-ID: <CAD0eUrYw41M5q_qhZVVftTcdb1siae+LXv27U8jHUmtw=fLsNg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/mglru: walk page tables under per-VMA locks
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Barry Song <baohua@kernel.org>, Zicheng Wang <wangzicheng@honor.com>, 
	Suren Baghdasaryan <surenb@google.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	tao.wangtao@honor.com, zhangji1@honor.com, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, liam@infradead.org, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, Matthew Wilcox <willy@infradead.org>, 
	Hugh Dickins <hughd@google.com>, Ridong Chen <ridong.chen@linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: g7k6hnypm1aiqj7x81jad5wd36p99grw
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 341F7160012
X-HE-Tag: 1796403350-534172
X-HE-Meta: U2FsdGVkX1/ROr1OjN+KbDtsVprhEcsJcBNf2pWjaCABCziJbjdecXKDEl3J6+4Cxxbnyal/4mwsPiTXjB2EhTR5vI7ZmymRcxmo6M9+wo7drCz/ZY5n1d+S2WWWrzcGbYYu4UCFqxOntjK5rDqC2mA+Eag0t13FYoI99VOqNyR5G7D7fMvJlw6bvrcwrVfVh5Ns9D6EJugeL5FZ0N4lG90/K1FItad82QoHEpZzF8rSv/GAKW5gw8FWS8Tv83D/vKZQ3/wbRfTyr2M0oLz3gdDNDb79q5bIV6b5EQ9WJxPI8q6LiDEZcls73XgnUPQBy8eK4R9qBPb4XvArX/1ysWI0Lov5o9PD+61QngVn1DMzhITGEyA4FRyMepnTH6IJPYJNX5rk6Z4odQgw1LayRSqmDw8n8Eier1Oez99LppzujO8Fmy5fonM8IyGe7xUNBza7vCs3IT3JNf+we5CPCdzT8OGmMkAxge636uz3FNHf/oCw+imBdUOiiyIzdKS6gafDMhI9E4ZLy46QN5crhWcjlnyl5eXH12LfsGlVw/ZF9a5Jslm1btEM0AQ3ixqOKvICL6QjALQWhwKP9HJ4h4EA/uLw+OmcQpoInWrHdHg6ZI5VAveTpCnTm0mFF0D35alSmL302SgtISnJgBY7CTnhGXTsoq6I+m1TJXSHGI4x0eTrgxTBIbKzeE9ppQbWhKkh1vFOnBq4a7zDV5Twxo/9E2i95ehYUJjd3YcljQY6OsJAWGgZqenY9kHz1F3YMCAh6qPBdiVU2QbUJs8Orq7wlRSYsa/h4ZVYOMArByM9+/79tcaEfbyh68ZcpCZuw4iCPDoEmhncQ+qMVRDnZUrkBTV5x/4XDrRsGo/JPKIGFIjYGL9+Q1bQg6vmg9Ti3No1NrgIW1GswsiVX34L8Kl3WLCAP85YDTzl29xrmir9OH4IISbtwCyWeg+luKe0EgDjVT2FISFCfAvtKUh
 jVn6g/MX
 m/XzTi0z3HfDcflCbAUHt9ZT7kxNwZ3cht6Zl/l8ZJqaDm7keFb0okHqaxob/5g3Nw6KokMKMEHTzgBNeqPLpfRIyIR2+aDQJZ6e4BJS+nScOBhSBXFar/ibXfaWe9Kn8Ly9CQVlGQNn3aaxBGs2Htd7I7i7hq9V2NpR0LW0TuaNCxWjr3wudXsFqU4D5s25aFym4S8U7vR9eYigOPrPqgZ4Dv/xNXHhmAomIC6+d9mWlPKCJ7E3i7Yr7rso9SdpMT2GYdpBAncAlizPeVfRguH7tDLct3Dx23Ml68YIgj6k6fA2tNzkMQwyi6w8rkik+tY+ANrp1BeyDhjeK1jKVQnwbIjRZtdccpweZZHZtZid5CkywIYkrqggfzYhCWEgrdnnbZN1YVXDCaiDSboBw5gH3KSOnZQAgVwjm2hXA7EKBGOf/Hi+LsPdf6LaT2cUlfq0v0w9cvfM17/UVDzjFNL/plgZDSZWhHUwHBsoAkMtPf+ZbHG/waEOU57gWb6r+HvwOkdqnnZmpH54YP+PM7eFGo71zCNrJa03hySuJBAVgpJrhDuWAViJYbST3zbQilgiKEae2MLyvuOYTKStXRhsYRBfimJ06iA7Ai8bjSF0H8EsjZ0gpCcMKIUX2g9300zw9ECqx1BmTMGAX63Cfc6hAPLwdNrbkJRVyC/kPEMryeFhTnJBhWWlJxyaD0uT8kcN8s5QSOz7kKQIhPyNrKXaotDCyfVw4hJ/q
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo, Suren,

On Fri, Dec 4, 2026 at 7:22=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Fri, Dec 04, 2026 at 06:43:33PM +0800, Barry Song wrote:
> > On Fri, Dec 4, 2026 at 6:39=E2=80=AFPM Zicheng Wang <wangzicheng@honor.=
com> wrote:
> > >
> > > Hi Suren, Chuanhua, Lorenzo,
> > >
> > > We hit the same stalls (140-250ms mmap/munmap/mprotect waits on
> > > SurfaceFlinger and Launcher) and have a measurement that may be
> > > relevant to the try_lock_next_vma() direction.
> > >
> > > In 3 dogfood user traces we picked for this problem, each with janky
> > > frames over 500ms, a direct reclaim task doing the aging walk holds
> > > mmap_lock for 140-250ms. Over 99% of that hold is spent runnable,
> > > waiting to be scheduled; the aging walk itself runs for less than 1ms=
.
> > > Each trace has thousands of direct reclaim events inside the jank win=
dow.
> > >
> > > A finer lock narrows who waits, but not how long. The walker runs wit=
h
> > > preemption enabled while holding the lock, so a round can be preempte=
d
> > > mid-way and the lock is then held for the whole scheduling delay.
> > >
> > > Since the aging walk itself is already fast (<1ms), could we simply
> > > disable preemption during the walk's lock-hold window instead of
> > > changing the lock? We are testing a ~60-line prototype (no new lock o=
r API)
> > > and will send the patch and data separately=E2=80=94mainly wondering =
whether
> > > you would prefer bounding that non-preemptible window at PUD or PMD
> > > granularity.
> >
> > Hi Zicheng,
> >
> > Disabling preemption for 1 ms is unlikely to fly upstream, as
> > that's simply too long. Now imagine 200 threads doing direct
> > reclaim, each in a different memcg. That could result in a
> > cumulative preemption-disabled time of 200 ms.
>
> Yup :) In general we don't disable preemption unless we have to, and in g=
eneral
> I think when you look to a solution like this it's typically indicative t=
hat the
> abstraction level of the proposed fix is wrong, i.e. you're asking the wr=
ong
> question :)
>
> IOW this suggests that holding the VMA lock is the right solution.
>
> Since (as I gather) Suren is looking to provide try_lock_next_vma() and u=
pdate
> the BPF code to reflect this (Suren - let me know if this is accurate), I
> suggest you wait for this work.

Suren, are you already working on this? I'd rather not duplicate it.
If you are, I'll wait and build on yours, and I'm happy to test it :)

If you haven't started yet, I have a version I've been testing. It is
modelled on the BPF task_vma iterator, takes the caller's vma_iterator
and an end address, and never falls back to mmap_lock. It is called
under rcu_read_lock() and never drops it, so the iterator stays valid
across calls. The VMA the iterator found is locked directly with
vma_start_read() instead of being looked up again from the root, and a
VMA that cannot be locked is skipped.

Once locked, the VMA is checked again. If it was detached, or no
longer covers the lowest address of interest (e.g. it was split), that
range is looked up again. If only its end moved, the iterator is moved
to the new end. So only a VMA that cannot be locked, or one mapped into
a range already searched, is missed.

vma_start_read() still leaves RCU on failure, so it takes a nested
rcu_read_lock() around it. Since Lorenzo's mmdrop_async() change, the
failure path only queues the mmdrop, so nothing heavy runs inside the
caller's RCU section. If vma_start_read() later stops dropping RCU on
failure, the nested rcu_read_lock() is no longer needed.

Converting bpf_iter_task_vma_find_next() to it removes the open-coded
retry loop. A debugfs microbenchmark of just the lookup and locking,
locking every VMA of a process in turn (one-page VMAs, so the worst
case), on an i7-14700, median of 5 runs:

 VMAs     before     after
  523      31 us     17 us
 5023     343 us    197 us
50023    3740 us   2272 us

That is 68 -> 39 ns per VMA at 5023 VMAs.

I could send just those two patches (mm + bpf), with no MGLRU changes.

>
> Another point to be cautious of here is that a pure-VMA lock walk of VMAs=
 is
> very fiddly - you control nothing about what the _other_ VMAs are doing
> i.e. have no stability on that, so you may observe unexpected things in a
> traversal.
>
> Suren has written a lot about this into the VMA lock work around /proc/$p=
id/maps
> (in both comments and commit msgs and what is asserted in self tests) so =
I
> suggest having a look at that code in the meantime to assess what would n=
eed to
> be taken into account in this approach.

Understood. I'll go through the /proc/$pid/maps work and its selftests
first. Before posting anything for MGLRU again, I'll write down which
concurrent VMA changes the walk can see and how it handles each one.

--=20
Thanks,
Chuanhua

