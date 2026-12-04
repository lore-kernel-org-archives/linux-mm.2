Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53EAB606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F7rRa8y2
Received: by kanga.kvack.org (Postfix)
	id 6AD486B05B2; Fri,  4 Dec 2026 13:20:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 65D3A6B05B3; Fri,  4 Dec 2026 13:20:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54CED6B05B4; Fri,  4 Dec 2026 13:20:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E81BE6B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:20:23 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3D45B80545
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:20:23 +0000 (UTC)
X-FDA: 85507115526.02.0DFAC31
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	by imf19.hostedemail.com (Postfix) with ESMTP id 4A2561A0017
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:20:21 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=F7rRa8y2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of surenb@google.com designates 209.85.160.174 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796408421;
	b=PujDozeOyC/KhMGEruYdYTtvCQFp++QieqWY9OlrDtwmLULS5TixlrZtRjGdFMoO4/KCVF
	+0Z0JxhhdBA4EwCWK2xpP/KE0odywXloE9TDq9HFP8RwfEhw1moojrnvrXSMMR3Xx7R842
	ibq/6p4cWgU2NosWT7b2jYkhcHdqsm0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796408421;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MDnRYWXR2B9f2cNzhLHZGdJzuz/BL1Y0UwLio+U+PKA=;
	b=gRItH+KG4+azHRlPPqkJe6v2hpk29PJu3AYLIwxT1Ts+NXBbRHJT73JIcAS398f6wuYgIu
	w7reFc0MMLHk6mW8UfxjZb2Q3BBY5HuhKI5QrWpBcn71G+vmceqgNZTj6e1TjlUiDnzWcK
	9zbDDxVffVAEOvDL63ki8AnpYiD20tI=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=F7rRa8y2;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf19.hostedemail.com: domain of surenb@google.com designates 209.85.160.174 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55be673e029so8411cf.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 10:20:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796408420; cv=none;
        d=google.com; s=arc-20260327;
        b=aLotmU8DJr+JpTLmchABm2YpilYr63JR2BIRnMpIC8cERh8/2xA5GRexSJuLl258a8
         Ui0v55u+sxaTciBRTmWFInd/PCi7GfqZ2pewU2oG3HT8VVdKQlrfXfpOrbVk/5W6NxDL
         pl10SAJOy5V9ml9AGTy63ilSmx9OJIwQ8h960HOPFC/sQEfV5Mrv2aRuffhA+i2NgWXS
         vuhDKBmctYCa836UrfqLi/OaVoiIcbkGl04PinOm2UOBanjcOM9pYD/zWXk1cs8XD8vR
         +fQSzAsGxU/J1CZHOv4psIbzh8oA7uEcqQyNBKRNgN0ztZnO0O25JhkX5GygoLqq5Gbj
         tU1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MDnRYWXR2B9f2cNzhLHZGdJzuz/BL1Y0UwLio+U+PKA=;
        fh=aAPNn8DfMOZUiWkTKvLgGhxY0Nsv4aSV9gL+JLD2xgo=;
        b=L82XKtoRVusCyz0RseeyYVw+c/tjlMU6hoPwVJOw429FQ7ZgKpZJKffdZ18UcUuT2w
         wYbYzO+qH/N7PxqQ8+kcBObpk/T96uY3wu9l+oTnepqfwDyFP5ZlrgIHAjWkhmFUv2cH
         3ve8Vk2bmFCPqaHLOFa6p/TqRLk411XWJ3N/r9gZu3YDRC3pa4a1eElrQY8JkZoi5w/h
         Y/4kJMk+6QVjwQimp+Krrt1MoqyRfj2GVWx4FeiFLM+LXVMmWZ1YTajY4y5cdAdoxYaQ
         N9i/WBJjBq+TafkfvLRZOBlxeSZk9xQa2ewC56zvbUoGaqrJmoufwL/Jc61TqOUhil4f
         D4lw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796408420; x=1797013220; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MDnRYWXR2B9f2cNzhLHZGdJzuz/BL1Y0UwLio+U+PKA=;
        b=F7rRa8y29i7PwR2IxI1qBqnpxdZpSXhFsVVSOCXgnSyUjZMTfwGZuLtqj20wB0Pxph
         aArGr3l8CPSX2HQvt6PFF4UdndS7ty/yS405gfUHlqYNSXZz5vBp0VhWh7WZ/l7xnKX5
         9dpok4+3/o3SY/vWh5M8gnZ7TAL/4BrfGmhGjFnp7nL+H7IzBvdj+wayZjxFDe+deGwD
         p0bC45mS8/2rIR1k5vbTvutdeMBw39mn/AUinEsF39WqFR9NWocNdBpbb3X8gDf25eCj
         LxqYHlA/KIQlgVLd7rlvZHzniV+AHTvIf93gTT/kDPW7UNzwLBtU30rlpPrYfL0f+iQm
         dGVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408420; x=1797013220;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MDnRYWXR2B9f2cNzhLHZGdJzuz/BL1Y0UwLio+U+PKA=;
        b=q/u+ZmsRd4qADVjHqM6ortu/fS8GxyVuisL8JFgpJc0IIhYZJF0ywAICy6x10p6bHj
         9mK3utWdelElNmBV4C4GfrHR1GmCZHLFOwcgTHI0XNxd/52c/I9uee4RUWaCJ2+vhDCB
         ThkAo3OJKFSoLW5sjjbDWvA4xOzwgsuCartPL3GjXaZnCne7NIHuqSiXM1At59ufNv8L
         flVwTmLmVXM2csKAp+qeFbDxJTUgz03ql5IkxTmVUfnwavrl2bu0TjTNNMA3y5dYSWAW
         BAmQVe+7FSC6OLm3uWwAGbhL173yl375WFzajaauhlPMavwFHwz6dU5BOTz37vKNq2r6
         RziQ==
