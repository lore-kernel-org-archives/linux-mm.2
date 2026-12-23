Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 622AC606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 23:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NoO6czhQ
Received: by kanga.kvack.org (Postfix)
	id 674BE6B00EF; Wed, 23 Dec 2026 18:59:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 624BF6B05B0; Wed, 23 Dec 2026 18:59:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 514706B05B2; Wed, 23 Dec 2026 18:59:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1AC386B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 18:59:35 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4BA3DA09DA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 23:59:35 +0000 (UTC)
X-FDA: 85576917510.20.F9148E9
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	by imf29.hostedemail.com (Postfix) with ESMTP id 549FE120005
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 23:59:33 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NoO6czhQ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf29.hostedemail.com: domain of surenb@google.com designates 209.85.160.179 as permitted sender) smtp.mailfrom=surenb@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798070373;
	b=Dlm9v/KiEW6TwQqkKKs5owcjKkE0FYTDz91XiHwxW/W1+jIue0L5eukd3lKwseKJJKBstb
	FyZ1LR0QqUd9xRCTj9B2XbvB6nWGPBYeQ1UagazQDiCXWgfuCN81uj9dhSiGSeur5npSeg
	/NvYlZEAmo1tk25JJqxW7ljzY0T6z80=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798070373;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=23YhkdUrl40c82BnRCdilJieIWxwMDIU8VATN8ugRSo=;
	b=wYb2fKoNaFMFYQAo380dXgjUdTXs+RryFAGlogEo0uxZFM1gDWzIcQG0ZNy2Muzqu5V0vh
	OpEmI9iRsYzOfunloIxzQFavmrkmk+F5nBl2KBUrwOmQxIaWRZIFpM1o9vOm7gtRZBrr5B
	wFZSVwaNDh0QvcGlBYZCtugusp/XDwY=
