Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D15C606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TJ3Q42oT
Received: by kanga.kvack.org (Postfix)
	id D341E6B05B2; Mon,  7 Dec 2026 22:20:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D0BA36B05B3; Mon,  7 Dec 2026 22:20:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C21D76B05B7; Mon,  7 Dec 2026 22:20:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8CC736B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:20:25 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9B7C9160B59
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:20:24 +0000 (UTC)
X-FDA: 85519362768.30.75F3FAD
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	by imf15.hostedemail.com (Postfix) with ESMTP id A2B98A0012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:20:22 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=TJ3Q42oT;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of surenb@google.com designates 209.85.160.182 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796700022;
	b=7iYzu/Rt36fdlWamHqDXN3xN3M/c9xXNy1KsAGpDzLkCzzrfNU/lt/bIeLJzMUc8TBLSqQ
	/FHnadDFhI0aDsZIJMpzMOjz4FiYZPJmBE6Kku63WzrsRddUz8++BeabvS600f5qcKWAoB
	Lu4ESOPvQzMoX0mZMkgW29vVViYBItU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796700022;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uZDeMuCysnxWfK/9VKgV8Xc/nxCojuXKT+D5G1vVju0=;
	b=ICCuG602kSI37nQv3gCp++AzDJoJp1jXwku7lf7LYYXMHPm2950AmvCvDfNGjhyNhbo3cZ
	LIm8sI9Z9FYQqoOcE8wEtFXpSsqx8kqZCB7XVfu7+NCqTn6JrTJ/BcForSL07CUNl9jFFZ
	0+daJ/coxqHNtosiWq73Mmvmx7yoGgM=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=TJ3Q42oT;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of surenb@google.com designates 209.85.160.182 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55be673e029so103421cf.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 19:20:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796700022; cv=none;
        d=google.com; s=arc-20260327;
        b=nojVOYEj2t8kARTsDxWxSkQ9dPbaORcO2BtNkNd8ktsuyAfoPNre/+1iV5+WzVUSk8
         XgcwtvV+gjAZFZpR+njnYQtA6ZEp61WZ4K0t+eTkPPzo/2I0+qz50hs+Luby4LQBtjO0
         mrJUvLiN5EU2e5sVZNGPKcJ2on7DVHAZs2fp4WFSafTHrPsjDwUTWXAaWolMNS3hP4HO
         9NPgn6jtG0HEB/Ou0HNDR1GRsarI5ogxfzB/Ld8oGNvCKX0/GQjnVWdpvj7axhHmEue0
         +naZmLozDfh/wcbmeX3aNck/Y4un5sgiaFBIV2LnHWdH2PPuq4bUkL+kpdd3lefYD9Hn
         3QpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uZDeMuCysnxWfK/9VKgV8Xc/nxCojuXKT+D5G1vVju0=;
        fh=jCd0Vt0iIK/n2PCY8fcaYfwWc6CpMdZX0X9RCMwiUb0=;
        b=EpCRfAeu5p5cWveRkfmlex0Kt1fP8qEYqSzyqB6K9lFxypUkGxcm4GLOQxuapfTM4J
         pctXzM28nM89m4CnGgxDfoC47oJKmX6x+1rIjxZZYUcIzf2RRtwbQTUTnG9NgX0CqGhi
         EwCrSq7pBpUXr7MqFGSIFzxQPKU/SXTL/KchcptBZRIugxh5jsYOG9aP181VPjcfWkeU
         8qlDKTEPu6LodAhh23U+wVyaCwkibaXZccxqN1xPh5Dul7hfpF0vntNEanE0VCBGwwzU
         CPxP3nSyZw+QCvrTOe/czOf5uAswZR0/5YG0VUB2xvdo+jVKxrsYLwbmCTLr5XrHDHwE
         Hs0A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796700022; x=1797304822; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uZDeMuCysnxWfK/9VKgV8Xc/nxCojuXKT+D5G1vVju0=;
        b=TJ3Q42oTc7xPJggO1LwopnuUmEcV6F4QpxRpU1gSzh6/fP5jPyJBhhjUQuGoKr+iaU
         Ji1q6LT/r/lKOjkrCj2awxN9j5+wAhmdsrPPkhj016vbfln5Ta7g/dTrB85MYUxMD1PA
         QzBZmoJoRGKc9iOmk1swnKcI8E7WsUfSZAvUwG3CcbIh/GVMMx3r0L9PEKLrOjd99TSw
         a5zZi/55f51VATFCLhFqCMGnk9wE/gRTYspNz7tUuIiwBnP9NoZt7CuNXUjIOyQ70dfg
         JzoqcmiB1G6qY+jzIC6of65Iak5pSnp5vd6DFwgzBul890bK/TM2bDcYVzq+lo5+82ga
         qO8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796700022; x=1797304822;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uZDeMuCysnxWfK/9VKgV8Xc/nxCojuXKT+D5G1vVju0=;
        b=MRP74/jTse4Dzu2coZ4rqh7DZ24bhlqncJrmqZsxzg+eEO3F9odaDFXH+J0BXUE3To
         6jlpPaI28tAC0hktzX2RlYYdNk+8arJIVY9RYLCHdgyBwC2itNSKU1/q7k8OxZtsEuGN
         sv8PqjcU7/ST9PQnMeBvN68qz8R3W4eISAVcwICiPahsnmlRWOpkciYKP0Ll8rIh/Q/1
         DV/FphnQdpwkCUGDjfRYZI5/SW7eQir/85FYP7IRS3UI8aVcCss549Gz/epO4jwG18At
         UGlQRb/Sfx09eHXwlWczp4MDOY1tw0hGNJKhROYDpq6alisEEUsj3eDbcqhdi6RjIiTf
         lAsg==
