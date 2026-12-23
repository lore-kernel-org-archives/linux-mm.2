Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C687606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 12:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xz8ZyzuJ
Received: by kanga.kvack.org (Postfix)
	id 2514B6B00EF; Wed, 23 Dec 2026 07:40:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1DB896B05B0; Wed, 23 Dec 2026 07:40:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 07BF16B05B2; Wed, 23 Dec 2026 07:40:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C97886B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:40:47 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4C99B41A13
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:40:47 +0000 (UTC)
X-FDA: 85575206934.08.DE50A0F
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	by imf04.hostedemail.com (Postfix) with ESMTP id 39E2B40007
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:40:45 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Xz8ZyzuJ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.51 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798029645;
	b=5hlx2yM2aNm2KNOG29KjGXm5SePaDlPBau0QVI/VkLo79/r1iqvJRntUn0rbRTWBnFnz96
	1dQS2I56ltlzuFBVsFX+oyRhmMZQ7BtHpL1ALmxg2iphTaGa0WwK5efwVA0e6c4fXl83Ld
	+Y4M/Vwtbk1g+JuEFjMdbGC4t48oYE0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798029645;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VKgxruYOnp9/Ikvy6M24YqMH9EYcjxoP5xX8ZguG700=;
	b=1rHDxsHa70qBvH5AqFgu7xZCULzOF4kcLjopMTXIMMVKi8yIRDycQQqzqrBpkjwiuImJ9P
	ZK8CQSk99bKaHllAPNcZ0sY5Pnj9V5vFvdt8KTGtV2P4wLmQV0l6YDNzT4lwNhjLCAhDzm
	uGcfkyugsnjG9O8EHVvr1jlJbinIz9M=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Xz8ZyzuJ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.167.51 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c53f6d81a6so135694e87.3
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 04:40:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798029643; cv=none;
        d=google.com; s=arc-20260327;
        b=sXsEKkV25rH2NFyFaxKQ9lVXhglatQ7EGlyIXQelsDrLzLNCk9Tq3tSe9hpxsBvp1g
         1pCqR6T7ynRk5WDfmmoEBVQw0X0XXPEKZaQ/Yr6f2+KmxwKgijXFmexOJGUpwgHg4wL3
         gdcdYAaWn2AHyuPQ2adtz0VJ+qqBXbDkuLOgXlwtZ+rA+d2/NFZjlVedSN/1JuXDzk6X
         bzOwTu1Oy0LfHASlEvKxT745UhExPkcOOxU9LgCFMdOj9DUj0B1F404joTQsLBDCvBcp
         GE73LzRn2ajDKJdfyUizRpNwzzGiPaz2VryZ9BCoc0BRAxRHvbLqxCcTytxa/Fs/b+oL
         FWOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VKgxruYOnp9/Ikvy6M24YqMH9EYcjxoP5xX8ZguG700=;
        fh=E8tba4MzHh83JA9TjUHdHtbqIbr8KY0/rumn9rNfdCU=;
        b=NzDb9JxqR39Ayx6RShtBVZBMkK2AABl3+EOVBuipbm5aR0DlyFuqUevy+4oZAaNfts
         3YeWwY8HU1qBqqNMVvULuEWlhXA/nHTu9BvDmWFMOg5MOi4uCC1CV8iRvz0hsid9jdnZ
         eRnaVdVCfj20LGhHw8GxRAapZVlh1Oun3E68s1PJ6YP6GnqW1MypDYdu/EUdPZNqhMht
         FkseLl1T+le26Y9MJXeMrtYBwlyPCVxmLp3Qj1Zhofo1x21qqYwbLM74rYOp3cNzWUjt
         sq6TyPn66wOsj6EEiUZaU9DPTrXFIqSN36SUhSKA0HaFkbmlgLAtCjhztjjwZ5gcT4E2
         TQEA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798029643; x=1798634443; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VKgxruYOnp9/Ikvy6M24YqMH9EYcjxoP5xX8ZguG700=;
        b=Xz8ZyzuJAoSYH09/o3tbXhRY3WdQnZW34OCFj/+NYx+wTzjiD5D8WG4pgMev18vj2F
         FdFtGg/hN3uI+xKtNnd1ul3voZSfY9NqcBkER0rjKc/cbMx5XoRfruf8D7FBZIzWQyrV
         M09rr6dN8Jbgkjuwr3apQF5RRhYsgo0eerfT1caAtYAT1QpquVNxZ5qbqbkBVdCrNlrK
         y3Owc8aDy2zXbnUcD8sW5aYr6bIEC/NB7UQ9h0P0m1UoG+6ouYv3dJkFrVOIDpChM4Gq
         rEwmbdLdp9SXsSdA5gaxUvVRVaYKVIlPcLRdbezuWHhV8VBnmRU28HizZQwHCkIvrpmh
         wdVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029643; x=1798634443;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VKgxruYOnp9/Ikvy6M24YqMH9EYcjxoP5xX8ZguG700=;
        b=KCe02dCLc+dX+7FVwhXXFq1QbZqdXGbRg/stanyD6K1QfU0o3us3k381QYOtCJLB5o
         3DIG53/I6UzmEWArjhEvMq/iOvkBIMaWaA/m8Hh0YEYJ+vp+cHnAi1m9ei8rYsHA9ZBX
         pRoNQ8veGZK950Zx0iY5ItzvoW32rf4xIEU1XOQD3TQebBM1RZ2KVHpt4YvHFtOwq4P/
         tI+mvQuSs1PzO+EOqD82wtQK3s6jKoFdcS9UYs2lTdc4CT0CGYTHbS4YMnvK977RFjxK
         Qe+rfPHiy5i/WCdGdD5QdyUYq27PbMf5oOLv5rkTo/SkZLuL2f4mPxTz5Uuzo9afYVJz
         AvZg==
