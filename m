Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE1A3606A685
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 16:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FRtX3B0f
Received: by kanga.kvack.org (Postfix)
	id 946E36B05C0; Fri, 18 Dec 2026 11:48:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F87D6B05C3; Fri, 18 Dec 2026 11:48:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80D556B05C5; Fri, 18 Dec 2026 11:48:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1A5836B05C0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:48:09 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 968B71408D5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:48:08 +0000 (UTC)
X-FDA: 85557686256.16.93C8CAC
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	by imf09.hostedemail.com (Postfix) with ESMTP id 88DEC140008
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:48:06 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FRtX3B0f;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf09.hostedemail.com: domain of surenb@google.com designates 209.85.160.174 as permitted sender) smtp.mailfrom=surenb@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797612486;
	b=ROCrSJar4nsVchgAUcBvj2a8ZxdQfhyoWsmB9wezf8aSbm9vjiog1KFGf2RDdUmWbqIr2a
	+zw9KMlrHSN6c7VP538ecWYXVwuFOpE+iniwBraEohyInUE1kIaZSO641aWiJRDSJIBuEL
	3Ndgpf/D2UB9w0mZWp86HA5qW5ru/ZU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797612486;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1ZdDg28vPIEqmIkXjNjNRLJtAIEGXH4qv9ekXQjsRR0=;
	b=lvjNqHwFSKUY2mwBJNHsYYcqMEznnD9EoE3PAUHgGdziQP9ggFJxcF4xiLZ2fZHrYE+GW4
	ZgfeEOKfoW0OII7Q6QWOjcqxd8XHM9kvT63ffOwX2FBI7lkymSUdrATDqG8POviPxl8wEX
	JFMkFGiKVxIsJHs/x8o6gwFNxO85coU=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FRtX3B0f;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf09.hostedemail.com: domain of surenb@google.com designates 209.85.160.174 as permitted sender) smtp.mailfrom=surenb@google.com
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-54492d8a988so22651cf.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:48:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612485; cv=none;
        d=google.com; s=arc-20260327;
        b=a+jgQfBY2od2I7gd47jU5qj25FfgqlqZQOnjYZus6WbfslwWdpNQlCXTZKcWScqmJw
         JTXilJEbv9Ne+arIeouippl4P9HPsf60ga23ZZKRPFZ7CEt0BUHEfvJoGnA4DVSS3gaZ
         nFcuP6X4C8hYyhe+L+dt/xqyxxr5x8BkpcY2efRBb+d2lGyl/eczKP0HOMxn251wVAIV
         MF6Dm6+nYqxfsmq3EBP76CdYUHL3rGsQ51i8+ouC1wJppJHEQAvvG1hXs6BU4asTc4En
         7+Zyp7z5s10ttBNRReg7tTfdeUedYEana0kAYaPWsfoOnZ4F6zsK75g5O59TOfap/Vs7
         w49A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1ZdDg28vPIEqmIkXjNjNRLJtAIEGXH4qv9ekXQjsRR0=;
        fh=9I7vnnd0kMZGGiHIln3LXPiWwBOdSc8e8pi4/gTEZd0=;
        b=JCgNWuc9raxwLQGCwKAIfM4F9RYWLqbFGUuYIk/HAz1qmPEpiFddtnotxZl96e+qBf
         mUAhdNMHqX9pDITvIrcNUpLgLJSe40IEL1SRSYtJRW4F69kLf95T4+nUKOvu9hKqtMsZ
         araHMtyd9jPZld848xB6XbNT9mGX33n7YgUEzneJ/YtzP8xb4MD1pjqLwqFLZTzdPy26
         iadiDWBrUf65Gkes7j38Be0UQj7KJpHptGtv6Ozl93cTnSivup8FkP6TT2LCvhuRMw4z
         EqJUfjMCYRb3h5AW5qHaLJ5kvnDlrLmGogYp4dFBsIAEpoQi2wFSMGVYGk6W29L/qkaZ
         3KeQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797612485; x=1798217285; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1ZdDg28vPIEqmIkXjNjNRLJtAIEGXH4qv9ekXQjsRR0=;
        b=FRtX3B0f+BZVb9MELnqofw5XQcdVnwiyhQWnDOBj9aEOtLHmjLXg21yHirIYYutmeU
         m7DkJley16dGsOjHA2V3H9rrzWt+8ASs8lNGKUYXELoIwUcCt8jcO7EpjGpejz668rLg
         ElkeUTSs4D0G9NxqCIKf9UB5XcmSB/dxZTmZjPy9wWMmKZ6zpBIk3lD3/fnXdJk4GTa9
         mHQwZhhUkXij6n3Mmy4m7EUyQqPiH2X8IWbulNf8OPAlRtQ1DMaqG1NZASm/frAxgDyj
         UBbvbkrPbbJhR6ThnTinzFX1PguBYLgw2p9nOU5T6ycaAOz2f2p2xGBfqC8Vjd4MSvni
         LbLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612485; x=1798217285;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ZdDg28vPIEqmIkXjNjNRLJtAIEGXH4qv9ekXQjsRR0=;
        b=OD40GP8R2KNKpSoNLmTOwcr6TtGdVY6h8B6K+heH0Bu4MXf7MsJn/+te+b/hbebnFC
         DvStjkzucOZngqOKqdHxesV02rw1tXvckA/kB6pceaMSQ4wv+SY+OZVADQAOAT7EgruN
         ntHw0RYiqIRsQ0TkEbIRyWnQFXiqmfA8RE6l5h8+UlG4ZOoTKyX3eGFFKPKMel+1KY9+
         w2/t58Qkelj8BC2sVAstlF8K9ci2b9OJ2QaMf3mKxQ3Ne1gC2StQrommZ85NyDxbT18c
         QXXSsUV6EVtwWZsg6tC+K0cjzIv0O+i92UAc8DtH+iGgAO01SN4TSf4NsCE+qTD85jgn
         YBjw==
