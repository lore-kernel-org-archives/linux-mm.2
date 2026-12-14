Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC614606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 17:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W8k0dsOk
Received: by kanga.kvack.org (Postfix)
	id 960756B05B2; Mon, 14 Dec 2026 12:12:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9115F6B05B3; Mon, 14 Dec 2026 12:12:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 800086B05B4; Mon, 14 Dec 2026 12:12:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3B8066B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:12:43 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 41E2F140460
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:12:42 +0000 (UTC)
X-FDA: 85543232964.10.3A91D18
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	by imf23.hostedemail.com (Postfix) with ESMTP id 3280F140011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:12:40 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=W8k0dsOk;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of surenb@google.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797268360;
	b=j/wzXqmUUR5BhxQ0+aCoyTatlIuN69pffWWAliildPjIFYWbRF+CNvyqaYgqwe+bCxmNzZ
	wi9g2GNVDnAoHYEzS8QLYjpUJNAbVy1lPg6cdxuLMoqbXXMrnzs8+YatRg21pg7Pvsgta5
	mEYtkK86dc3vtHQPy4R/rPCxEfkJef4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797268360;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LEFuKcHUSt96ctZv/g6mVBiEBa2EsEHz9a+TTEjSKEo=;
	b=ldj3gKSIMOVbU8PSw8stgvTFvTywylclnFUg0RrxI8K9ZhbKJeeDZgYoOdCoxubjHoj9HS
	XkdX9a1uph4rg0sbLvpOzWkaIU5vfEJOGIO9yUiLFV9pRZK/V4WOhjb2luWnn01UqB2RCp
	1AYDuWj7fn+BzJ3dic0IEfm8/UEsEas=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=W8k0dsOk;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of surenb@google.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56020306a65so38711cf.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:12:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797268359; cv=none;
        d=google.com; s=arc-20260327;
        b=shWKYCSfAJn7ZMrDQSw8uzRKiOMKe+N6DkXFs75IIeyeBkbvFtC9WL/m7deL8wnbxB
         ofHnfYW8/I/RWgvp1HHh7xxAkAVws89hB4DnOrtch0XcBimIKBH7KUnQlxi7GGu2P9Og
         CZiFEbwoq8YMcOaRE9r5m2oJppsAgQ7na7EbJ5ksR5UQtmp59uBqExjOFi/R7VhWn8Gu
         xRxKXCR0AQilTf1IcJwPDYHGnGcflrEwNhvSlDGHBEw8D6KAW+eEqSZHIes/uofriQwl
         cMlvxEnHZ130eKiv4l8z2riNqyQ5mkMW6H2t+aNE+yBHUwZi95jBKPffHEbUWDD4kkI5
         wJDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LEFuKcHUSt96ctZv/g6mVBiEBa2EsEHz9a+TTEjSKEo=;
        fh=i8XtyoKrC+FLlOoRec1gDGVWsB7lDgm1QVmTaYLWzGk=;
        b=NDYs8omCHuWCrk7agDYwESkVQCV17FoUl/7Gwl7qAxQM/78QOSZX7w627pFuXhh29A
         7KuEmbu5m6bgUXshMXbiw0MeF5uyyll1WsjnFJZvA/0zHs0Rn8GK4RGltfmfAf1oD8QH
         YiXxAFnxZE7zn5y68jSc/ienzO9pGST6s02OZeP1hn9ym5tbjQH6p6FbN63Dvye4BTtN
         ITu81hlpM9aW9qP7+XzP6Md1RrnVx0ZxuDcZqNXi+9bOrwhm3usL5gO7IMeuhJK2jFF8
         OoV6BgdX+AWPmVwhgAUCsDo4RTxgOkMFzDXoDWS+nNZiFw8vhTehFfrbyazwwwV++Pi9
         gvAA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797268359; x=1797873159; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LEFuKcHUSt96ctZv/g6mVBiEBa2EsEHz9a+TTEjSKEo=;
        b=W8k0dsOkEN4kE3Inxp5kDCwDzfGNTv3h3Yra9niARwDRrhXc9UxyuFgabjYPoSRCNa
         cpxjTGAtbEbCZ+YZBZfZc2/tXO0RgEUQfH1UELaxY7LjtnP0Hhzg01fEFP05YG0Fno7x
         XBhXwkbPhxIo7QEdIfqSqrsJbE6MvWNZcOQ/Z5T8nm8lqdoQ71fPswk9RCgvsqk5prGP
         pvS8yiTBm4vQC8mw7J3bXA3tLF3lB+QHpR6Mdj4YeOUrFUXnRzOqG7Z9hfnhc4QZsRPc
         /QK1mZJo9sfHcHTcRuQ9F3TAY6yhqW/3LdXQLbVQC/b4rvi4+XQmQjvHyAQUpj+H1pFk
         X6ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268359; x=1797873159;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LEFuKcHUSt96ctZv/g6mVBiEBa2EsEHz9a+TTEjSKEo=;
        b=ORrS8DRnAKdtae4FvlV6sX3RZrfUCPSMYc+vdU8BMbKnGheGYIekSH1z0ZxLfuXKOx
         1suAXjqb911GrwEMShsh3wws8pYb8+0XnrPZe51ThStawxulWhu4Yn6s+DB1+8oyka/A
         CoZzTvhHIe5Orh98QonFLYgkFRz8gQJ5iQKoKPjSAf0F5FXIXDYFo4zT2l7aBDzu+FtS
         eiz2xe5jPDIrPnt5OJ1cnIl5nzVXWRifJtUWHP3jo/F3Tye6Bsp0c8Qum13DswgNhOFf
         +7OJAqc0pfaISVlOtYnAyP/ui3Qrr9opDsJGXPkb1SC1ETrlXhR/veT1qWozlsICTlne
         mbAA==
