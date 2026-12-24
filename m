Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F55F606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 02:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGddU9Kf
Received: by kanga.kvack.org (Postfix)
	id C90536B00EF; Wed, 23 Dec 2026 21:54:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C414C6B05B0; Wed, 23 Dec 2026 21:54:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B2FD16B05B2; Wed, 23 Dec 2026 21:54:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7C72E6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 21:54:05 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5E82D140A68
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 02:54:03 +0000 (UTC)
X-FDA: 85577357166.03.09525A7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 5A9861C001E
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 02:54:00 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nGddU9Kf;
	spf=pass (imf20.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798080840;
	b=1/29UQDiHvZLF+Wls3vkYqdSYhiS2xySPnQ85NFei2xFCKTxqSX9IMbuoDVzlNSaFn2+Dq
	Kvv77SmLnugWf80SZeBvh0UknyHC1EbMkIoCa/geJHcQIgFhwxSYnllURnA/TzkVudmjtj
	eRM9pYQNE3j/y01hmKrHLKQFmP00qq8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798080840;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mLCc1OMv/+kBIIRH0tDfP0lVaB8WBV1oK0HQPl5exkQ=;
	b=gWyfYLxfIswkZKMb6mftQTJ9ULtsFkIekMW9lJnTiuOcHzORGWjyGl/4gYebW5U6ZqtjRS
	bzpyUH7qSU2mrEW/CstRBhWvh67PVlyH4dSlrSFG40sMXQTB2PemOpdDH7NkpONqQVqgP5
	R+3ZKJvOzB6Q+01LEg4jcuBE+VYH9OY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nGddU9Kf;
	spf=pass (imf20.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DA10412D5
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 02:53:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21B8A1F000DA
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 02:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080839;
	bh=mLCc1OMv/+kBIIRH0tDfP0lVaB8WBV1oK0HQPl5exkQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nGddU9KfVyoaBwRXQmsngzxn6yqz4iJgZ1dJTNAfG5JMepTCdhR/qjxSd4YhHTj5U
	 dyzBjyw+TKMZbWDxZMPAIdnCywjE48vpaeku1f6qj0r1WrasTeCWXSfwv2VQU+bEcP
	 DCMm25xDVPlw10iXpp323PN1lkHJI/+fpMlzDVRf1VBfAAEaJyoFRm3x9IJ5N61jXV
	 j9KAphc8A8jKa7QW0JrkouX4lFatoICQV1XkWO8nhpqYGmR9khpAoafqVmTDAowVbg
	 /FojSxKQ8/DlqxwRMF0OJstGEM2spy8/IsENodc3zGBQVCtxsFtO98v9VDfur0nj8S
	 Z4JHOOLHN5ijw==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9543c361cb3so265025585a.3
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 18:53:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE1mZLDqjHm7421EbyVtHZxEMwh4kkL1Vl6XKak0esB9908cNgVt7NEAPcGDtFPaV3SERdy758VWQ==@kvack.org
X-Gm-Message-State: AB4q+uFZ3mfEGauashgAxYMalN0M9QHaG31LFQPKhgm0LpiPNhOtDcKH
	rSlOT18DBMPKvkN1CajV115SizRfgDfhzmRKStbsUGU6+vhNlctlAtl6x8aK34qGRSMMeD8MLEI
	15UMgz77X0T/X/EC+osfpAdJoeXuiKNM=
X-Received: by 2002:a05:620a:4623:b0:94a:4944:dbfd with SMTP id
 af79cd13be357-9562c5d205emr1539802585a.43.1798080838531; Wed, 23 Dec 2026
 18:53:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org> <ayPzHjoPXMe8kEgT@KASONG-MC4>
 <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com>
 <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com>
 <CAGsJ_4z41WvGm-pjAKqeK4YLmycsuh=qaHpi8vBdAQX5r28FSg@mail.gmail.com> <CAJuCfpHiLkNK6-SpmK4d8REef9Txj+1apzGGXcF2ONu-Q9VMSg@mail.gmail.com>
In-Reply-To: <CAJuCfpHiLkNK6-SpmK4d8REef9Txj+1apzGGXcF2ONu-Q9VMSg@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 24 Dec 2026 10:53:47 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zyMcy2Hw4gpKyFp1KHxNGQt0qeuTJyCx6xjDWmaKd+tg@mail.gmail.com>
X-Gm-Features: Aa3M54pKBkyRkGCBTKeblK_yY09bUEaWTMntQexDTGCU42kC1otqIHP_L0myssI
Message-ID: <CAGsJ_4zyMcy2Hw4gpKyFp1KHxNGQt0qeuTJyCx6xjDWmaKd+tg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Suren Baghdasaryan <surenb@google.com>
Cc: Chuanhua Han <hanchuanhua802@gmail.com>, Kairui Song <ryncsn@gmail.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Michal Hocko <mhocko@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, Zicheng Wang <wangzicheng@honor.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5A9861C001E
X-Stat-Signature: hhzktgx4t5w4ruqh3bnkx88jdr4inhwr
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798080840-272732
X-HE-Meta: U2FsdGVkX18/r51wGXoP2vhIhgyzP4fRa26bO0v/hVPiqFZeup4gwEm5tQkEBd/E94Sm1bOlLURI2r/varR9gtgM6jvi88uw73Ch+uDobbkf48t6I9+Jn9dQFGtCEvKA15K9z4SxvrLQxSh4AD2vX0xnML9HKuEDWWhvJTme5ot5h1wN8m9J4Pzb0/x65BX9XYxQAqfyMCiA1riu0gos2rlP45ryyGSyshA/L+9uYxWIB7bVx2b6eXUSNvecGYMT+C79mcjAH0h52/ygOg8ooNObgXDY4bHNu0sxx34/w4ZnbiM5y5yvAA7x/MWyfJ6Se36DTAJFwCQnNR1a21sXpIoGA+KjAAK0ClBa+XkPErEqSO/fbAo7vT2n3cskjt7u92lzVW3vwuyi66KcEt1wrxJpwqllOOTkLU/BjLE2/BGZl/D/qNp8fWl9rUkqQk9PuQ7Zg+7g2NS62yteCAEWg1DE35b6GkYIerXHNCnjn0m7f45VTHiJqwAm7+e4xdfV+cdDzlkPg2Qw6ExMVHv6brDLz7uOAoq/DRWlyKMKCiuXHntvL1KcJQzgbApR+sbNB8lQn6HQPZ841PLDu98dy+gSFMMq2yglipKlOJBW8iloFO2Fn10LkjQR5f1KEnv8viXlx6TTlepIxtkP9nFsOrs0ftwPOZ/gwBbql4uVBx+FJ3UCIswudUJIL4CnvfShauyKzrNpHG2vjvAeYBaEn+vPEoio5+u1T+44O1zvidLYq1sOC5DXQhh1ZAt3Q3MiQwOTsUIvXbeT2DSacqBh+7NnfjTGP+KVwVIYqqNPBvWKtyUcK7CnPv8og2ZM1/ZK3zA3/vNHxL+G8WBK28+OS6ImoJG4tRrhR2DvY1PeK9AgUyN36X8ewGHH4AjNtNywNWmbtUKWsDgjWzV2kRbCV1STCQcydGCfVc7dIQRjvbE4TtIMYH7xyisAsJ4OZruxtJInHkx+CfnlI50sgC9
 4gS7iP9s
 AhXFhqV7GbbLOM/YgY+S801nkv/JXq5pg8DOMsLXPidMpPfBn7EMcX3RwgoYLzVp+FjyDR8ZaZmKKunEuz2szPuUpMNtm5cEuTS2HmhGaeIW8KlTmwxnaGtluZ78S6l9aj8bVykTrCzeo3s+rrhjn+id7t2+VITM2DNuUr4BDVAs+VCRKXxlPN5eCGFJRfFtJwfGlyzIRbLE9GtojzeYAERyG/m5KlqA1/PRhSv43rRcBrWmFGsZ4mnQ5AFWyJ3E5h8XxUNOgOTV7VftpIcMiyZRJsejsziG3WMCvy6I2tTrNqn6E14n0tDkUF0Kckx/pEtdxmQLROWG2ehhgKG4iQTKr7ra8jEZq/BSIL/fYE08GIbxovIyoNnbeGw4abYVdTJ8fS8MR4WbX5i2y/smFsTUsfJUnji3o/IazHHPYSPyA7+8TcsOh9D4YsKVBE61hP0AG3Y/YunPw1pfLvXtCs+zbXZcXgpv8U0pS/JVy7cvoaZy0jNO888IyUqNbivYOASPdkKcSV3XYK10+OyqimBX5vpfVlwZmdMDPdBaKPwAjjdcLU+D5735rH5bDnZshzXUJ/PuMSkQtYSqqVyms1seAOmg7A5/CdDeC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 7:59=E2=80=AFAM Suren Baghdasaryan <surenb@google.c=
om> wrote:
>
> On Wed, Dec 23, 2026 at 3:42=E2=80=AFPM Barry Song <baohua@kernel.org> wr=
ote:
> >
> > On Wed, Dec 23, 2026 at 8:40=E2=80=AFPM Chuanhua Han <hanchuanhua802@gm=
ail.com> wrote:
> > >
> > [...]
> > >
> > > >
> > > > Another detail that seems very fragile in this series is walking th=
e
> > > > VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
> > > > this way anywhere else and I think that conceptually doing this is
> > > > wrong. You explain why it is safe today with regards to exit_mmap()
> > > > path but this sounds like a side-effect of the current implementati=
on
> > > > and could easily break.
> > >
> > > I don't want to keep relying on that ordering in exit_mmap() either.
> > > mm_users was dropped early because of commit d14514c66cb9 ("mm/vmscan=
:
> > > prevent MGLRU reclaim from pinning address space"): a walker preempte=
d
> > > in the middle of an mm shouldn't hold up exit_mmap() of a killed
> > > process, and pinning mm_users for a whole round brings that back. The
> > > current way avoids it by keeping the tree alive through a locked VMA,
> > > but Sashiko already found a data race there: exit_mmap() clears
> > > MT_FLAGS_USE_RCU in mt_clear_in_rcu() before free_pgtables() waits fo=
r
> > > walk->locked_vma, so a later RCU lookup can race on mm->mm_mt.ma_flag=
s.
> > >
> > > Both ways have a cost. I'd rather not go back to pinning mm_users for
> > > the whole round, so if there is another way to keep the tree valid,
> > > that would be better. Otherwise, would pinning it for the round be
> > > acceptable? I'll rework this once we agree.
> >
> > I guess we could do two things here:
> >
> > 1. Pin mm_users for each round rather than the entire mm walk.
> > 2. Check if the mm is going away while scanning PTEs and stop aging
> >    early.
> >
> > We already do something similar in reclaim:
> >
> > https://lore.kernel.org/all/20240710083641.546-1-justinjiang@vivo.com/
> >
> > It checks mm_users and check_stable_address_space() to avoid
> > reclaiming anon folios that are about to be freed.
> >
> > MMF_UNSTABLE is set quite late in __oom_reap_task_mm().
>
> Why do you think it's late? MMF_UNSTABLE is set at the beginning of
> __oom_reap_task_mm(), before walking the VMA tree and zapping VMA
> ranges. So, effectively before the address space is freed. What did I
> miss?
>

I meant late relative to when the process is killed or starts
exiting, not when its address space is freed.

There can be a window between sending SIGKILL and calling
process_mrelease() in the LMKD case. Also, a process exiting
normally or killed by a regular SIGKILL may never go through
__oom_reap_task_mm() at all.

I was thinking that the aging walker could detect these cases and
drop its mm_users reference as early as possible, though latency
may not be as critical here as in the LMKD case.

Also your commit d14514c66cb97 says:

"
This also prevents mm reapers
    (both in-kernel oom-reaper and userspace process_mrelease()) from doing
    their job during MGLRU scan because they check task_will_free_mem() whi=
ch
    will yield negative result due to the elevated mm->mm_users.
"

But is that really the case? We can still return true after the
for_each_process() loop below, can't we?

        if (atomic_read(&mm->mm_users) <=3D 1)
                return true;

        /*
         * Make sure that all tasks which share the mm with the given tasks
         * are dying as well to make sure that a) nobody pins its mm and
         * b) the task is also reapable by the oom reaper.
         */
        rcu_read_lock();
        for_each_process(p) {
                if (!process_shares_mm(p, mm))
                        continue;
                if (same_thread_group(task, p))
                        continue;
                ret =3D __task_will_free_mem(p);
                if (!ret)
                        break;
        }
        rcu_read_unlock();


I disabled the fast path below and found that process_mrelease()
still works after sending SIGKILL:

@@ -881,8 +882,10 @@ static bool task_will_free_mem(struct task_struct *tas=
k)
        if (mm_flags_test(MMF_OOM_SKIP, mm))
                return false;

+#if 0
        if (atomic_read(&mm->mm_users) <=3D 1)
                return true;
+#endif

        /*
         * Make sure that all tasks which share the mm with the given tasks

So if check_stable_address_space(mm) covers most of the cases we
care about in production, I'd be more than happy to go with the
simpler solution.

Thanks,
Barry

