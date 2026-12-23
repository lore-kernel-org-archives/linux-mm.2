Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B9F6606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 23:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P6sNkC+z
Received: by kanga.kvack.org (Postfix)
	id 21F376B00EF; Wed, 23 Dec 2026 18:34:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F6AD6B05B0; Wed, 23 Dec 2026 18:34:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 10D446B05B2; Wed, 23 Dec 2026 18:34:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 99FCB6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 18:34:47 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F2873809CA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 23:34:46 +0000 (UTC)
X-FDA: 85576854972.25.EADBFDA
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	by imf26.hostedemail.com (Postfix) with ESMTP id E6FA1140016
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 23:34:44 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=P6sNkC+z;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf26.hostedemail.com: domain of surenb@google.com designates 209.85.160.179 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798068885;
	b=AtMDeX+khTAF3CHzEHfE4n/l7v9AJr30vbjutQEtSU56PO+PVhQ+azUT33JtelMJuLclTt
	GuiEvR3mlBkjxPweXWtXtRSlGYFTyybDQonHqZwMJqObQKjj5h4KDU+LaTrlxN33t2u4HK
	aydHZuUl7GbDhvURDAjM2lqv7ziDI/M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798068885;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lg0nLXLrkIH+HYx6YuS99Ylx1rW6TLqE7n2EJk6AC7o=;
	b=oE868IbQ6Bxlqq5pdRolWTfffy0cEuRRLKndw1vGs7z6GR9PsGCB5gNDiiX/sfal3Ylj+Q
	osXIZs6sdFkTUGSPI1ZQMx995hlCMe1Zzv26bId8jHFdCR0Ya4RSnxiAtb310084b7GX9p
	ZgRlY/eypLNfzDxPSjmRR6Tgsq87i+4=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=P6sNkC+z;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf26.hostedemail.com: domain of surenb@google.com designates 209.85.160.179 as permitted sender) smtp.mailfrom=surenb@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56076953dc9so868711cf.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:34:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798068884; cv=none;
        d=google.com; s=arc-20260327;
        b=S3nx8ps+W0keqbvkPa1c3/avq1NPtVMpDKf/yvM2USCmC9PYz+0iQQ3FnLl4bBfYiX
         b1HDmShVnTJ9hNcMIqv8l6/KSpcTqz7rh9AWldi0Cnn4ULvB3fvTbtoOgJxWkUtov0w5
         IFBSt4mCIh/2Xsdm13/UteH2NoiDNP0cmqvjsYkFD+G+keneDt1L3GCAtzFNW511yMHt
         D2iwpKJIm+5r/Yg/ZcpbAiljVc94Dk4+AXEn+yEeg1y5INu8IQGp/rH5ysIjji7jFh0W
         MpSQZ5KNd03kP1kX8bcRfcX+rBK8XOO01jaHQYigmx8dPZlMmJCh9cPQKfSx4z4Mxik8
         flqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lg0nLXLrkIH+HYx6YuS99Ylx1rW6TLqE7n2EJk6AC7o=;
        fh=30Tw1MTpZgUY3y9gMyudxOORT8SZ9UU887e0OSY1Xn8=;
        b=V03gOTeyrzShFqasfwX70aZtsJYNI3Q+ueIj/PGjD83pGXsbZZ+/QjaC8BwXwBwogj
         0Efo2QizeRdNZ/1Dshylv/zZWyv+0s6mrOFGqDntu9JuC28x2XNKNQxKaSY7HpSdMgqU
         dmsDA2iQPbwXvu4rkRrUWSBpjEnHQaKGRgBFWYkyhf9UaJAA7QIuc7GhVoscLhtl8F4c
         /IE91xWWNOv5pnCCPAwMT8zYQtiK1cOzXBXZIwA3qyJe7I79b0Ls3elCraDP5c0qSbIb
         wYIuLe0YyUiCxwzmI8Dj7qIuYxEBuIhqntxV3JSrARGu3/eLNTDPhVIM4e5wXjUBK0V2
         V0Rg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798068884; x=1798673684; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lg0nLXLrkIH+HYx6YuS99Ylx1rW6TLqE7n2EJk6AC7o=;
        b=P6sNkC+zwJhMqBqMC9eZHO8TM2RqoZBzreUlUwjS6G5T9bN0yANJ74gLVaBR8XIugG
         E+5ukhJlH3ePciSAIvxWb3duud+4HHN1ewTHiFhXNfFc+qzGi8dbxXnca/FRvdwM9uUu
         XT8cGJ/WdOlsZrNdJ6jCWpFyzZf/Oiyep0xzctsDN5MhXM3Q/LOlBwAZm1k0adDGYDov
         GCWWdPAhyAZlluSBk2jNT7fMircSJOK2FmKJ7tKgslABNGSa6ZpLnP+hwIO/myPE1PLw
         NpBAcDIiocp+kGALDFQaPgIlxrWPM6ke9sfinSAWBtgba+F8UzSdquGOu/KOkqTr1O79
         3jzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798068884; x=1798673684;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lg0nLXLrkIH+HYx6YuS99Ylx1rW6TLqE7n2EJk6AC7o=;
        b=nkf5vx3rzF/BeCTjmRfVCmtZGBFusPd87/jfv5lH4cVygZLUAy5fnQYbA2OKHnsPQR
         Smg1w0YYY5e1QYMasD/rnHiiTvwHmgP5ExWUiqorFsvRK+U5fNBPw5eu72vUZkMKg2xX
         Csw1bIH44DDKAAzi4EpOTQwrGzVwbLIK1yf8YsGSJiNDdNEn3h9jhwvrbFRYjzkfCYMc
         OTtTFREi356H6HO9n49ZHBzFsal3lF9AS2TBvCRShYof8XGp/dEUZm+VwvnM2YkkJ7C2
         5qMO6vzXJGrW5I0o3mG8nEWrCXnYSoH+2NB7qv58ZAnDg/t/QW4o7DnbNlheWiPPk8se
         EO5Q==