X-Forwarded-Encrypted: i=1; AL+hErEvo3NjUQqpv7/N51C08PgznIEQmvVgbWJ+gm4ib3lrSFt9XyJkSj/q9EljhDOAnv4BAhhBVHAhkQ==@kvack.org
X-Gm-Message-State: AB4q+uHy0Iigf45STh7AXWHU7cbrNA0vrRNnXaCzBxlATMRsa6gExcbI
	+djrLvsdiJVUohLU+Neo0uaKyhNtinogel9MjWcR85XIEZx4+zuhY9gx+6aZx2gAXQqWS5pQRAG
	weoxFTacAO/RG1OIm9gA6uDfrvn7ZFlSZyHk2jHOA
X-Gm-Gg: AZFdTZduYxFOpr8gwr1sLwxjExcnXvZoLouTZt9RQ3djhOilJYGaeLiVVbm7p54mby3
	gTR9rlaMwTPgDpcHVvFh+KxDGOOMljTNvqws1icr9mSAatgyM55/C46c4k7o0h3WcMAsBO2HZ7Q
	1Ro53qgNp+RgRWU1UXbetcJk6S11hv8zBRpOLl1ojyriDfDzudfuOxLW8+V5aUjV24cFQyKDXvM
	hdjT7fCfumstiqodNmpKALoLOp9zC7C2nwyIWBr1SSkXbovtqvBgP3sOYa8nNAFTyXiHw7FwlcI
	QHkRcKC0YYGdkXodc4jy34WwbIAioXziQYRswZNXW8LJ2MV5Iy7eankPbOdRmAmSZGi6O2MqUsl
	voUTyQt3BCTymgoH+1hRFkFEL8e+0UGpxDznKida0FmtjU38YNNPE/Wc6LvJ15/CRE2TwrcaIHz
	XOt6Z0ge6vtqCCo/tM6sUcBMOnv445x9qLAk3jmg==
