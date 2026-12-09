Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43DDA606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 03:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BsIOZ5zm
Received: by kanga.kvack.org (Postfix)
	id 094A66B05B4; Tue,  8 Dec 2026 22:06:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 06B8F6B05B8; Tue,  8 Dec 2026 22:06:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC4306B05BC; Tue,  8 Dec 2026 22:06:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5B9456B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:06:01 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C0085A6BD9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:06:00 +0000 (UTC)
X-FDA: 85522955280.25.A935038
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	by imf15.hostedemail.com (Postfix) with ESMTP id C8A3AA0012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:05:58 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BsIOZ5zm;
	spf=pass (imf15.hostedemail.com: domain of surenb@google.com designates 209.85.160.173 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796785558;
	b=ATkz371Nc2Q3RJEumwpEoWLNuVGFw2QMLKEcQ/AJlIdYZsX5bN9rOXlu6VJmyQhcA1uBn2
	nofUTa/XTBTGIylnxMNg6+VjY6PtAfzDdui+bUOo1v6gd86RO2FpxQA5Mg2shxY9hsD8mw
	uWKMFdUCUlzfyYhmbnRbXOIWQI9Hy5g=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796785558;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
	b=jZgiPGcLIi4s5/L5YXrrVzKmWFhavU0mfhrDjF/IwWMUpIvAP3NWLjA7L+I+/0c7H+rw3C
	rQt+hPac0z5EKNi3qC1nL+22NeRmMQGQv8ohkybJsa5+mPz6ogHAOCiVBmtNDhhB3pkXfw
	IwWTyO3toA3tPgMdyyahOBOdSqKQLrg=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=BsIOZ5zm;
	spf=pass (imf15.hostedemail.com: domain of surenb@google.com designates 209.85.160.173 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55c7445cf85so94941cf.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 19:05:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796785558; cv=none;
        d=google.com; s=arc-20260327;
        b=oPAFQNKpjv+8WK4rmNxBw8WIfQ8JowFZNvBIrfKmXx0AZBYCmxhL4WlFj/Ob/xx85k
         W5QCEI5pDV1iiC9IyifHGHlRQXK8/8oj3EzGPxRQDChs9Ur8i6BaNyP3WoeBnOzP5Bju
         pYG2PBBJX7cGTxnrKv8U2js8GXzkXD8R4DLx6CyLoGi663BQ5W/GG/HkS6PesTr3puk9
         3s4y2KAgfYDc45FVxkbK67t6ZBWEnUlWKxqPvKEHMSaEY+6TTshPsU/ZEzBxrySk3BVa
         kv9QRXi9CBSGdMng2zsTKFhmJT7QcbJjOJ0wuX7iuskkY/K6UIUR29dd3iT4G3ij1cgb
         CWCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
        fh=EsbnSIDMPWBC8UH+/GG92YQ6p3rfbt/FXfrja/Ca5Tk=;
        b=AZkkvQysfS/NJwwbEWo2vMFWIDHGZ6bSgQLD2FvFmBCAwlD1LUGeJSNIeeZYV46Fog
         xash0jOnQxO8p5kd5PSe3S59jp66mjvNwowO6o4rzJ1Yv3KGRRcbCkxHRW0JDa/kS47O
         9lz+fGCTDkO2xsbFLA8EZkU0ptdTPHEKbgJIyI0KoP6eJfdyHG493mNuDdcEwAU+uhZK
         Y1NuQnRi6clUBEfkj+o0EDgv5hwIm4Qj7ggqRdWvCft8GseU9dJM2e5Nx54pdRz5XwH5
         dAs/f6lV4hTmVwISKAORPNIqrBn6RdZMxd4nxR0V1xR+h7agNOzqsmZpXDybWxknMmFK
         OYmQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796785558; x=1797390358; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
        b=BsIOZ5zmWTOcF0zhseIgS8Q3RaTZ16BJ2BLgb5Hi5/1cDEBjZ2lh20pgzqcA+jm2Tl
         5HSdfk9tac9BjLcIlGlKnkCu4df66zZxawJwPqictHsbr4td99oVMEIpBcs6cgQKy6JV
         6eNcPQ+n78JtKYG3o6xYbfttT36Of55NUlR3JgjzTHd47f0DtrkRUWq9UmZa4GLIpJzX
         3twgb5XxCOSN4y2mPlC7a0GxncsA8a2nvyaQgRrHTsarAs//XtQspAkoTFIPN/bPS3bv
         WGMn8HC4YKPU/koRNIlYpeA/aSTfd/yqdXmEro8Lv90DSBhtOfTps84gxXqTS4qdAorE
         Ny5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785558; x=1797390358;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qqJTLcVcDTxeTOoGpx2+JcFK8cNantRV/L82Bv7YyNQ=;
        b=Yo7GtClK08aobiFFe243osCjt2+XuOd53/1e1qYh95BrzuCIU/lKKXYh/m3wabNB9v
         5uVQKaY74rJUCnX8STI6ek/tabOv2UEIv5TNFxLHw/lhmM7IoiYVqS81W+7vLy1ZnDrE
         MabwlpBKNLMZFWkSdJ9Rbn1bgGKfbtsgvWqUsUr5u+G9fyG+d61nKQDCWtkSinQ20vUp
         54E+vJuO09Q1thw27ci3BaLMy1C5fthAZXW7u9cHqQoUk5ROGK3xDKyjEBnoBSodorx4
         /9KxDvUv9fRzk9c9STtq0hIiVPxNxxSOrQKC6M3VEs2kYcHcLVLh9DPe41o3pwe1FyQo
         k7Bg==
X-Forwarded-Encrypted: i=1; AL+hErH/IxwA/Eqld2o9b8jNirQXsAtRwfQ00MeNoJRq94TP2Ah4poO0hOoXTgj6fzI5pKYcY8teicQW1w==@kvack.org
X-Gm-Message-State: APuU4Z/QuP8jDBxa21mgHeMz14AO2olGBEDnzxadG+ct6oVr1CKeCsxu
	0zkwjz3R3HZvOAJMyPxx8Dbv8utHBKx5aBiSN2yXBD6d6NskHSzomtJn28MTxPsmwvbsn42be2N
	YdD9/x+nbRJ6yKKIVy87EjBzp5puJ2ONdxqc8awlS
X-Gm-Gg: AZFdTZckWO8xeJXaY6Z3daNxFmCsDVZA1v3dunCZSZ5ApZvuuOPb1sFuDMr3VpoIDXR
	ZiOWNcOpxfPSamQw6O1NDD+wrnH/84MNPyfa77qb5VO4CVrZ7ebugFoGnZsrA3d9iusAeDVathz
	VydRqTjVxhpRTumWw+uuP7iI9wqplgUFbSswgCb/27vhH3X/8UAFjJfE6rItPV8/9966mt1rkPj
	sIc7uIUKvPiCNCZVy1sNYkrqfOmNXjui9J6p53P2As1LaCXHQeUUJUgGmLfR1QZIJGgSYrCh7aH
	UMMjB4OED9SdkLIvo4Y01kVJM+Ndzy5wNjM58JUrNmDz+oPluBfLYPj05bmYFHNZcPU7YBfnGZ8
	YMrX5pujmDd/HZf6JjcLEYdiI31ZL8A+euDwzFt8skGd/fytNEeBHhJAmMlCmfAjXGwfulmk3Ul
	M5DC8sINGeVFlBsSOp7ev148hxcUA5LLZqpG6pSw==
X-Received: by 2002:a05:622a:1e99:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e806e7f5bmr2403501cf.19.1796785557364; Tue, 08 Dec 2026
 19:05:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209020219.509452-1-surenb@google.com> <20261209020219.509452-4-surenb@google.com>
 <sashiko-outbox-257902@kernel.org>
In-Reply-To: <sashiko-outbox-257902@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 8 Dec 2026 19:05:46 -0800
X-Gm-Features: Aa3M54pkCzcTpz1M5niUp2HMaCV25dj4jAB_HYdnaAbJcaDzNO-EYIio5Wu4tv4
Message-ID: <CAJuCfpH2ngdjc_sLtdYzSyb9c8DbkDXcCOD0b=tCfJJnL9VB2w@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
To: sashiko-reviews@lists.linux.dev
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	liam@infradead.org, vbabka@kernel.org, hannes@cmpxchg.org, 
	brendan.jackman@linux.dev, ziy@nvidia.com, bigeasy@linutronix.de, 
	clrkwllms@kernel.org, rostedt@goodmis.org, pasha.tatashin@soleen.com, 
	pyyjason@gmail.com, usamaarif642@gmail.com, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C8A3AA0012
X-Stat-Signature: b6y3a9fmagq544kaq3gebs8jtdt561no
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796785558-261474
X-HE-Meta: U2FsdGVkX19gewxQJwIcG+0/rY5rchsWvKgNfQbM3dof55+i6cPRImrtn34ac6u9NksW9CH95ybnkV/HaN0h1n2AxZ8s6a5xTom1J70Zd0I1n5cl+psoo1sV+wD+MPpEIWCeuJBm+X8WMi9G/+D3olwV/TbOtYppqCuu2bBo6DUGSScILuyKlFRH6JN++mHwvm4fj7FiPTW/Dqd8bjPM6WdihSi4Q8MhFiGcw66+MmGnysAoAqmhQefpdIhD5G+xykH8L0mqkLRWFio/juDxq5Q8WW+JaZohyNX4BLVV8P0U4CEXjL5vwridVsJqlT1Pcm5WrrbCCBzxGRgpem9WhDwtH7q9+iFe+nUCj2L9ggNEw0Kbz82tg/zZVLmndc3jo1gKeJz64YYvl6uI9tL9Di9sjWXyEiyeavDMJDFMuvRUw0TfzHPWba6gW/KCPrAeIMWQ7SgCAZI5PZWzNVmc0EcH9qcTDH+XjzefsISam57yueZSe++e+ZNY2TsQEHDkfyLQCR4kUVRBIu4zGCx75wcOjF72Mc5rynmrE/AjtbIVyNKdgm4a7Gm8fM4QHcMeKK9zqRtWqighDxmNc35pLguGtjif7V9pXLd3bQ830+B6ad0J3+9pdRG0riNsyC8YjKf2Z2gq7RFP6fSuFSbzMTZQ87CkjTujCcmnBEvyWZddvUdVC2P4ano8lv5y3ZCyCLIyL86LiWvM2TpuMs2TWnTTQGL2M/D45ET7WvtDoP7kH1823uos+yusrDOZ19QIqOy7wvxXnPwr+ACOQbbkxuYbcg+f/u4lrlhe/fBmwQm0oRV0MSwfhj7+miNX0aEOTo1SqNjugg6cVZycDWZDCrfJoTRjPcBYkpclN1uWzY0fU4BNE55L/MMatrU2jlk1/gcdemhyIzLoFAvdfiaY27xfzxeilwWGx3AxMPXb0QbxLF6xywzQ/B4kfnM1cuAoNYNh/CVC+V29RYuUybA
 pN2Xn15b
 7QXq04s88ni9j7TlNgKxx0NthZ7ohO3SfIugVz0CgQKSLCj2vErGRBOt2B2Yq9fR+4RmJtjb7a5UZNqoWyp24d5iQr3VwiZDGGtNSX2dmYdUWoRxGZaahIRl9dMT9c7+bQl151HHmSU56NbDxYokW1zQoWKTqkDloPM1GQT1A5Em80dOaxwt+dM1oIlQnlNXv3ZKwJgteaxmMiXvL0LVw9uJWwCib7Tngq8R2MOqLFPQn1Cvv+mUZZdY70KhuDu3rrB/s0gYXy6wUebYAjO4VWMjnQYOFPHgZhWEf8o97MKK7SK8ce7axUWGzuBX+coOPbpHFczqVmPwh1liBy+c+K4BFZt6Kf3huohBaMPiKBLkiiNgbDgXDzNCDQhTnWzrPNznA6783wquM2k0Wc/jPsHDIVwO7R0b+VPOxqwgqS4O9XG4J0WoAzrWFGEjeKm7ECgRzUEAqFj3Bb7UTcduM0hUDnF98tEZBMvBdx0nG/rTyNNZJBVTFA+uVknoAOYpm1oCYLsvyd4K9PuIrX16xrJNa65LHFx0Bd00ojrE6KV1gp5OCZEsjdVd9P/+Bpbr5Wi+UX81pvVhUJDA57hn4/zPlR1xgqitlh6vbgiaJqW9EmGg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 6:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm/show_mem: atomic_cmpxchg() drops RCU guard protecting
>   module strings
> --
>
> commit 9f7a82c5b0cf4ca92c1acd3974b75c755f0e60e3
> Author: Suren Baghdasaryan <surenb@google.com>
>
> mm/show_mem: avoid unsafe locking when reporting allocation profiling
>
> This commit replaces mem_alloc_profiling_spinlock in __show_mem() with an
> atomic flag and skips trylocking alloc_tag_cttype->mod_lock in contexts
> where unlocking the rwsem is unsafe.
>
> > diff --git a/mm/show_mem.c b/mm/show_mem.c
> > index b938cbcd774a1..503c94faa0c00 100644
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
> > +             atomic_set_release(&mem_alloc_profiling_busy, 0);
> >       }
> >  #endif
> >  }
>
> [Severity: Medium]
> Can replacing spin_trylock() with atomic_cmpxchg() here cause a
> use-after-free of module codetag strings (ct->modname, ct->filename,
> ct->function)?
>
> Previously, spin_trylock() held an RCU read-side critical section across
> alloc_tag_top_users() and the pr_notice() loop (disabling preemption on
> non-RT and calling rcu_read_lock() on PREEMPT_RT), blocking free_module()=
's
> synchronize_rcu() until printing finished.
>
> With atomic_cmpxchg(), a preemptible __show_mem() caller such as OOM
> dump_header() has no RCU read-side protection once alloc_tag_top_users()
> drops alloc_tag_cttype->mod_lock:
>
> CPU0 (OOM dump_header)            CPU1 (delete_module)
> __show_mem()
>   atomic_cmpxchg(..., 0, 1)
>   alloc_tag_top_users()
>     codetag_trylock_module_list()
>     ... collect module ct ...
>     codetag_unlock_module_list()
>                                   free_module(mod)
>                                     codetag_unload_module(mod)
>                                     synchronize_rcu()
>                                     free_mod_mem(mod)
>   pr_notice(..., ct->filename,
>             ct->modname,
>             ct->function)         <-- use-after-free
>
> Because those pointers reference string literals in the module's
> MOD_RODATA section, free_mod_mem() unmaps them even if the module had
> leaked allocations, causing a kernel paging fault when pr_notice() reads
> them.

Huh, looks like the mem_alloc_profiling_spinlock was playing a hidden
synchronization role here... Let me think how to fix this in a better
way, so that synchronization is obvious and not hidden.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209020219.50=
9452-1-surenb@google.com?part=3D3

