Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C879E606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 03:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z/3feLvw
Received: by kanga.kvack.org (Postfix)
	id 5C8BE6B00EF; Sun, 27 Dec 2026 22:36:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 578206B05B0; Sun, 27 Dec 2026 22:36:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 469646B05B2; Sun, 27 Dec 2026 22:36:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0F90A6B00EF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 22:36:33 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9C459C0151
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 03:36:30 +0000 (UTC)
X-FDA: 85591979340.10.75A57BD
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	by imf08.hostedemail.com (Postfix) with ESMTP id 9BCBA16000E
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 03:36:28 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="Z/3feLvw";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf08.hostedemail.com: domain of surenb@google.com designates 209.85.160.182 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798428988;
	b=NWR7eSmsEEr3RMkU59Kkl1qkBoQY8ageNgsO6HH5Apm75fnkftiyrmyUI25QAhrCjADeN/
	qNweUm9croHrup89PKV0kUzPODr5xxT1Ef/alZuNM2Wqj0aU3ayOWRiyEqJ23WEnPEDVQi
	4VfM0qI37VT7w36WK6UH0dSpr8GNfd0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798428988;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0WHGxbtzMRZBMcPgGqFvv0zXC6lA5s9sZvE7i8LqNq8=;
	b=U5hHMFUO2d7qSyatmc5pCIZ6LN3FsUS4mhS8aV54SmohA6KInh//Oy7Uu2LtR35IUcU5rM
	JIJ/1EQZvq6yl9xNtTmcTnfY5TN88lAprr6rDzozw09evOwUaMG5M0y75Q6Pn0G1NhQY9C
	HpeYUYKKk7uCuAr5ZdI6suf+59hk7qQ=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="Z/3feLvw";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf08.hostedemail.com: domain of surenb@google.com designates 209.85.160.182 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5607b499302so1286691cf.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:36:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798428988; cv=none;
        d=google.com; s=arc-20260327;
        b=fnXz6wexpm8uFtb9c/UVQLG3h08FcLg/r1Eocm7PSqfVkKIwTeW+vKTsKbmCUvpTFb
         oTGyI56UlXStx6SBDtB4z9ZJ28oNDgC1C8Kyf1SGCBfCBQVzhhjn2Yeg8Zbbq+TrQzHQ
         qvqTbogbYGuOnJRrfKPiYba+WzhYrtW3TW1wTGI5Od323Wx1KzzZiAwcHZVNIebodU/J
         +Y1/ELld81zEfAopVBx5BRhbo/yKOE3wccZqAJ5eRkk/TCQoI80j3Tn1Avqe/UEab0jS
         ItkOZDoGf9iM+xyrYpNhTIusHStLMc+Q74wqBU23FovtVVTh1pGeYIPtmx3B2iG52zHj
         i8JA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0WHGxbtzMRZBMcPgGqFvv0zXC6lA5s9sZvE7i8LqNq8=;
        fh=j6H0mHN53TxgbGASPVLOLnCe2iPpIv83fIIUgCytkqk=;
        b=cSZzAEMqD9qryThhDSzwoCXhyXtrDeeHiuDj42aNu9kYL/C+XaJ+vpAjPNq90dbNZI
         psg/0xuFR0VKz68sgaySm1uqDxhiWlTiBzpN25yQNlbX/9Zdtw4GY2k9MOL4E+lq1uQV
         dEdcWFT3dnpxZn0ri0Lx5/Rk114TDoFk7bHVm/MnrXgp3WoVGRQF6w3SzyTI9BKrC9De
         NxaRw2a5ZqX9xznXS81y2MLXlOVhoKRFaj/+WgRkdu6hrteer8VLXTn+T1QqeTiuJAbM
         ANyttb3g/Wg+XMvOQazNVzc/6UKaqKBSKiFiyQUbobHhsSGvmh4eL1SLMxdaqbSGQU0y
         rd4A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798428988; x=1799033788; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0WHGxbtzMRZBMcPgGqFvv0zXC6lA5s9sZvE7i8LqNq8=;
        b=Z/3feLvw2JAW35pMeC7qe0Ji93+qROzVdtz1lDKiaOd5QIDf9c/97litI3pk+JOQw2
         Kg7IY9eIiMXgtf4ZPjdlzvh4nz4ZmySdEx4fmUlCB40Ktqgka8nCc7giLH5XiByGkyv5
         3zeirWjSeIK4+u08IQa/eVIi05mTm4UJcb2OdncWOuxMcDugke4II6hUbJMNKmtn8yMc
         DvXJAPS/NSADyZDb0+YADRhs/XWp9YSIUEKzEoTapC5H1xrsSift8xou3/I6VZkce7n0
         4o57X9nXR3XBKUuOgiSOfWQ4afWNLj6FkI+2Fsm5mzNk9QZghTWcAwFOi1DvgtUTmPQP
         w4aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798428988; x=1799033788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0WHGxbtzMRZBMcPgGqFvv0zXC6lA5s9sZvE7i8LqNq8=;
        b=E+FYkAVE21Sf0/y+2kwPHpH1LgPwU2KbCHytZpJI3WkuzUAFltDxsjRhrFrOKW++Ws
         YMXTR5BtbYhRpBM/UMLRdaFRAC1ZFbsLlokxWvmSENvQvj1bYaGznjEPQAe4lV9OKsJv
         Me5HweU9HQo5EU+1hcUB+RN5L7TCHxV7BJkiX9uOF7UP/P+Sj688eXcs7D2POPQBal8o
         /RSHwkKwRpVxosTVhkn6pw+WgMKRtJE2VOY3iG6Hf/I0Kol1cNLa9xhXb/pwZvbqB/KY
         5iAmwriKrX8Jga6KpGX9XggoHKxdk+tQtZ15WoBgqFtbd1jw4ZWmlxhcinza7Bxl4g+4
         mzzg==