X-Received: by 2002:a05:622a:4290:b0:560:52fe:19fb with SMTP id
 d75a77b69052e-560672094a3mr415191cf.11.1797612484860; Fri, 18 Dec 2026
 08:48:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217164853.3671152-1-surenb@google.com> <20261217164853.3671152-2-surenb@google.com>
 <CAL41Mv52xadbbau_h14Bf0Ffkm63ahqCGLiRUVM8aawiVAP38A@mail.gmail.com>
In-Reply-To: <CAL41Mv52xadbbau_h14Bf0Ffkm63ahqCGLiRUVM8aawiVAP38A@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 18 Dec 2026 08:47:52 -0800
X-Gm-Features: Aa3M54rmMyexoBR61VY8UjKJ19ra9cLnFa2GDkI___WMA1IibKaSP9UIX3Wq9og
Message-ID: <CAJuCfpE3Bn9bVfmONS7PHLuHup6Q89kPG+zGpFmUsfQtidqbpg@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/percpu: move need_pcpuobj_ext() and clean up
 obj_exts ifdefs
To: Abhishek Bapat <abhishekbapat@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, hao.ge@linux.dev, 
	dennis@kernel.org, souravpanda@google.com, tatashin@google.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: gof94rwt6s7qqcstb8wrsze9o6oq36mm
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 88DEC140008
X-Rspamd-Server: rspam07
X-HE-Tag: 1797612486-48873
X-HE-Meta: U2FsdGVkX1/ccOhCLRiy6KsTgZQicFSgmYqTiR3wc5XXU46hxxUmydrwl3QhehuEO/PWzmlxpekT7/f45jCns84oyztdLe2SyKPotZXr9sy+NighIbFIPulpvbTo0YQMzRNfoVRlfcui0aSCkuvoMaTuRMMkBAOW/7KZ9ZfPCVfXE5LYmHf5oAIZGwA1s0X70NOqW2T1E4NdAqOd0rCXUKvfE8KuozgP1cjvMnEXDo1WiqrFQ8PAH7AaeuNDSnQ5c+L8jpBVLGszcG2jmR/MS8tGwCbxfhAdZxiYW2OpyeZGS0elEn6+VTHJzgKAvwhO07GjV57yFRtigawBVGvhn396pwqUZF5CAs6VfUTwiIh83KQlLLJZoweje5T4PO3jjhKPdgmTKMAT0HbCXZVgzguIhoFXVli3glM8H5Wuigu4IMPyHHreieamydVRKQ4ptwja50lot57r7YJg+k5F/RQT2mu/X7/qtc5YivBLk1AMsBYXIOwqIzkvlRXUjq68IpApl+33gEgtemIix4sIPvTRnXT12aVmwzaJK+fYs7QSY77L8VFYRrYb6ZARrZOcspGpQ1FmPzfqjFRMLL4HaGipgf8vxWW4JgwaFEbMkNdn8pxFs4ILrW0oK+lxekNDNPQ5sGsLl0BS+ah1k0u7bq+BLkxc0mB7VL8t3MsfxQnl2rDgsLM6T53c17lpoep++IAhjq0a2yw3gnmjVnYhgR2h1TrqWgoYfQYpeuYw1sINs29tmk/Zt+1lUokEPhRIvaHryV/S+tyg2vNK0495ai9EC5NH8hdtvtji3Mi/reBJruwftfPouTzmWoGgGsze18NDRZ3Pj2yvBmdqi6LhK2cEMHHBFvtFFZHhgcPQ3RBztbACK6Ip8VSdD0Rk/Wp8OHuVzybBi2zb5/RgrnmL+wqZ1dKf1AISRt498cY5ywpH5M2BFCLCLmWDnNVK2NDGemANEwX4kQvlmQ1yRvq
 17KQXmFa
 GmpaPcXmbnKVOSjvZJJtcQrMi9EEQOR5yCM3/zMgtAnJH19oGWhE42RmE/H479U/f4jvvTzYa3ek0FIECUrKMOHZoaYxJoH48dHBlSN//uHfS+4Lg50kCTzNe/5qGllcCVphMWXyVVIJAZOc/P2NJJDgTcEdxWgXojfeDA2UtS3WXYxCX/9+RjWVLi5LJyQ+Wm7/p1zqj8Zuv8rv0zPHfCbYKjLFd/VnswfoUD95BzaJUI0Q9B1wmQPqHd6+iYBzaZrum9R52mEdq70zngZ321bCrIV6RXUJ5oy8r+oHOJKYX2zAVB0dYwm86sPs6xuZvoogVzqkOYKn3m8sqDcEs3GBEytFvTP58Yx/dTSSK9YzrcOBYMZF8ey4dgcMnB0KwuWavdrzv7UXy7upXIJuVtblpUvCtDpw9gqji/ie8QZpuhEHtsC23Ddg4STzRasAabKeekm4g7r+kQDKJnoEsQSG+WUSTtVsb/5S/5pqAqHV64zz10IrZQojIgzPRsCmbgOt9I1FTigV6vjb3JfoxiJrhSQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 8:55=E2=80=AFPM Abhishek Bapat <abhishekbapat@googl=