X-Forwarded-Encrypted: i=1; AL+hErH0o+JcwCsoKP+gN6VRbgpa1rAuOwMWMQ+iezI9dws58L25XSLhGQ8qsBImZQoYUIFXzHsGPxSJ3A==@kvack.org
X-Gm-Message-State: AB4q+uHjZKoTv3VfPM7F/N7H5jFSnptyPz2AImDazKPAH76yDD+R32Rt
	bsMLvybiubCy06jLIQ9wFB0S8vFaoiQJnIqUIT4fJ3Tm/ShaVHpCHknJI/umNoCSGAqChkWoEkl
	oIFqgKoFghN7w6/fvYNO4UUyIdlVC1Qo=
X-Gm-Gg: AZFdTZenuKGxfzQHe7qJ3GUsTpfIQ6sesOykfz1RbU76hxvN5edMqbfnWBrS1J7Crud
	G3ZijF4zxlUn6nQzoIvDHsBsODgKYGmJEWK5xv05FuCxmr1WNVuwKIRJ8m/V9qGC7L3QDrGdd6Y
	sc6Sw4th/zDu2JHyw3fVfrPuMfXu/WvHR571pnQf4udY+NPg7i2HWKYMGQNkf52XvJDRoQLssCo
	oqFfLAYk+uYhvlKrVug60mZRxJq21l2TSLY7T1hWnxqvItaLsnYYQp1Sk5kNkdNcjan8oroyH47
	Ih3+SbzeASL94+DgAHlO+jgv713tKxbSb9MWoyDO+3MtTCbs3hC6d43yDKsMS83ZNoPtkvWk48K
	Kj5Dle0HM2773T7umqaS7RnD1esNkhvb2qzI8/tASEQmy9bPcGOz5XuV+NZ6dLwxmaKFZ7SS93T
	BKxt3A
X-Received: by 2002:a05:6512:3d94:b0:5c3:9d9a:1b64 with SMTP id
 2adb3069b0e04-5c5a3d2b0b9mr1577661e87.5.1798029643039; Wed, 23 Dec 2026
 04:40:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org> <ayPzHjoPXMe8kEgT@KASONG-MC4>
 <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com>