X-Forwarded-Encrypted: i=1; AL+hErEA4YYbSpX58TpYD5xO64zQa6rE5nmtxOBngMJ42shyh3Shf3VAQm8kU5Fmtct29O7F0QiJce1xTA==@kvack.org
X-Gm-Message-State: APuU4Z+wdW9kjHFktA7wa08AQ4IoKnYy7+nA1uhcdQyCpcTD89DoezL5
	FSHpQk2rF+WS5qIlw+xijrVfIFxe9KJfkgVIksTWaqGyzDcxhjaPjNeqoM1Hi0K2fJhDUJLvbdk
	2Sf6j7fqx/mxOviiSk5FE8Q60uUBVFx+IggwV78Bo
X-Gm-Gg: AZFdTZdwN3xsdNMAfq6zuzfnrWxQQG0m75+r3KmmT08E+6DbrHdNY4NlpEAE+mLW8MU
	X5ZsKyg0sWsxXfuIQFdsSIeN4KVaca72rdeJo/fgWqwA5ODu1d5o1/MVArEu2t07wdk7QKLf3fc
	Sh27rELOlsgtAr1ABWAM8wpq67rnkI83CEdwNfPJaMEtkg3aBRRyk3gsa00LAL7BLTaPkuuRvwJ
	M1/yzVjvO5w7wCZ73MumQ+cwWkC5vlcCLyLtlF9l0bEFHcZtT9APi8tuQB5zJATEiQBXIcuQdi8
	/G3kQ8bpvlJJWteII8fwTHXJ+9RWiPuosN27COKqhBr7tYln4tPXvH4mjdhdjskqATunYQPjt6R
	xY7kjT5D/KXXb6HzTWTzeXD59kos/faOx99Lge/CvlKBNc3D8ACDkfu4iatNzZ/4mIBMOZ7smjt
	p790uC5ItkMKCB1G54
X-Received: by 2002:a05:622a:4c08:b0:55e:3713:54d6 with SMTP id
 d75a77b69052e-55ea6e3c5dbmr22898851cf.28.1797268358286; Mon, 14 Dec 2026
 09:12:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com> <20261214022125.150073-5-surenb@google.com>
 <ax_nj1cPvx4MHd2E@gremlin>
In-Reply-To: <ax_nj1cPvx4MHd2E@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Mon, 14 Dec 2026 09:12:25 -0800
X-Gm-Features: Aa3M54r7HZzl7F-bcC4vurNMYuCssWT1gNA3UPfiA5NuCQUC2JmYbQ62M6TaA7s
Message-ID: <CAJuCfpHqPZ=_XkEo0aovvNPHJ+MKnTL7R-rTiUze-UjrSBov3A@mail.gmail.com>
Subject: Re: [PATCH 4/4] mm/vma: add struct vma_read_ctx for VMA lock or
 mmap_lock readers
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
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: sr3qsr9r8hcian15jb8uec1g3et38q4t
X-Rspamd-Queue-Id: 3280F140011
X-HE-Tag: 1797268360-925535
X-HE-Meta: U2FsdGVkX18iCU77RKiU42zvQi5BuYN7DCWUHEk7M5yJM6WeFi1thGw28dtluL0Yg8pAdPC4wPyvXF3sg1omCDlbDSuytvItiCH6z9HGFzmI2G/PbSN4d9Kec7nroufm+zpkcjKaZ41RQoTG47gD6OSwEaSYJOcMHJ+c/faozEHthJmTDD/T2hL9dQHMPbsYRegWjA7ZkUuUqFNMliaG4m9yLZmcRNanmowhkgXFhxuI+HIWSbFN4X7qr4IhvwyisrzKcUxBWkVS4qImbi9keuYj5x9hL+vv8yl9GuNagNcwgsk1AZ1OAOHRCxUvsWXvCRXy3aiEFgLbW70uWPKDFLAoi3f0UgaxZCzVxPF1KGGd7HP41sIzGLfj6BXQYXzkAHrYc6rTJ6OgOgQYz4PdK7eiUP6PQosLZv0dIklLYtFnUquw5upRJnncjcoPP4HPrT0WM1XIkKj9t+rIFkgJqGuWKYF1HDOg//6Aq1QblXVnDHRE4AnFZifKfi/OQeQmfu6Qoq4vH1vi8S3QlF5MqIVFjakf74rPgonUxuvxZb7Icph9nAI9wYQZaGr6IVgJx0zm21glP7bs1/GFgDWw+q2i4iPm43R5zVKF7MNFBlg9dCIjMnrQaE2NXdip/UsX3mkBr42PC9gfb7qnlGWhUDU8zypHFADAm8VzJfhw8VQGEYKo4LZidrR9CSCt1gxIMy3OyxZrGskgkuQDqOm5Ls0F5E3A6nbRoPNxad8w/xJlQfNRSnLlDoq0athOY7J9Wd0q7Sjp0JABMzbqQk5SNP2YZ5bp3BAwJ0XILFS5H9JyvPKAQm61sWfCkirZRcSF+NnPx51/S0c6kTEzTETuKq/puLV8rZT6crPYnS27qxNKpaIAbljVeREUKkZ66JYsFmufH88pr1+SYc42vv/xvlH4kQr1PMrPaZyU4pFsVNs+FTb7atEt0TAW/AW1K7AREAFUJzY2oyk56hHgk7U
 mJrkl350
 csiBKA4SGc7j082Ap5EdRVtL0F9XNE0RS7JAaqIrpL8Jx5p40RwnyCcT5t+Ls2qdRwE3cH1c/O74IoF262kjLRNvbzL6wSFpRplPLoZJEVovmThz1MH62vwlRE5fWKWHjxJR9whCUYjzxAVeROHP9kXWGWEr/jbnGHQFxHW1fQP4DtEDXM4b9GKKFiEneSNKkmpjWP+EretawPExBkhKgo+4mnTOj+oSg2bHraVC8IMqa3dmaxD7HWq0x4HGVBoOpx0dX9D4NDDZRx40gU0k12RfOk9LmgdvZB/JIjbqw85EJ+0lvAgE+GU7NjBoWJJE+vSIMYfhmEeZ+Yo1KVaIJD5pljqMRez5aLNCdJ2/l4siP83YVK+IOQkJ+OlGbkbBlWapexEviwfDfdZm41+JdMIoFVrlx4nVoTYV6se0TL3bdZPXOf92nwakzsZVXAwlpATWIkDnKCtm68zgZmHR1flemKuK/DzGyf4yZW8Zh0B9ykHKWgen5gtcBnzD+kDOwYBqQlwv3kTYQhJFP+FGmXdZ43mDS34MK6/ecKF1zpdWrG4fnH+4ktfY7tHMQdhPoIXzkJk70vmF4HWcv3hjWh5xuiYI9ZxJDxgK7+FVJT+By9C4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 5:33=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Sun, Dec 13, 2026 at 06:21:25PM -0800, Suren Baghdasaryan wrote:
> > Some readers prefer the VMA read lock but have to be able to operate
> > under the mmap read lock instead, and so need to remember which of the
> > two they ended up with in order to release the right one. Each of them
> > has grown its own structure and helpers for that:
> >
> > - fs/proc/task_mmu.c has struct proc_maps_locking_ctx, consisting of th=
e
> >   mm, the read-locked VMA and a flag telling whether the mmap lock is
> >   held, along with unlock_ctx_vma() and unlock_ctx_mm() and four copies
> >   of the if/else picking between them.
> >
> > - The BPF stack map build ID code has struct stack_map_vma_lock with
> >   stack_map_lock_vma() and stack_map_unlock_vma(), which open-code
> >   vma_start_read_unlocked() with the mmap lock trylocked rather than
> >   locked in the slow path, as the BPF program might be running in a
> >   context which already holds it.
> >
> > Add struct vma_read_ctx and new VMA locking APIs:
> >
> > - vma_read_ctx_trylock(), which finds the VMA at an address and
> >   read-locks it, using the mmap read lock to get past a writer only if
> >   it can be taken without waiting. If the VMA cannot be read-locked eve=
n
> >   then, because of !CONFIG_MMU or because it has too many readers, the
> >   mmap read lock is left held instead.
> >
> > - vma_read_ctx_unlock(), which releases whatever is held.
>
> Doesn't uffd also use this? Or does it do it in such a bizarre-o way that
> it couldn't be mapped on to?

Oh, you are referring to uffd_lock_vma()/uffd_move_lock()?
I was focused on cases where we walk the VMA tree, so I didn't look
into these but they might be able to use this too... Let me look into
it.

>
> >
> > Use the new API in both places. The stack map code loses its private
> > locking helpers. As a side effect it now resolves the build ID under
> > the mmap lock in the very unlikely case of vm_refcnt overflow, where
> > it used to give up. procfs keeps managing the context itself, as it
> > iterates rather than looks up single addresses, but shares the
> > structure and the unlock helper.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>
> In general, nice, but some detail stuff below.

Thanks!