X-Forwarded-Encrypted: i=1; AL+hErFj4OTLsUwW2Fi3qgDXUiu3JxKu6rJU8IkM5drERtvPE7qJqa4gT+r44Hegc9usOPW0jUX7qWLoUw==@kvack.org
X-Gm-Message-State: AB4q+uEqPCMWOwTi/8U0hUJteAPVl+KE8imQDa9XwVKg7GRGnvv5MjBp
	JwkzDeKek23ySLbbIcgWN8iihilWuapnx/6qRAGCtE+BJnk5OL1VEcVicvjqO4BPaMqw3fIkm4n
	Ezev/6Sf1drFD1mip6xCtT1KSUkRqmjvDZYueQSET
X-Gm-Gg: AZFdTZf1sVSsC4Z+jIOjGX2Q3awA+1SwXaduLugMGDgLFWrJuQxH9wHfdj+zscsbvMT
	hEFZPhgXgWjSBp23wEZ9vkotKI3zmnFA6PMhkSX1aj3O9GpcpGiWQukEPY8RjXq1HPBy32kz0ld
	VdMScKCEVaGvXqvwd6JSWHBOZK3VB4Vm8tVzeuAd/Jwsc6LIQZlSiNDjYQvaupmkg4QlIgovyff
	zyr88Cx5AiHiR9djRW3NRsn8DAchlRYQftlKm+e8+nlkAKFQMqk+8YBMLO7TrU6TXqMnigvPl3o
	PfH1Tzdb1TqwjmuMiPC2zvT/6r3y9ahdglareKhCrtV5vhhuUK1Luy3HV8rAOQx9wP6bgtp/z4H
	JtRLjRYAxVL57os7Ibcf9pI5sAeOa7trOQpBl3yuPTEFU+sTsYrlJC43RmFGPPzUXsENqbN10y+
	a7tEqwZJ0zpGHN6MHh
X-Received: by 2002:ac8:5cd0:0:b0:560:7193:70c9 with SMTP id
 d75a77b69052e-5608d70f133mr73238691cf.9.1798428986969; Sun, 27 Dec 2026
 19:36:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227192409.3379080-1-surenb@google.com> <20261227192409.3379080-4-surenb@google.com>
 <1cf2c421-5d8b-4287-be18-32657330428e@linux.dev>
In-Reply-To: <1cf2c421-5d8b-4287-be18-32657330428e@linux.dev>
From: Suren Baghdasaryan <surenb@google.com>
Date: Sun, 27 Dec 2026 19:36:15 -0800
X-Gm-Features: Aa3M54oT5kbqQF7mF7nhJ-UZ5eYffjfLVh3IDmhjKZXvD6Y8bCo4YZAEvpI0Lxg
Message-ID: <CAJuCfpGJEjJC1z1Y4uRk0LRXCAzpPTEPv5HBAkQq95GYEvuCuw@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] mm/percpu: shrink obj_exts when profiling or
 kmemcg is disabled