X-Forwarded-Encrypted: i=1; AL+hErEGs94nNDQsOXL/3qliuqvr4J8KmFXFLK97EE2jI0odslgRRQF59ExhOd2IHfdC/dkjs+U5kG9alw==@kvack.org
X-Gm-Message-State: AB4q+uEHn8VCbbKNP6MaoCezrWo/DVC0hkGymMWbQYZ74+sdSjt+C9HP
	RZr4QtC9J0CDSLsxwQePsISLaJ8g5uwUHMU4Trot1U4OL4e71p1NyBWWfE58nkbOZ1iWPToAULj
	/+H9qZgVn19TI1BoD0LQDhiwSPrkJd8G/QdnoCZZv
X-Gm-Gg: AZFdTZfpcsEsAfvnTqlKczOW/F4090bLhU7kGtff+fqxMdIjCCXOC97Sj6vHvXqSoTt
	3Pt70nB19Zr47h0YaxBq8+gCs3jrev25P5tzif0eN6E/CvwovXjuo0hDq08yPqx5xSwxGTO8O0u
	vVBUiaMWsQo3Zb7w3x1wLMNJurF3ANLQRH9eccD0RC6nldLRiFimqPpI81RZP9ckF75LF6rjNn4
	dS3+Tr3pKs7c8kHMX7m4GsytXZt+m5tB2RCxaTgEbOLu8WB5PjBpP+al53dpt4nevq1OVW+AHHC
	4UMpH8At5JMVhM1+L+be6aDuBkE3xeusatN5s71dODNpvOOoI98OvHx52jA5Dy75zmVdbiZ+3D6
	IfSmhqG0Ni4zQtmgB0iVgZPVRqGV9rzEN2TttuBAARi29sDZ8nGmsHzOXSA/0MW/0qu/qLxtH0G
	i0m36cMIbdg+PHB8Wm8upeWeoiqu0gh1a2jhjLl48BtX5o9nIN
X-Received: by 2002:a05:622a:8ca:b0:55e:acdd:e93e with SMTP id
 d75a77b69052e-5608d71bcadmr29071121cf.8.1798068883315; Wed, 23 Dec 2026
 15:34:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org> <ayPzHjoPXMe8kEgT@KASONG-MC4>
 <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com> <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com>
In-Reply-To: <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 23 Dec 2026 15:34:31 -0800
X-Gm-Features: Aa3M54quxBJovtjRzbxCWU_U7lVdH1QRtvKply18zUw-RdNDDZrr9j3G-VNvmQ4
Message-ID: <CAJuCfpFcYBU_AZouxZEbd=E6V2_sCUBK-po0ztfFbi=gyETUuQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Chuanhua Han <hanchuanhua802@gmail.com>
Cc: Kairui Song <ryncsn@gmail.com>, "David Hildenbrand (Arm)" <david@kernel.org>, Barry Song <baohua@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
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
X-Rspamd-Queue-Id: E6FA1140016
X-Rspamd-Server: rspam03
X-Stat-Signature: quyhcrjoxnrekruuwb9sbozeq1ycdqrg
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798068884-142224
X-HE-Meta: U2FsdGVkX1+T7cthWr1ulYSIEtguALmKBg1Ir+HqZSxXmPVY04UNacojtl3pYLMBjmNHyKqX4FOFLPL3ppDTpB0qrT08Ks4Hkt49OujDNGnQdMTHlX4cBFHWyKsLZxVp3EDnGVuDBnDGPVMe8jXnM2VzMmOAYznJAn2wfzpCRNy0/bOHg/q9RKO7Eztb1xNS+zskwaurR49o+ADhza3oSMahf8KP8GBU+mvEg8I55Iknj9Hs3iZD8tTg6YI2tYEnl9TThOt3EFsjjK/OrHkUbnvixrExfPXMBKoSNB8tVETfAcSj/5ncQ5Kttb3pB47FHMs079TTxiusmQvNDdP3pEOlYsDU4Ni48cVA0kMiH+wxMNTcUUVpKIB0gWnPRns4R7/YXFAMU+y2dUlLVIYbAhfJRBbSGIC/gd9Z9GXcCLFB8D2EX/+yNbUFXg7v2ltDLXy7dCAJJl1NXyQOgsc7myHC4lEhC59Bn4SoHpIebcspNr0TNIRJ4K+MmJFQlWoBAGDP5T1mI8CywxVz5d4jmlP2m9sPt16A4wY2r4GK6xaHAT0ok7TL0BsCfjGiYHNcUJ7eZ25kVgpzGmXfpqJHW/kiu4XvP+ogqnAtyfYsa+gDquTa48gJ2i6wPKKL+70xYih5dBamfXr8f/W1TlDD5VNmrgPhvNUujoO0XmVAK3v8IHiw5ST6tBjuPx9GgpFlTX1mEqw2AO7TSYt7DH4q0nVTIi/nM2hz+RdrqdD6aZEHPdYI+VSUeR9PZ3e/gG6k5In5piIHvTInxrWtqG+rgIyF4TRdgloCxv44PM30aAzr28APxtttGOPXNT0LAjIE9ikM7bAso+d8XY7/qu0D64av8+1L5NfmOItcjSfD7SkuLi2+M8T6hFB79JN8qc/11GNwFzZqz27nXkADZ1CopYPKuwLZakzWXlCCKWW9lFId8Mj0gpuFqCryf28bzRdv3bcxba19zelmeQ9m57V
 Z7wdrx+x
 UEnJGwE8KPpgkhZkdT178sYBW47TyN7UTR5N47wx5LV7vm3vUCMApuxK1l8L0ui3khcBxnUSWTJWWYTyufhLFJrcXmEUYnUuszU1mVUE6h9YBv75MgbCMJn6jU0o2flDNrhjYnnWjRRSSby0oCCjBh/OGJBza5jMHjCKYzPFMXHpVvT5clfJuqxPcX6mDnacMl+NhT6HkVzTFyjYesWJMDxfdZjk9Z6ZgegYLYBLDLz+9qkgZRHEwc5ksRG13yzIH24Sy1rJ3Pg5rOHIIG9ANvQZ+D7y6quLkbE4EdAe0SlCvFfkifdXrkND63psNoJ1up8xgMXdgIUHt8+wvYUmD6beo1v2GTrBxerYgdyBLlspQHpN5rTge+wlU+nGwoJG4LlZBepNu3+byGh0HVuDzj/2yGAP9BDWvUPWA0cEiGSZgNTwRwyA2fdI29s1Neg4qatEa83ZRypLUEB4thNT/FiznIGrpx+UsI6F+nEjGprrP6Ei3JcE43uH39KCISFF1LxTy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 4:40=E2=80=AFAM Chuanhua Han <hanchuanhua802@gmail.=
com> wrote:
>
> On Wed, Dec 23, 2026 at 2:03=E2=80=AFAM Suren Baghdasaryan <surenb@google=
.com> wrote:
> > Sorry for the delay. I went over the patchset and I'm also not happy
> > with the amount of custom code used to walk the VMAs under VMA locks.
> > We do such walks in other places with the difference that they fall
> > back to mmap_lock while in here we just trylock. Have you tried making
> > the fallback versus trylock behavior an attribute of the walk and
> > reusing the same mechanism?
>
> I agree there's too much custom VMA lookup in vmscan.c. I haven't tried
> making the fallback-vs-trylock behavior an attribute of the walk, but
> I'm fine with trying to reuse the existing mechanism instead of MGLRU
> having its own lookup. Aging has a few requirements of its own, though:
> it never falls back to mmap_lock, it skips VMAs it can't lock, it locks
> the next VMA before dropping the current one when moving within a page
> table, and it needs mm_users pinned while it walks (that's the part you
> commented on below). I can see which of these fit in the shared walk and
> which should stay in MGLRU. If you have a preferred API shape, I'm happy
> to work with it.

Yeah, I know it's not straight-forward. Maybe this VMA tree walking
API can have callbacks for cases when the VMA lock is acquired and
contended to do custom things like unlocking the previous VMA on
success or skipping on contention. My preference (obviously) would be
one configurable API that can be reused in MGLRU reclaim, in
procfs/maps|smaps|smaps_rollup and BPF VMA tree walks and anywhere
else we want to do such walks.

>
> >
> > Another detail that seems very fragile in this series is walking the
> > VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
> > this way anywhere else and I think that conceptually doing this is
> > wrong. You explain why it is safe today with regards to exit_mmap()
> > path but this sounds like a side-effect of the current implementation
> > and could easily break.
>
> I don't want to keep relying on that ordering in exit_mmap() either.
> mm_users was dropped early because of commit d14514c66cb9 ("mm/vmscan:
> prevent MGLRU reclaim from pinning address space"): a walker preempted
> in the middle of an mm shouldn't hold up exit_mmap() of a killed
> process, and pinning mm_users for a whole round brings that back. The
> current way avoids it by keeping the tree alive through a locked VMA,
> but Sashiko already found a data race there: exit_mmap() clears
> MT_FLAGS_USE_RCU in mt_clear_in_rcu() before free_pgtables() waits for
> walk->locked_vma, so a later RCU lookup can race on mm->mm_mt.ma_flags.
>
> Both ways have a cost. I'd rather not go back to pinning mm_users for
> the whole round, so if there is another way to keep the tree valid,
> that would be better. Otherwise, would pinning it for the round be
> acceptable? I'll rework this once we agree.

Hmm. Before your change we are holding mmap_read_lock while walking
the tree and that is the syncronization mechanism with exit_mmap().
When you remove it, new races emerge that we must contend with. I
understand the reasons you want to drop both mm_users and mmap_lock
but then you need to provide a clear and explicit synchronization with
exit_mmap().

>
> >
> > While looking at the series I also realized that trylock_next_vma()
> > should have an end parameter so that we don't lock a VMA past our
> > search range and then realize that we overshot only after the fact.
> > I'll incorporate that in the next version.
>
> Yes, that would help.

I'll try to post a new revision tonight or tomorrow. Sorry for the
delay, it's crunch time here before holidays :/

>
> --
> Thanks,
> Chuanhua