>
> > ---
> >  Documentation/mm/process_addrs.rst |  7 +++
> >  fs/proc/internal.h                 |  8 +--
> >  fs/proc/task_mmu.c                 | 68 ++++++++------------------
> >  include/linux/mmap_lock.h          | 41 ++++++++++++++++
> >  kernel/bpf/stackmap.c              | 78 +++++-------------------------
> >  mm/mmap_lock.c                     | 60 +++++++++++++++++++++++
> >  6 files changed, 142 insertions(+), 120 deletions(-)
> >
> > diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/proc=
ess_addrs.rst
> > index e2f00cf3f12c..66990eba66be 100644
> > --- a/Documentation/mm/process_addrs.rst
> > +++ b/Documentation/mm/process_addrs.rst
> > @@ -779,6 +779,13 @@ VMA read locks increment :c:member:`!vma.vm_refcnt=
` reference counter for their
> >  duration and the caller of :c:func:`!lock_vma_under_rcu` must drop it =
via
> >  :c:func:`!vma_end_read`.
> >
> > +Readers which have to be able to operate under the mmap read lock inst=
ead, for
> > +example because VMA locks are not available on the kernel configuratio=
n at
> > +hand, can use a :c:struct:`!struct vma_read_ctx`.
> > +:c:func:`!vma_read_ctx_trylock` stabilises the VMA at an address with =
a VMA
> > +read lock if possible and with the mmap read lock otherwise, never wai=
ting for
> > +the latter, and :c:func:`!vma_read_ctx_unlock` releases whichever was =
taken.
> > +
> >  VMA **write** locks are acquired via :c:func:`!vma_start_write` in ins=
tances where a
> >  VMA is about to be modified, unlike :c:func:`!vma_start_read` the lock=
 is always