X-Forwarded-Encrypted: i=1; AL+hErFAm1rj6cY+QuIbXFkDXHVZbxUnFi7R5v5qfLO7uFaYw5KAUqAlFkXzlGNDGiMAySnYQxP/dKmoJg==@kvack.org
X-Gm-Message-State: APuU4Z/TMbeVuOzNBxQRK39fobDT2DHmi9Vx3YmB9dklZOf3QL/N0CeE
	v7sBqnILfs/hU/ASYlYAmwiwY8RvVFIhxOFlA9i13qtHNVFVHpgmM69yF5XLcOGuCq/3SbB1w0H
	/rTHtJzH2N2Z42s4Il2PWgpu0Pd7b03H06amSEg0A
X-Gm-Gg: AZFdTZc3mGI0zb+0v94QiTcCBngW1/zzjiPQ2Z2Qch74sKSbjEubG0wvHUXR41UWDY6
	C+yBB0D2gbPMjUshN9f81Yv+VtB93zFDIfYeapIJXX0PAhmklbCXiQAcS2mBNTAkLsjdYt7y55y
	/QZr5eEiZVET5uV9QIyEdXBGPriHmOMd9lX61ulRdjuKAnoPAtBfMJJ2b9k0UdITcvYdXLAFkpo
	86ypURA9fikWzquISmiI73JVOqaGtYfsx+61pWQMn7ppfs3v/KO6jm6UnLZj3llsXQtu+e7VAme
	jBo0APOAUL6zh+vwu60UfWnS+joQSc4CK7YqGKdClTOj8E5JDgmJOn78KQA532IRvuk7Y3aibM3
	ukvoWvnC3gYZxKRUKduQCZc32/Tw9WEOCnnIcqHY9m+laOoxoxOyNwW1FJie+AV/weHf66SY=
X-Received: by 2002:a05:622a:5149:b0:55c:1ea6:e5e7 with SMTP id
 d75a77b69052e-55e47d64fbamr369771cf.13.1796408419329; Fri, 04 Dec 2026
 10:20:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
 <20261204103856.71027-1-wangzicheng@honor.com> <CAGsJ_4xbvgmZ-prxJh7ejnPw1CuCpEMNE6FBD6_DV4DJyMRWng@mail.gmail.com>
 <axKhUdzhlqgs4DNY@gremlin> <CAD0eUrYw41M5q_qhZVVftTcdb1siae+LXv27U8jHUmtw=fLsNg@mail.gmail.com>
In-Reply-To: <CAD0eUrYw41M5q_qhZVVftTcdb1siae+LXv27U8jHUmtw=fLsNg@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 4 Dec 2026 10:20:07 -0800
X-Gm-Features: Aa3M54pV-0EM_0YFgTyekgyPQ9aexDvLHtcuiks21HavN7mKpWhXXjVEPyKO5Yk
Message-ID: <CAJuCfpEWYUfVOYKGzvRJoEsb9ny1SczEg7zkgFRMwHw=cEc26w@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/mglru: walk page tables under per-VMA locks
To: chuanhua han <hanchuanhua802@gmail.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Barry Song <baohua@kernel.org>, 
	Zicheng Wang <wangzicheng@honor.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	tao.wangtao@honor.com, zhangji1@honor.com, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, liam@infradead.org, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, Matthew Wilcox <willy@infradead.org>, 
	Hugh Dickins <hughd@google.com>, Ridong Chen <ridong.chen@linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4A2561A0017