e.com> wrote:
>
> On Thu, Dec 17, 2026 at 8:49=E2=80=AFAM Suren Baghdasaryan <surenb@google=
.com> wrote:
> >
> > need_pcpuobj_ext() has no users outside of mm/percpu.c, so move it
> > there from mm/percpu-internal.h.
> >
> > While at it, wrap obj_exts initialization, allocation and freeing into
> > helpers with stubs for !NEED_PCPUOBJ_EXT, to remove the ifdefs from
> > pcpu_alloc_first_chunk(), pcpu_alloc_chunk() and pcpu_free_chunk().
> >
> > No functional change intended.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>
> Reviewed-by: Abhishek Bapat <abhishekbapat@google.com>
>
> Thank you for putting this together!

Thanks!

>
> > ---
> >  mm/percpu-internal.h |  9 ------
> >  mm/percpu.c          | 68 +++++++++++++++++++++++++++++++++-----------
> >  2 files changed, 51 insertions(+), 26 deletions(-)
> >
> > diff --git a/mm/percpu-internal.h b/mm/percpu-internal.h
> > index 8cbe039bf847..c9cb948f13f5 100644
> > --- a/mm/percpu-internal.h
> > +++ b/mm/percpu-internal.h
> > @@ -87,15 +87,6 @@ struct pcpu_chunk {
> >         unsigned long           populated[];    /* populated bitmap */
> >  };
> >
> > -static inline bool need_pcpuobj_ext(void)
> > -{
> > -       if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> > -               return true;
> > -       if (!mem_cgroup_kmem_disabled())
> > -               return true;
> > -       return false;
> > -}
> > -
> >  extern spinlock_t pcpu_lock;
> >
> >  extern struct list_head *pcpu_chunk_lists;
> > diff --git a/mm/percpu.c b/mm/percpu.c
> > index 9cae47e985b6..3a42265a79bf 100644
> > --- a/mm/percpu.c
> > +++ b/mm/percpu.c
> > @@ -1301,6 +1301,53 @@ static void pcpu_init_md_blocks(struct pcpu_chun=
k *chunk)
> >                 pcpu_init_md_block(md_block, PCPU_BITMAP_BLOCK_BITS);
> >  }
> >
> > +#ifdef NEED_PCPUOBJ_EXT
> > +static inline bool need_pcpuobj_ext(void)
> > +{
> > +       if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
> > +               return true;
> > +       if (!mem_cgroup_kmem_disabled())
> > +               return true;
> > +       return false;
> > +}
> > +
> > +static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk)
> > +{
> > +       chunk->obj_exts =3D NULL;
> > +}
> > +
> > +static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t g=
fp)
> > +{
> > +       chunk->obj_exts =3D
> > +               pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> > +                               sizeof(struct pcpuobj_ext), gfp);
> > +
> > +       return chunk->obj_exts;
> > +}
> > +
> > +static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
> > +{
> > +       pcpu_mem_free(chunk->obj_exts);
> > +}
> > +
> > +#else /* NEED_PCPUOBJ_EXT */
> > +
> > +static inline bool need_pcpuobj_ext(void)
> > +{
> > +       return false;
> > +}
> > +
> > +static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> > +
> > +static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t g=
fp)
> > +{
> > +       return false;
> > +}
> > +
> > +static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> > +
> > +#endif /* NEED_PCPUOBJ_EXT */
> > +
> >  /**
> >   * pcpu_alloc_first_chunk - creates chunks that serve the first chunk
> >   * @tmp_addr: the start of the region served
> > @@ -1351,10 +1398,8 @@ static struct pcpu_chunk * __init pcpu_alloc_fir=
st_chunk(unsigned long tmp_addr,
> >
> >         alloc_size =3D pcpu_chunk_nr_blocks(chunk) * sizeof(chunk->md_b=
locks[0]);
> >         chunk->md_blocks =3D memblock_alloc_or_panic(alloc_size, SMP_CA=
CHE_BYTES);
> > -#ifdef NEED_PCPUOBJ_EXT
> >         /* first chunk is free to use */
> > -       chunk->obj_exts =3D NULL;
> > -#endif
> > +       init_pcpuobj_ext(chunk);
> >         pcpu_init_md_blocks(chunk);
> >
> >         /* manage populated page bitmap */
> > @@ -1422,15 +1467,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t=
 gfp)
