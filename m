Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B5AC606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWnxD2bY
Received: by kanga.kvack.org (Postfix)
	id 910CC6B05B2; Mon,  7 Dec 2026 12:22:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8C1C16B05B3; Mon,  7 Dec 2026 12:22:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 789866B05B4; Mon,  7 Dec 2026 12:22:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EF8DF6B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:22:28 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 750EEA0A21
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:22:28 +0000 (UTC)
X-FDA: 85517855976.26.EF22BD7
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7930B14000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:22:26 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZWnxD2bY;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.208.41 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796664146;
	b=60C/0OlJQoGIaJo1d9D3/xm20BFjY0WjuL8c/p2vJqxZiCivjNSLi79h7t28wVZPXBHFD7
	3QufMoj4Tlyad1m/dACNqgIz2hhhBfUg3BNhm/tspiMx6bD5MbFNGm6oF20UIh8Y5XYKVA
	O7M+pTb6It8P9mrRaaJE3YJjK5lXR3s=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796664146;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ub+EtpVIoM6kBIfTpBs0lBdjNKmeu7jB/LYZ5L+dBqk=;
	b=2ZUAmjF21CMzrLVRt/AtNjfRrCZPJidbaRrnWF2TIEUC+S2DDQHXd4eIo5CmVlvqF6mqKL
	+TQf5RSTEqal+vgcqERnCZAO9KtD89A+VVAvIVVYndLWUYuec/NAeDQeijvXcaF5rIkLW4
	5pvCZfp5iqHA0yY0ZsHvsqNP1q4YoTk=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZWnxD2bY;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.208.41 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so3690726a12.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 09:22:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796664145; cv=none;
        d=google.com; s=arc-20260327;
        b=RHn0PsUNuUKAhv6VNMFJpt9asGLbje1bjiHDyphIk3rt5+N1oHmN+Cai1wgDNayB+y
         nnsPkGsPBk/44EfMQWW8gGZC0fYffVCV88dWw9Qf2pGK7z4w0HltCLcS2oGN2afL2Mbb
         0rAxNrqxz/OoNVD0y+JDfmpeXN9D3zBQAk72voKyHMs171JslmHVCVa3g6nssjIOqiEK
         vYagtRgN7kkOAtH+bqkv7yflJXgGKUwZyE1lpuNUxu0Ws3BhRqyvyA+0/GbGKnI1LDqR
         YcbhLMeM9qT12eONIcvxDaej4DffPm+64UhhwHXc2PgrHlh0HkJDBhozfVAss7T9bmGZ
         gzgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ub+EtpVIoM6kBIfTpBs0lBdjNKmeu7jB/LYZ5L+dBqk=;
        fh=4F+/3iisNK9SCtdYqNyuZbIaVqdcaF3jVc3kwS6jpDk=;
        b=PphuuOHqr6pToe3nJWy+0wYRI8ABs3N1PLbrJ9LBv5H4lqM1yKTFG/WtA5C7KY3czs
         0BxVI5AUrMI7fck64hxzCrk3AUvVtA25a2AFUU4YfPj0OJIsvJNuLnAjGiQ6DxtcdFKk
         TdvvfJrthh9xHXhzz91WNy/+gtJUZwKKv/k6N0UPp9bMA7mAQJ8VthUYZ8JrenYDYOK9
         FksKS5FdHl0wx4KiJucKQWBxkEmxi8vyvfn6YKDJHReDNIlJ1Y1/PLiMiexkjg65Aphf
         wxiIWeN/elEzkAuTAV1IFEa+exJ0Bz6EcYM3Akvtoi5Lx48vHTeiVNB4v3IzCbBxWNwg
         6fkw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664145; x=1797268945; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ub+EtpVIoM6kBIfTpBs0lBdjNKmeu7jB/LYZ5L+dBqk=;
        b=ZWnxD2bYuLYvV28DypfMxxRK+bxoyC+EHudH11c+hm1z4Z6ODOhnQgi/REQtpzkSn1
         KKUiqKocA+yjxS2Zlq2+FWlhk1sMt+zG25yGQkbUqIthnM2X6kPWZ2Lxy2oypqJHhS7u
         KCmJ9JVaUtWwQg8kVvDstl0+kMdpFc3j3i7m2Q+8qhlFMg6cHchewscPo9PWCW6wV2n9
         LB5ijGKQWSTpX0A+77/1HclYWo3lugKC96ymbV3wSAc+gwVzspDA2q13QR3ZifZV7v9k
         OTgg5xoHWhND7MaavyXkgITWZUnmqx7DANBj4x1TvU4+QgViyBhqnIpZzLmY91yYd3aP
         orTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664145; x=1797268945;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ub+EtpVIoM6kBIfTpBs0lBdjNKmeu7jB/LYZ5L+dBqk=;
        b=KT7aVmctrTtubHeJIkayfOyiFRMEwT1WftLkyEj4eh6NnWkXOtUsele99FnJjeYuLE
         Xbu3hE85X22btie8FVJrNgp1pc7hBkt1GvwFUi7SwqdSqWP0YcAy4Bf6LXfGQo9l6rq/
         +M8xvBg5N+BB6kd+RAv37nCTWXIFlijqi/hEgdHlpzAmchwdNQcltC/opHR9K+X23RFh
         bRBIZ6DRkIZnxEPWbDPjHmG2rE/4m6OG6I1F7/U0v2gJDtDLtMzDvep26vilLg8+3Y6Y
         SNAVGtMrWxBVM99cnHTLHGKu1/fBPCk5jGz3wZLdvk0TQUWRYSQbnqsExU2hNoS1YDZ0
         RT1Q==
