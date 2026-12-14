Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC1AA606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=etsalapatis.com header.i=@etsalapatis.com header.a=rsa-sha256 header.s=google header.b=CLeTbnJb
Received: by kanga.kvack.org (Postfix)
	id F21026B05B1; Mon, 14 Dec 2026 17:55:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF7AB6B05B2; Mon, 14 Dec 2026 17:55:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DED926B05B6; Mon, 14 Dec 2026 17:55:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B8A786B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:55:29 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4C6E71202EB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:55:29 +0000 (UTC)
X-FDA: 85544096778.16.7F40CCB
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	by imf08.hostedemail.com (Postfix) with ESMTP id 2710A160009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:55:27 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=etsalapatis.com header.s=google header.b=CLeTbnJb;
	dmarc=none;
	spf=pass (imf08.hostedemail.com: domain of emil@etsalapatis.com designates 209.85.222.179 as permitted sender) smtp.mailfrom=emil@etsalapatis.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797288927;
	b=zQ/VJpqsGbowlZA5n+7mc4emyHU5wEqieMsS5b9GRevBDAazhqgGhIpNc/1mNkILPLPGFs
	O8yB4TYV1dt91vdL/K6BcebZ3jK9PzWY5KED8gDKPoRPYDpThwPZbrcqA8kwlfFzZwiA+L
	Ekujx+UhJNZCZpL3LnZzoCoWW0b5mfw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797288927;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
	b=uNGJV5oSd9AK3Jj9/QHeOt6C5xLZkjuyMUjsx/AOWO00llzCp07SnjoUr5Mp8rYCT/Q0W6
	+ooIjQzurT8u9H7KADrqI245p6o915vKsAWdEuZwQnvyBC3F2smVMu7TtkEWF30ZPN43Lm
	2NCuK7GHjRC/fhkYL/irLZ68MMKcS2E=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=etsalapatis.com header.s=google header.b=CLeTbnJb;
	dmarc=none;
	spf=pass (imf08.hostedemail.com: domain of emil@etsalapatis.com designates 209.85.222.179 as permitted sender) smtp.mailfrom=emil@etsalapatis.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-93f22a8515eso11249885a.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:55:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288926; cv=none;
        d=google.com; s=arc-20260327;
        b=Nj2LZAo7MWztR1+xxz2sDi8D08A90AJUK/5ljucWYPsCOc6mNpQzBgQfAH36YuUQBY
         Ydp8GDeKsQATq1WVr2/ViR9aJ6OHndy3U9nYytqknNaqu86+ULkqGR+RWhxGbrppgdIS
         Rk0/uuOjqZuQyeB67g0PcTF8QwvZ6Euhw8D8Kezc6/spWvO2EmpKJs8OcLuqlE1afIAN
         +Qrqku5xyIfIfB5stXzeraAQtWCI1Tb9a7Jdk0eyBqjdQnJ1L9SiZteWx2neAvE9TFRR
         lnm3sMo8jtydhGTn4CoD7l35auXRudRbzAfdMLRuPpABTzZ52hOQcdeYz6bmuIh75uQq
         OiYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
        fh=nZvOw6KuVe+BTRQGkKeMkMNAjr0LH1U1IejUye1CNEw=;
        b=bgXFa9KWlie9QwfO7RYMO9F7n9jUEO0ym259U7hp4GkGHRuVXHXA7NDOvbaO6qxCn7
         FsLsAgc8swqy0BuFO2V4NrWKqWyMuP4FR1fDRdWKuAH7fK2jibWJODL4anBTLH9G+hvO
         i9uZMmFI9YZv1WQMwEMYrnIqc5bMNCuEjDNgeZVT6bvLWO6T9aujkRaalVlhd5BoEYi7
         hHSPzBiHoF2SXUjNFFRCoaMVcpKDist21B4xs6UYJzYZj645+DIWzu/qYPpSslq5yi0D
         CmfjoEBD1Uz8Im7p5knTZENnZqVvPFJm1Prts1JAiHg5y2ZAThOq6ZgkmI2I/AazSAme
         6MZg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=etsalapatis.com; s=google; t=1797288926; x=1797893726; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
        b=CLeTbnJbycyddMdpWbuKMehuEs7RqY/scMb85fUVT1KVsmAfiDzHTzBvFjoh1Ysmov
         klbrfh4RN/lWGpQw4jXM3Tg8FdaV58vGcDvquPFw49ReGbw0XGcR3EFEjWvb+YRfmF2d
         Q4cnT75S+QUSiQFKTHgIvIsnHxeHm8J8579B6Q1EILTKKSv5JJ4MJdK7lOlwfhYcaG58
         MmjokfVRnwSMqOiWTziulPNZrKUDuI4IA/DnyiDB6BbL1Foyi8kAilRyv8Krc+3NymQQ
         uT60BHpawEOPPpf3HZ2I02Doa1tvLY+XIYuFkmkVMnF83cwDV7jAU4wqPGvCltcntVKn
         bvpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288926; x=1797893726;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uU/PPDoVKbNH1BujyfHZhsxO9Y61czn0THX2wZ6KqsE=;
        b=E7PdQbZUrlziAE6dwCzoJ4veCq+pFeKyW2ERo0pgKILTbleMuw2Xkc1S5RBPrZ5E3s
         i4BTQ/A0dTqGxGXRejchmJ8VxxBvYcFuxnvdNY2oNWr0NUGOCSvBC9fMjQxijSaaV0/3
         +TMRemi+W4TvPmAjxvs7dXZdgKPTB7vB5Miq8SkP7OUhxmXCirAr0T9OVYxooCv6Y97o
         xhENYPNokD8Zu/vEh2oWBlT8Lv06GYSg2NBywvaJ581XCAUNEpcd1EpMm04U2eKDHyFu
         Brx0eZhjmhxAYmsYqxLiZT7O39eTw0yZErWBtg93tPGJ1pL/0Y+YZX0OTwrReWkiIBEY
         s6RA==
