Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06FC5606A689
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RnybSvcZ
Received: by kanga.kvack.org (Postfix)
	id 0532E6B05B2; Fri,  4 Dec 2026 13:44:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0043B6B05C7; Fri,  4 Dec 2026 13:44:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E35906B05C8; Fri,  4 Dec 2026 13:44:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C3C236B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:44:41 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C6643C057B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:44:40 +0000 (UTC)
X-FDA: 85507176720.08.74E5B39
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	by imf19.hostedemail.com (Postfix) with ESMTP id CC4F91A0012
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:44:38 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RnybSvcZ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of surenb@google.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796409878;
	b=NWazEyD/DdSicc4p0BbjvCVUopFeuYedjfEfw4UKDPUQa2DmIuRk+e2+2tN4uYXELymaAa
	ihO/Wwh/8kIgiSYT+U/gFL7gyqzD6xdhy05doAx23sd65v6MBUEyyMm8GvpktEt20q7Rir
	IuHdu6Xb9bP1jW2yGiOVU4AiEcABGUU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796409878;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vEzUFMWWa5cdJvwZY7/uDApCnMlXoC2ND1xJJ+/hx3U=;
	b=1gwGGYfRKsZ5e06aIdyDQvisrp7H6w9ZgXp91or1CoBMdv483+z4Fc1fQa1VpMj/gvggWi
	Bo0q6PLe4238ss83FBsG6jRdveO2redjqj20MUXnBeAGoHbsodYGBR1vZ9kn7AsDjdx6E4
	wXENmabUE6/EWysR4wGQy+KSgSh2qPU=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RnybSvcZ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of surenb@google.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55df91cf1e0so19911cf.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 10:44:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409878; cv=none;
        d=google.com; s=arc-20260327;
        b=gmoo+orJ8l7x5Cile/7Ovpl4KOBDGbv/uGgqbJLTnPMFKlw3pKNn+JiRu1dE32/8t1
         jwIzoN6ilcTk8rtvhlxUuvI0gPgWt3Vm4SGY/FFZoseQokpYkSDx0c7aN0AFCPVAQuA0
         H5SB1iJsmLB1sPBDPj7h/kZQ+03JLilFjoK48f7/02RHO7tAKHRmvK9EWkixNHOAhnqa
         t5NHKJGCeZMao7jREJVK3UKlJbEP7LnvTA/htnvSnIXH2TYXK+jGm3i0nyZR0EgaLGlG
         j44cLUWXBMf5G4VG3UbJp/rTSLfsijXtCEwQwJ917nc9agyBaMPzaA5AWpwSMJDahnWh
         2W+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vEzUFMWWa5cdJvwZY7/uDApCnMlXoC2ND1xJJ+/hx3U=;
        fh=B5QdiN0aaheFbaEjHNs+g2XqbsSHLt1YwnSyp/XPF20=;
        b=UffSdj9NG4qzHVp/wkAtMGgyV6nryjBURkazFol2qrrdCVSxQQzgcb8qDAPiI9R7j3
         P2EEAK16lIpL1rgSmcCNBg2poE6iUlF+OGx2k2sSFsFjxeO7MRK5lV4s562NMT8civQJ
         70N+DczC1SaHsssaAHo24eq5hlgg+x8yK/GUHw4ZNEfDu6l6z7WaKjshfq3ge/gjdCKg
         bYr9fjCNTg8+e+QaZppBB5hs95viRUDncfMG26swx4K2A6WCOyiYRPi7fqLhZWiol8g0
         MdR+KDU63j1PzgQoc+3H9yESvdM5BHuWBCFBhqfo+MZLmqJ7uo/ZcZa2vhbGhvwfKIHs
         e/Mw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796409878; x=1797014678; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vEzUFMWWa5cdJvwZY7/uDApCnMlXoC2ND1xJJ+/hx3U=;
        b=RnybSvcZBN32HTFgKJCLm5njrGlmtiLQuA5YHGD1eGSHeGFeBXa2SqK+cFvTCpsWRW
         n4lLpcpcRo4jhqKm8RHPc2wgicLNRDTtywevTuLLrXaJ0OlxQlQN4XhxLvgYoEhkAVzH
         WPJ8sPFMSc6ukxStFuo7F8zayHHIuH+Xm6M9aDJC9B1zP/AfyE7lMA50WijFxEcA5gG1
         IfM3wm8yJ7RD1mbHYyJDfReBhVUefvaNc71z8H3LOmnYzs8sw2epA/d6c5SBkiMOXRoc
         LpOoluUKFCD22eF64DP+6dvmJJBFVewU0k/fnGH85b+ObRR6Q+YQToNsJq3GjEr1YMAF
         Fp6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409878; x=1797014678;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vEzUFMWWa5cdJvwZY7/uDApCnMlXoC2ND1xJJ+/hx3U=;
        b=fANJsSPoQm+wq2xA4zQE34Icjb7eg5seflk5406rHItTXhQMd45qw6PJwpKweS81bX
         3f8KQLi8r+GvCQvGUB+3NxDkTnM9wZDSHDTEYEgkzY94EUzni4WOkoU7Qo+9qo9ySyot
         Ky2RFypPwX0OYDBTgTrRKJFsSZf5ALkW5JNe7ipQr2+nicRazzeT2kW+6YSGfckb0j6i
         jXy7sRiVNId6Y3wtWGV8J14f4NrZV70GeKL446s3Kv+cirpaL2AiGr0gwGzthEgqQ4pN
         frjNPYC284JCPQyjVBY38Loi7x4seC9mCmqHHAU3uj9Z34ulAAtwBGn1dq7x94AWGC2A
         yhzg==