> >  acquired. An mmap write lock **must** be held for the duration of the =
VMA write
> > diff --git a/fs/proc/internal.h b/fs/proc/internal.h
> > index 9af1f63258b7..8d98166e3ae3 100644
> > --- a/fs/proc/internal.h
> > +++ b/fs/proc/internal.h
> > @@ -383,19 +383,13 @@ extern unsigned self_inum, thread_self_inum;
> >   */
> >  struct mem_size_stats;
> >
> > -struct proc_maps_locking_ctx {
> > -     struct mm_struct *mm;
> > -     bool mmap_locked;
> > -     struct vm_area_struct *locked_vma;
> > -};
> > -
> >  struct proc_maps_private {
> >       struct inode *inode;
> >       struct task_struct *task;
> >       struct vma_iterator iter;
> >       struct vma_rcu_iter rvmi;
> >       loff_t last_pos;
> > -     struct proc_maps_locking_ctx lock_ctx;
> > +     struct vma_read_ctx lock_ctx;
> >  #ifdef CONFIG_NUMA
> >       struct mempolicy *task_mempolicy;
> >  #endif
> > diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
> > index c7394f80157e..c5c3e2e82fe0 100644
> > --- a/fs/proc/task_mmu.c
> > +++ b/fs/proc/task_mmu.c
> > @@ -135,39 +135,25 @@ static void release_task_mempolicy(struct proc_ma=
ps_private *priv)
> >  }
> >  #endif
> >
> > -static void unlock_ctx_mm(struct proc_maps_locking_ctx *lock_ctx)
> > +static void reset_lock_ctx(struct vma_read_ctx *lock_ctx)
> >  {
> > -     mmap_read_unlock(lock_ctx->mm);
> > -     lock_ctx->mmap_locked =3D false;
> > -}
> > -
> > -static void unlock_ctx_vma(struct proc_maps_locking_ctx *lock_ctx)
> > -{
> > -     if (lock_ctx->locked_vma) {
> > -             vma_end_read(lock_ctx->locked_vma);
> > -             lock_ctx->locked_vma =3D NULL;
> > -     }
> > -}
> > -
> > -static void reset_lock_ctx(struct proc_maps_locking_ctx *lock_ctx)
> > -{
> > -     lock_ctx->locked_vma =3D NULL;
> > +     lock_ctx->vma =3D NULL;
>
> Little nasty to be open-coding the reset like this, kind of introducing a
> data structure to abstract things, then fiddling about within it.
>
> Isn't it an invariant that if lock_ctx->vma then you have a read-locked
> VMA?
>
> It'd be better not to manually override that, and rather use helpers
> wrapping the new context type.

Makes sense. IOW, you want this as part of API for the new
vma_read_ctx type, right?

>
> >       lock_ctx->mmap_locked =3D false;
> >  }
> >
> >  static struct vm_area_struct *get_next_vma(struct proc_maps_private *p=
riv,
> >                                          loff_t last_pos)
> >  {
> > -     struct proc_maps_locking_ctx *lock_ctx =3D &priv->lock_ctx;
> > +     struct vma_read_ctx *lock_ctx =3D &priv->lock_ctx;
> >       struct vm_area_struct *vma;
> >
> >       if (lock_ctx->mmap_locked)
> >               return vma_next(&priv->iter);
> >
> > -     unlock_ctx_vma(lock_ctx);
> > +     vma_read_ctx_unlock(lock_ctx);
> >       vma =3D lock_next_vma(&priv->rvmi, last_pos);
> >       if (!IS_ERR_OR_NULL(vma))
> > -             lock_ctx->locked_vma =3D vma;
> > +             lock_ctx->vma =3D vma;
>
> Hmm would be nicer to have a lock_next_vma() equivalent wrapper for the
> vma_read_c[on]t[e]x[t] rather than open-coding here still?

Ok, should be a simple wrapper.

>
> >
> >       return vma;
> >  }
> > @@ -175,7 +161,7 @@ static struct vm_area_struct *get_next_vma(struct p=
roc_maps_private *priv,
> >  static bool fallback_to_mmap_lock(struct proc_maps_private *priv,
> >               loff_t pos)
> >  {
> > -     struct proc_maps_locking_ctx *lock_ctx =3D &priv->lock_ctx;
> > +     struct vma_read_ctx *lock_ctx =3D &priv->lock_ctx;
> >
> >       if (lock_ctx->mmap_locked)
> >               return false;
> > @@ -205,7 +191,7 @@ static void reacquire_rcu(struct proc_maps_private =
*priv)
> >
> >       rcu_read_lock();
> >       /* Reinitialize the iterator. */
> > -     vma_iter_set(&priv->iter, priv->lock_ctx.locked_vma->vm_end);
> > +     vma_iter_set(&priv->iter, priv->lock_ctx.vma->vm_end);
> >  }
> >  #endif
> >
> > @@ -242,7 +228,7 @@ static struct vm_area_struct *proc_get_vma(struct s=
eq_file *m, loff_t *ppos)
> >  static void *m_start(struct seq_file *m, loff_t *ppos)
> >  {
> >       struct proc_maps_private *priv =3D m->private;
> > -     struct proc_maps_locking_ctx *lock_ctx;
> > +     struct vma_read_ctx *lock_ctx;
> >       struct vm_area_struct *vma;
> >       loff_t last_addr =3D *ppos;
> >       struct mm_struct *mm;
> > @@ -317,12 +303,9 @@ static void m_stop(struct seq_file *m, void *v)
> >               return;
> >
> >       release_task_mempolicy(priv);
> > -     if (priv->lock_ctx.mmap_locked) {
> > -             unlock_ctx_mm(&priv->lock_ctx);
> > -     } else {
> > -             unlock_ctx_vma(&priv->lock_ctx);
> > +     if (!priv->lock_ctx.mmap_locked)
> >               rcu_read_unlock();
> > -     }
> > +     vma_read_ctx_unlock(&priv->lock_ctx);
> >       mmput(mm);
> >       put_task_struct(priv->task);
> >       priv->task =3D NULL;
> > @@ -515,7 +498,7 @@ static int pid_maps_open(struct inode *inode, struc=
t file *file)
> >               PROCMAP_QUERY_VMA_FLAGS                         \
> >  )
> >
> > -static struct vm_area_struct *query_vma_find_by_addr(struct proc_maps_=
locking_ctx *lock_ctx,
> > +static struct vm_area_struct *query_vma_find_by_addr(struct vma_read_c=
tx *lock_ctx,
> >                                                    unsigned long addr)
> >  {
> >       struct mm_struct *mm =3D lock_ctx->mm;
> > @@ -527,7 +510,7 @@ static struct vm_area_struct *query_vma_find_by_add=
r(struct proc_maps_locking_ct
> >               return find_vma(mm, addr);
> >
> >       /* Unlock previously locked VMA and find the next one under RCU *=
/
> > -     unlock_ctx_vma(lock_ctx);
> > +     vma_read_ctx_unlock(lock_ctx);
> >       rcu_read_lock();
> >       vma_rcu_iter_init(&rvmi, mm, &vmi, addr);
> >       vma =3D lock_next_vma(&rvmi, addr);
> > @@ -537,7 +520,7 @@ static struct vm_area_struct *query_vma_find_by_add=
r(struct proc_maps_locking_ct
> >               return NULL;
> >
> >       if (!IS_ERR(vma)) {
> > -             lock_ctx->locked_vma =3D vma;
> > +             lock_ctx->vma =3D vma;
> >               return vma;
> >       }
> >
> > @@ -551,7 +534,7 @@ static struct vm_area_struct *query_vma_find_by_add=
r(struct proc_maps_locking_ct
> >       return vma;
> >  }
> >
> > -static struct vm_area_struct *query_matching_vma(struct proc_maps_lock=
ing_ctx *lock_ctx,
> > +static struct vm_area_struct *query_matching_vma(struct vma_read_ctx *=
lock_ctx,
> >                                                unsigned long addr, u32 =
flags)
> >  {
> >       struct vm_area_struct *vma;
> > @@ -603,7 +586,7 @@ static struct vm_area_struct *query_matching_vma(st=
ruct proc_maps_locking_ctx *l
> >
> >  static int do_procmap_query(struct mm_struct *mm, void __user *uarg)
> >  {
> > -     struct proc_maps_locking_ctx lock_ctx =3D { .mm =3D mm };
> > +     struct vma_read_ctx lock_ctx =3D { .mm =3D mm };
> >       struct procmap_query karg;
> >       struct vm_area_struct *vma;
> >       struct file *vm_file =3D NULL;
> > @@ -710,10 +693,7 @@ static int do_procmap_query(struct mm_struct *mm, =
void __user *uarg)
> >               vm_file =3D get_file(vma->vm_file);
> >
> >       /* unlock vma or mmap_lock, and put mm_struct before copying data=
 to user */
> > -     if (lock_ctx.mmap_locked)
> > -             unlock_ctx_mm(&lock_ctx);
> > -     else
> > -             unlock_ctx_vma(&lock_ctx);
> > +     vma_read_ctx_unlock(&lock_ctx);
> >       mmput(mm);
> >
> >       if (karg.build_id_size) {
> > @@ -754,10 +734,7 @@ static int do_procmap_query(struct mm_struct *mm, =
void __user *uarg)
> >       return 0;
> >
> >  out:
> > -     if (lock_ctx.mmap_locked)
> > -             unlock_ctx_mm(&lock_ctx);
> > -     else
> > -             unlock_ctx_vma(&lock_ctx);
> > +     vma_read_ctx_unlock(&lock_ctx);
> >       mmput(mm);
> >  out_file:
> >       if (vm_file)
> > @@ -1408,7 +1385,7 @@ static int show_smap(struct seq_file *m, void *v)
> >  static int show_smaps_rollup(struct seq_file *m, void *v)
> >  {
> >       struct proc_maps_private *priv =3D m->private;
> > -     struct proc_maps_locking_ctx *lock_ctx =3D &priv->lock_ctx;
> > +     struct vma_read_ctx *lock_ctx =3D &priv->lock_ctx;
> >       struct mm_struct *mm =3D lock_ctx->mm;
> >       struct mem_size_stats mss =3D {};
> >       unsigned long last_vma_end =3D 0;
> > @@ -1468,7 +1445,7 @@ static int show_smaps_rollup(struct seq_file *m, =
void *v)
> >                */
> >               if (lock_ctx->mmap_locked &&
> >                   mmap_lock_is_contended(lock_ctx->mm)) {
> > -                     unlock_ctx_mm(lock_ctx);
> > +                     vma_read_ctx_unlock(lock_ctx);
> >                       /*
> >                        * Even though we previously fell back to mmap lo=
ck,
> >                        * we try taking VMA lock for the next VMA, since=
 it
> > @@ -1492,12 +1469,9 @@ static int show_smaps_rollup(struct seq_file *m,=
 void *v)
> >       __show_smap(m, &mss, true);
> >
> >  out_unlock:
> > -     if (lock_ctx->mmap_locked) {
> > -             unlock_ctx_mm(lock_ctx);
> > -     } else {
> > -             unlock_ctx_vma(lock_ctx);
> > +     if (!lock_ctx->mmap_locked)
> >               rcu_read_unlock();
> > -     }
> > +     vma_read_ctx_unlock(lock_ctx);
> >       release_task_mempolicy(priv);
> >       mmput(mm);
> >  out_put_task:
> > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > index cd5cf930c457..a59eabb9fcd8 100644
> > --- a/include/linux/mmap_lock.h
> > +++ b/include/linux/mmap_lock.h
> > @@ -276,6 +276,29 @@ static inline void vma_end_read(struct vm_area_str=
uct *vma)
> >       vma_refcount_put(vma);
> >  }
> >
> > +/**
> > + * struct vma_read_ctx - A VMA stabilised by whichever lock could be o=
btained.
> > + * @mm: The address space the VMA belongs to. Set by the user.
> > + * @vma: The VMA which is read-locked, or NULL if no VMA read lock is =
held.
> > + * @mmap_locked: Whether the mmap read lock is held.
> > + *
> > + * For readers which want to use the VMA read lock, but have to be abl=
e to make
> > + * do with the mmap read lock: because VMA locks are not available
> > + * (!CONFIG_MMU), because the VMA could not be read-locked, or because=
 they
> > + * need to look at more than a single VMA at times.
>
> I really hate that we continue to have to think about nommu...

Part of the package :)

>
> > + *
> > + * A context is unlocked if @vma is NULL and @mmap_locked is false, wh=
ich is
> > + * how it must start out. vma_read_ctx_unlock() releases whatever is h=
eld.
> > + */
> > +struct vma_read_ctx {
>
> I hate to be picky (actually, wait, it's the kernel, so maybe not :P) but=
 I
> don't love this abbreviation, 'context' is not that many more words :)
>
> So 'vma_read_context' I think is better here.

Ack.

>
> > +     struct mm_struct *mm;
> > +     struct vm_area_struct *vma;
>
> It'd be nice to call this something like locked_vma to indicate that, if
> this field is populated, then that VMA is read-locked.

Ack.

>
> It'd be good to add a comment to locked_vma or mmap_locked to indicate th=
at
> they're mutually exclusive also.  non-NULL

Ack.

>
> > +     bool mmap_locked;
> > +};
> > +
> > +struct vm_area_struct *vma_read_ctx_trylock(struct vma_read_ctx *ctx,
> > +                                         unsigned long address);
>
> Nitty again, but we are generally trying to use 2-tab continuation lines =
in mm.

Ack.

>
> > +
> >  static inline unsigned int __vma_raw_mm_seqnum(const struct vm_area_st=
ruct *vma)
> >  {
> >       const struct mm_struct *mm =3D vma->vm_mm;
> > @@ -672,6 +695,24 @@ static inline void mmap_read_unlock(struct mm_stru=
ct *mm)
> >       up_read(&mm->mmap_lock);
> >  }
> >
> > +/**
> > + * vma_read_ctx_unlock() - Release the lock held by a VMA read context=
, if any.
> > + * @ctx: The context to unlock.
> > + *
> > + * The VMA must not be used afterwards.
> > + */
> > +static inline void vma_read_ctx_unlock(struct vma_read_ctx *ctx)
> > +{
> > +     if (ctx->vma) {
> > +             vma_end_read(ctx->vma);
> > +             ctx->vma =3D NULL;
> > +     }
> > +     if (ctx->mmap_locked) {
> > +             mmap_read_unlock(ctx->mm);
> > +             ctx->mmap_locked =3D false;
> > +     }
>
> Can it both be VMA locked _and_ mmap locked at the same time?
>
> From looking at vma_read_ctx_trylock() it doesn't seem so?

Correct. We end up with either VMA or MM locked.

>
>
> static inline void vma_read_context_unlock(struct vma_read_context *conte=
xt)
> {
>         if (vma_read_context_is_mmap_locked(context))

Ok, are you suggesting:

if (vma_read_context_is_mmap_locked(context)) {
             mmap_read_unlock(ctx->mm);
             ctx->mmap_locked =3D false;
} else {
             vma_end_read(ctx->vma);
             ctx->vma =3D NULL;
}

?

>
> > +}
> > +
> >  DEFINE_GUARD(mmap_read_lock, struct mm_struct *,
> >            mmap_read_lock(_T), mmap_read_unlock(_T))
> >  DEFINE_GUARD_COND(mmap_read_lock, _try, mmap_read_trylock(_T))
> > diff --git a/kernel/bpf/stackmap.c b/kernel/bpf/stackmap.c
> > index f25f5585e578..15c8c31819ae 100644
> > --- a/kernel/bpf/stackmap.c
> > +++ b/kernel/bpf/stackmap.c
> > @@ -264,71 +264,10 @@ static void stack_map_build_id_cache_set_unresolv=
ed(struct stack_map_build_id_ca
> >       };
> >  }
> >
> > -struct stack_map_vma_lock {
> > -     struct vm_area_struct *vma;
> > -     struct mm_struct *mm;
> > -};
> > -
> > -/*
> > - * Acquire a stable read-side reference on the VMA covering @ip.
> > - *
> > - * On NOMMU configurations, returns with the mmap_lock held.  If the M=
MU
> > - * is enabled, the per-VMA lock will be held instead.  The lock
> > - * should be released with stack_map_unlock_vma() which will release t=
he
> > - * appropriate lock.  Once the lock is released, the VMA may be freed.
> > - *
> > - * Returns NULL on failure, in which case no lock is held.
> > - */
> > -static struct vm_area_struct *
> > -stack_map_lock_vma(struct stack_map_vma_lock *lock, unsigned long ip)
> > -{
> > -     struct mm_struct *mm =3D lock->mm;
> > -     struct vm_area_struct *vma;
> > -
> > -     vma =3D lock_vma_under_rcu(mm, ip);
> > -     if (vma) {
> > -             lock->vma =3D vma;
> > -             return vma;
> > -     }
> > -
> > -     /*
> > -      * Taking mmap_read_lock() is unsafe here, because the caller BPF
> > -      * program might already hold it, causing a deadlock.
> > -      */
> > -     if (!mmap_read_trylock(mm))
> > -             return NULL;
> > -
> > -     vma =3D vma_lookup(mm, ip);
> > -     if (!vma) {
> > -             mmap_read_unlock(mm);
> > -             return NULL;
> > -     }
> > -
> > -#ifdef CONFIG_MMU
> > -     if (!vma_start_read_locked(vma)) {
> > -             mmap_read_unlock(mm);
> > -             return NULL;
> > -     }
> > -     mmap_read_unlock(mm);
> > -#endif
> > -     lock->vma =3D vma;
> > -     return vma;
> > -}
> > -
> > -static void stack_map_unlock_vma(struct stack_map_vma_lock *lock)
> > -{
> > -#ifdef CONFIG_MMU
> > -     vma_end_read(lock->vma);
> > -#else
> > -     mmap_read_unlock(lock->mm);
> > -#endif
> > -     lock->vma =3D NULL;
> > -}
> > -
>
> This amount of red is nice :)

Indeed, heartwarming!

>
> >  static void stack_map_get_build_id_offset_sleepable(struct bpf_stack_b=
uild_id *id_offs,
> >                                                   u32 trace_nr)
> >  {
> > -     struct stack_map_vma_lock lock =3D { .mm =3D current->mm };
> > +     struct vma_read_ctx lock =3D { .mm =3D current->mm };
> >       struct stack_map_build_id_cache cache =3D {};
> >       struct stack_map_cached_vma *res =3D &cache.resolved;
> >       unsigned long vm_pgoff, vm_start, vm_end;
> > @@ -343,7 +282,14 @@ static void stack_map_get_build_id_offset_sleepabl=
e(struct bpf_stack_build_id *i
> >               if (!stack_map_build_id_set_from_cache(&cache, &id_offs[i=
], ip))
> >                       continue;
> >
> > -             vma =3D stack_map_lock_vma(&lock, ip);
> > +             /*
> > +              * Stabilise the VMA covering ip with the per-VMA lock, o=
r with
> > +              * the mmap lock if that is not possible. Waiting for the=
 mmap
> > +              * lock is unsafe here, because the caller BPF program mi=
ght
> > +              * already hold it, causing a deadlock, so it is only try=
locked.
> > +              * Once the lock is released, the VMA may be freed.
> > +              */
> > +             vma =3D vma_read_ctx_trylock(&lock, ip);
> >               if (!vma) {
> >                       stack_map_build_id_set_ip(&id_offs[i]);
> >                       continue;
> > @@ -354,7 +300,7 @@ static void stack_map_get_build_id_offset_sleepable=
(struct bpf_stack_build_id *i
> >               vm_end =3D vma->vm_end;
> >
> >               if (vma_is_anonymous(vma) || !vma->vm_file) {
> > -                     stack_map_unlock_vma(&lock);
> > +                     vma_read_ctx_unlock(&lock);
> >                       stack_map_build_id_set_ip(&id_offs[i]);
> >                       stack_map_build_id_cache_set_unresolved(&cache, v=
m_start, vm_end);
> >                       continue;
> > @@ -368,7 +314,7 @@ static void stack_map_get_build_id_offset_sleepable=
(struct bpf_stack_build_id *i
> >                * of the same ELF binary): reuse its build_id without re=
-parsing.
> >                */
> >               if (file =3D=3D res->file) {
> > -                     stack_map_unlock_vma(&lock);
> > +                     vma_read_ctx_unlock(&lock);
> >                       stack_map_build_id_set_valid(&id_offs[i], offset,=
 res->build_id);
> >                       res->vm_start =3D vm_start;
> >                       res->vm_end =3D vm_end;
> > @@ -377,7 +323,7 @@ static void stack_map_get_build_id_offset_sleepable=
(struct bpf_stack_build_id *i
> >               }
> >
> >               file =3D get_file(file);
> > -             stack_map_unlock_vma(&lock);
> > +             vma_read_ctx_unlock(&lock);
> >
> >               /* build_id_parse_file() may block on filesystem reads */
> >               if (build_id_parse_file(file, id_offs[i].build_id, NULL))=
 {
> > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > index 259fa11d96b0..373cd74b69dd 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -407,6 +407,66 @@ struct vm_area_struct *vma_start_read_unlocked(str=
uct mm_struct *mm,
> >       return vma;
> >  }
> >
> > +/**
> > + * vma_read_ctx_trylock() - Find the VMA covering 'address' and stabil=
ise it for
> > + * reading, without waiting for the mmap lock.
> > + * @ctx: An unlocked VMA read context with &vma_read_ctx.mm set.
> > + * @address: The address that the VMA should contain.
> > + *
> > + * Read-locks the VMA like vma_start_read_unlocked() does, except that=
:
> > + *
> > + * - If the VMA cannot be read-locked right away, the mmap read lock i=
s only
> > + *   used if it can be taken without waiting. This is for callers whic=
h must not
> > + *   wait for the mmap lock, for example because they might be running=
 in a
> > + *   context which already holds it.
> > + *
> > + * - If the VMA cannot be read-locked at all, because VMA locks are no=
t
> > + *   available (!CONFIG_MMU) or because it has too many readers, the m=
map read
> > + *   lock is left held instead to keep the VMA stable.
> > + *
> > + * Return: The VMA spanning @address, to be released with vma_read_ctx=
_unlock(),
> > + * or NULL if there is none or it could not be locked, in which case n=
o lock is
> > + * held.
> > + */
> > +struct vm_area_struct *vma_read_ctx_trylock(struct vma_read_ctx *ctx,
> > +                                         unsigned long address)
>
> (2 tabs)

Ack.

>
> > +{
> > +     struct mm_struct *mm =3D ctx->mm;
> > +     struct vm_area_struct *vma;
> > +
> > +     VM_WARN_ON_ONCE(ctx->vma || ctx->mmap_locked);
> > +
> > +     /* Fast path: the VMA read lock, without touching the mmap lock. =
*/
> > +     vma =3D lock_vma_under_rcu(mm, address);
> > +     if (vma) {
> > +             ctx->vma =3D vma;
> > +             return vma;
> > +     }
> > +
> > +     if (!mmap_read_trylock(mm))
> > +             return NULL;
> > +
> > +     vma =3D vma_lookup(mm, address);
> > +     if (!vma) {
> > +             mmap_read_unlock(mm);
> > +             return NULL;
> > +     }
> > +
> > +     /*
> > +      * Trade the mmap lock for the VMA read lock if we can. This cann=
ot be
> > +      * done without VMA locks or if the VMA has too many readers, in =
which
> > +      * case the mmap lock is what keeps the VMA stable for the caller=
.
> > +      */
> > +     if (IS_ENABLED(CONFIG_MMU) && vma_start_read_locked(vma)) {
>
> Do we really have to check for nommu here? What does
> vma_start_read_locked() do if the arch is nommu?

Huh, it would increment the refcount which does nothing... That's a
problem. This CONFIG_MMU check should be incorporated into
vma_start_read_locked()/vma_start_read_locked_nested(). They should
return false if NOMMU and we won't have to check it here. I'll audit
other public VMA locking APIs to check if they handle NOMMU correctly.

Thanks for the review! I'll wait a day or so before sending the update.

>
> > +             mmap_read_unlock(mm);
> > +             ctx->vma =3D vma;
> > +     } else {
> > +             ctx->mmap_locked =3D true;
> > +     }
> > +
> > +     return vma;
> > +}
> > +
> >  static struct vm_area_struct *lock_next_vma_under_mmap_lock(struct mm_=
struct *mm,
> >                                                           struct vma_it=
erator *vmi,
> >                                                           unsigned long=
 from_addr)
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >
>
> --
> Cheers, Lorenzo

