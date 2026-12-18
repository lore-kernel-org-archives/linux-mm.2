Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 472B8606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 16:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O7EkVcFN
Received: by kanga.kvack.org (Postfix)
	id 3370A6B05B2; Fri, 18 Dec 2026 11:34:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 30E216B05B4; Fri, 18 Dec 2026 11:34:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2237B6B05B5; Fri, 18 Dec 2026 11:34:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E6CF36B05B2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:34:29 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3F82F120807
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:34:29 +0000 (UTC)
X-FDA: 85557651858.21.88C3E28
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	by imf06.hostedemail.com (Postfix) with ESMTP id 0D39918000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:34:26 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=O7EkVcFN;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf06.hostedemail.com: domain of surenb@google.com designates 209.85.160.182 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797611667;
	b=b1o0YHdrBXQ8ZvWkch/T0ncN77yYQINoVJGsw/8LzTCIWV+g7D6c0n/aTYmg8FvB+ajMKI
	WvcLKNA/mhIh98rpDmrdlJXqHeC2sDYa28sjj4mje0ryMDONxKjQDV1Yv7ljo5KgUXc+YV
	JIlVywiiQrsTZta5xUMLGF3/T2h7U08=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797611667;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
	b=usncDkeO6t8tiIr0Cdcqt8Drm/yyQ1SkbSHG9J15grbZgxrk+WyhUXwRDQnYP8qC7IIeoi
	D+pxwQrfQQscCcbrLRLT/0WWjcy+Ew3YaO0FqdKu+xNV9v95Vn6xJRZ3vo94+SqbN4l9hH
	0QsNfqA6J+L/vkBqw11nrU+Jw6hiUAM=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=O7EkVcFN;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf06.hostedemail.com: domain of surenb@google.com designates 209.85.160.182 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-54492d8a988so18411cf.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:34:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797611666; cv=none;
        d=google.com; s=arc-20260327;
        b=FIJ3sjWBWsElg0bj1OXKh3rl84rsEJ/sJuPSx/m1lx8dFUWDgO3Gf9cewD5LUoESKy
         8TiyJRKB/3Ti21LeDw/8dPeiUfSiRUyrFcq4dSzgPDz+rPRFNy1gswIxX2JMh5PFv2Hf
         cmTP4CBPWbwxIJPWSeH87oFyiofboARah2c8Kt8PNLT7s5QrujupiElwLnjFlv9Ya/pL
         1H1goL+zlSJnXkGMfcYAtjc+X+qtabER5xSRhJOwDyukUdGr2qgrtXnedjHTxbqLLaPM
         NdRe5+vWcYXFNxs7eQvOYG1ZtWw3WbkTrHVNp6T+6gOGr25SdI47gQlyuxTwWFO5YJBL
         k7bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
        fh=pZgap/QHzUMDLKtL4ocJLGoOvGk3rAdckvOhWkdSAc0=;
        b=foOF7szxiQmPwPVfqH6oXiyX3DFmiNheAThmT2nhcYIhXA349+mN6IO5s0mtuWa/cN
         t0WCZjQl7xj+Q9kAIR5b9tnDn3UeXAmWVXW4Kg4mr18w6mlnXhj+Dad9D06111noQ2by
         XAsgVlYBRv2PAyD2pIDuMOMwlx80aQh8FKcGyUZkVdWr1Rzt6aQYf03Ulv54z0WNMfOU
         Z2ZMywSPoYqpkkWFGkQArFBN+WaaxlGBo2zr9Dr9LlrHxjE21B87fplSKNnWWwwMhSJQ
         dv15TytLUoelWWTVqSDZ3ZViT/24J2Lv8e51EwBBm+l09WO+J4+dYs1/cxuM67sBDR+m
         4L5Q==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797611666; x=1798216466; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
        b=O7EkVcFN3wTY39haOqhaHGjyJZHdT+ZFsHlhT8CEqKkBNj3d5CNM2m51GbIV596iOG
         lqPYbyekcmSB6gHp4XIRju41ZwujBkjRVD1MNQDfHlrwRNw1Cg97f+5yDap9qVS1AVKA
         4ZOGDG6mEi0E0mcjf2ouz+ysVJroId92UeGOh7n4L0Z4bcqWbDpTiOX++XN6GpeZD46J
         ru61Fctyj29BK34CirbcNFpbrD6yCl2hAFaAYfzQ6yEcKyRMaSEe9WixRBg64JNjTxq/
         MANlDNusmCMpHMOOrQc7Cwt4fEmJr322ifNUFPtMDgpxeTdzBAMhFYEam7myzLRxoIcV
         x0cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611666; x=1798216466;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
        b=NQZVJm6d+ApVF8phg1C2moe/+YFrM6hYXpznHxMyvlg99GvEJ4KHjLw16I7RSbOLRy
         skyZZI87RsLevfPSeqX5zrzXGf/4Nn+CCFEx4XgI3QA8qTubtmYQa38HFg5l7G84IGKr
         aJ8alBMwqcuRN/7zCc0RnVarR+JFTILe69SeKRsLctklomravkic/9XYwQPt0APecyVz
         5fKgOIuRYiV/+ToQuFhIlv1ws9q0jedoQH520kpFqjgSQ3LHULndAXinDmELH8569mIN
         siFDqRTyalEdKmUsKu7i9SNNXvwtsU2KdQUV85CjSHSXtUl8UYkE87RXBHMyl4BY9fxj
         FX3Q==