X-Forwarded-Encrypted: i=1; AL+hErHdVmJY/TVT87nu8wQ/4Sh8WKThndLJFEVFbVK3UDsjpzuKVcX1omlKMhcg/+iP/yExMc2QuDyeww==@kvack.org
X-Gm-Message-State: APuU4Z+Zp28IMUyKH9w3Uz8LfeYpyShRWaTLISfw4ysfvZ5gPctzEeUc
	+/1GP0hZ3j3pnRSHnNvw5F6Sp5Mh+FZf6N3X7nGHtzGiMOymum+5bP3VFKUuau4V2yPMGd8PECq
	0E2Du2pUcQ6cEn2YJAdtc9VHJK6fyXznkyW11y+AZ
X-Gm-Gg: AZFdTZdfDtMyc0bnf3hyH8/fuMAWbySxKc1nxjwtkg1KxileMIHQhkXYOGdmNTFBXwt
	4IE00IEDXCXnhEsdhQ0vkcWyHoojoMLBeGVY0sonmRjSt4kuV6ALRUfZJ4kIUvEoaDdj6Z/q1It
	QkF23xZeZ+4l3CAj53GONZvjEqUrX+Zh0Jd100/Kkrs6I8KzIGkRiOUu0DYepDHyEhNEFKrqiU6
	RG4xrvxdrhWcg1zFYTISGgTU5+scn7+e6TrGNopLybWl8ZEjZqGXcXBTT7+SSpXJqasBDsW3Y+X
	4txlLkjZ0TwxXZgTuC9SslFOx0XtFSKanZkubB4Hk1p+95wWwD4y7FmCkrPBwHEMkw/wL6KbfhR
	nVOCVY3SxjPKTYqmR9AobPBco4SlhiJlZiTN1g7rOpIm5TJLD0LLfdqG00V7u24q6HlQZRt5R5W
	Wennq7OsA2iFGfXE7k
X-Received: by 2002:ac8:7606:0:b0:55e:6ee6:d0da with SMTP id
 d75a77b69052e-55e6ee6dbf0mr442991cf.20.1796700021149; Mon, 07 Dec 2026
 19:20:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
In-Reply-To: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Mon, 7 Dec 2026 19:20:09 -0800
X-Gm-Features: Aa3M54p0JbLqtbuMnfGHzn_r4qdd98eUbfzRG9xaJ32hXhxmpIbkCOVLujt5gGc
Message-ID: <CAJuCfpFJszXAKgoHiAVRGrfC5A1Gi3f-OqgqSdepgpArX3vqJw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: add try_lock_next_vma() and use it in the BPF
 task_vma iterator