X-Stat-Signature: iccaekw4u5kis5iathkbx36wb6r45k1w
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796408421-919621
X-HE-Meta: U2FsdGVkX19vQZ6cGvOJujYsSpaxa1eYCDaBLnCkXCRDxS5gN/pWfFanZBrQMkIFxejVSvZ6hcJWufejVfIGvzQAvrMC104wCSt6K5SUc/FrOMlwc9iy3BlfCT1AWMl9qA58jniF5T71Qt3G2C2V/hnLQ63mYaSLLlVDZHgyzDK6Ek+4m6UixAPdOv/Pq5wCa/eS7DFgEjirQuk6p/MzkfuutgV72DlzqGySYqKXvtGW6FS00S5yqnaESCfVmsqlRaLGs2ag3XxHJuH0DWS5No8lUrl/6V44a5h/n1yYZNBaKnNxI0wg0UsZu2A9KPzVhDCgQIgC5zi8CwpTxh4iyu0lE0D8IoUVa0kGIb0U+1fVtJZ2XD9jeVF8EF2kPNXxYmq0v6/x6kXZh1CtHFci75Ri3QVQFnqiQzoVvQTcBRPBb12kiDzsVKLiko532ZMs6UBs73246b+4OKY42gpKkPZCvICz9D3HGbEc8SvIqRIgwLtWuz62dYiJJ6XrhNPVIyHW6EntKK/VvhdhEyNCJpuMWNOuiCCYarfieHDGmHF4wLXtoQBizFk5ThQ/0RyyoTlQxt9/2wgiVMSgiwBIh5I/mLCXXcIoOrC4fEh7rwiHjUlihj5IA8uvI/BL5mnhpMWNnmk9Tw04qN1wCayM+c56DuTLioUUyoovOd/92kGGmt9Rl7U6HsPBeGRPPvw4D8uLapdrtAGlF6wd3ih7PktYKj+DbtPcuZsbUalBeA46X0UdJCsnbY+zHO+6XO8s4WLgjWBLEo7uDQqIgWUy+lV/HChiTngkxigM75K/cqLVpM4Xxjl7MPhxR7KEk16vPMRNcOaxq+UfSsOKyyLXKrgo+hvCMJd2A/swqAmb23UfaYtEBc00l9YTFsZZSNwp+FHocPIk2VdP2FPBfS3UpIkqsPFU9HrWmI1i9ZwOL+6573MBj6UKOJeZs5moFu83to3/vd+IJ/EOpeIg17S
 6UtZG62I
 dChglH1uDFthYbESmEteJhVzZaLjqWIYMY6ktdwTADqtBV01g7p6b9s1nk1aSSn8CrcqPP4JJ2eE64grW3812Q3DE1cs7XFHlwXlGFL/mfRjyPfGoFDJfmM87EbWtZREIxIYEduA75dKWH31UroDVSUKTUdRbekbRC7Q0CNCaH3blUsUwxei/vjGligf8mGLrxGzqWjwzlOh9k7PBnciI5iHT5hfUvVE0z1KbOH/ZhYTHe8qfZX9l5cxYbbLXJ95sbB/YU973TyLakxfU7ldEhjJAnTNFpqvNj+8CUyeGt9FjOulxuGU0If8cJQDVBxtPP0lPhF8+trFG3srPB74ZrxMODwyVqN7R2LC/C/cI2n4MCnMiWH/C9Y+6nVnu1Hg8NxBdTYpXtr3uoyfsAXcdTjkowD780Kl3O+KupS6ouxilQxiQJ+unWPx8bQHoqgy8qQHTa0hCGjNaDrg3ze0y0CV34dVmpC0WzHN1BGxeuqU8jweeB8WdEY7KBAIeyUlJniukZS2B2MaIx0ZlyE9t8fugXpvIUd+p4haSDPSe1cbug6zheciHKPVL0hf+1pbtldV6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 8:55=E2=80=AFAM chuanhua han <hanchuanhua802@gmail.c=