X-Forwarded-Encrypted: i=1; AL+hErEL7RbfYMSYqVV9Iz44+VJexDpvLqfpuAyjEdX1UfdRpstka+WGQctD8jTdwAf+CNO9uaUXJXoNmA==@kvack.org
X-Gm-Message-State: AB4q+uERx32+devukAnnMSt7TJ3r+V+pT5dZqTDW0a4w8qhaDwzzkvX6
	HE4iH2hAs06xnQ208E4HyxPKvmcVDUIOQy58YvXmUEEt06q6PPY/IduqZuVa+BAxsSpB/qC/Y0M
	gObu0/gCl5CyJS+h6XpFoRjZFFmEwV7V96pkAidvl
X-Gm-Gg: AZFdTZcl1XcqtXTSzZ5Z9eznS1cdYdJNARtv1ePIkM96QFM88Civyd2wFLK3kLmPA8R
	sqPgJYaygNEZUKpYc6iPGYypNbWTTyb9ApdjMvfCtxMizSbFDz3MGs6O7IHfBlsnhxggqLJ9bgF
	SwQz+OQG7yf1Zb/6lSngfZTmN8pYAKBuwuXOaMUUYBkcN0xElNBwmWESoDKZkvSsEQO8crol4ex
	3uT2TD6FJ+M/9SrgaR2qAKQZiV2EiT84IXgo3VIyVW/w2RciaEMeCg3SqtDoOBENBjVBcl0Keeq
	VTipTce18CJOinRG13+WVwxgU6j/ZxQ9wO1I4GSsL+iP2BAYtvwX87eVdrYQtFTG2wiVzZBUJM3
	vc9+WrrlY4scJhwt6MZ8HwXQV576ufJ72+2elBzhStQEdKtQZPhzNKmDMCoDD+/ify8KJnyfl2Q
	t0jGEAraPRh8s+EqWp
X-Received: by 2002:a05:622a:480e:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-560671b9804mr269361cf.7.1797611665289; Fri, 18 Dec 2026
 08:34:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com> <20261217155756.3506853-4-surenb@google.com>
 <ayVHNPdWoUnB2ebI@gremlin>