In-Reply-To: <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com>
From: Chuanhua Han <hanchuanhua802@gmail.com>
Date: Wed, 23 Dec 2026 20:40:31 +0800
X-Gm-Features: Aa3M54pImJa-RbY01eXC2EQS07q0a2bFbnBL3vr8FwrDTkqOdz7OXW7oIqSkMV4
Message-ID: <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Suren Baghdasaryan <surenb@google.com>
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
X-Stat-Signature: cqepz1hei3qau1jnyspahx1sz1dgf18y
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 39E2B40007
X-Rspamd-Server: rspam07
X-HE-Tag: 1798029645-573813
X-HE-Meta: U2FsdGVkX1/YY8XEAc1GA/6Y9hg0cWE5w5VKHc1vYdEAPyrz9KRshVamOrX2zkx0Ydevzuy7e55IvS89iJHw6k1+bccWeTIBq8KP1MprjXq6Qlb4upZ7Ui/i+dTojNQX2avTaTQzmOVgVEXRCq1KcHFsb0RDXYsCaqRLZE4kU8q6LqGAaeVtUf5NPbIz3nAywTjIzg56dQwXXWrJ8vpFl76CnsmLoh8GK8hDhaxdnxQ/L3R1UCk0N+7inaeIRl4NRZNqRJ41mhjf58AYx1akIewqEEETQLjIjyUBaszOcsFIbvZz/VGPHfHgd7oJ9UHEF183showa3ONDQ8qRMfMUGQzIO+2mQUwZQ/bCMOmw579UYACO+TlV6yeBxq+tX3FhgyJxEfpHmtcOHQrWzWzxZUdjoWmEqDZKN9i2qqu7ZElJZ38GOcpy3znnFEQv7kTK9tmubhK3r9sW3ACd2CdfEeGqr8ZkmScB4A+HhbyhBRTsfDN07P/oK3Im27hXFY7XrB8K3IzvJk4acQMfo3TVyzZ4SVdRQ25vD+klVZs20fIEgsEcR5pXbp44LT959Um5Ca/0yuzzCYx3Jjn7OooDaIQH/rFTqTevdgwJy/bbruWabS5nEeRvVJRo9N6lVqz0VGxcWQ5XG6i5GTCyETaCj9ZrKlTw+AbqT0yijfUPHAP+dOhrZVkr/+rOIvPUQdCX4H/2A4bXPgbgVCq/ioibuyGQxgKPnWM6AF/v2qK0klJlFvbqF+erwIXgpK+4EpO2l4YXMMCSlpTR3GciZIMPvqNdKHTLWdw9hRlqfRutRDfJ9FseITgVH3KUsx4Psl44Ie/6mc+3REM2zceoXDuMNTg5S56bHguKge21yXAXIfFp2TojDyoAfr4kfk/x6TEvq+7e7mBJDTuE+RWGuDz7WSnqSeSsbqejmeXspCIiCf5A8jGYNrZb+PKKS15LCEqGWwMdWhSY+BoG0V1QNc
 X1udu0Ev
 dw2iVyrXDcjiJXBXhSqGNsrcaegcKHXXJDsPzpP0a2R+m2m98e2nadV4x/iBpnGf9sFN7JAbfBVxgdWUsb1/nm8x+m1v3vMq1XzqPjHzAg8Z5k/jXwWZbJMyGnrGzjKY6v8YyJ5Wd40ZKRb4kTkSWR2av6EksVcm9IDAwi0RwtFYAve9CBGFYKszPGj6f+ZqCSu0mfpB6ZN/pICMveYJ005KabBrvPT4EHUQf0+3j4CNDknyRitmcFLYNHAqpgaouNNpDVeDV/rfy/XlbTkl77mQoVfkDg8eGcDNTKRYjTFozKvAC5uNMHv8O293fkpXBSjO1iAkX76kkc1n3pcWXs2i/7tlNVriD/C8cpEmI14FS8PCCjtZXKKM5et5+HIvMIMt8Amac9IVto+WKHi9nRqQ9QH5IBDNb79mfs9Mj2WsFEvup3ZnzIYDYmMIZhMv2FgVc8OherT1hrzkT8KVW62Os9aVTmzrgLQ2UtgxV32h2o6UR20RPeyj+jP12h3IwUJxYdscBCjC/WCNjliAHtxemmge1yvbRcTZWcMYhEelB2Wi4ULpKtujmtw1qMuYXbEBrvVikaHg+okTdlmHacfc2vOoSVXNXUC0KQfxdwhzC9lHq4J9l4V0yq9Ge9G5NqDz4ISWmXeU/tZwmZWY/JieF8WxZ8+bi4HFpGl+Qw9sShSc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 2:03=E2=80=AFAM Suren Baghdasaryan <surenb@google.c=
om> wrote:
> Sorry for the delay. I went over the patchset and I'm also not happy
> with the amount of custom code used to walk the VMAs under VMA locks.
> We do such walks in other places with the difference that they fall
> back to mmap_lock while in here we just trylock. Have you tried making
> the fallback versus trylock behavior an attribute of the walk and
> reusing the same mechanism?

I agree there's too much custom VMA lookup in vmscan.c. I haven't tried
making the fallback-vs-trylock behavior an attribute of the walk, but
I'm fine with trying to reuse the existing mechanism instead of MGLRU
having its own lookup. Aging has a few requirements of its own, though:
it never falls back to mmap_lock, it skips VMAs it can't lock, it locks
the next VMA before dropping the current one when moving within a page
table, and it needs mm_users pinned while it walks (that's the part you
commented on below). I can see which of these fit in the shared walk and
which should stay in MGLRU. If you have a preferred API shape, I'm happy
to work with it.

>
> Another detail that seems very fragile in this series is walking the
> VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
> this way anywhere else and I think that conceptually doing this is
> wrong. You explain why it is safe today with regards to exit_mmap()
> path but this sounds like a side-effect of the current implementation
> and could easily break.

I don't want to keep relying on that ordering in exit_mmap() either.
mm_users was dropped early because of commit d14514c66cb9 ("mm/vmscan:
prevent MGLRU reclaim from pinning address space"): a walker preempted
in the middle of an mm shouldn't hold up exit_mmap() of a killed
process, and pinning mm_users for a whole round brings that back. The
current way avoids it by keeping the tree alive through a locked VMA,
but Sashiko already found a data race there: exit_mmap() clears
MT_FLAGS_USE_RCU in mt_clear_in_rcu() before free_pgtables() waits for
walk->locked_vma, so a later RCU lookup can race on mm->mm_mt.ma_flags.

Both ways have a cost. I'd rather not go back to pinning mm_users for
the whole round, so if there is another way to keep the tree valid,
that would be better. Otherwise, would pinning it for the round be
acceptable? I'll rework this once we agree.

>
> While looking at the series I also realized that trylock_next_vma()
> should have an end parameter so that we don't lock a VMA past our
> search range and then realize that we overshot only after the fact.
> I'll incorporate that in the next version.

Yes, that would help.

--=20
Thanks,
Chuanhua