> >         if (!chunk->md_blocks)
> >                 goto md_blocks_fail;
> >
> > -#ifdef NEED_PCPUOBJ_EXT
> > -       if (need_pcpuobj_ext()) {
> > -               chunk->obj_exts =3D
> > -                       pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> > -                                       sizeof(struct pcpuobj_ext), gfp=
);
> > -               if (!chunk->obj_exts)
> > -                       goto objcg_fail;
> > -       }
> > -#endif
> > +       if (need_pcpuobj_ext() && !alloc_pcpuobj_ext(chunk, gfp))
> > +               goto objcg_fail;
>
> Optional nit: fold need_pcpuobj_ext() into alloc_pcpuobj_ext(),
> returning true when obj_exts is not needed. That drops the
> !NEED_PCPUOBJ_EXT stub for need_pcpuobj_ext(). It also avoids a no-op
> stub that returns false and simplifies this check to just
> !alloc_pcpuobj_ext(chunk, gfp).

Hmm. Yeah but returning a successful allocation when it was skipped
(not needed) is logically a bit weird. Also I like the way
need_pcpuobj_ext() combines all the conditions that require
pcpobj_ext, so let's keep it in one place.

>
> >
> >         pcpu_init_md_blocks(chunk);
> >
> > @@ -1439,10 +1477,8 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t=
 gfp)
> >
> >         return chunk;
> >
> > -#ifdef NEED_PCPUOBJ_EXT
> >  objcg_fail:
> >         pcpu_mem_free(chunk->md_blocks);
> > -#endif
> >  md_blocks_fail:
> >         pcpu_mem_free(chunk->bound_map);
> >  bound_map_fail:
> > @@ -1457,9 +1493,7 @@ static void pcpu_free_chunk(struct pcpu_chunk *ch=
unk)
> >  {
> >         if (!chunk)
> >                 return;
> > -#ifdef NEED_PCPUOBJ_EXT
> > -       pcpu_mem_free(chunk->obj_exts);
> > -#endif
> > +       free_pcpuobj_ext(chunk);
> >         pcpu_mem_free(chunk->md_blocks);
> >         pcpu_mem_free(chunk->bound_map);
> >         pcpu_mem_free(chunk->alloc_map);
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >

