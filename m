Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC61A606A334
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F7+SykDV
Received: by kanga.kvack.org (Postfix)
	id 050C26B05B9; Mon, 14 Dec 2026 11:38:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F08546B05BA; Mon, 14 Dec 2026 11:38:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA8EB6B05BB; Mon, 14 Dec 2026 11:38:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A8F286B05B9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:38:49 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 36D47140E3D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:38:49 +0000 (UTC)
X-FDA: 85543147578.13.38C133B
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	by imf25.hostedemail.com (Postfix) with ESMTP id 391CDA000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:38:47 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=F7+SykDV;
	spf=pass (imf25.hostedemail.com: domain of surenb@google.com designates 209.85.160.175 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797266327;
	b=MhGaw0q89CkrxOqq/QvDrjg28LLgNkT5Zsu9yK7VbUTZFm+zTy/N1VWnthopOlXSH86hIR
	61RFCjjninnOiBZoqgzuY+kehJkDlJslJwnsK8Zb+ji9gIxt1h8QCIZpZE2jwRPyDhWCbR
	gOwf85XAj6y0GQygizYjLt0wCt89b1E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266327;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4BZXr4LTqbgmHCNwNzNcV/s0Yxcrkl0z/+WaNvM6A9I=;
	b=yV4i4jbMkFZ0267fT0rSLbJfUmiUK1CIbK33IL5E/jMAO44bTJLPQ6uG2Iexa/UIjdnKsC
	VTVsOoIZRs66qm6GrJjT2N3eTJwhidAjVl1s83hOQOiVViWPMF7EgYg+esA8tUT3ZHBgkf
	jDaSzhIyHZHEq20e0FMtlY/Ay1RVNRs=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=F7+SykDV;
	spf=pass (imf25.hostedemail.com: domain of surenb@google.com designates 209.85.160.175 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-54492d8a988so20391cf.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:38:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266326; cv=none;
        d=google.com; s=arc-20260327;
        b=EWnoDeeMKJ49JapWAvZ/vtEYqYH8IjkTHobA0wyolWBfVVckrTKa+3zcfwcp3OPcoj
         ZkcSu/+zXWApbwe9Q+KjKUJh7Znvw76bKt+vKGtmia5KZqQwmaUtA/ZnPH3HdWUrcpqB
         7SRnAC6aLvS9Mfhql+V15K9f8vbopF/79E2QyGBAiYVs3y+cPvOgGJaTFdMRnHqB49JB
         3r2wkQQfU4xYNotsAublEprcBFUfeP/zn1iUNopbeDOgttWDK9UFqV/xn6ggY5jGsMfR
         uwD6kmJ3ohNuJofsGTS/+DEOiGtKGpfDKmG/3ViAN9hRmcQymoyVmJvRDMMtqJYsZ3aJ
         Q67w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4BZXr4LTqbgmHCNwNzNcV/s0Yxcrkl0z/+WaNvM6A9I=;
        fh=UNbTG/lG1pRk5qyhTbqfANa/K4epRNDkHlMByaqx/sY=;
        b=rv1bZPmH5nLd1SC4D4AZCMRTvRV2SOfSOBsT3WyjbY9V8gSzmojJHBBJC9c0bqkmet
         yjE96HJnrR/P30DMgeHsVAJ8BhL7XFah1e7C3PzwWtImzFZq7J+Eh9d40fXsoRRYGGUx
         JLRFfB28GfXK0VYoXotPVboSd4g7ZmhA4A0hur/l4qidTxzGmsA3g7n4tw0p6C/ZOv3K
         KxdsXrY/42bj+W/SAyQNpXi8IApJNoAMTSOzp1RfvEdSp4uV84nyiZDy0tSXTH8fDvXW
         bHOkNnBhTlQAQ+/zEIYbYtvPRtkOCO8iRIOuyhIjFCnQx8MiQqK4ykX7uYL/4Uqu5Mm7
         d6tw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797266326; x=1797871126; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4BZXr4LTqbgmHCNwNzNcV/s0Yxcrkl0z/+WaNvM6A9I=;
        b=F7+SykDVycZD32J5KYWjhQzsD0p6PSXwyWM1zRy4+J01RUQjbmTvK/sxyDpnDXbcn5
         X3sNpweLfDx5DwIESfOr4VaPlFLYeS5V9b4eASXCiXXQSLbH2i4504n3VWKjyENK3bfl
         T6VC2iTdyEJFsIl5ikHmD9V0P7Ymdu7+6hwJ34T4PaLowUamS+Jy17MD3oSLfWhrhafy
         QS453kJsvoNJepdwEJyElC9OX3QuHdUkdWt/m8t/W44NX1E+KpgIQdj5yszfE1kDUFwB
         qQwgflunK9ECM++bB0sIId76noN5LP2GEqDoKP2lCZ8NfT9EoByIlSwkWndX1hzgZB7E
         n3ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266326; x=1797871126;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4BZXr4LTqbgmHCNwNzNcV/s0Yxcrkl0z/+WaNvM6A9I=;
        b=wg5srVv9K584jjmeoG8YNfWW/vzW9m6hIM4hHFdVu6KMcl2z/Ty/hdxh/4ThojP1cU
         2eaw/xkcjEABodcFvtULGI1cCp8QY/8NrrIymMAVwoHxffRax8+AAoLMj3Lu3MfZtQ7/
         X2eAK/bnog+SeECrUt9t54Jwr+roijDrXrGP5dUpqBojb+Y9MocfWULQzo/Kvlq22Nc8
         /UliE1nQAkBY5k4WthjKZdwKe/dh9E4Ff5CPiJ3+WcNSHEvnPNdsP8ZUr1VmoYeALj0X
         pBqISa3HmXqbSfCgiLSRJnl2NEv89iHS4dRYJ7CmGyu5jDKtaAYM5SHe2Zx1pYX42vVS
         3V6A==
X-Forwarded-Encrypted: i=1; AL+hErGGM2NLdI18ilvULYjioywbxhz6K6eTTkV2IGgtZ8Gtkn99cJ7E0AnpSlKqoZ8NvOeF5ASUbDlDKg==@kvack.org
X-Gm-Message-State: APuU4Z8HvnlhRlbi8O+U7bBiVa6RbvIXMKSnCckU/ZhzUyxmMsbnxuup
	1XcbpU6yOm9X7IExyjf2Nzp9BcwnAd6nVlfg3DVEoTtoQ3aiGBFBFXtBdEW90LcxPW8P0frd6FM
	nqSgeFg2p143CL9k+MX+S/HuKiiv9JdqW8Mhmojul
X-Gm-Gg: AZFdTZenbruH7JCwSs9Crubi/wOGlmuRZyS7lOJVXVaeXu8W2AXW4dadXXQGrLyUed5
	q9iX2LaPIjJBxyrfZ8FIEJazkIlBa5OZy+DiBK8m2Uy9qe+9WS6pZU0aMPmQ2KK5Gq/JmXygN4y
	uw3qhOSTzw3XCFQWAzXP5CAn02XV8FjAliq8SzaPB+N7DsvC9hQHfMl/DLlX20fvyNPAI+oVh6t
	TzgLcmRkpZ9PS0wBq3d07NL6eC0BZLKKO8oan6dDWDbozaCy6Ylp1/hDLhv1r+pHbnltLNXtrMy
	EjBEJYs5SeWwlhk7vfwsy3v4RzABtRzFk7qZplijKn8vWDJ05eXbLYx3wFGTzoi6MjnfLLqMA0x
	jOtBXkyXNfLCaNz2SKMv5wPjhVCB5KvxAMmnh4zvpA743+aU20XI77Y8rfyBbqaczKqgAFzDGNR
	eGdnv8SrO/Db549eS2bamtViwABs8SEH+awbKnPg==
X-Received: by 2002:ac8:6f1b:0:b0:560:21c1:cbce with SMTP id
 d75a77b69052e-5602cdd7d23mr552371cf.13.1797266325435; Mon, 14 Dec 2026
 08:38:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com> <20261214022125.150073-4-surenb@google.com>
 <ax_k8ttX9QFZuWpX@gremlin>
In-Reply-To: <ax_k8ttX9QFZuWpX@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Mon, 14 Dec 2026 08:38:30 -0800
X-Gm-Features: Aa3M54r4Kos0URt3br7Aj6PVj7rvstk1RjyP-PwUxzMRPV2ikdK-G2UpELp0GUI
Message-ID: <CAJuCfpECm3Za5_YcONw_5zfQMa8HY6YMoAOftw1Pxcz5dWdAEw@mail.gmail.com>
Subject: Re: [PATCH 3/4] mm/vma: add trylock_next_vma() for iterating without mmap_lock
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	rppt@kernel.org, mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 391CDA000F
X-Stat-Signature: oe6bjwa7dx471n8g7x7jc16s85r4ejto
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797266327-851149
X-HE-Meta: U2FsdGVkX19D9Y4DZIkzx+fhV2lh+dglYeuTGi24y1FmI2UX3/9r/+5/l1jvP90+q3Ge6zeWQy6eRpdHC/kPLJH+s1TH8cpyDXKsI+b/yCuFxC41nxCx9yDGOHTa3jC8CvTz3NWzCyHcUqV6vj1RuoEfOTVTYot+sJezKDPJ7jbm4Zd68niu+s649B3wMvg7OikI0feyDxQrFiGWR8sYyktLlB1IXwSFVenVeqLPrslkkClgiYK/3+h6tvMJWryFvTu4vJyRbKCjQAgeODAbLn5NIXVEkq3XeqYgTH0NEsssw6dOmZBq/uQKcsdpElFlESwT8/jhGvAJ3ejlfGRqnx9XDV0vCXMcFs6aKC2TMVucYMXV6br3X265W3A1nh5aPL3ehzVSMtz4mkP4i43Iih7aJeu6BDdlAB5MD2z6xqNdU5qWvWlONhtDUoZDLoGEgHvU2YF+CcXB6mFyavdtJohBxGkMof5Ac94XQf1fzdfEI0K6Vlzo3TzSLu95NAcM7OLA4CmZ4IwZ0rj6jh64A11X9OQGVaiivylGY7nmtSYJjmCRPBtsDXi6xmoQ7/njmeyxryHeHRhLkZr8XWWk7aQdoltPl1HKrF8wE2v49luYWPRChmJgPctwEi+LnelpU9wOoYePPen8Vl+mtEqa9PrwVNtxkAdzRLoY6CDb8ziWH9Cy0hfViP1TUda/GOGTyjpZDJiOQNxv6bv2stXBsmTyJfKDqt8Tr1N2gXRu8bFeKgOhIVS0C1vVAR+XeeEzPqbo5OaY2d83wdTC1E428GKxDYbSHCz4mYqSroBaVNWlC4aYumo4rXt5sjrWA5U2vRFZX0MEi7M5/DP4mDgEFiyvqtHO/7DdvASJXY2OJLgAVrFSYw126/USAXgKivVnTWkvd22KmQ4ajsJMvyWuUKUVcnnNQ+zZ/pG9DAi+bzR1q8ZyS5KKMSSEiZOcWrckXSyZLeBJ4boZdiWxA6S
 m0DeMyXR
 GzAS4zQwdj9bwowEFj69AIpU3Hw8nSXzzQPDInWYu10wkZTCuJaGy6AoVHvseq6dW/M3+r3eD0DhTLNhIRWlmd6OwI1P3gPYtCzMq0l3tnVCfJLEdK2Bsu2OdNA8OyrhAMQxWNroIgSAMehtZoqGaXpv3GbyNg15ArhtSj1PL5L7KKewiBs+UfDwrWBnmDA4NBjpcVKQ0/o7+Bs5BdrWfZxi8s3D5IoYDXNKRQTtQJB/9+QKwm6YrIuSYqLB8LFcbpSSfvyoIPCbOhXo5FHas+Ys1RFmGNcktzXjHmyMzz53iF0B4WRKNfkvX97sdadRJlBmThyYikco/tnfceQU214mJA9h95BUrVxv//P2yxv8wIxSFxaIv7VBCYho5vOcvQR5fj1o77P57w9icbg+7WDVW/uABRLrqDu9/6wMl/OvdSVuYv+UViC6yWGyaR264D7J3u/kISGLnlcWlKi6FcaUWJH2Apa5mE4bIjKIFEvIYhBwR/u2A4tbmFJFIz3tKnpn/ce3/tbqcvZ3N2JaBDMKScZW8HYOCoKrLj0qucV6KSxMvuFzwyixhWA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 4:55=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Sun, Dec 13, 2026 at 06:21:24PM -0800, Suren Baghdasaryan wrote:
> > The BPF task_vma iterator cannot use lock_next_vma() because it can
> > be called from contexts which must not sleep and which might have
> > interrupted a holder of the mmap lock, so it cannot fall back to that
> > lock.
> >
> > bpf_iter_task_vma_find_next() therefore reimplements the lookup without
> > the fallback, by walking the VMA tree under RCU, remembering the bounds=
 of
> > the VMA it found and then looking it up again by address with
> > lock_vma_under_rcu(). It reads vm_start and vm_end of a VMA it does not
> > hold a lock on, has to step by PAGE_SIZE when those turn out to be stal=
e,
> > and has none of the checks lock_next_vma() performs to avoid missing
> > VMAs when the address space is modified concurrently.
> >
> > Provide trylock_next_vma(), which is lock_next_vma() without
> > the fallback. It never drops the RCU read lock. Where lock_next_vma()
> > would take the mmap lock it returns an error instead:
> > - -EBUSY or -EOVERFLOW if the next VMA could not be locked, with the
> >   iterator left at that VMA so that the caller can skip it using the
> >   new vma_rcu_iter_last_end();
> > - -EAGAIN if the VMA tree changed during the lookup and it should be
> >   repeated.
> >
> > lock_next_vma() is now a wrapper around it which adds the mmap lock
> > fallback. In lock_next_vma() the vma_end_read() (vma_refcount_put())
> > is now called before the RCU read lock is dropped when falling back,
> > rather than after. This is safe, vma_start_read() does the same
> > (calls vma_refcount_put()) on its own error paths.
> >
> > Convert the BPF task_vma iterator. It keeps its policy of skipping VMAs
> > it cannot lock, but now takes the end of the skipped VMA from the VMA
> > tree instead of from the unlocked VMA, and retries the lookup instead o=
f
> > returning a VMA when one might have been missed.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
> >  include/linux/mmap_lock.h | 12 ++++++++
> >  kernel/bpf/task_iter.c    | 55 ++++++++++++++-------------------
> >  mm/mmap_lock.c            | 65 +++++++++++++++++++++++++++++++--------
> >  3 files changed, 87 insertions(+), 45 deletions(-)
> >
> > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > index e42f391a8ab7..cd5cf930c457 100644
> > --- a/include/linux/mmap_lock.h
> > +++ b/include/linux/mmap_lock.h
> > @@ -549,6 +549,18 @@ static inline void vma_rcu_iter_init(struct vma_rc=
u_iter *rvmi,
> >   */
> >  struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> >                                    unsigned long from_addr);
> > +struct vm_area_struct *trylock_next_vma(struct vma_rcu_iter *rvmi,
> > +                                     unsigned long from_addr);
> > +
> > +/*
> > + * The end of the range occupied by the VMA the iterator looked at las=
t. Meant
> > + * for skipping a VMA which trylock_next_vma() could not lock.
> > + */
>
> Should be a kdoc if we're exposing this as part of the API.

Ack.

>
> > +static inline unsigned long
> > +vma_rcu_iter_last_end(const struct vma_rcu_iter *rvmi)
> > +{
> > +     return rvmi->vmi->mas.last + 1;
> > +}
> >
> >  static inline void vma_assert_can_modify(struct vm_area_struct *vma)
> >  {
> > diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
> > index 2ee7b3b3c10b..202c715b7a2a 100644
> > --- a/kernel/bpf/task_iter.c
> > +++ b/kernel/bpf/task_iter.c
> > @@ -944,48 +944,39 @@ __bpf_kfunc int bpf_iter_task_vma_new(struct bpf_=
iter_task_vma *it,
> >  /*
> >   * Find and lock the next VMA at or after data->next_addr.
> >   *
> > - * lock_vma_under_rcu() is a point lookup (mas_walk): it finds the VMA
> > - * containing a given address but cannot iterate. An RCU-protected
> > - * maple tree walk with vma_next() (mas_find) is needed first to locat=
e
> > - * the next VMA's vm_start across any gap.
> > + * This can be called from contexts which cannot sleep and which might=
 have
> > + * interrupted a holder of the mmap lock, so lock_next_vma() with its
> > + * mmap lock fallback is not an option. Use trylock_next_vma() and dea=
l
> > + * with its failures here instead:
>
> I think we don't need to talk about what function was considered and reje=
cted,
> that made more sense when BPF rolled its own, but now they'll be using an=
 API we
> provide I don't think it's really necessary.

Ack.

>
> >   *
> > - * Between the RCU walk and the lock, the VMA may be removed, shrunk,
> > - * or write-locked. On failure, advance past it using vm_end from the
> > - * RCU walk. SLAB_TYPESAFE_BY_RCU can make vm_end stale, so fall back
> > - * to PAGE_SIZE advancement to guarantee forward progress.
> > + * - If the address space changed under the lookup (-EAGAIN), look aga=
in. This
> > + *   only repeats for as long as VMAs in the range keep changing.
> > + *
> > + * - If the VMA cannot be locked because it is write-locked or has too=
 many
> > + *   readers, we cannot wait for it, so skip it. The end of the VMA is=
 taken
> > + *   from the VMA tree rather than from the VMA itself, which is not s=
table
> > + *   without the lock, and is always above next_addr, so this is guara=
nteed to
> > + *   make forward progress.
>
> Good to make that explicit!
>
> >   */
> >  static struct vm_area_struct *
> >  bpf_iter_task_vma_find_next(struct bpf_iter_task_vma_kern_data *data)
> >  {
> >       struct vm_area_struct *vma;
> > +     struct vma_rcu_iter rvmi;
> >       struct vma_iterator vmi;
> > -     unsigned long start, end;
> >
> > -retry:
> > +repeat:
>
> Nit, but this feels like an unnecessary rename?

Oh, missed this after refactoring the code several times. Will remove.

>
> >       rcu_read_lock();
> > -     vma_iter_init(&vmi, data->mm, data->next_addr);
> > -     vma =3D vma_next(&vmi);
> > -     if (!vma) {
> > -             rcu_read_unlock();
> > -             return NULL;
> > -     }
> > -     start =3D vma->vm_start;
> > -     end =3D vma->vm_end;
> > +     vma_rcu_iter_init(&rvmi, data->mm, &vmi, data->next_addr);
> > +     vma =3D trylock_next_vma(&rvmi, data->next_addr);
> >       rcu_read_unlock();
> >
> > -     vma =3D lock_vma_under_rcu(data->mm, start);
> > -     if (!vma) {
> > -             if (end <=3D data->next_addr)
> > -                     data->next_addr +=3D PAGE_SIZE;
> > -             else
> > -                     data->next_addr =3D end;
> > -             goto retry;
> > -     }
> > +     if (IS_ERR(vma)) {
> > +             /* Skip the VMA if it can't be locked. */
> > +             if (PTR_ERR(vma) !=3D -EAGAIN)
> > +                     data->next_addr =3D vma_rcu_iter_last_end(&rvmi);
> >
> > -     if (unlikely(vma->vm_end <=3D data->next_addr)) {
> > -             data->next_addr +=3D PAGE_SIZE;
> > -             vma_end_read(vma);
> > -             goto retry;
> > +             goto repeat;
> >       }
> >
> >       return vma;
> > @@ -1020,8 +1011,8 @@ __bpf_kfunc struct vm_area_struct *bpf_iter_task_=
vma_next(struct bpf_iter_task_v
> >       /*
> >        * The verifier only trusts vm_mm and vm_file (see
> >        * BTF_TYPE_SAFE_TRUSTED_OR_NULL in verifier.c). Take a reference
> > -      * on vm_file; vm_mm is already correct because lock_vma_under_rc=
u()
> > -      * verifies vma->vm_mm =3D=3D mm. All other pointers are untruste=
d by
> > +      * on vm_file; vm_mm is already correct because taking the VMA re=
ad
> > +      * lock verifies vma->vm_mm =3D=3D mm. All other pointers are unt=
rusted by
> >        * the verifier and left as-is.
> >        */
> >       if (snap->vm_file)
> > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > index 83dda71b59c4..259fa11d96b0 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -456,8 +456,34 @@ static bool vma_rcu_iter_may_have_skipped(const st=
ruct vma_rcu_iter *rvmi,
> >              !vma_range_is_empty(rvmi->mm, from, to);
> >  }
> >
> > -struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> > -                                  unsigned long from_addr)
> > +/**
> > + * trylock_next_vma() - Read-lock the next VMA without falling back to
> > + * the mmap lock.
> > + * @rvmi: the RCU VMA iterator, see vma_rcu_iter_init()
> > + * @from_addr: the address to continue from, normally the end of the p=
reviously
> > + *             returned VMA
> > + *
> > + * Finds the first VMA which ends above @from_addr and read-locks it, =
confirming
> > + * that no VMA between @from_addr and the returned one could have been=
 missed
> > + * due to concurrent modification of the address space.
> > + *
> > + * Never sleeps and never takes the mmap lock, so it is usable where
> > + * lock_next_vma() is not. In exchange the caller has to deal with the
> > + * cases which that function resolves by taking the mmap lock.
> > + *
> > + * Context: The RCU read lock must be held.
> > + *
> > + * Return: The read-locked VMA, NULL if there are no more VMAs, or
> > + *
>
> Unnecessary blank line? :)

Ack.

>
> > + * ERR_PTR(-EBUSY) if the next VMA is write-locked, or ERR_PTR(-EOVERF=
LOW) if it
> > + * has too many readers. The iterator is left at that VMA, so the call=
er may
> > + * skip it by continuing from vma_rcu_iter_last_end().
> > + *
> > + * ERR_PTR(-EAGAIN) if the address space changed during the lookup in =
a way
> > + * which could have made it miss a VMA. The caller should repeat the c=
all.
> > + */
>
> Yeah, again I really don't love ERR_PTR(), it's just begging for people t=
o screw
> it up.
>
> I know lock_next_vma() already does this, and actually I'd love to see an
> additional patch in the series address this for that too, but can we just=
 have
> this return an error code, and provide an output parameter?
>
> Like:
>
>         int lock_next_vma(struct vma_rcu_iter *rvmi, unsigned long from_a=
ddr,
>                         struct vm_area_struct **vma);
>
>         int trylock_next_vma(struct vma_rcu_iter *rvmi, unsigned long fro=
m_addr,
>                         struct vm_area_struct **vma);

Sure, will change.

>
> > +struct vm_area_struct *trylock_next_vma(struct vma_rcu_iter *rvmi,
> > +                                     unsigned long from_addr)
> >  {
> >       struct mm_struct *mm =3D rvmi->mm;
> >       struct vma_iterator *vmi =3D rvmi->vmi;
> > @@ -472,11 +498,11 @@ struct vm_area_struct *lock_next_vma(struct vma_r=
cu_iter *rvmi,
> >       }
> >       vma =3D vma_next(vmi);
> >       if (!vma) {
> > -             /* No reason to fallback if nothing left in range. */
> > +             /* We are done if there is nothing left in the range. */
> >               if (!vma_rcu_iter_may_have_skipped(rvmi, from_addr, ULONG=
_MAX))
> >                       return NULL;
> >
> > -             goto fallback;
> > +             return ERR_PTR(-EAGAIN);
> >       }
> >
> >       vma =3D vma_start_read(mm, vma);
> > @@ -492,12 +518,14 @@ struct vm_area_struct *lock_next_vma(struct vma_r=
cu_iter *rvmi,
> >                       goto retry;
> >               }
> >
> > -             goto fallback;
> > +             return vma;
> >       }
> >
> >       /* Verify the vma is not behind the last search position. */
> > -     if (unlikely(from_addr >=3D vma->vm_end))
> > -             goto fallback;
> > +     if (unlikely(from_addr >=3D vma->vm_end)) {
> > +             vma_end_read(vma);
> > +             return ERR_PTR(-EAGAIN);
> > +     }
> >
> >       /*
> >        * vma can be ahead of the last search position but we need to ve=
rify
> > @@ -506,16 +534,27 @@ struct vm_area_struct *lock_next_vma(struct vma_r=
cu_iter *rvmi,
> >        * not be there.
> >        */
> >       if (from_addr < vma->vm_start &&
> > -         vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start =
- 1))
> > -             goto fallback;
> > +         vma_rcu_iter_may_have_skipped(rvmi, from_addr, vma->vm_start =
- 1)) {
> > +             vma_end_read(vma);
> > +             return ERR_PTR(-EAGAIN);
> > +     }
> >
> >       return vma;
> > +}
> > +
> > +struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> > +                                  unsigned long from_addr)
> > +{
> > +     struct vma_iterator *vmi =3D rvmi->vmi;
> > +     struct vm_area_struct *vma;
> >
> > -fallback:
> > +     vma =3D trylock_next_vma(rvmi, from_addr);
> > +     if (!IS_ERR(vma))
> > +             return vma;
> > +
> > +     /* Wait for the writers to finish by taking the mmap lock. */
> >       rcu_read_unlock();
> > -     if (!IS_ERR_OR_NULL(vma))
> > -             vma_end_read(vma);
> > -     vma =3D lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
> > +     vma =3D lock_next_vma_under_mmap_lock(rvmi->mm, vmi, from_addr);
> >       rcu_read_lock();
> >       /* Reinitialize the iterator after re-entering rcu read section *=
/
> >       vma_iter_set(vmi, IS_ERR_OR_NULL(vma) ? from_addr : vma->vm_end);
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >
>
> --
> Cheers, Lorenzo