X-Forwarded-Encrypted: i=1; AL+hErE3RjAbEN4IYK+S4TxyRNS54tcUrzYs4KESPqRDQs+Kil8rb47QQ4WNxT+PhsiWRdl1xYGmUJHPQg==@kvack.org
X-Gm-Message-State: AB4q+uF7SvXBVCRi629bGtiyTGiJWH5JlIBhQj6zgwoPuSmhqsL2zGbZ
	wZ0WEaArHl8QowFnc0mbvY8In2uoLecH5ib/0yiXMlWOxAkShI591UzJM9HRM09FrLfR0efMEg5
	QoPycgNWL/521m/YbitOacGSp30WNCTzEc7LvO4U/vQ==
X-Gm-Gg: AZFdTZdbZEKAoyFBO0zr31qxGL1c4q3H6n76GWS+ztmajCW2W2RkFM/WEji0IjM8yDB
	yVvpu8J46rr60KKbGK8BBN6y0MwHS1TnMeXfjRRb4GWvnn4AUAesj3v3CMF81UPTB9SK95Y1REy
	n43DRpFuZCnNjM4oZfTIePjLVvECp01ZQ5iM6EG3e2Xl89fk4j77Kw2990cJ9Blnm2RqLrHJh5w
	fBWLW5xKInpw7Wt6AJmuEgWT6vSQr1IDZ2D/g+wOF2V2u2CDzLDZU6tUJspJznXdo7xvIblzfOJ
	J/LkcqkdGx7YYb/ZYht54mFxlOQ+BwystIhUWM4PANXh6m1Q4RQ2Qg5xlwK+6yGU/qz38kj9CMM
	4f1XPzaz21d3ymD/hKLD23ceHGDbyXk85ywpj1CXEajVgEZG8oGvR0pn8a/+NAaB4yuUiimvmul
	bOHxhgkTdd25niQEGbm3BMARI1x6t7YPqs4w==
X-Received: by 2002:ad4:5aad:0:b0:921:e08e:e215 with SMTP id
 6a1803df08f44-92423bef566mr5404416d6.41.1797288926014; Mon, 14 Dec 2026
 14:55:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124060357.11700-1-emil@etsalapatis.com> <20261124060357.11700-2-emil@etsalapatis.com>
 <DN38HGVL8JHQ.2ZVZQCKFXVA9T@gmail.com> <awWRZ9xCzWLnj_R6@thinkstation>
 <20261125140902.GE2668804@noisy.programming.kicks-ass.net>
 <DN4QLI2XAGO1.2DDIFJ49PNRPS@gmail.com> <20261126094403.GA49833@noisy.programming.kicks-ass.net>
 <aecebb39-47c9-4b0f-a076-ac0ddc7724d9@kernel.org> <DN5FM9P3X2P0.2IFD5DFBRELP1@gmail.com>
 <3a44dbfb-265f-4749-b411-9491a0bcf8c0@kernel.org> <DN5G409Y1VV6.FWWRMP1I8IB1@gmail.com>
 <CABFh=a5qr40EZaUrkdAVohffRebTEJfzTX-1PB=OBSv9csJDUg@mail.gmail.com> <7c53269d-c576-45d6-a43e-2ce489bf9c30@kernel.org>
In-Reply-To: <7c53269d-c576-45d6-a43e-2ce489bf9c30@kernel.org>
From: Emil Tsalapatis <emil@etsalapatis.com>
Date: Mon, 14 Dec 2026 22:55:13 +0000
X-Gm-Features: Aa3M54oCyD8vgAzPu1Ob67fCGvt-JVs41Rmvd0CfFCH-G6m6QeTm2WGah6SamBQ
Message-ID: <CABFh=a6izEGZiQP=d2KC9AWBVPzq7HGeachEZ9L4jxtOuUNCbw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v1 1/4] bpf: Add call for selecting kmalloc or
 kmalloc_nolock at call time
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Harry Yoo <harry@kernel.org>, 
	bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	daniel@iogearbox.net, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, Hao Li <hao.li@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Waiman Long <longman@redhat.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: idzutth5rc1oxipzznmqeac5hhche8hh
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2710A160009
X-HE-Tag: 1797288927-893817
X-HE-Meta: U2FsdGVkX184y8JQjTOyznfYlKQ+U3TeF6g4sRfkuCmg34p4qXmFDXf2D9k2b9sfV+BzyE5eKOIRlMMhNxIDm+WYaq5/Q+rBQfYNjRgMB9Pw3ZlmK9EwfG25mMqSvfqWEhGK23hZhcp47/Jc1n4lIDrgO8waBQAS5yWwejRnYL307dPD4xEtwZThd51wjWZS5ipuG8UUERft7selQ2iAuVS0rk0P7EsjbmgfFLIyeRmo47KkhfNk5lmLqfauGsrMZlxFhyJupH4g7T6silpSenTj4pvS9motry41FtFXoB/683agcz0I9CJU3VPngHrbwek9O8jsMTdoTcKIXS2MSmMfJ0xD+RqniN0G96pPoDjXOklyIQWgvm2eJGXRjq7ukVYF93QFmDXTWTK9ittVQFH6tzFluTlcMeLmTq+EbeN21Bf7PpHgnxNbOYjCHd2gZKMd+R0hZCtduXBuWEEaYGfTGytVtDGYlf35HWYtqwURtnxw8o6mBKXjlvO7ZvanKcv2kxwQizxutDQDRHI2lWtWRv4+8hmtd/W+WXYcVjlx2Qu7gX/lXBxq0LzPFiS4u403LBvRlq1WbpCKKifjjkRqSU3Q+8kRQ5tmhaVqdse6jA0pgbvZSALBbvVxeARi5lU+yv+Z6uBdipZaDE3JtLnM1xR90PPhAoWgDaXScM+zpEX1kNI8bJvwHJZo64AK3ADl7ppiZRwK1Q8MfKzBrjzOP3Drc+Nj1mnuDFemPHOTCGAw8C6OLohBP4vAPbccdmH9WWJ0ljAIXxVgiUhulUPtXr59LH0e0dyUyyWX/0j3yno8aJfwUlPlWA1pdCFRapFPn0mvwoYuMUL7/X9KCDgDQwy+TUVgENktpCOPJRUVFbXUBnQjTrxs/MisdHlBaZJjGPj219F4L0tBrLFUnWu2HHFdQzkS63tpR4BLXVAZbi3M+KAH34o+Z+g2ilgpbHTj53la1m2gyNs6eSO
 552rQVGm
 Mp24gk6Qky4eJ1TKxnDWKNwZKUeFhfp2ZiufygSG9PVLdftL6b1iELdABYOkm0wilZo5LZ+qPI1rd5T7Hbj/BZXHyxU4uFFG3yR9Jrfpub0RjFhXqHpvh55+gAZIXvtKvFI1bAKE2sNYM1iODOjEVKQs/i0hA2kbSwznTxBSmRJYydNElLUpqKFn96WgPzmffsiFYS7YPlTZT7EpmX7Upy1vkxo+iJemDUrib0G7zqEDsJyP+MmgfA54Bf6PD703cz9D+cWAauTQUDWQRTOlHqyMLwujSwkDA2leEZlnXUpkPOAsugquCRI0jksKJc4onn/3kIayxBuafktggU+cVjmQ2Q6EUt1YFL/nbORu0Jx3FKbudjqVOW/zKyN2jOkFCnA3pIor1V1rAgHzmVv9bYeak/mS8bOIZCg1DrApLl4kVL7WdBooufpznq94tYhyaSPKq3U8ZCnKsjssr9Ww36Z+X9LN+HrIh06SZHVfs85yF0vjcJtmpWlly/S+fGszujcfN1XMv5vJjhFOQ3XIfASqbjBziI+NwAdvLMI3iKdjTTVy1k3fdzY6BiZY+Nwvh9X4PufaLnAoh/yU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 2:00=E2=80=AFPM Vlastimil Babka (SUSE)