X-Forwarded-Encrypted: i=1; AL+hErFSEx0FJMemFBjOzmZi/mCP+M77oSYmoRTP1BI6imogBogxLuA680HJy98EnWA27Xq5BFUMrtx/SQ==@kvack.org
X-Gm-Message-State: AB4q+uEDnyuRGB7rqiO5yZC5Aq7C+zXO0Z4TKnHCMGZohfOdC4cACE3p
	RFKM1x3TITAfhYye/OyYlRCWWL0RGmdj2ld8d9BSGw5mvkOORGWrK0l9T809Px5uNvvJ3b8VBbv
	kvFzneJXGWGe9Nb/9XghRHe7XbIPE0BI=
X-Gm-Gg: AZFdTZewrRRgY40BGA/8B1jaOzVBifLrIZ7vqfpbi/OAFkqbfmmAok45+HKbLT4WoVR
	HkeLGJmIAqFX3+1Wo2LliEzqB3JuX7CEerF201B8ybsNWo9ff4d/QXoC9PAXMbht3IMvL05i0fb
	DhXRZPoOmhsGvp0kwAYnnhBkANxbvebfCKVyIQq5+OQ79kSll3WifB2nprwLXWsNlEFYUHVk4/I
	IaB9mmewAcnMMhTJXwHjhZxZdnB0t3qnwdwEPd48jULp08/0r/rC3nNSYN18S6Kbu4NCTT+G871
	aYcVt/rayqGSc+umZHIuIedGoepLTyFTB+HQ7OtnvUzf4RM30tjHsl/q0UXwimMUrwOTX82gSAv
	K1OQIslV6AR+ejO9qSGtGeOfGZUWfwrEeMnMzPzlkpl6Ro651+KpY1ZnS+wYf6hLWaXV7KNc=
X-Received: by 2002:a05:6402:159b:b0:6ba:bdfe:e46e with SMTP id
 4fb4d7f45d1cf-6bcc1f30bf2mr6116999a12.44.1796664143334; Mon, 07 Dec 2026
 09:22:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAMgjq7AicLjfOe5RVtkPCmzqNQSf+An+OzfwevkVUwxqyAT=Zw@mail.gmail.com>
 <CAEmasaWiGW5rQdFjs8Oq7N8XNjmwz_ts9o6=K1RFo24hSJdvMQ@mail.gmail.com>