To: Hao Ge <hao.ge@linux.dev>
Cc: david@kernel.org, vbabka@kernel.org, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, akpm@linux-foundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9BCBA16000E
X-Rspam-User:
X-Stat-Signature: kw1m3qppctz8eg1u5ascobzdgh39nte8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798428988-705647
X-HE-Meta: U2FsdGVkX18KvaAQgNXutKY9JW1c69z2kOv4BNrPGGuQHS7QGhsMdb625Q7orCmHDvUbdrXGzMmX+e09UB5QVKTyB6OlRtCFqnNt+2qZV0OQorW5e9cJa/BrTEhlSa0soxt/Zw5SFkOrO8YzCYBouNBbXaLC+CHTd2W5QOi8YJhJoocZqFOekLKccWGUrGiRTAnlOub1ZsHCCmsNUsl283jMEWkxzK+RqGkkBawzu6gLOukdAve6Plv0b/xGX3cUMKNacGFcef6HbX3NX2r0AIqQZi9n3piZ+ylpY8gosWyzKHmQAKRqPQAjAmL30JgQLTfBc6AzT9SF6alJO0DcGDBvv2m8/gZglrCmQySLJY813LAQ5eSmx7VN9pfUBZRPK7rNqhKy8cYT/PNElt8IguNaOy+zCjQu3TLJBu5+rUh8Vu4szfhVG+SvQ8MMJH5S1JVQ7MT7jj7KrM2jI8HDQqxEx8JGV6CWEH+4D7af7ZY6z92bI4TJaRF8BNEV00Fn2c1kB059vf/NldH+uswt6+vds662LNkfECVol6T+tdHjH8R6x5xv18SHDzQrU+9/JKKviac7JS5MRwALpSA7hV7/FOcYX5rUtXHcrjbHeIxuI1KdSkxbWqTcbLCU1INRAUBVxCbRGdVPT+ifBNSM6TnYE6y1VbraTYWtvCsI82L7s12Yds7tSQCCANrwi5RLzvrvHtdCS4uCjvJy2kiitpCN8k7c4lK0NB3wt5APuF109gEEnQwITYjB2S6gWLt7RU4uS3yTLatkQijVREGGJBDUS8pdJjqSanv1Bz1IgPHPxq11s44KRLJVBL8+D9dvDZMIpX3tKDbspMv/+a3kb4kcKHlhlQ4tmNCU8Ibg8na8DVhXYX+/oKbEaTB3rCGiCe2eavr5naw/qVGO7W621oDtug0b8FnazEjA/keqYepXeBakTLZ2r63SwJkv1h/OrOo2PIAwDIftVKm2xPq
 2LpoBx0p
 7WOjpB+g9F/AuIsLdf2jLf5VBQfggbfHXBn2F2KrpvgAj04hCvztJIrOtcO+RmUykd+0jcBJwl0kbBzYmRZqnjTQGqU0wNITmmH6db+Q8ZRUzbvz0Jm/fS9lsOdrto2qvXR89E/rlWdr1JO1jRPCWt0ncMxJ+djxaUxU5ewj8CWyiwYxpKnX082FQGoKb5MbJPG1wyL0EAkOctFGsrpSAs3LyiI2hKpVbgioW7T3HyKVkzuAOR6TLY19UofU9oBsoJ9rJPL4wSOCXpvfYmyQfBh1amFtgjX160x2Nj71+5WSIxcSaaTEPADj3540NSSeqDKf4IeczPvfhdhFY9Vwvej42ViG7/yA1Bat5HLqRGfZ4JHp8Mq7Qxl92Y3IegenubR7Sl0qeGZGr5TZZT3e3EkwFhhHa/y9Qh3nL5ULuspfRVIew29iuQ52+5GnpqDztIIcJ9E9+uVa1neDAFIF9pzGwlKhTv8CCmDXdyLZkV7vd5lTMxItqgRXgsicrcOmnxN35IIBOLKlTTfNsWN/Tdl83ncgqL06hmqca
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 5:59=E2=80=AFPM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Suren
>
> On 2026/12/28 03:24, Suren Baghdasaryan wrote:
> > When both CONFIG_MEMCG and CONFIG_MEM_ALLOC_PROFILING are enabled,
> > struct pcpuobj_ext contains both a struct obj_cgroup pointer and a
> > union codetag_ref. If memory allocation profiling is permanently
> > disabled (at boot or after a runtime shutdown) while kmem accounting
> > remains enabled, or if cgroup.memory=3Dnokmem is set while profiling is
> > supported, every dynamic chunk still allocates the full struct, wasting
> > half of its obj_exts vector.
> >
> > Mirror struct slabobj_ext by turning struct pcpuobj_ext into a union of
> > the two pointer-sized fields and allocating one or two entries per map
> > bit depending on which features are active. Wrap the definition in
> > NEED_PCPUOBJ_EXT so builds with both configs disabled do not declare an
> > empty union.
> >
> > When both configs are enabled, record the active entries per chunk in a
> > u8 obj_exts_flags bitmask in the existing 2-byte padding hole between
> > isolated and start_offset (so struct pcpu_chunk does not grow on
> > architectures with 4-byte-aligned int, leaving 1 byte of padding).
> > Storing the layout on each chunk avoids changing the stride for chunks
> > allocated before a runtime profiling shutdown, while allowing chunks
> > allocated afterwards to omit the tag slots as well. The bitmask is set
> > once before the chunk is published under pcpu_lock. In builds with
> > only one of the configs enabled, the helpers fold to compile-time
> > constants with no extra fields or runtime checks.
> >
> > Fold the availability check into alloc_pcpuobj_ext() (removing
> > need_pcpuobj_ext()) and return true when neither field is needed, so
> > a concurrent shutdown cannot produce a spurious allocation failure.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > Suggested-by: Hao Ge <hao.ge@linux.dev>
> > ---
> >  mm/percpu-internal.h |  27 +++++++---
> >  mm/percpu.c          | 120 ++++++++++++++++++++++++++++++++++---------
> >  2 files changed, 117 insertions(+), 30 deletions(-)
> >
> > diff --git a/mm/percpu-internal.h b/mm/percpu-internal.h
> > index c9cb948f13f5..d55d7bb530f5 100644
> > --- a/mm/percpu-internal.h
> > +++ b/mm/percpu-internal.h
> > @@ -32,17 +32,29 @@ struct pcpu_block_md {
> >       int                     nr_bits;        /* total bits responsible=
 for */
> >  };
> >
> > +#if defined(CONFIG_MEMCG) || defined(CONFIG_MEM_ALLOC_PROFILING)
> > +
> > +#define NEED_PCPUOBJ_EXT
> > +
> > +/* Flags are needed only if both configs are enabled */
> > +#if defined(CONFIG_MEMCG) && defined(CONFIG_MEM_ALLOC_PROFILING)
> > +#define NEED_PCPUOBJ_EXT_FLAGS
> > +#endif
> > +
> >  struct pcpuobj_ext {
> > +     /*
> > +      * All elements of the union should be pointer-sized to avoid mem=
ory
> > +      * waste.
> > +      */
> > +     union {
> >  #ifdef CONFIG_MEMCG
> > -     struct obj_cgroup       *cgroup;
> > +             struct obj_cgroup       *cgroup;
> >  #endif
> >  #ifdef CONFIG_MEM_ALLOC_PROFILING
> > -     union codetag_ref       tag;
> > +             union codetag_ref       tag;
> >  #endif
> > +     };
> >  };
> > -
> > -#if defined(CONFIG_MEMCG) || defined(CONFIG_MEM_ALLOC_PROFILING)
> > -#define NEED_PCPUOBJ_EXT
> >  #endif
> >
> >  struct pcpu_chunk {
> > @@ -71,6 +83,9 @@ struct pcpu_chunk {
> >       bool                    immutable;      /* no [de]population allo=
wed */
> >       bool                    isolated;       /* isolated from active c=
hunk
> >                                                  slots */
> > +#ifdef NEED_PCPUOBJ_EXT_FLAGS
> > +     u8                      obj_exts_flags; /* PCPUOBJ_EXT_* flags */
>
> Thanks for your work. Perhaps we can simplify this a bit.
> Rather than the u8 obj_exts_flags, we could record the layout
> in the low bits of the obj_exts pointer itself, the way folio->mapping
> does with FOLIO_MAPPING_*:
>
> #define PCPUOBJ_EXT_CGROUP   BIT(0)
> #define PCPUOBJ_EXT_TAG      BIT(1)
> #define PCPUOBJ_EXT_FLAGS    (PCPUOBJ_EXT_CGROUP | PCPUOBJ_EXT_TAG)
>
> static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
> {
>         return (unsigned long)chunk->obj_exts & PCPUOBJ_EXT_FLAGS;
> }
>
> static inline struct pcpuobj_ext *pcpu_obj_exts(struct pcpu_chunk *chunk)
> {
>         return (struct pcpuobj_ext *)((unsigned long)chunk->obj_exts &
>                                       ~PCPUOBJ_EXT_FLAGS);
> }
>
> static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
> {
>         pcpu_mem_free(pcpu_obj_exts(chunk));
> }
>
> and in alloc_pcpuobj_ext(), after a successful zalloc:
>
>         chunk->obj_exts =3D
>                 (struct pcpuobj_ext *)((unsigned long)obj_exts | flags);
>
> The vector comes from pcpu_mem_zalloc() (kzalloc/ __vmalloc), so it is
> at least pointer-aligned and the two low bits are free.
>
> This way, we may be able to drop the NEED_PCPUOBJ_EXT_FLAGS branch entire=
ly.

Hi Hao,
True, we could reuse the low bits of the obj_exts pointer but I don't
think such bit squeezing is justified here. We don't gain any space
because adding obj_exts_flags does not change the size of the
pcpu_chunk struct. On any architecture with 4-byte-aligned integers
bool immutable (1 byte) and bool isolated (1 byte) immediately follow
void *data, leaving a 2-byte padding hole before int start_offset. u8
obj_exts_flags fits into that hole with 1 extra padding byte.
It's true that we can get rid of NEED_PCPUOBJ_EXT_FLAGS but OTOH we
also will have to mask those bits when we need to access the pointer.
Overall, I think having a separate field for these flags is cleaner.
Please let me know if you disagree.
Thanks,
Suren.

>
> Thanks
> Best Regards
> Hao
>
> > +#endif
> >       int                     start_offset;   /* the overlap with the p=
revious
> >                                                  region to have a page =
aligned
> >                                                  base_addr */
> > @@ -81,7 +96,7 @@ struct pcpu_chunk {
> >       int                     nr_populated;   /* # of populated pages *=
/
> >       int                     nr_empty_pop_pages; /* # of empty populat=
ed pages */
> >  #ifdef NEED_PCPUOBJ_EXT
> > -     struct pcpuobj_ext      *obj_exts;      /* vector of object cgrou=
ps */
> > +     struct pcpuobj_ext      *obj_exts;      /* vector of object exten=
sions */
> >  #endif
> >
> >       unsigned long           populated[];    /* populated bitmap */
> > diff --git a/mm/percpu.c b/mm/percpu.c
> > index 60439d34040a..fe5a277aa802 100644
> > --- a/mm/percpu.c
> > +++ b/mm/percpu.c
> > @@ -1303,27 +1303,82 @@ static void pcpu_init_md_blocks(struct pcpu_chu=
nk *chunk)
> >  }
> >
> >  #ifdef NEED_PCPUOBJ_EXT
> > -static inline bool need_pcpuobj_ext(void)
> > +#define PCPUOBJ_EXT_CGROUP   BIT(0)
> > +#define PCPUOBJ_EXT_TAG              BIT(1)
> > +
> > +#ifdef NEED_PCPUOBJ_EXT_FLAGS
> > +static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
> >  {
> > -     if (!mem_alloc_profiling_permanently_disabled())
> > -             return true;
> > -     if (!mem_cgroup_kmem_disabled())
> > -             return true;
> > -     return false;
> > +     return chunk->obj_exts_flags;
> > +}
> > +
> > +static inline void pcpu_obj_ext_set_flags(struct pcpu_chunk *chunk, u8=
 flags)
> > +{
> > +     chunk->obj_exts_flags =3D flags;
> > +}
> > +#else /* NEED_PCPUOBJ_EXT_FLAGS */
> > +static inline u8 pcpu_obj_ext_flags(struct pcpu_chunk *chunk)
> > +{
> > +     return IS_ENABLED(CONFIG_MEMCG) ? PCPUOBJ_EXT_CGROUP : PCPUOBJ_EX=
T_TAG;
> > +}
> > +
> > +static inline void pcpu_obj_ext_set_flags(struct pcpu_chunk *chunk, u8=
 flags)
> > +{
> > +}
> > +#endif /* NEED_PCPUOBJ_EXT_FLAGS */
> > +
> > +static inline bool pcpu_obj_ext_has_cgroup(struct pcpu_chunk *chunk)
> > +{
> > +     return pcpu_obj_ext_flags(chunk) & PCPUOBJ_EXT_CGROUP;
> > +}
> > +
> > +static inline bool pcpu_obj_ext_has_tag(struct pcpu_chunk *chunk)
> > +{
> > +     return pcpu_obj_ext_flags(chunk) & PCPUOBJ_EXT_TAG;
> > +}
> > +
> > +static inline size_t pcpu_obj_ext_stride(u8 flags)
> > +{
> > +     return !!(flags & PCPUOBJ_EXT_CGROUP) + !!(flags & PCPUOBJ_EXT_TA=
G);
> > +}
> > +
> > +static inline struct pcpuobj_ext *pcpu_obj_ext(struct pcpu_chunk *chun=
k,
> > +                                            int off)
> > +{
> > +     size_t stride =3D pcpu_obj_ext_stride(pcpu_obj_ext_flags(chunk));
> > +     size_t idx =3D off >> PCPU_MIN_ALLOC_SHIFT;
> > +
> > +     return &chunk->obj_exts[idx * stride];
> >  }
> >
> >  static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk)
> >  {
> >       chunk->obj_exts =3D NULL;
> > +     pcpu_obj_ext_set_flags(chunk, 0);
> >  }
> >
> > +/* Returns false only on allocation failure. */
> >  static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t g=
fp)
> >  {
> > +     u8 flags =3D 0;
> > +
> > +     if (!mem_cgroup_kmem_disabled())
> > +             flags |=3D PCPUOBJ_EXT_CGROUP;
> > +     if (!mem_alloc_profiling_permanently_disabled())
> > +             flags |=3D PCPUOBJ_EXT_TAG;
> > +     if (!flags)
> > +             return true;
> > +
> >       chunk->obj_exts =3D
> >               pcpu_mem_zalloc(pcpu_chunk_map_bits(chunk) *
> > +                             pcpu_obj_ext_stride(flags) *
> >                               sizeof(struct pcpuobj_ext), gfp);
> > +     if (!chunk->obj_exts)
> > +             return false;
> > +
> > +     pcpu_obj_ext_set_flags(chunk, flags);
> >
> > -     return chunk->obj_exts;
> > +     return true;
> >  }
> >
> >  static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk)
> > @@ -1333,16 +1388,11 @@ static inline void free_pcpuobj_ext(struct pcpu=
_chunk *chunk)
> >
> >  #else /* NEED_PCPUOBJ_EXT */
> >
> > -static inline bool need_pcpuobj_ext(void)
> > -{
> > -     return false;
> > -}
> > -
> >  static inline void init_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> >
> >  static inline bool alloc_pcpuobj_ext(struct pcpu_chunk *chunk, gfp_t g=
fp)
> >  {
> > -     return false;
> > +     return true;
> >  }
> >
> >  static inline void free_pcpuobj_ext(struct pcpu_chunk *chunk) {}
> > @@ -1468,7 +1518,7 @@ static struct pcpu_chunk *pcpu_alloc_chunk(gfp_t =
gfp)
> >       if (!chunk->md_blocks)
> >               goto md_blocks_fail;
> >
> > -     if (need_pcpuobj_ext() && !alloc_pcpuobj_ext(chunk, gfp))
> > +     if (!alloc_pcpuobj_ext(chunk, gfp))
> >               goto objcg_fail;
> >
> >       pcpu_init_md_blocks(chunk);
> > @@ -1614,6 +1664,13 @@ static struct pcpu_chunk *pcpu_chunk_addr_search=
(void *addr)
> >  }
> >
> >  #ifdef CONFIG_MEMCG
> > +static inline struct obj_cgroup **pcpu_obj_ext_cgroup(struct pcpu_chun=
k *chunk,
> > +                                                   int off)
> > +{
> > +     /* If cgroup is present, it comes first. */
> > +     return &pcpu_obj_ext(chunk, off)->cgroup;
> > +}
> > +
> >  static bool pcpu_memcg_pre_alloc_hook(size_t full_size, gfp_t gfp,
> >                                     struct obj_cgroup **objcgp)
> >  {
> > @@ -1640,9 +1697,10 @@ static void pcpu_memcg_post_alloc_hook(struct ob=
j_cgroup *objcg,
> >       if (!objcg)
> >               return;
> >
> > -     if (likely(chunk && chunk->obj_exts)) {
> > +     if (likely(chunk && chunk->obj_exts &&
> > +                pcpu_obj_ext_has_cgroup(chunk))) {
> >               obj_cgroup_get(objcg);
> > -             chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup =3D o=
bjcg;
> > +             *pcpu_obj_ext_cgroup(chunk, off) =3D objcg;
> >
> >               rcu_read_lock();
> >               mod_memcg_state(obj_cgroup_memcg(objcg), MEMCG_PERCPU_B,
> > @@ -1656,15 +1714,16 @@ static void pcpu_memcg_post_alloc_hook(struct o=
bj_cgroup *objcg,
> >  static void pcpu_memcg_free_hook(struct pcpu_chunk *chunk, int off,
> >                                size_t full_size)
> >  {
> > -     struct obj_cgroup *objcg;
> > +     struct obj_cgroup **objcgp, *objcg;
> >
> > -     if (unlikely(!chunk->obj_exts))
> > +     if (unlikely(!chunk->obj_exts || !pcpu_obj_ext_has_cgroup(chunk))=
)
> >               return;
> >
> > -     objcg =3D chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup;
> > +     objcgp =3D pcpu_obj_ext_cgroup(chunk, off);
> > +     objcg =3D *objcgp;
> >       if (!objcg)
> >               return;
> > -     chunk->obj_exts[off >> PCPU_MIN_ALLOC_SHIFT].cgroup =3D NULL;
> > +     *objcgp =3D NULL;
> >
> >       obj_cgroup_uncharge(objcg, full_size);
> >
> > @@ -1695,11 +1754,23 @@ static void pcpu_memcg_free_hook(struct pcpu_ch=
unk *chunk, int off,
> >  #endif /* CONFIG_MEMCG */
> >
> >  #ifdef CONFIG_MEM_ALLOC_PROFILING
> > +static inline union codetag_ref *pcpu_obj_ext_tag(struct pcpu_chunk *c=
hunk,
> > +                                               int off)
> > +{
> > +     struct pcpuobj_ext *ext =3D pcpu_obj_ext(chunk, off);
> > +
> > +     if (pcpu_obj_ext_has_cgroup(chunk))
> > +             ext++;
> > +
> > +     return &ext->tag;
> > +}
> > +
> >  static void pcpu_alloc_tag_alloc_hook(struct pcpu_chunk *chunk, int of=
f,
> >                                     size_t full_size)
> >  {
> > -     if (mem_alloc_profiling_enabled() && likely(chunk->obj_exts)) {
> > -             union codetag_ref *ref =3D &chunk->obj_exts[off >> PCPU_M=
IN_ALLOC_SHIFT].tag;
> > +     if (mem_alloc_profiling_enabled() &&
> > +         likely(chunk->obj_exts && pcpu_obj_ext_has_tag(chunk))) {
> > +             union codetag_ref *ref =3D pcpu_obj_ext_tag(chunk, off);
> >
> >               alloc_tag_add(ref, current->alloc_tag, full_size, ref);
> >       }
> > @@ -1708,8 +1779,9 @@ static void pcpu_alloc_tag_alloc_hook(struct pcpu=
_chunk *chunk, int off,
> >  static void pcpu_alloc_tag_free_hook(struct pcpu_chunk *chunk, int off=
,
> >                                    size_t full_size)
> >  {
> > -     if (mem_alloc_profiling_enabled() && likely(chunk->obj_exts)) {
> > -             union codetag_ref *ref =3D &chunk->obj_exts[off >> PCPU_M=
IN_ALLOC_SHIFT].tag;
> > +     if (mem_alloc_profiling_enabled() &&
> > +         likely(chunk->obj_exts && pcpu_obj_ext_has_tag(chunk))) {
> > +             union codetag_ref *ref =3D pcpu_obj_ext_tag(chunk, off);
> >
> >               alloc_tag_sub(ref, full_size, ref);
> >       }