<vbabka@kernel.org> wrote:
>
> On 12/9/26 21:30, Emil Tsalapatis wrote:
> > On Thu, Nov 26, 2026 at 9:04=E2=80=AFPM Alexei Starovoitov
> > <alexei.starovoitov@gmail.com> wrote:
> >>
> >> On Thu, Nov 26, 2026 at 12:45 PM David Hildenbrand (Arm) <david@kernel=
.org> wrote:
> >> >> Which part?
> >> >
> >> > kmalloc_nolock :)
> >>
> >> lol. Agree. I guess it is in some ways :)
> >>
> >> >> I don't see any new concepts of failure modes vs existing code.
> >> >
> >> > I hope we can sort out the rough edges.
> >>
> >> 100%
> >> That's the goal of this diff. It removes one of this rough edges
> >> for user's of kmalloc_nolock().
> >> Today it can return NULL when another CPU holds zone->lock
> >> or n->list_lock. It took long time to debug in production,
> >> since it didn't look like lock contention at all.
> >> With this short diff that rouge edge/corner case goes away
> >> and spurious NULL returns disappear.
> >
> > Following up on this, should we take in the initial BPF-side
> > adjustments and look into modifying
> > kmalloc_nolock later? Avoiding kmalloc_nolock calls whenever possible
>
> Are these BPF-side adjustments as in the original patch here, or differen=
t?
>
> While tracking the context (including being under raw_spin_lock or pi->lo=
ck)
> would be expensive by the kernel code, could bpf figure that out dependin=
g
> on where the given hook is attached, and provide that information from
> there? Or would that still require annotating all kinds of stuff in the c=
ode
> and risk missing something?
>

Sorry for the late reply. Yes, I mean the changes in the original patch I p=
osted
that does exactly that: If the context is sleepable it calls
kmalloc(GFP_KERNEL),
otherwise it calls kmalloc(GFP_NOWAIT) if possible and only resorts to
kmalloc_nolock
when necessary. The logic is completely in kernel/bpf/syscall, with no
changes to the
alloc logic.

From the original patch:

+void *bpf_map_kmalloc_maylock(const struct bpf_map *map, size_t size,
gfp_t flags)
+{
+ const gfp_t nolock_flags =3D __GFP_ACCOUNT | __GFP_ZERO |
+   __GFP_NOWARN | __GFP_NOMEMALLOC;
+ struct mem_cgroup *memcg, *old_memcg;
+ void *ptr =3D NULL;
+
+ bpf_map_memcg_enter(map, &old_memcg, &memcg);
+ if (IS_ENABLED(CONFIG_MEMCG))
+ flags |=3D __GFP_ACCOUNT;
+
+ /* Only try the spinning allocation when preemption disables are tracked.=
 */
+ if (IS_ENABLED(CONFIG_PREEMPT_COUNT) && can_spin_in_alloc() &&
+    size <=3D KMALLOC_MAX_CACHE_SIZE && !(flags & ~nolock_flags))
+ ptr =3D kmalloc(size, flags | GFP_NOWAIT | __GFP_NOMEMALLOC);
+ /* Allocation failed or kmalloc_nolock()-only context. */
+ if (!ptr)
+ ptr =3D kmalloc_nolock(size, flags, NUMA_NO_NODE);
+
+ bpf_map_memcg_exit(old_memcg, memcg);
+ return ptr;
+}

The patch as it is solves the issue for most users since they allocate from=
 a
context that is sleepable or where can_spin_in_alloc() is true.

> > and making kmalloc_nolock
> > more robust are orthogonal. It makes sense to use the least demanding
> > alloc call possible for a
> > given BPF call site imo.
>