om> wrote:
>
> Hi Lorenzo, Suren,
>
> On Fri, Dec 4, 2026 at 7:22=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.=
org> wrote:
> >
> > On Fri, Dec 04, 2026 at 06:43:33PM +0800, Barry Song wrote:
> > > On Fri, Dec 4, 2026 at 6:39=E2=80=AFPM Zicheng Wang <wangzicheng@hono=
r.com> wrote:
> > > >
> > > > Hi Suren, Chuanhua, Lorenzo,
> > > >
> > > > We hit the same stalls (140-250ms mmap/munmap/mprotect waits on
> > > > SurfaceFlinger and Launcher) and have a measurement that may be
> > > > relevant to the try_lock_next_vma() direction.
> > > >
> > > > In 3 dogfood user traces we picked for this problem, each with jank=
y
> > > > frames over 500ms, a direct reclaim task doing the aging walk holds
> > > > mmap_lock for 140-250ms. Over 99% of that hold is spent runnable,
> > > > waiting to be scheduled; the aging walk itself runs for less than 1=
ms.
> > > > Each trace has thousands of direct reclaim events inside the jank w=
indow.
> > > >
> > > > A finer lock narrows who waits, but not how long. The walker runs w=
ith
> > > > preemption enabled while holding the lock, so a round can be preemp=
ted
> > > > mid-way and the lock is then held for the whole scheduling delay.
> > > >
> > > > Since the aging walk itself is already fast (<1ms), could we simply
> > > > disable preemption during the walk's lock-hold window instead of
> > > > changing the lock? We are testing a ~60-line prototype (no new lock=
 or API)
> > > > and will send the patch and data separately=E2=80=94mainly wonderin=
g whether
> > > > you would prefer bounding that non-preemptible window at PUD or PMD
> > > > granularity.
> > >
> > > Hi Zicheng,
> > >
> > > Disabling preemption for 1 ms is unlikely to fly upstream, as
> > > that's simply too long. Now imagine 200 threads doing direct
> > > reclaim, each in a different memcg. That could result in a
> > > cumulative preemption-disabled time of 200 ms.
> >
> > Yup :) In general we don't disable preemption unless we have to, and in=
 general
> > I think when you look to a solution like this it's typically indicative=
 that the
> > abstraction level of the proposed fix is wrong, i.e. you're asking the =
wrong
> > question :)
> >
> > IOW this suggests that holding the VMA lock is the right solution.
> >
> > Since (as I gather) Suren is looking to provide try_lock_next_vma() and=
 update
> > the BPF code to reflect this (Suren - let me know if this is accurate),=
 I
> > suggest you wait for this work.
>
> Suren, are you already working on this? I'd rather not duplicate it.
> If you are, I'll wait and build on yours, and I'm happy to test it :)

Yes, I was planning a major cleanup of VMA locking APIs over the
holidays but it sounds like I need to accelerate my schedule.

>
> If you haven't started yet, I have a version I've been testing. It is
> modelled on the BPF task_vma iterator, takes the caller's vma_iterator
> and an end address, and never falls back to mmap_lock. It is called
> under rcu_read_lock() and never drops it, so the iterator stays valid
> across calls. The VMA the iterator found is locked directly with
> vma_start_read() instead of being looked up again from the root, and a
> VMA that cannot be locked is skipped.
>
> Once locked, the VMA is checked again. If it was detached, or no
> longer covers the lowest address of interest (e.g. it was split), that
> range is looked up again. If only its end moved, the iterator is moved
> to the new end. So only a VMA that cannot be locked, or one mapped into
> a range already searched, is missed.
>
> vma_start_read() still leaves RCU on failure, so it takes a nested
> rcu_read_lock() around it. Since Lorenzo's mmdrop_async() change, the
> failure path only queues the mmdrop, so nothing heavy runs inside the
> caller's RCU section. If vma_start_read() later stops dropping RCU on
> failure, the nested rcu_read_lock() is no longer needed.
>
> Converting bpf_iter_task_vma_find_next() to it removes the open-coded
> retry loop. A debugfs microbenchmark of just the lookup and locking,
> locking every VMA of a process in turn (one-page VMAs, so the worst
> case), on an i7-14700, median of 5 runs:
>
>  VMAs     before     after
>   523      31 us     17 us
>  5023     343 us    197 us
> 50023    3740 us   2272 us
>
> That is 68 -> 39 ns per VMA at 5023 VMAs.
>
> I could send just those two patches (mm + bpf), with no MGLRU changes.

This sounds promising. Yes, please send those two patches and I'll see
if they align with the larger cleanup plans.
Thanks,
Suren.

>
> >
> > Another point to be cautious of here is that a pure-VMA lock walk of VM=
As is
> > very fiddly - you control nothing about what the _other_ VMAs are doing
> > i.e. have no stability on that, so you may observe unexpected things in=
 a
> > traversal.
> >
> > Suren has written a lot about this into the VMA lock work around /proc/=
$pid/maps
> > (in both comments and commit msgs and what is asserted in self tests) s=
o I
> > suggest having a look at that code in the meantime to assess what would=
 need to
> > be taken into account in this approach.
>
> Understood. I'll go through the /proc/$pid/maps work and its selftests
> first. Before posting anything for MGLRU again, I'll write down which
> concurrent VMA changes the walk can see and how it handles each one.
>
> --
> Thanks,
> Chuanhua