ARC-Authentication-Results: i=2;
	imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NoO6czhQ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf29.hostedemail.com: domain of surenb@google.com designates 209.85.160.179 as permitted sender) smtp.mailfrom=surenb@google.com
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56076953dc9so872141cf.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:59:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798070372; cv=none;
        d=google.com; s=arc-20260327;
        b=SWkWEuhFJH11IjD/vzAurXwYAu/su61nroi/GyjzKoIAdIsaDiy+rI2hJLdrKcrRnA
         kypcidNfOWU1VqMXe7aKaBV6iXLvl2XbYzbT0gE34JeSoM+OzmLhwATSrmaW65lC9n11
         D0gyIPf1uL8rlb1CVPSCFA4Ma52wP1RGmVXBUYubGKeJOfE+34UGE7+jR4eNSp4f/HR7
         5BTL/19QqVEzpA4d3EIFYCzEAunFbmMi4Oc5CT1WyP6bvhS3LpOnbQuwhIKA9S22nxa/
         jNr6IKrweNrMsG2ZkoCBnYvjPoAzlyCJE/+Ic5SnD7+Ck/0CcdclgYpAZScq0FxkDV+/
         AqcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=23YhkdUrl40c82BnRCdilJieIWxwMDIU8VATN8ugRSo=;
        fh=kfxWy5H+b0oL2yqqhyL0NQXuxN7oSHLDhm4JeUfQNIA=;
        b=kcfTfUOQdNPnHcSAk1C0nP1J2l5K0iDGmL/ve80OFKoVbPmje5OUaSPFtmNkxI1SBv
         L/kKtPH8Ls+y8l0QiuWLMCEaIf71ImZ1PcnpDbwCqChNtNkSCuD2Emx6uPXCZ76QgPIO
         MHDXW6i86EAsbYjkUHdP7XaOX2Wp+HIr55xWDFd5uL+oAdl/7eUrYwA5berhEtyh/Pyr
         Mc6FMoShWoS8FeKmgubI3PgCL0XUWwBNIBMrv0ncFij5BkK3I/Oxm8HnG31btlV4hILx
         Cm2uWqpeobL47h6fwVnbEVQlh0Hu3ZHFINL/tITW0blxeQLBavBkxxfG8mNiLcLvze+q
         h7bQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798070372; x=1798675172; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=23YhkdUrl40c82BnRCdilJieIWxwMDIU8VATN8ugRSo=;
        b=NoO6czhQCbnA3Vg0PoFl/tdLs0XLDB4IC5KeU8yPXLlRjUT127zoQL6c9b5tPE16ya
         e2mwSka15122dOxAXLZtuI9pZcboiEm5sHb3WnQuXg9X0nKvIO19XQeTo+dzWSLq0l0z
         HxxdgZM+bQJ/SyqAObZ5p2vGPSuZ09JrQeO7VZAU8RgocbBDvfTF6AF5R04TwvdOs7mM
         FPw8/E3N6yVRxfsNtRbMVwVDxPjIIWTmfNarom0QxOM93RoeNBKPaSyvGZs7YLT2V4TR
         nVGMrEmCf4ugjqiaFXNsDtbByvjVc8X8CKYBvRRdKvZhl4F2Ihoulc1WpX6mM7rm4Rls
         RiEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798070372; x=1798675172;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=23YhkdUrl40c82BnRCdilJieIWxwMDIU8VATN8ugRSo=;
        b=Kr/eMfPIcvyrZ1UVD2lp6IkB65LWULb+pf5jpojfSY4DVYhegRgg4kZRxWdilRqIBe
         PbxTSl20GGYiFY/B9jebLWdO/N+w1ShyK1d4IsYMPCiv6/PCPqSINd1bg8bLk/2KkPcJ
         lRnjSZhxntNcWRAjBM5wb/SyqdOWoAJ5ODa4rHfUnnr16A2uQgdOmNQzcXYnEPgtXYuP
         noiwCu+OoAB870D7tA2Vwhm9b5pL9jhjaz4bj6BbU381JWy0Jvk0ad/ErUOsNTxjYJEo
         BliGXz8OKuE85wHNstpslkE6B3fWDiBPZJfilSxjnWnjPB5THDJjDiXsuu/psm+ZfgEc
         0LwQ==
X-Forwarded-Encrypted: i=1; AL+hErF76FR4ELsZXxYCW8t+taqApME1cfazF41cSTmTnlx73lScGwZXo3LVEdOvazamokjPt1p/iiwr3g==@kvack.org
X-Gm-Message-State: AB4q+uGYiNyE8CT54yDYNNRQ2XkzAj4F1gLCbRGN2HO9cs6BJse+pwby
	ve4QABjb3A52RodsToyPt828mAou53Cnp59DIeHKtDzcUEJ+qnywptIQwSnzubrQH7jG/GYYQJA
	qUNDqwIYOxOOnkWcOTKOM0m6bCF038w+rIbSbAUc8
X-Gm-Gg: AZFdTZfnLxMtBvToH9ZQWArw0CzThvqJzaZVswZUHd4P+Rui79xoEczxfSJFDSCQ6Y+
	pAvoF6W9n2d1mycgfJMTS17H8tq7uMTrSKjyqIpl0+sLBCOQommusuQmQifKASAMCwqmoRx/+Jr
	gnJna820RFLPkE0/xGcfyR0kkGzN7Az6SL87SurnspXtfBP+lmTn9R8IvLg/lkgNcdmsd9O889R
	76dM2Oq/w0gGoDhJ+UZyST/xu6C8AuqiKbxfKaiXHu5R8XKb6AcxbUzfxqdzD+vmr8Proh9OUn+
	6zOa0UMhQXNTpGJErQdpq0pmAuXEEspfyOA2Pa7wiF5Mn2E+QunIthDCRZtnZT9yukEz88B1EPM
	4+t56KgFkJPbL2hLIBrcJ+4HXj1UHm4pyVIwkeiWmdiuOGD4uZdTo/jyYmD7adSuonRnRnI5US0
	LTKUHc/z4TcuHvrFrRFJf67D6Zo/+JRoeZAPSa+Eo0IXHfmti1qC8f5S5fc6fqSxiwbExVRA==
X-Received: by 2002:a05:622a:90f:b0:560:81cc:bd97 with SMTP id
 d75a77b69052e-5608d6101famr30005071cf.3.1798070371660; Wed, 23 Dec 2026
 15:59:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org> <ayPzHjoPXMe8kEgT@KASONG-MC4>
 <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com>
 <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com> <CAGsJ_4z41WvGm-pjAKqeK4YLmycsuh=qaHpi8vBdAQX5r28FSg@mail.gmail.com>
In-Reply-To: <CAGsJ_4z41WvGm-pjAKqeK4YLmycsuh=qaHpi8vBdAQX5r28FSg@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 23 Dec 2026 15:59:19 -0800
X-Gm-Features: Aa3M54oGPfm8uQCokBIZPB0BKTwzdjsLfEbf9Mn0fDW8UnmIfdBZ7z4Am0GUzqU
Message-ID: <CAJuCfpHiLkNK6-SpmK4d8REef9Txj+1apzGGXcF2ONu-Q9VMSg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Barry Song <baohua@kernel.org>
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
X-Rspamd-Queue-Id: 549FE120005
X-Stat-Signature: xfygc7r6amy6dfwppega7nxxiu9jsz36
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798070373-110360
X-HE-Meta: U2FsdGVkX18iBrGYDiq0gXHgIfPqTv5B1rDlZEwzocRhuV4TPL/ADlxKG0Ad82H56WiYXtYax2ZD01QYTUt0TEf14uIGa5fezoitJbaXPqZ7OLzsABKaPXPKgKCRNcxCSyVCBX89a2f/MPl+32kuc81yIyopzOFee5x0DH3ytCPyrk7jdlakDWpKN1zJvNrjSxpa48+aIofrjMVHIeZoOJkSNGrkqBlyYM27aOH1prr3IDFtZEg07ld6rgiu9enIDNW2WO57rAgTf8ledb4d9gjYKFD5u8Nz+xyNwDUQDMGOntc1hfxq2ut/WRfA5vrgqM2XQJXNG5QZ3AXmwNfGRKnZ0k3b+Pql8Q2iS9qXKFrg8pwWXnY69tcGOTW5Avyku4KWsYznJ47feud6G7HjoPHURdqy8WPLmyH7B6TX0sn72UJI+YvR1pF/oEHUpJJ/bNF75PMyw6TqHH7poidvkPExY4PeqLlplp7H2uukh8j3+fCng4H2+NAT7z/TpD0+rq87/I56cc8pHtabxldLR2/7n1vppmKID0SUbTU4pAi7pL+zlTKlLl5dBtJ8/U64oSv+3Koif0eQ2sof6XPNE/phZ2mDgA1IruFYZQRlupYfQcw2JMSLM9pItz0ZEKMHl0LfTdqcXSndvIz3gHmKQdKJEbtFwuzpjLuXNqe3vLJJxv8P6gT4QvaHGg9Q36JhMWjMIP7dr0vxVFfj/CJ4Sy9bGZ2jzeDvh1fu66yuAhZ4WzvNd2Kn8hf0GgKat1/dV+oak2k6dlobcfaaACEAGHZuWzzZ8q0PitOL1TBl+ld0/alZfSWn1itWLHmlevvryRlATKqtmDQ1Wmfy8/FWJNZAzDUA6eknwp/BhHfBUuQo3olM02RFTWk+ZG5L3kKFUvX8/JPfPTpmSZTr1rOylLrP9iU1niGoE7cCn+vRt/DajIo1fASFfBPn9s/kgFTYWegba00fMgTguW2UvJH
 7rgnbgtc
 WyXkZrP7WdLEd5CFYxeYqIRk1cghVcFU7rA5mx8cpbhr0OGsWdV/ObBklW9P6vF9KbjQfYDK51e3kqpZMGLE1L2Ml2l7XepjHghZyoDXSVbhFd/5LKxwAdVi3YsASSWS6cxbaTnB7wiyIWP8vFRrLYgJmJ6KaI+INwj/foYio1UYp6tbPHEm5PmBcI4R4KyxuyYuy8bHkMRhcgSiqkpcOzl7rPjk+TPMyxyF0QPt7XseOFdb+NqcMABfBLdEM/ULagTOhxqCP1rKcawGm0tEixM4RPLjTspfmy3ec7TIHOAJGWVIdMg9PiSejN3ivf9culfKGTvyOjOJS04JaDY2KN5d9XhikA9ECCRzqmdC/2U8cMxBaexuJZIPvNJL/MNHyfxjOMfL3RCrmjKMMBvUPZUFeG7GTEgNMxYOAnGZxd0OFyhAAwJmi/DrcijBp62VU1coW2WaqxM/f7ok8l+8qYJ4yo3dH0IwQPwROIqqgLPN95QoRZsfVMP3X1MJLdjXN3rjh9so3BvFEEd8bss+W9X/pmg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 3:42=E2=80=AFPM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Wed, Dec 23, 2026 at 8:40=E2=80=AFPM Chuanhua Han <hanchuanhua802@gmai=
l.com> wrote:
> >
> [...]
> >
> > >
> > > Another detail that seems very fragile in this series is walking the
> > > VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
> > > this way anywhere else and I think that conceptually doing this is
> > > wrong. You explain why it is safe today with regards to exit_mmap()
> > > path but this sounds like a side-effect of the current implementation
> > > and could easily break.
> >
> > I don't want to keep relying on that ordering in exit_mmap() either.
> > mm_users was dropped early because of commit d14514c66cb9 ("mm/vmscan:
> > prevent MGLRU reclaim from pinning address space"): a walker preempted
> > in the middle of an mm shouldn't hold up exit_mmap() of a killed
> > process, and pinning mm_users for a whole round brings that back. The
> > current way avoids it by keeping the tree alive through a locked VMA,
> > but Sashiko already found a data race there: exit_mmap() clears
> > MT_FLAGS_USE_RCU in mt_clear_in_rcu() before free_pgtables() waits for
> > walk->locked_vma, so a later RCU lookup can race on mm->mm_mt.ma_flags.
> >
> > Both ways have a cost. I'd rather not go back to pinning mm_users for
> > the whole round, so if there is another way to keep the tree valid,
> > that would be better. Otherwise, would pinning it for the round be
> > acceptable? I'll rework this once we agree.
>
> I guess we could do two things here:
>
> 1. Pin mm_users for each round rather than the entire mm walk.
> 2. Check if the mm is going away while scanning PTEs and stop aging
>    early.
>
> We already do something similar in reclaim:
>
> https://lore.kernel.org/all/20240710083641.546-1-justinjiang@vivo.com/
>
> It checks mm_users and check_stable_address_space() to avoid
> reclaiming anon folios that are about to be freed.
>
> MMF_UNSTABLE is set quite late in __oom_reap_task_mm().

Why do you think it's late? MMF_UNSTABLE is set at the beginning of
__oom_reap_task_mm(), before walking the VMA tree and zapping VMA
ranges. So, effectively before the address space is freed. What did I
miss?

> Since false positives are fine for aging, can we check
> SIGNAL_GROUP_EXIT instead, like we do in __task_will_free_mem()?
>
> Something like this, with RCU held and mm_users pinned:
>
> static bool mm_likely_exiting(struct mm_struct *mm)
> {
> #ifdef CONFIG_MEMCG
>     struct task_struct *task =3D rcu_dereference(mm->owner);
>
>     if (!task || (READ_ONCE(task->signal->flags) & SIGNAL_GROUP_EXIT))
>         return true;
> #endif
>     return atomic_read(&mm->mm_users) =3D=3D 1;
> }
>
> Thanks,
> Barry