In-Reply-To: <ayVHNPdWoUnB2ebI@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 18 Dec 2026 08:34:13 -0800
X-Gm-Features: Aa3M54oomYAomF81wAhPg3aIEpRiI-kSkPk07jHu-HkAzoSoVpYmgFjWF5jFz1w
Message-ID: <CAJuCfpGdHkiNt3upOcmverxfAx6-W3sjk3NbgqUEjfg1Obw_gg@mail.gmail.com>
Subject: Re: [PATCH v2 3/5] mm/vma: handle !CONFIG_MMU consistently in VMA
 locking APIs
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
X-Stat-Signature: 3tqnb7hoy3g8o6fqb5e3kdwpr54wk5ek
X-Rspam-User:
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 0D39918000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797611666-166236
X-HE-Meta: U2FsdGVkX1/YfxCcYbIP6q/z+fLFeKK/DSvDLIRNKMELxNKVBbwAYIsqID63veQlHdr4WuSphT/lwuEgaX8Buz59pWBZDqhFKdRUpo10PHEw0i3Yjd+PtZDFQEhiiIq926w8WFGyDdefmVyJsYzmw0liiDyqHOlcYqhttigg2xrIory9CGgMyZeQeHvHWowmaqqtZ96kGMDoTxEP7ZD9YPs05Ybyy1w8WcCDGjg7+4qRKcteY1peY7OAcyVTD7SlcQEhbbb8cl1iblKbV03sMUhe/SfUa5L5YELi96zKKp98IrHuDMe3seH2LskVJPBYudqKom1inQ5IokWdanSjTk97wI3iEKXyAF4HgAgu+dl9JT1yWRdRnM076DZBJ8uMCdYmrPOLiA4LWkj6+JipHcDdV55AOtwAIdqlBb5/wQP350dO9ILg8fa0kiImbEoaH7vNNrIFMJBPaQJqfX961gVyYLgMY7vsnaKPdduc8AkOFmQdxm9ljuSDCwbScm3p8v2wUXyrOSkyLtGxG0vtPloGNjEDmt5jDQ4W6sIM3xMqqBPGA8ylt3qyfsSfF2L/iwjH/U/hS5DD9tDXqYMXMEHICFxV2M5Lts5OwnZdJSEwGNA+CZugV6AWSLjs8NyojLtLMp3dQUDmMhMK1Yj3LNWPMZiOXcpZxUGsVno0VBtt7cIJ5XFJnoCjJnOCgOjunEksRbn6gqaxAaHsQwpI2KCM6ngvCB8Om6eor1aRx+ESiywE6CBnSGuz9FHTnCwK2Og/fQhKYikg8YguZfdTFRjTeChjFBzI1NALFyl2oB4YTVt47wTAO/ru9UdKiFNzRAFvT38pU2bwQAk0bQR0u1nhfEuh1QnG37c5uhTN4y7rZeyfpcIlNU0qxQ+AafpVMGjbKDwOOCRCwiHZ0hRFDrHyrI+2ESFnFnB7paLkd1RPOnXT34T8qF1x8BQYVbWjCpqy/awLVLP9Q4RmeLW
 2iixBzjU
 ylKg/cx/9sITEgpv2D6+h/FLR8xfFV1vH44DpJawjYMdNhjYZwgOD6I8Dxt0j/ebQ7FpjPjWJwX8o0RGMf/dHMJciuSDWvDMwRKV5bUQx6W1drxFPiNa5eEJOwCuasBdFBZGWQyRNc/8HE2CDr/O7kcM0nAOKriWask11WaGvyfRST9jzU8eli9SSKYXS2ozbakEQcZC82uL6XL3qe/QalsAXtpWJvAWrqdbg/zb++Hb4ygWHd0vR8GW0dI8ZfYMNynO4oWfj53g3J8TWLYKjRMZ5ZNsTTPlc9qmhEu9q+2/XPgKhG3zF7ia+g27gX9+A/4vA0IeZryH/CeyjTMOPn7duIea5HaZgy5y59X6702vAsW+B912l4bmmgjyXRcyfNos2aJDA7wNYQjKll6WHvCUguYkPB/iE3adYMx1uZR+6tn26rOihLaKvcM8Z5yV5A1Ofa1jZaUY08TpimbFY5CF1CEZRXGpoQoGlXhM483lsRCZHx+l0VuQLx2nQN3tIz6GemREj0BlGu6q9xEN8BCYRhRAiFXGOMg3bonW+dwK7gGK+f0SNjZ6iLmvrWblftG2vmB9/pIu2jTzwda7CidhUCVc54x2UX7CT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 6:48=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Thu, Dec 17, 2026 at 07:57:54AM -0800, Suren Baghdasaryan wrote:
> > Per-VMA locks are not used on !CONFIG_MMU: vma_mark_attached() and
> > vma_start_write() are no-ops, so vma->vm_refcnt stays zero and
> > vma->vm_lock_seq is never set. Several public VMA locking APIs do not
> > handle !CONFIG_MMU explicitly:
> >
> > - vma_start_read_locked_nested() (and vma_start_read_locked()) attempts
> >   to increment vma->vm_refcnt, which always fails on !CONFIG_MMU becaus=
e
> >   vm_refcnt is zero, rather than returning false up front.
> >
> > - vma_start_read_unlocked() falls back to taking mmap_read_lock(),
> >   looking up the VMA, and calling vma_start_read_locked() only to alway=
s
> >   return NULL on !CONFIG_MMU.
> >
> > - lock_next_vma() finds a VMA and calls vma_start_read(), which sees
> >   vm_refcnt =3D=3D 0 and returns -EAGAIN, causing lock_next_vma() to lo=
op
> >   indefinitely on !CONFIG_MMU.
> >
> > - vma_end_write_all() invokes __mm_reset_vma_seqcounts() on mm_lock_seq
> >   wraparound even though vma->vm_lock_seq is never used on !CONFIG_MMU.
> >
> > Handle !CONFIG_MMU explicitly across these APIs:
> >
> > - Return false from vma_start_read_locked_nested() and NULL from
> >   vma_start_read_unlocked() on !CONFIG_MMU.
> > - Return ERR_PTR(-EOPNOTSUPP) from lock_next_vma() on !CONFIG_MMU.
> > - Skip __mm_reset_vma_seqcounts() in vma_end_write_all() on !CONFIG_MMU=
.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>
> One small comment below about desired follow-up but LGTM so:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Thanks!