To: Chuanhua Han <hanchuanhua802@gmail.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Chuanhua Han <hanchuanhua@xiaomi.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 639o9zo3gyonqbc8omosjk9jwnxgax3z
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A2B98A0012
X-HE-Tag: 1796700022-456813
X-HE-Meta: U2FsdGVkX19GisE0Mxt2HW3M2kIw+tdDuIlIaEUgqhQ5c2Wwf5QFk9ftrXdXtdFZ/aVy+OgUAsl4q9uldU4CBPDRI9oHER9C8Fj6zF5vbyjRmy76z03OwfQWGhRCaZL95kX0Vc/nDqmdm/vLprBy9sJiYiS9LMTc733HMj7ws0kHIVZ8DvRSS9Nm3A9ZSwLEPRUn6wW9yeVybTK74ac7b1inxcXKhreS3NpDBOm5h5/kuwaPavIoLVFVOjzWL6Vpzum9LSSnJ7d7bsb7NUjQK69PYO8SIiALSB0AKVi39gncC9XNrCcqlyrLWFTlnqhtzTPr0o6Mmse87h/3Dt8fPB0z2cMfGOw9VsnGJpkfFPGIu9AwYu8sK8NlzXgRhjhcstl+p74PfMXHt8RsNAfWmPjP8ddOpZC2ghUA4kVSvffoNI60lF+7oadNhKkJNbTaHPTjIijtUb8jAcCOzoRS9jsNRvFK7QYM7yC3uK77mCvh8EiL1DVrOckRpxaKuY5TT4PE1ogLaozQZJGDnufYw9+1WikB6c0/JeK4/wKMssjCWscsKUmd/YsbVtpwGz0XpjNmdQdAMg3SJnBsoltWExlGo9rC5mts42PxbavgRVwgBAom7eEEdp8x3x2OKCMWvuEFTLpW1+wHNaHv3AbnmivE+94J4p2BYISH4yp8uluxDtPRGLjhCp5SVPm3aQvXD/IPwiDv2+EBTJmkD7p0Z/zpR3D15qtQ1gxAxMt2V30WYsar14MOnhDEWjtxopJW5QYxMlM1ip8/iNhFe42tc3mF+6gAM9zeT9k/YYfYYzx8ywa6lB4cpx60qNNer/Nkvb01+i8RGD2B1amqVteJaNPrNKwPWGbB8pW1UW8wTmWmPGb71bJXAfCDXAGv03G9nnMucNCmIZu47XCiMNDDjulmauo6f61ShzdncFC9KRWX0s9v+6Hhj5dMth3oNuLm2yqrbQplgzbJ2x7aRAx
 aqv33Jnt
 0/Ft2OIOHtFIoaoOf9qwNfXo7tISZES8t72OLB5u9zpCfBvw18Yvg5VgbkHwEni4OKmV1fNWWjZtFn8/JQ+W+T3zrq39MkLxeLLJpU6aOChY6FeQ3mvTkXSrD2hiWEfHkW7P+bVf2EnG65kG0OXVYklvfVgvMzitbgyQLUf5lgihZtPtFex8wlfsY9WuJjM04xOUrWblbYE5ThEY6fBJnR1KXlbj6wlHAp4dGL8wm6ukxRsYY2T4rNVgGeea8uR60/9lJ1SwY4tIkFEzO7JM9L9Y9Jm1Vg53SLvRt2Ox3XY33Hj/BqyIFpBf2zB2g4Vd0gKRd9u4LoJ4rCeSqHt/2XYr1qge7XtCuRHmBWnQLuflr9rUoAtIHsYmIiQ2dwiLzwmSjZK0VngpDWq3VveaXm5D5RjNwkRrD/3EPcW4EpWm5/iEDNP142NNAOe8fAsOqgKNp2XcpSqDgmnreH71jNZEP9T7pF7CBhvxKIwInKdZu3x+iUzFQoi7cHFACtweeqRfLhVgsoHInwnWCPjPRfBByr0cLPyOMT1C+VWpt1w1adz7LTbgVGPm8SEVyjkbpNqDsViM+xH38JA0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 7:40=E2=80=AFPM Chuanhua Han <hanchuanhua802@gmail.c=