X-Forwarded-Encrypted: i=1; AL+hErG6Np0qTGSgBv9oFZPcF8FdFTk70MWidEHMxzI/xQYATIWMDom9fOW8z34Us20H4raBnzX4f6xy+g==@kvack.org
X-Gm-Message-State: APuU4Z/8YlRS/l7nZfvH8ItaNJLvgeDpr4F+dEww2S0q7ycAFktc8+Kb
	YcswxnjJMwSI1mCeWM057LvRWaPrL7nY04VQKhUlrKj/Ogc++gbwoRHVKwK6XBe3ktf6zK2xOSu
	lR99ilF38GnbFJC5/Fp8ifzzpmvGr9shUxZG3+n3w
X-Gm-Gg: AZFdTZc7HWvcdgLvowuPDNfElfIu5OWlFyJq2VIUPQ+yxdoq16Kz6aQ4iLVAs5zHR0r
	HFlGJ73GIa+L8C21uVop45iEchofeErgles0lwedA+x0tR6IC2Lv/nr7G56Xc/iyk/6YobrM2hZ
	WkHu0y440BJj/BFuO9Pqi/P7MzsFWlvRdrP6z7b5mWwNanujOBO94Mc9XRqAxNx/aghT4wE0am6
	rft+TeeCs9AMrpcc9U/BQgqwDin4UU9oTYR9ApsESf3rO6ElR4F88GG3ty3nCZV3Rkt61jnuUkN
	b9qusKzifbccFOvqtclsRRzAGbOJW32XfFD//zXhZd1PhzUmmlnHm1UFxKDxckeiQDI2xX4Omdo
	Ko5T+eK8EjGiDhNrmAK0Yw3qRRWJM4d+HDxnZAvIxANC53HafJUHsgELUC8086+8UJXngJJQ=
X-Received: by 2002:a05:622a:5149:b0:55c:1ea6:e5e7 with SMTP id
 d75a77b69052e-55e47d64fbamr679001cf.13.1796409877134; Fri, 04 Dec 2026
 10:44:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204015630.4095988-1-surenb@google.com> <20261204015630.4095988-4-surenb@google.com>
 <mvkhkf55gdfdd2bqml36h5meyoetwtizpheog7efpsdir2ye4w@3uq6hbydvfwe>