>
> > ---
> >  include/linux/mmap_lock.h | 21 +++++++++++++++------
> >  mm/mmap_lock.c            |  9 +++++++--
> >  2 files changed, 22 insertions(+), 8 deletions(-)
> >
> > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > index e42f391a8ab7..8013e3d6dfa4 100644
> > --- a/include/linux/mmap_lock.h
> > +++ b/include/linux/mmap_lock.h
> > @@ -244,15 +244,20 @@ static inline void vma_refcount_put(struct vm_are=
a_struct *vma)
> >   * This functionality is used to obtain vma read lock and drop the mma=
p read lock.
> >   *
> >   * VMA can't be detached while we are holding mmap lock, therefore in =
practice this
> > - * function can fail only when there are so many readers that vm_refcn=
t overflows.
> > - * The failure case is very unlikely and is already annotated as such =
internally.
> > + * function can fail only on !CONFIG_MMU or when there are so many rea=
ders that
> > + * vm_refcnt overflows. The failure case is very unlikely and is alrea=
dy annotated
> > + * as such internally.
> >   *
> > - * Returns true if the vma is now read-locked, false on vm_refcnt over=
flow.
> > + * Returns true if the vma is now read-locked, false on !CONFIG_MMU or=
 vm_refcnt
> > + * overflow.
> >   */
> >  static inline bool vma_start_read_locked_nested(struct vm_area_struct =
*vma, int subclass)
> >  {
> >       int oldcnt;
> >
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return false;
> > +
> >       mmap_assert_locked(vma->vm_mm);
> >       if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_re=
fcnt, &oldcnt,
> >                                                             VM_REFCNT_L=
IMIT)))
> > @@ -543,9 +548,10 @@ static inline void vma_rcu_iter_init(struct vma_rc=
u_iter *rvmi,
> >   * Locks next vma pointed by the iterator. Confirms the locked vma has=
 not
> >   * been modified and will retry under mmap_lock protection if modifica=
tion
> >   * was detected. Should be called from read RCU section.
> > - * Returns either a valid locked VMA, NULL if no more VMAs, -EINTR if =
the
> > - * process was interrupted or -EOVERFLOW if the VMA has too many reade=
rs, in
> > - * which case the caller may fall back to using the mmap lock.
> > + * Returns either a valid locked VMA, NULL if no more VMAs, -EOPNOTSUP=
P on
> > + * !CONFIG_MMU, -EINTR if the process was interrupted or -EOVERFLOW if=
 the VMA
> > + * has too many readers, in which case the caller may fall back to usi=
ng the
> > + * mmap lock.
> >   */
> >  struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> >                                    unsigned long from_addr);
> > @@ -602,6 +608,9 @@ static inline void vma_end_write_all(struct mm_stru=
ct *mm)
> >       mmap_assert_write_locked(mm);
> >       mm_lock_seqcount_end(mm);
> >
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return;
> > +
> >       /*
> >        * VMA seqcounts are not updated on unlock, so once the mm seqcou=
nt has
> >        * wrapped, any VMA still carrying a sequence number from before =
the
> > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > index 785ebd909c18..af0f46fa7af3 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -386,14 +386,17 @@ struct vm_area_struct *lock_vma_under_rcu(struct =
mm_struct *mm,
> >   * looked up, if a stronger guarantee is required, take an mmap_lock.
> >   *
> >   * Return: If a VMA exists which spans @address, return that VMA, read=
-locked.
> > - * If no VMA is mapped there or, very unlikely, a reference count over=
flow
> > - * occurred, return NULL.
> > + * If no VMA is mapped there, VMA locks are unavailable (!CONFIG_MMU),=
 or, very
> > + * unlikely, a reference count overflow occurred, return NULL.
> >   */
> >  struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
> >                                              unsigned long address)
> >  {
> >       struct vm_area_struct *vma;
> >
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return NULL;
> > +
> >       /* Fast path: return stable VMA covering 'address': */
> >       vma =3D lock_vma_under_rcu(mm, address);
> >       if (vma)
> > @@ -467,6 +470,8 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu=
_iter *rvmi,
> >       int err;
> >
> >       RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return ERR_PTR(-EOPNOTSUPP);
>
> Again, would be nice to eliminate these things, but can be a follow up :)

If what you mean is eliminatig ERR_PTR return then it's done later in
the series for this function.

>
> >  retry:
> >       /* Only trust the iterator's position if the tree cannot have cha=
nged. */
> >       if (vma_rcu_iter_maybe_changed(rvmi)) {
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
>
> --
> Cheers, Lorenzo