om> wrote:
>
> From: Chuanhua Han <hanchuanhua@xiaomi.com>
>
> This series adds try_lock_next_vma(), a variant of lock_next_vma()
> that never falls back to mmap_lock and skips a VMA it cannot lock, and
> converts the BPF task_vma iterator to it.
>
> In the discussion of the RFC "mm/mglru: walk page tables under per-VMA
> locks" [1], Suren suggested a lock_next_vma() variant that does not fall
> back to mmap_lock [2], and Lorenzo suggested modelling it on the BPF
> task_vma iterator and naming it try_lock_next_vma() [3]. This replaces
> the vma_start_read_rcu() helper from that RFC. Suren asked for these two
> patches on their own [4], to see whether they fit his planned cleanup of
> the VMA locking APIs. I'm happy to rework or drop them in favour of that
> work.
>
> try_lock_next_vma() takes the caller's vma_iterator and an end address,
> is called under rcu_read_lock() and never drops it, so the iterator
> stays valid across calls. It locks the VMA the iterator found with
> vma_start_read() instead of looking it up again from the root. Since
> vma_start_read() leaves RCU on failure, it takes a nested
> rcu_read_lock() around it. This relies on commit 44926897b6c2
> ("mm/vma: drop mm asynchronously in vma_start_read()"), which is in
> mm-hotfixes-unstable, so this series is based on mm-unstable with that
> commit applied.
>
> Once locked, the VMA is checked again. If it was detached, or no longer
> covers the lowest address of interest, that range is looked up again.
> If only its end moved, the iterator is moved to the new end. So only a
> VMA that cannot be locked, or one mapped into a range already searched,
> is missed. The BPF iterator already skips a VMA it cannot lock, so it
> keeps that behaviour.

Hi Chuanhua,
This is very much in line with my planned refactoring but there are a
couple of changes I want to get in first, which I think should make
these later changes cleaner. I started the refactoring over the
weekend and I think they've come out quite nicely. Let me clean them
up this week and I'll post the first version either late this week or
early next week. It will include try_lock_next_vma() function which I
think you will be able to use as is.
Thanks,
Suren.

>
> Patch 2 has the numbers. In short, a debugfs microbenchmark of only the
> lookup and locking, over one-page VMAs (the worst case) on an
> i7-14700, goes from 68 to 39 ns per VMA at 5023 VMAs (-43%), and
> -38% to -45% across all sizes, with turbo on or off. Under KVM, a BPF
> program that walks all VMAs of a task with bpf_for_each(task_vma) gets
> about 37% faster at 5037 VMAs (504 -> 316 us per pass).
>
> Testing:
>  - Performance: the microbenchmark in patch 2 was run on bare metal
>    (i7-14700), and the end-to-end BPF benchmark under KVM on x86_64.
>    Both only cover the uncontended case.
>  - Functional, on x86_64 under KVM: the BPF selftests iters/task_vma,
>    bpf_iter/task_vma, task_vma_dead_task and find_vma pass with
>    PROVE_LOCKING and PROVE_RCU, with no splats.
>  - Stress, on x86_64 under KVM: a BPF program walks all VMAs of a task
>    in a loop while 2 or 4 threads split and merge random VMAs with
>    mprotect(). No splats, also with PROVE_LOCKING and PROVE_RCU. The
>    iterator resumes at the end of the VMA it returned last, so if that
>    VMA is merged with a neighbour in between, the next VMA returned
>    overlaps it or even starts before it. This happens without the series
>    too, at a similar rate: with 2000 VMAs and 2 writers, without
>    lockdep, about 1 in 10000 passes with the series and 2 in 10000
>    without it.
>
> I used an LLM (Claude Opus 5.5) as an assistant throughout this
> series. I have reviewed all of it, double checked the results, and take
> full responsibility for it.
>
> [1] https://lore.kernel.org/linux-mm/20261201131135.2914944-1-hanchuanhua=
@xiaomi.com/
> [2] https://lore.kernel.org/linux-mm/CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=3DYRF8=
Qk5tWLck3uadgKFWA@mail.gmail.com/
> [3] https://lore.kernel.org/linux-mm/aw_fpcuaRgHvMhpW@gremlin/
> [4] https://lore.kernel.org/linux-mm/CAJuCfpEWYUfVOYKGzvRJoEsb9ny1SczEg7z=
kgFRMwHw=3DcEc26w@mail.gmail.com/
>
> Chuanhua Han (2):
>   mm/mmap_lock: add try_lock_next_vma()
>   bpf: use try_lock_next_vma() in the task_vma iterator
>
>  include/linux/mmap_lock.h |  4 +++
>  kernel/bpf/task_iter.c    | 44 +++------------------------
>  mm/mmap_lock.c            | 62 +++++++++++++++++++++++++++++++++++++++
>  3 files changed, 70 insertions(+), 40 deletions(-)
>
>
> base-commit: 7d1a16abe4cc5dccd21e3d6262e44433a5885d27
> prerequisite-patch-id: 5dff458c923da4b2ce990cf4e1f009e7043d88bf
> --
> 2.34.1
>