In-Reply-To: <CAEmasaWiGW5rQdFjs8Oq7N8XNjmwz_ts9o6=K1RFo24hSJdvMQ@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Tue, 8 Dec 2026 01:21:45 +0800
X-Gm-Features: Aa3M54rp5FVPIhn9vJir0M50TWdMq6NWSAnpi1aZRsVdeHqaU7RE1T2nZfpLk5U
Message-ID: <CAMgjq7B+izNFqHHYdEg47HU1QBx6z0tTLCzHidQPB4eR+MCppQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: r669tofwy8tiftpk1gw3g5cr3xakkm5w
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 7930B14000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796664146-681001
X-HE-Meta: U2FsdGVkX1+/klEnmucr4xzpsUg6NgHn6bvP/Dyy3pRCDiuINhRkhzR7cWcu0Z62fwxrro9Z7cy5X/CE2azQ7+zePXc/Fz9kVNWKLcSTrRKyEPgF1nJxtK6P31d2S3Eko036AjzLH5Iq5OgcdxZsGVbKrBAtwhQLNDxgXeegNZUrU3aupx0/2jAo029UhFZlobTvYOLXBxLi314rToq0ZtSFm5EaWrKaNR5GWLqNiIhdYoCu9B6NR6nAfk7uL0cAx9V63u8EDwWF3ELTAEdzorI8KkBvz4GIlBO/Hpn89JmRySmE4xS2625/Cb0YDpqPSkqt4BYY2I8Jjo8CFhZ0Jaj25R026oe8aqOVJJB1TuA3jFo1WUkUmTupPNChqYsAQH8r/PfPd+PcdwPFBvAQ8Qb634cI+ghJjV7suaGSabtIDPZvlCICxn8SfsjLQQ1apm0jnDIrw1VkkKklnS9DExYnMrc75v+sGwrUi7ESlv/TqNNetZN47Aq+n5zOpwsSCvP/g68rX5u0B09EZTMdfvK5l6XrG+i/VQ+TLbwZpj2rd2vkaV6XY5fIqDSsJ057XDF71EGjpEzGRXG6eDR5IqxDoac8CzmgQRhdEkMByOn1/y0LiGxGmof3SRHxFuzEus6ialhgfHlthW1mW4xj2FNqVFQfqMRG0j8AcmuPQxp0l3yqILwdRHBxFRVg9fZL1VbgRbjZFyevNrAtUJp7Xe77OF1W4ODjaGYHCkUNrT7Ds/oXnGivKT7KNhc/CQwSyD9oDSvEW5bVCONE6Kq60ghkEV4A5PjSDO8/razMRaYF7jnWj3g8FSB5MAVWasbja1pYZn8XXfQBcEfDnjBhZjf9Cnsq20cUawIh+pAg894w08sVFC7YnXlMJTohkhdsFNEERK1gU4um+X17zMpsgbKlIe/OSoFyI6wkVEnlL4wc6VcncUweUHjY9NYkaS7aP8FQxi3yIsi8mXKOY8A
 t1UDGc4N
 wD/EPY6p99Ak/GpQ/SAm5rM2j6BFJ6rZS9eBhUtugOVeKRgFMCEc6HrNhSm6vs4EGllKlmtsLdVMau97AfHRq5zUrWj5WaCuEJ/EQB/Jt8xTHsY+i60Az5K6z4Cm1koeAlGorcK4g40JUORUrVTlS0dKwSPN8tvFoYiu97lF9MhP4p9P3yS7v+keeNwU166E6UxIdtTrdnN8ZAVMiuBrTetLFWmBVzFipsPo9Lam+7t47HZUjgWBQwajmltBU2pD8nWR+IpMMmRtD8yPP6cqXGnzcU2xh5K2UZn6EZT6bu90TfJwTgD1O0fidipThPn5IMq7pvwLVlqVbMp5tNeyhfuKIlQa3VguUR1MOZ6vjKCsCCsV/RX9UboC6TOdEoPY3MhGQZxaop/5ndUma3GM9zYrmiGX0AiVPxxeVjW7qzfRyU+TSKX2WSnLqxb+aWNiFhw9nDXXNWDd9m9Cl88FT5lKYmJcEVBMNfbtq3TR1W/0aWneRcpakc1A7nWWCyuZc5D+tkRynTUiwMZGDghdGs7SAh21hSF5OmhYNEyYPtZBYJUEOr2PDphuPniK+ZMRGH0hbrZYAsbLna/l0JNsnhRmIHg8R7hrhZ5sAogmfLHhWqEdomgh+OeBuQVQpFwNi4ynx6vUdCue3UDpT7xI/Mw3kzB8K8mgly0fekcvf53NWOWaxHb3Cob4zXkL2uxQyxgKyHqlhqADdIQI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 7:03=E2=80=AFPM Alexandre Ghiti <alexghiti@meta.com>=
 wrote:
>
> Hi Kairui,
>
> On Thu, Dec 3, 2026 at 5:32=E2=80=AFPM Kairui Song <ryncsn@gmail.com> wro=
te:
> >
> > >
> > On Wed, Dec 2, 2026 at 1:58=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> =
wrote:
> > >
> > > When an anonymous folio is reclaimed, workingset_eviction() stores a
> > > "shadow" (the eviction cookie) in the swap slot so that a later swap-=
in
> > > can be recognised as a refault and, if the refault distance is short
> > > enough, the page can be re-activated. This is how anon workingset/ref=
ault
> > > detection has worked since commit aae466b0052e ("mm/swap: implement
> > > workingset detection for anonymous LRU").
> > >
> > > zswap writeback breaks this in two independent ways:
> > >
> > >   - Over-count at writeback: the shrinker allocates a buffer folio in=
 the
> > >     swap cache, and the allocation path counts that folio as a refaul=
t.
> > >
> > >   - Lost eviction cookie at reclaim: adding the buffer to the swap ca=
che
> > >     overwrites the slot's shadow, so the original cookie is lost; whe=
n the
> > >     buffer folio is finally reclaimed a fresh, inaccurate cookie is m=
inted
> > >     in its place.
> > >
> > > This series preserves the shadow within zswap itself, without any new
> > > swap-table or swap-slot state. At writeback, instead of erasing the f=
reed
> > > zswap entry, the captured shadow is parked in the zswap tree in its p=
lace,
> > > so it outlives the writeback buffer folio.
> > >
> > > Finally, the refault evaluation is moved out of the swap-cache alloca=
tor
> > > into the swap-in callers, so allocating the writeback buffer is no lo=
nger
> > > miscounted as a refault.
> > >
> > > Results
> > > -------
> > >
> > > Measured with a sysbench OLTP (MariaDB) workload in a memory cgroup s=
ized
> > > so the dataset and InnoDB buffer pool both overcommit it, with the zs=
wap
> > > shrinker on so entries are continuously written back to an NVMe swap
> > > device (classic LRU; MGLRU off). Anon workingset counters over each r=
un,
> > > baseline vs this series, mean +/- stddev over 6 and 8 runs (runs wher=
e
> > > mysqld aborted, which happened on both kernels, are left out):
> > >
> > >   workingset_refault_anon   17.93M +/- 2.17M  ->  12.70M +/- 1.08M   =
-29%
> > >   workingset_activate_anon   3.52M +/- 0.45M  ->   1.03M +/- 0.09M   =
-71%
> > >   workingset_restore_anon     721k +/-  126k  ->    153k +/-   18k   =
-79%
> > >
> > > Normalised per transaction, the reduction is -34%/-73%/-80%, while th=
e
> > > swap work per transaction is unchanged (zswpwb -1%, pswpin -1%), so t=
he
> > > reduction is not from doing less work. The run-to-run variance of the=
se
> > > counters drops as well.
> > >
> > > Throughput is unaffected: transactions/s is 806 +/- 122 -> 861 +/- 94=
,
> > > within the run-to-run variance.
> > >
> >
> > Hello Alexandre,
> >
> > Sorry I joined the discussion late again :P. was busy with a few other
> > things. But as I took a look, this one is really not just a zswap probl=
em.
> >
> > Swap readhead also suffers similiar problem
>
> Oh that's interesting, indeed swap readhead folios get "refaulted"
> during readahead even before they are actually accessed. And if not
> accessed at all, they get a new eviction cookie when reclaimed.
>
> But then it's all about what the cookie means: is it the time of last
> eviction from memory? Or last access?

It's called refault distane so, refault -> reaccess, I think... And
readahead doesn't mean the folio is really used or useful.

Same for MGLRU, the refs count means accessed. And I did see
performance gain from the design I described below at that time.

> > and about 3 years ago I
> > tried to implemeted something like hold the shadow in page->index
> > until the folio is added back to the VMA (actual fault) and it worked
> > internally. Because when the folio is still in swap cache and being
> > mappingless, it's folio->index is compeletly idle. And given the fact
> > that folio->index is suppose to mean the offset in the mapping, when
> > the folio is in swap cache mapping, it's offset is swap entry which is
> > in folio->private already, folio->index then can be used for something
> > else. IIRC that's not hard to implement, but it might be a bit ugly
> > unless we find good definitions for helpers and structs and need some
> > smart tricks to handle a few corner cases. We moved away from that
> > during the rebase because the gain was trivial for ZRAM, and since we
> > mostly use ZRAM, we tried pushing that upstream, but it's very
> > outdated. But will something like that work better? And maybe we can
> > work on a similar approach? So we can reuse it for both ZSWAP / common
> > SWAP readahead.
>
> So I implemented this solution and I have to admit that it's much
> cleaner, requiring fewer zswap additions and less zswap-specific code
> inside core mm.
>
> I can send an RFC and take the temperature if you want.

Thanks! My only concern is that if people think it's a "abuse" of
folio info, we may do some discussion and RFC on that to figure out if
there is a cleaner way to do it I think :)