In-Reply-To: <mvkhkf55gdfdd2bqml36h5meyoetwtizpheog7efpsdir2ye4w@3uq6hbydvfwe>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 4 Dec 2026 10:44:26 -0800
X-Gm-Features: Aa3M54ovFtRfoAvuNRUHLPBnGix_J1sAtmQs8sXq9cnX5PyYtQtQ-HahKyBL66U
Message-ID: <CAJuCfpF63+Ns4kQr-DHAvmHckjsmwGcyYLBeRLnoqeb159ufXg@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
To: "Liam R. Howlett" <liam@infradead.org>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	vbabka@kernel.org, hannes@cmpxchg.org, brendan.jackman@linux.dev, 
	ziy@nvidia.com, bigeasy@linutronix.de, clrkwllms@kernel.org, 
	rostedt@goodmis.org, pasha.tatashin@soleen.com, pyyjason@gmail.com, 
	usamaarif642@gmail.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ukie9y948u147itmewqpy83yfjiy8zen
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: CC4F91A0012
X-HE-Tag: 1796409878-325220
X-HE-Meta: U2FsdGVkX1/ZvwRxTCN5SKqCtFplXr5+1APVHqpzkhVdGn8BNFbsY/+zKTo+7hOh4AwddKfG+IAJ6t7AwUWeIztU3aUcb8KR6748TJojOmpoDuAeqgefH5EP4E3Y74LCB2kaI8/5Cgzz6vhhSwTlQlbHJQ5eZGbFsmaHBp97rRRhTH9jQgXKiHl2m+W0zMzzPedpi8gzMBbpB90PJ0U3b/bkUAp6Ci3Aio6VODAsKRzohmaKJs/CfNeputnNzvUwmVGNM51Wmrwcc61rLw1ayIxMddqUZleG/nEzG+WiymDQvwf9cNfeOnPF9njaZ8t14DUNjZJLcYoY9E7WlAfuU4D2aCD024ItNnj7mFi97zCCzjY62hZui/GhJPali7rEPkLy5ia7eHstalreoKgIUTMmO9y2ydbVS45ZfuxrrPdGLWUv4EFF4iAj2sfdY/EfXEtOhhASZ2W8B/AKyxwaqB3QWAYEllsah8bjGzeNgpdb4A28V8BKrveoCnxVLf3OgoDbE078b3wEhQ7v2oInvKkCb9NpxAtnQ4r4wgG0G5MoBSWGbkozUOsOsVovt75P6GmDK+f0+9I4/g848OM8DKMS9W8W6doE/OT+/8PWx2+K40gDiRGx4cnoApRw9o3AFTfRuEX2YeD0X9UTaA8WXrhiMEJcgOnmdpCyfrERhSl80Lwdv+RE5HCewccmCCQMC3VKk+6u3wN8+JqV1fkDcG6Ogn4DgxwFn6KfG9tTPbPmKGVHKbOMp410UB9dGVuQorpck7dZio9XgjK9bOR3N7WOChzxq0vVhUli1l89C9gHgDhAsf2CjSTJ4eUiLQwctLib8LKDCcsP856qE71VLVVSZjzBwSlnUliv17PXqR97fFMB8PSglPK7LOg4eKAEvtXQLebYMcvO3UoLusGwV2QOriHS6QU2aeYZ4UKkT+A9LLkoZ37Pjzhd8GnmQ5FjaYZYyhXLFsZk1Qe6mGX
 vrUALIuJ
 BTYKmWWlcBbOUIMah69MVyc+Ps7L11vcGUMftGaMcoktd58RdqjvSGblNUo1luibKujX1J1vXb8DvQ5pO0854WtvE7jVjHhJPNhMhBrNq7K+kWRmBSInQbvsicG1AY2iTRxSbAda9LRZbiYSkrDsXWPrbegUkHIpWOiOnYj6RBH8lTADfUg6JcfZlB53ySnQvIlwastHKLEQp8C/NM4JdJI0E7sms6gNMdEU1THn8P2C3QUZTVGEZHHWIW4z5U5j3f6T7k9ysjuh3c+tcGK59j3ybajzh4YEeC5j50f081hvl6WsmXop13YtC3XR1li56G7WUEapreAhbkgepKFVB53EbHtg8ft6Pn9FTocG02stTpAbJLV2jUV4AiANSYUHZLn1FPluRL7lhChirP0fXwV/fiYgRII6ST1A56vkdMPh+XoXctzpDJP5ARJDj8efEeW3eYqlu8nAEg+QVvzvFif5gHz1dRZEAnlWpnY/8A/acwH/a0wNpCYDjl5VG8uwDcdq8R2qn3pj0AFJ+4714cnHTuM1W14wE530lk3OIdSItuVvsO+yomqzqqpguJFzPteGf9fwBi5UnRo4dyF++92FdyynmhToYPxhuGhq43hXxJr0PbxF0le4bi/7M3vb699GowGPc+RAxnIZboYTFnjSEdQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 6:48=E2=80=AFPM Liam R. Howlett <liam@infradead.org>=
 wrote:
>
> On 26/12/03 05:56PM, Suren Baghdasaryan wrote:
> > With CONFIG_MEM_ALLOC_PROFILING=3Dy, __show_mem() reports the top memor=
y
> > allocation tags. __show_mem() can be reached from any context, includin=
g
> > hardirq, NMI and panic, and the locking used for the report is not safe
> > in all of them:
> >
> > 1. __show_mem() takes mem_alloc_profiling_spinlock with spin_trylock().
> >    On PREEMPT_RT spinlock_t is based on rtmutex and must not be acquire=
d,
> >    even with a trylock, from hardirq or NMI context.
> >
> > 2. alloc_tag_top_users() takes alloc_tag_cttype->mod_lock with
> >    down_read_trylock() and drops it with up_read(). The trylock never
> >    blocks, but if a writer (module load/unload) queues up in the
> >    meantime, up_read() has to take the rwsem's wait_lock and wake the
> >    writer, which takes scheduler locks. From NMI this can deadlock if
> >    the NMI interrupted a holder of one of those locks, and during panic
> >    such a holder might have been stopped on another CPU. On PREEMPT_RT,
> >    __rwbase_read_unlock() additionally uses raw_spin_lock_irq() and
> >    raw_spin_unlock_irq(), enabling interrupts for a caller which had
> >    them disabled.
> >
> > Replace mem_alloc_profiling_spinlock with an atomic flag, which is safe
> > in every context.
> >
> > Skip the report instead of trylocking the alloc_tag_cttype->mod_lock
> > when dropping the lock would not be safe: in NMI, during panic, and on
> > PREEMPT_RT in hardirq context or with interrupts disabled.
> >
> > As a result the "Memory allocations" section is no longer printed by
> > __show_mem() calls made from those contexts. Reports printed on OOM are
> > not affected, including with panic_on_oom, since dump_header() runs
> > before panic().
> >
> > Fixes: 8147bc15b409 ("mm/show_mem: add trylock while printing alloc inf=
o")
> > Fixes: 1438d349d16b ("lib: add memory allocations report in show_mem()"=
)
>
> This probably needs to be split, if not now then when it's applied to
> 6.12.

I don't want to split them because each individual patch would fix
only part of the problem, so they would be dependent on each other.
For 6.12 and earlier versions I can prepare backports which have only
the relevant parts.
Which reminds me that I missed CC'ing stable@. Will add that in the
next version. Thanks!

>
> > Closes: https://sashiko.dev/#/bug/linux-852c758c-0935-4ef7-b76a-6a9c8cd=
55b2a
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
> >  mm/alloc_tag.c | 30 +++++++++++++++++++++++++++++-
> >  mm/show_mem.c  | 11 ++++++++---
> >  2 files changed, 37 insertions(+), 4 deletions(-)
> >
> > diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
> > index 7c12053445fe..b04c987f15c4 100644
> > --- a/mm/alloc_tag.c
> > +++ b/mm/alloc_tag.c
> > @@ -6,6 +6,8 @@
> >  #include <linux/kallsyms.h>
> >  #include <linux/module.h>
> >  #include <linux/mutex.h>
> > +#include <linux/panic.h>
> > +#include <linux/preempt.h>
> >  #include <linux/compat.h>
> >  #include <linux/page_ext.h>
> >  #include <linux/pgalloc_tag.h>
> > @@ -610,6 +612,31 @@ void alloc_tag_trace_mem_free(const void *ptr, str=
uct alloc_tag *tag,
> >  }
> >  EXPORT_SYMBOL(alloc_tag_trace_mem_free);
> >
> > +/*
> > + * Trylocking the module list never blocks, but unlocking it can: if a=
 writer
> > + * queued up after a successful trylock, up_read() has to take the rws=
em's
> > + * wait_lock to wake the writer.
> > + */
> > +static bool alloc_tag_can_trylock_module_list(void)
> > +{
> > +     /*
> > +      * Not safe from NMI (might have interrupted the lock holder).
> > +      * Not safe during panic (the lock holder might have been stopped
> > +      * on another CPU).
> > +      */
> > +     if (in_nmi() || panic_in_progress())
> > +             return false;
> > +
> > +     /*
> > +      * On PREEMPT_RT the unlock slow path uses raw_spin_lock_irq() an=
d
> > +      * raw_spin_unlock_irq() which would enable interrupts unconditio=
nally.
> > +      */
> > +     if (IS_ENABLED(CONFIG_PREEMPT_RT) && (in_hardirq() || irqs_disabl=
ed()))
> > +             return false;
> > +
> > +     return true;
> > +}
> > +
> >  size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, b=
ool can_sleep)
> >  {
> >       struct codetag_iterator iter;
> > @@ -622,7 +649,8 @@ size_t alloc_tag_top_users(struct codetag_bytes *ta=
gs, size_t count, bool can_sl
> >
> >       if (can_sleep)
> >               codetag_lock_module_list(alloc_tag_cttype);
> > -     else if (!codetag_trylock_module_list(alloc_tag_cttype))
> > +     else if (!alloc_tag_can_trylock_module_list() ||
> > +              !codetag_trylock_module_list(alloc_tag_cttype))
> >               return 0;
> >
> >       iter =3D codetag_get_ct_iter(alloc_tag_cttype);
> > diff --git a/mm/show_mem.c b/mm/show_mem.c
> > index b938cbcd774a..1c369c539665 100644
> > --- a/mm/show_mem.c
> > +++ b/mm/show_mem.c
> > @@ -433,9 +433,14 @@ void __show_mem(unsigned int filter, const nodemas=
k_t *nodemask,
> >       printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_p=
ages));
> >  #endif
> >  #ifdef CONFIG_MEM_ALLOC_PROFILING
> > -     static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
> > +     /*
> > +      * Prevents concurrent reports from interleaving. Use an atomic i=
nstead
> > +      * of a lock to keep it valid in any context, including hardirq, =
NMI,
> > +      * and on PREEMPT_RT.
> > +      */
> > +     static atomic_t mem_alloc_profiling_busy;
> >
> > -     if (spin_trylock(&mem_alloc_profiling_spinlock)) {
> > +     if (!atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1)) {
> >               struct codetag_bytes tags[10];
> >               size_t i, nr;
> >
> > @@ -462,7 +467,7 @@ void __show_mem(unsigned int filter, const nodemask=
_t *nodemask,
> >                                                 ct->lineno, ct->functio=
n);
> >                       }
> >               }
> > -             spin_unlock(&mem_alloc_profiling_spinlock);
> > +             atomic_set(&mem_alloc_profiling_busy, 0);
>
> atomic_set_release(), I think?

Ack. Will fix in the next revision.
Thanks!

>
> >       }
> >  #endif
> >  }
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >

