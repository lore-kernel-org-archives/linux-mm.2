Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CBE0606A33B
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mYpnSz3Y
Received: by kanga.kvack.org (Postfix)
	id 7C5BE6B07EC; Thu, 10 Dec 2026 11:59:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79C586B07EE; Thu, 10 Dec 2026 11:59:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B2866B07F0; Thu, 10 Dec 2026 11:59:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 063156B07EC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:59:02 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 935BE1A0768
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:59:02 +0000 (UTC)
X-FDA: 85528683324.13.DD45763
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	by imf16.hostedemail.com (Postfix) with ESMTP id 9755B18000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:59:00 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=mYpnSz3Y;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf16.hostedemail.com: domain of surenb@google.com designates 209.85.160.173 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796921940;
	b=tqvQBLKstFKtIm9dASUUuGRfQR3/CD1QZZ4Txutxf0vOQvmUXIW1t93DdIMhWI/6HK1wgs
	iercQLWExskyi9MIAp+zUyDiwS/iyadV+xJSPiMH5QT1ECO6g+yEQRfk2EJAXSckIvsvA1
	IM6oYflRC4cPiq95XTHhIaY3TUKMgug=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796921940;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
	b=GkO4Jyy0XX8pHlRMn4b+URetuIm9vXDh77b07ws4EWtzp0Awk0pUX9s6PfoAzXJ0aO/Mqe
	c8udR7E0tnF9vzhfMUsYjrhUQhO2XCYXQKcILEteJQj3T6tVsEFOinHMK0vVHxhRhd6G6k
	+TyGAS5G47NeVGuCcrgJlBAwf8A+l3A=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=mYpnSz3Y;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf16.hostedemail.com: domain of surenb@google.com designates 209.85.160.173 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55be673e029so325071cf.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:59:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796921940; cv=none;
        d=google.com; s=arc-20260327;
        b=qAgoC2RK2Oxz2OTZACcX4SpkxRPsQb7f2gZl4fA/XYgHbftqtcmkOBQuGAzZPdqLub
         tol6geLBge2i0t37V7O6/dbWnRlZNX5akslu6aPUvoMKHbaKmSWefXnb0DbgSLYmPMwK
         3S4y1MmylE8DPZvpeFC03pfvEWX4wipaPPCjErXqFOWKXwnxWxuY5dpCvhLNgaTBK1u7
         45K6KtBbLO8Ya+VquoOsjLKVbz9TAeHcJw1FI10/k7c0QmScEimYlMJXEJn0Ytp/2/g5
         r092LVFELB87uf6ZbB37UqGnxRgDp2Hp0JxVvrbYvhPYVlcmB5axL0okb1O/nQjaJPRi
         U5pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
        fh=dwRJLexjRPPrMJ3hI15YgCcI38nS4r07URGb1eFZBo8=;
        b=gYphHXwBndme1PE6HZVbNf8crR5ztWxk2F0mHBp8hF5J/DGYPIDf6gYwbh05DDA2b2
         JdPf8rLeAexg/aujQGLkOeJosKMngdamk/+V0122AtoHLo26V/lcn5433PHaBeLFYcrM
         kZrjMQGnbhS7AxiE1Zf5sg+U3RV9s10rKFp63DQecYb4Jo0jb8wlxdSJQebUGIeJNwM+
         Lan/rIMed50kVxsHjiCbkKRbpVJawmYOoXlI+hSyR+538X4QI7m/JWyntw2LKgLKSckh
         QN3KugaMq/C1x8y7aCVgqq2XSfcdAIVtt+N1BDtIv9+6Am/wK5tF9pnFHPkcS5TaHWxi
         k0Wg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796921940; x=1797526740; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
        b=mYpnSz3YSyME6PFNU7mpWwD+tGANBosnblOI6czfKBFJL/ULyqwq7r+m7uuy1u3Yf+
         C5GqvdH4xBT4o0wK+3HTblokQx0s5tecHK7rEAqbTH7jNlu7YWUAm0t6hehX0AtZM1iQ
         uEqd5irkZ2gEe4hg/Em2B7zQqWMFvqfGzQYcDbkWPf0xIpKTmGnEuDitsIaPMQbWJm7I
         T7BxImv3D2T6Xp03XwCeolr0aM7+IHwlKv6z40/rb6+Zwr68PFqk0ixvBfKLohdWgBml
         U2yEXdgPpmYMK//K5Iyx8lCl3zB29EHNeniGuWo0he9mKOVgGxlvXywsChI2uIEjEOaV
         leHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921940; x=1797526740;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8UBdr+WJjtyU1WtJATmLt4OoW+AUptufooNhj31mT7s=;
        b=iKE+JRbC8RxtRx8y+MgKXuQWvIab2WISnKyCvW5SFTY7sqCyr1ldMsUKeDKjkMWqCF
         hKgQmh8WpuZ1VFfBjEO8VQtjPO8Lb6Kt6Wb+0i16vueDuoKavEDIn3omeuUEoU/sf0N7
         hw75hIUJbtD+/3/QRwAn2ZJaazl9pVIKbUqsEP82//aIibKXNUcVzZvzsYShYeo8AwnJ
         jUu63Lqmt3HLiClS6+lBzzntB9P8exgbYD4gKXH2ta1dMnlLQAxm1Zge0n+f+toV6FZ0
         MH2sREMdTEKODzRZoqf7YIHa5l9SbRMxOqLcZabvJGRyYyl4mrMLSB0KeF1flP3F5E4b
         TrkQ==
X-Forwarded-Encrypted: i=1; AL+hErFHmZIL2pO0LX61xsh/RhwpU/HN8yprYQqXeGw82vQ8NHjbAOJsYiNul//iknH7CY7P1pn2FWNV6g==@kvack.org
X-Gm-Message-State: APuU4Z8UXYyOrq8RleVNgk1Zx33R7FgYR0VOlDOpT6Hy8GN2dFu3+fXk
	Bvr3mnw3kn/OQlG3zoXjTeRt7NomppEjTU8ONIGF4xL+DK5O3xR8AsHTpiTyKk3q0hQpz0kXSep
	SDKjRoxEPk+4mTepn/vVOM2ozF/lLHyt+2Rc9bhjQ
X-Gm-Gg: AZFdTZf9qKWFIRblkbj+4GNqIqz7oLze+7+75LnnXfWPlnd65Ahz7DQ+LosfYAhky8S
	vlMuLQ0fLCcbLLQ1VTbbetPP50HViwqFKs++/bkmdTkHQBZQ+eJHeVNGvDMUkfc6THdn8QxF+T6
	6G9rP2VekqFrUgbCHXfEKC3B+DGatXqaKCuYiabWvloB0O4OHqr5VriIJS2YLzqLcX/UilYImkV
	ZeUShU0lxU+aWn/8r2rKCH9ecxfTaer8G8o1y5FsJf/WOKqBLSfnrQfvFehUksxtBqRyCiGvmoO
	sMIFkozMIN8JCyNRRM81KLZtJlIDo/ZdhvPlumQdop22bAXmFoWFWkIfsTOXq0elUdJH1KPHLnk
	XPr7OISS6LdKa5TkU2O8kFj19AYIS0qSbUj2BjQpJfoj4InOLglws1F+LCg/vDCdtKKmBNlYiSD
	NJmfFFvUtntYRXnd9JOJ6aUqzEDmiMpC2AkvCFyP7azqD28Xkm
X-Received: by 2002:a05:622a:a0e:b0:55e:36dc:c49e with SMTP id
 d75a77b69052e-55e8bf4c7b5mr10707871cf.18.1796921938983; Thu, 10 Dec 2026
 08:58:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209020219.509452-1-surenb@google.com> <20261209020219.509452-4-surenb@google.com>
 <sashiko-outbox-257902@kernel.org> <CAJuCfpH2ngdjc_sLtdYzSyb9c8DbkDXcCOD0b=tCfJJnL9VB2w@mail.gmail.com>
 <4563b957-0c3e-4594-b7ef-25d1ae516710@linux.dev>
In-Reply-To: <4563b957-0c3e-4594-b7ef-25d1ae516710@linux.dev>
From: Suren Baghdasaryan <surenb@google.com>
Date: Thu, 10 Dec 2026 08:58:47 -0800
X-Gm-Features: Aa3M54qo8VZdibfZJldKbEIQUU33QO1rBZ1FP1wMs4PBbWk0d15nZmHeFzry0-w
Message-ID: <CAJuCfpEB1Gxd1=Qx_yeeaPKdyPxZn1q-dROXDwowSDDoTaErdQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
To: Hao Ge <hao.ge@linux.dev>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, 
	ziy@nvidia.com, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, pasha.tatashin@soleen.com, pyyjason@gmail.com, 
	usamaarif642@gmail.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9755B18000F
X-Rspam-User:
X-Stat-Signature: rfwany49tsyokm3n9u85ujyg473tszc9
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796921940-617652
X-HE-Meta: U2FsdGVkX18qe8pjGsz+ufk3mnXsNFGTz3pCqqFBySCMXfHj7h9YLtWVJKKfaY+3L7NreCmUC/wLYbUaBxyjD9yaRFrKuxl8OzYK6Cn9Pd/q2DaOG2iaX2wyq8ZmWF8VJhB6DBjv6cV99eJgUvG+uUfFfM0x00/2WMGL5kOsllYDv6VyO03knrfftkUZJ1PAaC13ZWKeL78N3ClCjP70x2PcWHu/Uu41SbhL21sAkf+BZ1DuQu06VSiGpRXMrUfG1Z5UZB8OSRbOU6aRg9yu2efEA98p+xNlSm0xmrOdnsVsgfhZYJq2eokcwQGP294UQ+mDtvoqZpGVzPwITXTE5BGGB4OGEli0EUCMyyIDBmoF40dGTwUAeo6D3G0fqmCva8AUp2rWRa0eY8Lzge2cuPceZEZMtJp4t+wNGVd74tKXg7HJVj5TogAUmo41mEnjK1+rt3PXYRITXr22DPqTYBGF1ZVlnUpSP3YTnAEsQjPh2RVy4JkgvFAsIvfw+xT0ru2htyWZoa53JxfoJjhT+c7WV/AZ0z2uYjnOj+2npzmH+kyIss56TN2v/F3J210/GI3otKDz5Jzo+OR16WGlZGzVdlJ5HLr2ABGaTHKye2p0E4poot9w7NBtq3wdMl7esOOsTvcvAqELg0eoo6Dt+c3nSpMeZkHLjlOZyHqGdkvWsZUgNgIoz9d8dJMIKlT09QBlauMbIgndPNNpq27r/TWaAh35oVn+R3VCmSYULrSfb8ZtD4V5ICP4f7n0P+AFbwWbGfihAkX8HxXEgDQseRunWpaWxlg7QdWWunOSQ9RD3jKHZZOQnMAatAHds5dlEHJzwpGonR5hu9GUIc+JfcjYRtShOdYTqdZ4tnQpCv4h0St9lK4tJ7x8Su2MHgSzngfEmuUsjZy+JQI7QSMowNfXMSqS8LlOoKnHk0n5zxWu0VG3i10f05ab6rVGk/1+Pw4u17PADkG+z4hG6W/
 NnLAaRCB
 l5LByFJg9NqFzlqKnw1N2LD+9kJ2yC0Rnfdy/Vi7nMq3i5BIbMk7hc+eAscnQzuQxakakV7hxSInNgIeiE5+MWu6gUpWdk7XJ2wN6TIp154w1FOm9Qcw65D8lhFNTA7qMOKObe8wCsXEUV7j1o7eLTksUMULGiaHkdJE3IGgc15eVbsYEhIsTylYhRnHOL69+mPtFoqupayTYULvSYZfvhNJntMT4HDTZEMSfphJMYPVmT1HkPr1XZNiR8GVzPh9UFJhMXfxz0h1LmXprKLef7aNWLj2cIGMwCKeiQorSJB4iUzVLL6/41QFJMF1sQNyudSiVM/7+xz/Qwm1BvZi1phwalW3rm1au4DZQpZaa3iFz4bxUZAeQTcRYmtN1lX7yqiaGqIF70aNmS+yoIa+8Y2I3zT/1GyxwuNAtmJdU+O9HyZ/xeri3INMRcYu69Y9dQaSJwkP8ZhgRlhcDMy38kf5jrtzNG5FRKpRVndHGrE1/wQmirA7pINmxY0UdtJZbppFvixDURmP0411Rkwe76oqjSC5IqTeAvl8MvTt4rA86tL2JwJCur3n4gNgdKrBQ2OfrAOXCYlBciz9VedifY9yTz9ZxCUgWrYCi/KuRfyKwOfE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 11:50=E2=80=AFPM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Suren
>
> On 2026/12/9 11:05, Suren Baghdasaryan wrote:
> > On Tue, Dec 8, 2026 at 6:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >>
> >> Thank you for your contribution! Sashiko AI review found 1 potential
> >> issue to consider:
> >> - [Medium] mm/show_mem: atomic_cmpxchg() drops RCU guard protecting
> >>   module strings
> >> --
> >>
> >> commit 9f7a82c5b0cf4ca92c1acd3974b75c755f0e60e3
> >> Author: Suren Baghdasaryan <surenb@google.com>
> >>
> >> mm/show_mem: avoid unsafe locking when reporting allocation profiling
> >>
> >> This commit replaces mem_alloc_profiling_spinlock in __show_mem() with=
 an
> >> atomic flag and skips trylocking alloc_tag_cttype->mod_lock in context=
s
> >> where unlocking the rwsem is unsafe.
> >>
> >>> diff --git a/mm/show_mem.c b/mm/show_mem.c
> >>> index b938cbcd774a1..503c94faa0c00 100644
> >>> --- a/mm/show_mem.c
> >>> +++ b/mm/show_mem.c
> >>> @@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodem=
ask_t *nodemask,
> >>>       printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned=
_pages));
> >>>  #endif
> >>>  #ifdef CONFIG_MEM_ALLOC_PROFILING
> >>> -     static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
> >>> +     /*
> >>> +      * Prevents concurrent reports from interleaving. Use an atomic=
 instead
> >>> +      * of a lock to keep it valid in any context, including hardirq=
, NMI,
> >>> +      * and on PREEMPT_RT.
> >>> +      */
> >>> +     static atomic_t mem_alloc_profiling_busy;
> >>>
> >>> -     if (spin_trylock(&mem_alloc_profiling_spinlock)) {
> >>> +     if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
> >>>               struct codetag_bytes tags[10];
> >>>               size_t i, nr;
> >>>
> >>> @@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodema=
sk_t *nodemask,
> >>>                                                 ct->lineno, ct->funct=
ion);
> >>>                       }
> >>>               }
> >>> -             spin_unlock(&mem_alloc_profiling_spinlock);
> >>> +             atomic_set_release(&mem_alloc_profiling_busy, 0);
> >>>       }
> >>>  #endif
> >>>  }
> >>
> >> [Severity: Medium]
> >> Can replacing spin_trylock() with atomic_cmpxchg() here cause a
> >> use-after-free of module codetag strings (ct->modname, ct->filename,
> >> ct->function)?
> >>
> >> Previously, spin_trylock() held an RCU read-side critical section acro=
ss
> >> alloc_tag_top_users() and the pr_notice() loop (disabling preemption o=
n
> >> non-RT and calling rcu_read_lock() on PREEMPT_RT), blocking free_modul=
e()'s
> >> synchronize_rcu() until printing finished.
> >>
> >> With atomic_cmpxchg(), a preemptible __show_mem() caller such as OOM
> >> dump_header() has no RCU read-side protection once alloc_tag_top_users=
()
> >> drops alloc_tag_cttype->mod_lock:
> >>
> >> CPU0 (OOM dump_header)            CPU1 (delete_module)
> >> __show_mem()
> >>   atomic_cmpxchg(..., 0, 1)
> >>   alloc_tag_top_users()
> >>     codetag_trylock_module_list()
> >>     ... collect module ct ...
> >>     codetag_unlock_module_list()
> >>                                   free_module(mod)
> >>                                     codetag_unload_module(mod)
> >>                                     synchronize_rcu()
> >>                                     free_mod_mem(mod)
> >>   pr_notice(..., ct->filename,
> >>             ct->modname,
> >>             ct->function)         <-- use-after-free
> >>
> >> Because those pointers reference string literals in the module's
> >> MOD_RODATA section, free_mod_mem() unmaps them even if the module had
> >> leaked allocations, causing a kernel paging fault when pr_notice() rea=
ds
> >> them.
> >
> > Huh, looks like the mem_alloc_profiling_spinlock was playing a hidden
> > synchronization role here... Let me think how to fix this in a better
> > way, so that synchronization is obvious and not hidden.
>
> Yes, I actually have a similar case here as well. Maybe we can combine th=
em
> and find an elegant solution?
> https://sashiko.dev/#/bug/linux-69756363-bd2b-478b-b5b3-fd6eef91a578

Yes, I'll refactor alloc_tag_top_users() to be run under
alloc_tag_cttype->mod_lock. That would be the cleanest way I think.
Will post it today evening.

>
> Thanks
> Best Regards
> Hao
>
> >
> >>
> >> --
> >> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209020219=
.509452-1-surenb@google.com?part=3D3

