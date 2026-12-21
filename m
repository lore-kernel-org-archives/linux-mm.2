Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56F29606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 01:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkNgsoBa
Received: by kanga.kvack.org (Postfix)
	id 4AED66B05B0; Sun, 20 Dec 2026 20:22:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 487196B05B1; Sun, 20 Dec 2026 20:22:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 39C6E6B05B2; Sun, 20 Dec 2026 20:22:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 100166B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 20:22:51 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 704A91411F9
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:22:50 +0000 (UTC)
X-FDA: 85566240900.18.99F58E3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 7B29A4000D
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:22:48 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SkNgsoBa;
	spf=pass (imf11.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797816168;
	b=i7xzBDR5shmtSWM8MA58zhiV0ZOVwgK3dsLXBj7VDoSvCa/akYVZD4dWpE5Aln53Lwx+IQ
	kTfrN6V/Sf2rPM4v1LUSHgbGh5qcO0+Wkh4LCLuWQ0wVHcHmsafN50LdDBtx2RdkzQymnV
	ZN/Wy0gRFsUPRRBX/qtP6dA3LnaoTNA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797816168;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3cV2o9chFtrlKEC/UGYkwvoUtEq5SzOPkKuSCNrW+WQ=;
	b=2VHZBePdM1ZSK71wr4ZGw63CCawVynJGy4HrlXxCvlO8g+nriCVmDf0i/fX4CLDb2Xg+GG
	lY7iYhQqb8pOrkkRCdmor14u0QwBhNeGTcYNBI3XwBiMdgrMZImUlSE8BgdWwtzah2X8Ow
	96ZyPCH6zlWkdNFIXXIQrbXSAkRuDMc=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SkNgsoBa;
	spf=pass (imf11.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4FA2344E3A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:22:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3854F1F000DD
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797816167;
	bh=3cV2o9chFtrlKEC/UGYkwvoUtEq5SzOPkKuSCNrW+WQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SkNgsoBax5jXz7SBn07UeilNi5NeZHEJzcZ637JN1hmMu94U/cyZwe5xXL5G593o+
	 Z4rsxe+he+I5aNhnga+bJkvjUeKGuS1c7LIzJsJtzVJyBpwwnpOVF3OHjA/y4C4wKr
	 tEiawB1Np/ZpITxZ9NCucZDkSr7BecYMasotbBHYbbcyKUIqi5FAasr44MpRxt3D+v
	 ckcVLsajwhWZTjfFNComGcd93ghd7K6BGOzxUT/4Q0twiRh4oKs8g8EJbE198yrAL5
	 rpoAe9Wm6rsuB1su9SA2IubBQxdvxRKakapLNIQKO/N6WxZaaPjQJqUVkbjAFJCVY7
	 vj/0CNVn+R7qw==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-953020da262so126130785a.2
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:22:47 -0800 (PST)
X-Gm-Message-State: AB4q+uGRvOl1SLXCu1x7I4WTeLRHbCp3UfHLFKyEX8T6tO0vvpxhzQUC
	G5yKn9u8Hx1mbLhbj/jwNTHHQDEoUEkIo2eeA3FH+ehBbDkOdavD+aJUz6FHMtwJ9kwAs5mS96H
	SB8TckCHfj/Q9o37CBXogJYVCc6kxQug=
X-Received: by 2002:a05:620a:450f:b0:94a:4246:d608 with SMTP id
 af79cd13be357-9520aaea02cmr1058532585a.15.1797816166410; Sun, 20 Dec 2026
 17:22:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221010121.157247-1-gshan@redhat.com>
In-Reply-To: <20261221010121.157247-1-gshan@redhat.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 21 Dec 2026 09:22:34 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xgOPOL1YgCoLCHaNDydpchGx2J40fCz+aFw8_RCsXMkA@mail.gmail.com>
X-Gm-Features: Aa3M54oeMC2J-Nt4xtmyQsyEUTHRtVhKcwJssdEsG7qrsC4ZMPE-NygyP1Z_H-s
Message-ID: <CAGsJ_4xgOPOL1YgCoLCHaNDydpchGx2J40fCz+aFw8_RCsXMkA@mail.gmail.com>
Subject: Re: [PATCH RFCv1] mm/mglru: Remove protection on prefaulted folios
To: Gavin Shan <gshan@redhat.com>
Cc: linux-mm@kvack.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, 
	akpm@linux-foundation.org, kasong@tencent.com, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com, 
	weixugc@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
	peterx@redhat.com, fdeutsch@redhat.com, shan.gavin@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: q57kbe49osj9trs9uu7sb5wbuqepofus
X-Rspam-User:
X-Rspamd-Queue-Id: 7B29A4000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797816168-697452
X-HE-Meta: U2FsdGVkX19SNjZiUKcPBrqTGlQQfQbSvOJQnkVRhChcQ1TReQZDWiw2Aq6bojGaTPgSimQ8AsCuhKOhyh18pGjY+VV8a2oJe6uX5K5lSU9HJvqZvT9btXD23rVB4TLb2RPyVzSaM/ilUbhy83zvh7E8pmgbDwIZ2SC2ADRzjDq6lU7Zt/c0YfJdT/j2no6c6U5jyJmeSfxyuoiRHLA4NltDEcFFeV7HUP6tNXbnDbznqOJS6b0CM/RQdy8uEtz4jNgmPWA5INSEeQgeMrPnJuq6+STM0CMbl6mXwUeZgltenmufXBDxjxSKRNUK4NLXu1yEQFD6kHKGsJZzW+IE8OoUn54GwNgfoqawGRmbrl6/RKrwQBzQPKCm7mxpmksdt92PjWvfWHFMMJcLAkGvShJHFABXjVpetTmNKxzUgd745OJFCo2iYDL4TSh7ON/+D3kx9v4/da12iqCr9qZNOjQjd47fSLKDw6sQAFDZm1i3rYn4SKmrlvo6D7Apv4fvaS7qsBrHIvn731QsDekJ9zHzEQu48Z+fOCkRfPoltTyx95tVwZTEKgBXFynYYIHnJ3pNEHMmbMemtE+wILVrtDE9fk9UEVQ11zb4499mZ+0KbVzDIqZWLDzOpJ0T1rdpgZIjIdpuX8w1NHQFGOkqkDBphJkAYpaoCFL68Q7Z3HXZTC1jfUwVRpnFLrXH+56ybAVIZlwrbuL/QGOC7Jmw0xvmoa2U5Zs/2YOYkY6xAwj7dgrFqgzFxFI3muXy8F3YAryZDoBkYA9y0KcF7BCv687ljUE/Rn05eeSgxKtpu771lt8FjAsWQ5FmZVAkLonS+06/fr1qNU8VJ1n8F8jC86j3GppLfBvypbbslOLWe4JddLhQ+c2soj6nhUUSd+owcBdtgmLmPf/N4v++lZ2GrxROn69ZMoWjf7rylNPKGcYEnT0DiPL2LSggsgbDVQXZOv0iNKUFgmORvcMQxzv
 XWQC/cG2
 PhEDawdAc4+opbn21FW0IPUCSa2JmIs1DITpV7tILD+Zg02dFybKnHpzW1m4zWDgkZiPfH4hIAgLla14Xi1iPT9c9/OUhIXDAJAvL7a2Fdhv2WHnmLh6F1saImSKyp2D9vtU1TfQm71STcc6m1xbN+1LIyO5uQTVQ36ZM2Nh+i3RXLqT5c/cReL6UiQTxxNyRTU149Q8+9voYdsDByg9p00rBQgizqZ2n5ni0oySs9NOogIhYM1vOB0/gwYjDnKyYLqrOcQzMGSXcOPSnApuHQds5Q9e6PnpJyGIkwjXny2V284Ub6o23g3/or7w+qFbFK27b4Z6O56vEnTLTtCkR2krkcNNaD4TioAJ1tjEWAgvdF+a4wm1mGWaSVIW01MGrldScRZM7IZiaCXXg1o3XhBHBh0IuA93915tr+J1OTmDlnl5Z3rTav/kHGzDvnU++WuwfmhqWQA5a7vmu3X9FyNqHqT8j5NztDD3WLYrh3LoHxWnPZjTaarUMbjv5ZNBtmPwmJ0+SsLYNAldLhlXw7aO1jALe4AlexJiUUW1fbSuJpe7DwMoN9v0Tkvev/IfGgiWuGMevibw60Pgsn1bKsh+fiZTRK0ouoKe45r3im/yaZI7pGqyxVluCzCkRwXyBgkrWmYgT3kuwcdkt13WeyQXmkw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 9:01=E2=80=AFAM Gavin Shan <gshan@redhat.com> wrote=
:
>
> There is performance regression between linux v7.1-rc7 and v7.2-rc1 on th=
e
> workload, which compiles upstream linux kernel (v7.4-rc7) using 70 parall=
el
> threads on NVidia's grace-hopper (arm64) machine. The workload is put int=
o
> a memory group whose memory capacity is limited to 4GB by 'memory.max'. T=
he
> commit 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace
> folio_set_active") is identified by the git-bisect. The 'time.sys' bumps =
from
> 17m42s to 43m20s due to this commit, as the following statistics show.
>
> grace-hopper          prev(6cbdd9726fb5)  post(6cbdd9726fb5)
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> time.real                  1m42s           1m54s
> time.user                 20m15s          20m23s
> time.sys                  17m42s          43m20s
> pgfault                   88,639163       86,123877
> pgmajfault                14,122409       13,282367
> pgscan                    79,976508       88,642151
> pgactivate                19,406347       59,429531
> pgdeactivate                   1973               0
> pgrefill                  20,281314       73,771169
> pgsteal                   39,485398       37,409181
> pswpin                    16,405654       15,037986
> pswpout                   27,364492       25,034661
> workingset_refault_anon   16,684391       15,284005
> workingset_refault_file    1,575057        1,789412
> workingset_activate_anon   3,703734        1,172488
> workingset_activate_file     375772           38907
> workingset_restore_anon      802809        1,172488
> workingset_restore_file      197765          360263
> workingset_nodereclaim         7097           30323
>
> The above statistics are matching with the changes introduced by the comm=
it
> 6cbdd9726fb5 where all the prefaulted folios are tagged with PG_reference=
d
> by folio_mark_accessed() in folio_add_lru(). This causes a true returned
> from folio_check_references() in the reclaim path and it avoids them from
> being reclaimed. Besides, the PG_workingset and PG_referenced has been
> wrongly treated as being equal by the commit in lru_gen_folio_seq(). They
> shouldn't be equal as extra accesses or references are needed to promote
> PG_referenced to PG_workingset as we're doing in lru_gen_inc_refs() or
> lru_gen_set_refs(). It means PG_workingset has much stronger syntax than
> PG_referenced in the MGLRU design.
>
> Fix it by putting the prefaulted folio to the most inactive so that they
> become eligible for reclaim from the beginning, unless they are really
> active (hot) and promoted due to it. With this patch applied on top of
> v7.4-rc7, the 'time.sys' drops from 31m09s to 15m26s on grace-hopper
> (arm64) machine. No significant improvement of 'time.sys' on x86_64
> machine from the similar workload (compiling x86_64 upstream kernel with
> 60 parallel threads with 4GB memory limit) is observed.
>
>                           |---    x86_64     ---|  |--  grace-hopper   --=
|
>                           v7.4-rc7   w/ the patch  v7.4-rc7   w/ the patc=
h
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> time.real                  2m15s      2m17s         1m44s       1m30s
> time.user                 46m29s     46m12s        20m43s      19m56s
> time.sys                   5m39s      5m20s        31m09s      15m26s
> pgfault                   69,862879  69,962103     86,337818   85,336517
> pgmajfault                   879259   1,028847     13,219104   13,114315
> pgscan                    12,269202  11,241585     86,592992   65,297162
> pgactivate                 7,417443   2,684173     52,727864   18,494109
> pgdeactivate                      0          0             0           0
> pgrefill                  12,162582     560835     38,834787    8,387390
> pgsteal                    5,890211   6,059571     37,967408   32,216680
> pswpin                     1,099748   1,270668     15,062860   14,756183
> pswpout                    3,366730   3,557115     24,863093   19,671482
> workingset_refault_anon      761392     887002     15,306522   14,944730
> workingset_refault_file      911354     910008      2,943197    2,004202
> workingset_activate_anon     149325       7698      1,039350      324700
> workingset_activate_file       9640      12457         46911       25996
> workingset_restore_anon      149325       7698      1,039350      324700
> workingset_restore_file       34005      46964        296825      180914
> workingset_nodereclaim         3712       2176             0           0
>
> Fixes: 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace folio_=
set_active")
> Cc: stable@vger.kernel.org  # v7.2+
> Signed-off-by: Gavin Shan <gshan@redhat.com>
> ---
> Hesitated to post it for review since the deliberate tagging the prefault=
ed
> folios with PG_referenced is dropped by Kairui's (v9) MGLRU-FG series, wh=
ich
> is being merged to v7.5.rc1.


Yep, that would be the case for 7.5-rc1. However, for older kernels,
I think we still need your patch.

I made a couple of similar attempts [1][2], but your approach seems
better to me.

[1] https://lore.kernel.org/all/20261016213115.70515-1-baohua@kernel.org/
[2] https://lore.kernel.org/all/CAGsJ_4zY5PrYgbFvY96R+52Tftp_eVrMkSbf_-2b3T=
w0r6FgBw@mail.gmail.com/


> ---
>  include/linux/mm_inline.h |  4 ++--
>  mm/folio.c                | 18 +++++++-----------
>  2 files changed, 9 insertions(+), 13 deletions(-)
>
> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index 71fa0596ff6f7..fd10b03a19e15 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h
> @@ -313,7 +313,7 @@ static inline unsigned long lru_gen_folio_seq(const s=
truct lruvec *lruvec,
>          * +-----------------------------------+-------------------------=
----------+
>          * | PG_active (set while isolated)    |                         =
          |
>          * +-----------------+-----------------+-----------------+-------=
----------+
> -        * |  PG_workingset  |  PG_referenced  |  PG_workingset  |  LRU_R=
EFS_FLAGS |
> +        * |  PG_workingset                    |  PG_workingset  |  LRU_R=
EFS_FLAGS |
>          * +-----------------------------------+-------------------------=
----------+
>          * |<---------- MIN_NR_GENS ---------->|                         =
          |
>          * |<---------------------------- MAX_NR_GENS -------------------=
--------->|
> @@ -327,7 +327,7 @@ static inline unsigned long lru_gen_folio_seq(const s=
truct lruvec *lruvec,
>                   (folio_test_dirty(folio) || folio_test_writeback(folio)=
)))
>                 gen =3D MIN_NR_GENS;
>         else
> -               gen =3D MAX_NR_GENS - (folio_test_workingset(folio) || fo=
lio_test_referenced(folio));
> +               gen =3D MAX_NR_GENS - folio_test_workingset(folio);
>
>         return max(READ_ONCE(lrugen->max_seq) - gen + 1, READ_ONCE(lrugen=
->min_seq[type]));
>  }
> diff --git a/mm/folio.c b/mm/folio.c
> index 7a3394e7c5dca..7d37ddaa32c27 100644
> --- a/mm/folio.c
> +++ b/mm/folio.c
> @@ -501,19 +501,15 @@ void folio_add_lru(struct folio *folio)
>         VM_BUG_ON_FOLIO(folio_test_lru(folio), folio);
>
>         /*
> -        * For refaulted workingset folios, set PG_active so they
> -        * can be added to active generations.
> -        * For prefaulted file folios, folio_mark_accessed() sets
> -        * PG_referenced so lru_gen_folio_seq() places them into
> -        * the second oldest generation.
> +        * For refaulted workingset folios, set PG_active so they will be
> +        * added to the most active generation. For prefaulted folios, th=
ey
> +        * will be added to the most inactive generation, waiting to be
> +        * promoted if they're really active enough.
>          */
>         if (lru_gen_enabled() && !folio_test_unevictable(folio) &&
> -           lru_gen_in_fault() && !(current->flags & PF_MEMALLOC)) {
> -               if (folio_test_workingset(folio))
> -                       folio_set_active(folio);
> -               else if (!folio_test_referenced(folio))
> -                       folio_mark_accessed(folio);
> -       }
> +           lru_gen_in_fault() && !(current->flags & PF_MEMALLOC) &&
> +           folio_test_workingset(folio))
> +               folio_set_active(folio);
>
>         folio_batch_add_and_move(folio, lru_add);
>  }
>
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> --
> 2.56.1
>

Thanks,
Barry

