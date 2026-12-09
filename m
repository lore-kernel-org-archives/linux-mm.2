Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70733606A338
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NGnXNU1m
Received: by kanga.kvack.org (Postfix)
	id 41F7F6B05B3; Wed,  9 Dec 2026 14:03:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F6856B05B4; Wed,  9 Dec 2026 14:03:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30CDD6B05B7; Wed,  9 Dec 2026 14:03:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E7D646B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:03:22 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 482DF40344
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:03:22 +0000 (UTC)
X-FDA: 85525367844.22.749B56F
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	by imf26.hostedemail.com (Postfix) with ESMTP id 4D88C140004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:03:20 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NGnXNU1m;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf26.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.52 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796843000;
	b=TYZyGY6Drqz2NAST33yEtIt73ikrQx9omot49n5GsPkqwtN8RrAzLaw9HdKf/6qmAxccJ6
	n5K1kdaK0ltEzrv5n4fOtszQsPH07JNjzODDAvyjuu9LNPCePwdcIF1ZLBLaYTI0lhDteQ
	NLarQR9FeL9SNOoPQHyK+fWpoFmEdPY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796843000;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
	b=3OwROhKPl4DLj6jsGe+L0WnL/Sop5Lj2ByTy7NxOz9yyrMUG4wjK6kXTvBAK5Z6OHtnNJY
	FqLfLT/ibkrUEiPR247UG2WAGZDWZ7KLiBW4tUtmwaVp9rLjPAjzkSFOu+XNjcBfTqbPIu
	vtmPYt5yskJWHq0uo6jAM8Mc7pBqn8o=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NGnXNU1m;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf26.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.52 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c516a192844so181409366b.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 11:03:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842999; cv=none;
        d=google.com; s=arc-20260327;
        b=B2JbVEUHfOf8IKjhc1Sletl00M2HJmVWxddioledDPsabMGGdMh2z9HiLcHKr+s8V9
         MBPBjFxBeEIFP0i0M6M6I2QiAc0KSUMFg4nMgdSskq6JYAYGgSxwdfwEqGGPIoDltt+G
         Bnl/Y83XwIq3TTSzUL6x3Dg7V4ekbU/HQ1w2FaeZ78mZsnPQiZOKvIcqeFS2AH5+tY4U
         k2sQTcFsrDYKDLUUKIeuknCrmz1YzEZvu5VzQZ9kK31l7SbHhXil1pmMdOkNolJbFDOX
         6mdWzCAk8RnIppDUguJuqMF9+4IPtSehjS0GMGIdwlusgEX3VSyi/pL8yU3DwFNZUUTP
         SvAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        fh=bgtaJBnS46MAuFXWXA0vFNE63ZhPxcoVoJFz2Kq2f/8=;
        b=r5QFqP3gBmlxlGGDUVL8u2NeBunPOJ9wDJMiWObNOymRhjz4uAohEuobgv3ibHY2cI
         oWzN/MLHJdsRKmq5aV+FpoBB8LFTblKs0Vwdk2MPg8iLpRKq4aqBYI2VfLl/SJh6IJET
         lwBPgJfSMuihGLJGnysr5Sgw+WrZ0SpKjHgXnpCqcf1o3vdvg2XDiRXr6Ms6LvvtPhZi
         En6r9nNZGxAkMIYz/wcaOyiwBFzi26JLuv+cL1MDVZLciBbh9Ig9vK+LuqcxwRtoWTLj
         mDy4ESuMe5/VYqOrTDS4teid/AMbU61UcpNNo8kTAyPz7mdW6PIv19vcxYQN2672dTK+
         7sTQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796842999; x=1797447799; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=NGnXNU1mUfwDh2iwKIcSfzkJbTNltjO4nTHkyEZLXBY3HaZRb+MajZlrDx0PzMCoaA
         FFlWBStr7nZzf727sHmXjOh5fZrcRLk/rdlkid3v9fVlxRbd9bynGLhi7JPUrXoLw/CG
         12cVYumEGbn8tWyi+730lHwv2lkbmOIyHeNNrmr0BkI5gEG6Sr0+pz88unHHoEYTdn9m
         QJRfEZ98WGoD7iZg8VV25hflJvmX5ARe0sm5RopA7yODYTIhjZWr9Pq5QpkmLwtSUD5s
         vYz53Dzq/GgReRP6SBVdprm0ZfAdFCZ9b62CrwRRUU9JUZshCNvB47tHbJ1Dci5S42Gv
         lWdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842999; x=1797447799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=ZUdaS3obw7EdruhBlXGSJDTmrYT5kkfNRY2rypPfbMnOtLzm6ujcQf4H5oPRfaDejM
         LtUXX1095HGn8f4t9JRUXDJ4IjAlSj8Je5i35mcTHoxpWT13Eo23UocPWa/w9rZLg5Kb
         jShfInRvdIN/xJbYcAVXHys/aipDWl22UDAsPywR3fJGoNWJH/oHBY/0sRS+j+SMqUhw
         RzjDn4R2qSnOJvd/1if3tHhPhlXSeeAcOO/ZwwfiF8V38QkQdXcntjVfGlUdWTE1DfkF
         Fl1t4pUHZQjptrjQhi7c3BAov4aVPicI8hnDXI7ePeOWfPqbg0tITuBDsCsl8p9NtFuA
         65/g==
X-Forwarded-Encrypted: i=1; AL+hErEl2zQbYwAmqhO/ZEWNdwS4edqlpT+eabT252NldTQkACNjMrzmCK+LeoCLBOuCfk8g+xe46q6uew==@kvack.org
X-Gm-Message-State: AB4q+uFpwmQldi28bOlg1dFFdKmBbmWJw8+0osWLql5NDZH6jTJDMV4l
	wihOhJ0H6CkMCgu8YJoxwKYZwAUhMqVA630JRjLykCzGMNmHYjd87dkoMEXULreyA4RnIE99PNN
	gc/z5AxxyegMznH3XWm2YPQn40JsVbrlH2OnNMmIz
X-Gm-Gg: AZFdTZez1hqhmPCZaUrGAMof0acO9+SSI5M8yuRrZVcmb6nPM1l9CVV1C5VwZLdzawi
	fEyPoFPpsUfWwkRwFpNmjinPpbUV1GI7nOwkpu426kzbYRGbOY8oTc+10N4eYpIetxzbkVAJfbW
	7mtLRUlvxMejYNHSGMpM9t9GXH+PZGZrUyGsxVaCh3bktsy4Cyk4gHB9BGyJxVuUnYN86RuAHx7
	4cCI97E2iWYpL6TO4RAfYn3R4oxP7k0awqG0TSeUgDAUDybVtmJ7TlDhmO8Rv7cq6E82IyNB/+L
	YQ13oygg5JUtI92S+FZIPb9/UBirLUO8y/aZTcKNIs8Z9EqZ//fpg/Jfrcy5qk7ZOVIfP0nKLCa
	Far6KgtimIBVz9xC9N5Ne1Fn3F/O67G3RFAQoefQGGMhmyFkIyVXYvUkL/jXSL6VWfJgBfXsk2H
	62mzuNbLbpMrHU5NBn14GPqwor4aox/LpslkOEYLYlG6SUdZcz5OaNRAypBNGCpZ2C/187JRxAe
	k+Am2hWKnsxIhJP2cgdjk1b8/hb2l7ZtA==
X-Received: by 2002:a17:907:b043:20b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55963df8bemr236530966b.26.1796842998136; Wed, 09 Dec 2026
 11:03:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
In-Reply-To: <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 14:02:40 -0500
X-Gm-Features: Aa3M54oAArMCboOP1iOnHEa9FfWRA8TGj7a28hHROvnQdag5DVkE3eHKrePNavU
Message-ID: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: bot+bpf-ci@kernel.org
Cc: akpm@linux-foundation.org, viro@zeniv.linux.org.uk, arnd@arndb.de, 
	seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, axboe@kernel.dk, 
	chleroy@kernel.org, david.laight.linux@gmail.com, david@kernel.org, 
	chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	kpsingh@kernel.org, matt@bobrowski.net, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4D88C140004
X-Rspam-User:
X-Stat-Signature: jqk77qari6wyszdisxomkqrjrnqbm8ro
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796843000-801066
X-HE-Meta: U2FsdGVkX18RiWvCcgV6vGo8KwFU5q6gb9lyNrLmYkBFPVFBdf3q6zL+MeHjK/qLaiiv5yHeehpJedg3zSGOoDZjgptIYlyd6YqkCMgb5x63+tBMEyVtm2QQQJliX8vzDnb4G7+1c+8FDL38pNRY8oS2TvvnpjFyjonW2WiSZx3WRd0MEmzL+T8OsulAxkDF4X+Y8zPee0sABRQ7wf1/CD7XbPPcYJjq6rquconDb7Y747PJ8LyHVVFvfsWVHMB/G3KZkDmpnD7CfwhMF1mHDnpephIlRsXqh5RwwzP6mLLe45WqqoJx2pdeTlwZ95yHIpjck0ybvTGvfZf/rb5GJeuplut0378xhAEWJxItDElz+fylA2c+cLFbd8jfOcV2rhscX01fc15IjFLw3PxWK93tHdA9UeiggCxej9gdqDkh1H9DQQ99nV6p6J2nbmAZsfb1yevRwXJQpsxIVpxziZ8pZ4uPBb4aeMMzsPSP6TgjnjS0t2l/nx8SyAo213geSlpNAAfxFZkOh51MJnJyVbDWKV0CRXhRQviIMNyvMxNB+BBkMvi/Ps2OpZeeMxm2mzbFrYhP53pKR5w1FYKjwUNR/HlFY4wx6rWNZP4mlh6eoPHQFGxnnmatGO6QlL3l2XH6ddmERp9jZN/8qu8JA/ciB7mS30j8lVIwwAhcMSo0Vwa9+I4TUI6P1Mel8OKXOYbvAgYtQQCmFSX3Aq6NEjOjUJgP0cnsCfPO+6eVnCzlI6kxG7AAEp0zek5+ANPGE5Tg3pdi3eKTOoHBuTDqoG726eseUc4sIE2zCc5UtnMPiiAfykM6iBrmCKmOKzqTDBLnwNHkvaCrye464KjAR1LtzLq8DhLhGHPtCUe+PbvpLPJJlvkbD4r7KXneTAqUz8iCkHioSE0kfpSRW+hDB1EMrfTGquo91ibB/rvdCSpLGf0+DT5kFMCg53VVsi2fhh/FDaNeUc+WKpxtqkm
 VJdZTz5B
 kvQXRplppVWxN7XUl8hHyFp0ixI25F/rdR+jxQKFbL4BfvP1eS9snFZ4+4lHliqHYy0+l18TKOCvMbaehestj4NhW8/d5VzGxSkuFjKVfPYjd2PuP8ByRXG3ByFWsHAxDsPusmE9fhDI4fui0TV4EmxEImV3hGoz+e1tR6C4CnUJae3pqsoqo6kJc6ENv4O1tqLE2MsHOW929p2PLOYGhZS95ohmJG5bZO+eHWMKyI9jJ5L6e5XiD5fkNY3S3Y4sXA9kms33jaGsNWot7gdSNHE0fvYnW+zph5zlyoqsLfs1ttpWnnZIUkSv3ZJ73I/Rvy3jui4wNawP2hOEInjEOEd5ASM1H4b02I3XSLLUZcyStst4o0eIOOXy6cnjYNmfH0Xu31K9xtg2PvbLBOx11+EER5t0e8Vyv2lv91b6MR2gAUkik/iQ3ma6+wMltCAbDlaOIMCm5NJ6MVOXPGSuGfAmjG8UZIopgkKGToumE0JP/TVRvHQGs/18Z8cnTqZa+U8/TIlFMu8yTUFVdZNgg7rVqYn00HB8v/Sbhjfv0kSfLrzG7fwGp6YvVzeTroM3n69wbctQY3BPO46VUG/Ayq22M2643DzQhTJYOpbGjs1uCMZfmUf7Q3cgyerYMZgX222L0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 12:17=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > bpf: Fail sleepable user copy helpers when current->mm is NULL
>
> TL;DR: Behaviour question: with current->mm NULL, bpf_copy_from_user() an=
d the
> dynptr variant may now return -EFAULT for zero-length copies instead of 0=
,
> unlike the _str and task variants. Not memory unsafety, but the patch is =
Cc:
> stable.
>
> > diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> > --- a/kernel/bpf/helpers.c
> > +++ b/kernel/bpf/helpers.c
>
> [ ... ]
>
> > @@ -664,7 +664,11 @@ const struct bpf_func_proto bpf_event_output_data_=
proto =3D  {
> >  BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
> >          const void __user *, user_ptr)
> >  {
> > -     int ret =3D copy_from_user(dst, user_ptr, size);
> > +     int ret =3D -EFAULT;
> > +
> > +     /* Sleepable programs may run without an mm, e.g. on kernel threa=
ds. */
> > +     if (likely(current->mm))
> > +             ret =3D copy_from_user(dst, user_ptr, size);
> >
> >       if (unlikely(ret)) {
> >               memset(dst, 0, size);
>
> Does this change the result of a zero-length copy when current->mm is NUL=
L?
>
> bpf_copy_from_user_proto declares the size argument as ARG_MEM_SIZE_OR_ZE=
RO,
> so the verifier accepts size =3D=3D 0.  Before this patch, a call such as
> bpf_copy_from_user(dst, 0, ptr) from a bpf_wq callback running in a kwork=
er
> reached copy_from_user(dst, ptr, 0), which returns 0.  Now ret stays
> -EFAULT and the helper returns -EFAULT.
>
> The dynptr path behaves the same way:
>
> kernel/trace/bpf_trace.c:copy_user_data_sleepable() {
>     if (!tsk) { /* Read from the current task */
>         if (unlikely(!current->mm))
>             return -EFAULT;
>     ...
> }
>
> so bpf_copy_from_user_dynptr(dptr, off, 0, ptr) now returns -EFAULT witho=
ut
> an mm, even though bpf_dynptr_slice_rdwr(dptr, off, NULL, 0) hands back a
> slice and the copy size is 0.
>
> The zero-length result now depends on which variant is called:
>
> - bpf_copy_from_user_str() checks "if (unlikely(!dst__sz)) return 0;"
>   before the new mm check.
> - copy_user_str_sleepable() checks "if (unlikely(size =3D=3D 0)) return 0=
;"
>   before its new branch.
> - bpf_copy_from_user_task() returns 0 for !size before it looks at the mm=
.
> - The tsk branch of copy_user_data_sleepable() returns 0 for size 0
>   without an mm, because access_process_vm() returns 0, which equals
>   size.
>
> This is an edge-case change in the return value, not memory unsafety, but
> the patch is Cc: stable.  Would it make sense to do the size =3D=3D 0 ear=
ly
> return before the mm check in these two places?  That would keep the old
> result for them, and it would also avoid the warning that the later uacce=
ss
> patch in this series would trigger if a zero-length copy reached
> copy_from_user() without an mm:
>
> ba06d4e01a1a ("uaccess: Refuse and warn on user copies when current->mm i=
s NULL")
>
> No later commit in the range 322f85d41002..1efb8e5831e0 changes this.

Thanks, yeah this is a good catch. I'm not sure if changing the return
value in this edge case is a genuine problem, but I'll add `size =3D=3D 0`
checks (two of them) in v4 anyway, unless someone tells me not to.

