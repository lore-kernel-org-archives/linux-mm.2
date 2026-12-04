Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0679606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vHaJCxBD
Received: by kanga.kvack.org (Postfix)
	id B2C1D6B05B4; Fri,  4 Dec 2026 04:59:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B039D6B05B5; Fri,  4 Dec 2026 04:59:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F2F96B05B6; Fri,  4 Dec 2026 04:59:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 72BC36B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:59:38 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 481651402D2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:59:37 +0000 (UTC)
X-FDA: 85505853594.24.2348947
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	by imf03.hostedemail.com (Postfix) with ESMTP id 5D0E620014
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:59:35 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vHaJCxBD;
	spf=pass (imf03.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.43 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796378375;
	b=B2YvaDy4QTSuBr1dtIFVjOekfl9hwLa7MTUjIUwZs3U+qj4hCqG6lXW129H4oKX0+pQNd6
	qzGG3Rt7a5IiPsj0GsmTbvLhhLWDO/Y7zxzfTwSJvz3TenIWLSfH6oEWkCYDC8tebb9sCo
	7lo+PgA1BRKEgR9+NFBEGtILh+fH5QU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796378375;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fXiY48gYBnwxwQMjQmtjZ8Wg5OYXfiaUD8mW8MW5g8M=;
	b=xbMmOLZHk3PFvXiGToUJAqxTR/a565ENxyKh8oxBMN4ZYkyjBq0Wiv7Tqwsl2J9qdbtGDs
	08k8wIcKYddCUQcwefGDti0NgW+aAKPKYOB3ljl86orUSK9nJy+ZH6AJISV8q0DJmgZTT3
	y8q96+UDJVQBXvoEDvN4CGoFFe3a29g=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vHaJCxBD;
	spf=pass (imf03.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.43 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c525ca2b7b5so103324966b.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 01:59:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796378374; cv=none;
        d=google.com; s=arc-20260327;
        b=CF5jLNfZ86n3+DQWDZ0Ni1MHnKQOGe50EAh0S7fjhzbwXBoYVyPcpchVj0KBme2aQ/
         giM/fEYIvjC6Dp9GgamBqdU3EJoaP7zORrlmWx7uaGyGDikSWfJ06FDW8ibIZar/NobD
         YYepY0tSgKDQA3CtHqGK8oL8Py5BTzRfi+34rw6eOXoVJcNqU5AL3p7TEC+i3a5HUSf8
         tKS6TJzHRsNw/JB4GKcTaskSEMhCWnhSTjGN53fIlLnCkraRsG/p+FU3WOKWWhenJOdg
         iEOFEIE/pzsfSsnhHu3VW6K5VoV6FbwnG30EltQoT7Zt+5OkVt78qh2xmgMPfzyX/H27
         vpmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fXiY48gYBnwxwQMjQmtjZ8Wg5OYXfiaUD8mW8MW5g8M=;
        fh=PORUk5EaEEpmJhF813gnekw/Dwh7f9UCiHaGrU/dmGA=;
        b=bqVH26QxjgXVJFJF59DMjUeVJ7Di23T5K/N7EsI8lgzUxLVnNYINFn2crySN9l075Z
         y0Rz0kgz3mRBWcMu2Q2vqr2zP0DQDPOIi4wPnGKK38pYOHvslzwZ6jmwSjWsIfgW3w14
         1pWhg71YVLLL+CBNJt3fiTxHVMBEmNxnU1JZL6wQOgXRKAhir1N3GARL3pORIBYN50jJ
         jaoTh46+ybskFZu8NqYcc6S40RpcnDRR1pYlbvACv8se2bZGF6arQWh5G2TQbeuwNvi/
         HOUuA3t5PXJtV5i4MGAKLPvj6M2mMHHWkqURur0H5L8CbMCw/c4L/fkCEddeBRXhW/sO
         m+yw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378374; x=1796983174; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fXiY48gYBnwxwQMjQmtjZ8Wg5OYXfiaUD8mW8MW5g8M=;
        b=vHaJCxBDLKZR6fZ0Wj7F9hfcIRrsJL3IZ0JCtfiscZxhWIeOsu1vfyvOKeujbsTl0s
         +JXWNJDDt+N8VGA3SeNqpIJJ246RBq2BTu9xnuSQ0+u68YQVOzOVba3pDRYHx8VsN6yx
         BjHDzl8+33z75bbDXm2cdd2YFPkVsovUGTGRPVO3lg7UjLBl0HOt72BXBuiZ2p40A20k
         PxDBSusrafHgBkUUxyw1EBf4HK98X8rx2BDMo+1DJydjJYf68af4Vg6Jq2W5gUQcprzK
         L+KrPLLm6ibHafykN4qxEelxg91YwOA6uCw0FTNZFvhA6+i8SIQ8jPAYB88SCwJrvpnt
         hbcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378374; x=1796983174;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fXiY48gYBnwxwQMjQmtjZ8Wg5OYXfiaUD8mW8MW5g8M=;
        b=BPB2AH65PGZBzIuAwKATt3KVgu+mU1oacF6zP3WP/yF2D05cE2pw1EUYDYARIM81Ix
         zVT31nzrDRqKqugI4xca+BPznmqaEHFE6o3kP8NKSvnqJ6ZEtF3Vex3Vu2RdSZDWH5YQ
         gZkKAUKQLVC1x6TliJtSznttWV4zwGZohUe0Ifh0bGle3V/D9oJnbL+PlUzH7ktMmaQc
         x3zFvvfXkqSXeuH9okhWd6bvlaQ3T0a4wUa+Ack7pIfKxh9OO7VBZt9RR8sVMTSi5f5h
         BhECsKU0R/V0caL6B8yk6zLobcet6n3pXcBUSdCKsMePQAJu0lY/ElNVP/bfhzMjjyim
         w8Rw==
X-Gm-Message-State: APuU4Z8MpRCuPkJxmJRViIJZWurMEzwSit+g97EDBcVGzo0ywGJmAghq
	WWt79Qk9GsUWKejWU9nAC/I55ZjzAAfm9/OOrUSpny+5J1nrsR3n0+/u8AbpGKfcfGGHS7r2ztq
	cpDLaQcZEW4TBx/4OiCOJHWdtu6ocwHo=
X-Gm-Gg: AZFdTZdgKW0QOxbaWcnsjMcxJA5XU0WbUGFq8LiU1xZQ09vBHdf4XoH2E17vwEgmYIQ
	FN1VR0EuLjYeA6fbLvWhZmzEy8kPbm4idJBnGhXPACYP7HImC2ZxWrI12ifcMG6ysHNTbvxKjEQ
	if+1sIaTJllAOS3A/6HWDz17AJM5mbUTATT7GelLfsB8XKdl5jg0CBTXxZonrTRZrfzGKF4saWC
	dXMGkfsdha88K/rSDNjVh5aFh4AfadusJin862DzV4iv0U+WUk/N8Vfu9ucP0I+be6FZZRfG2/h
	PXKQbPhUD3QJqGNk/MpKBfPd2vBQnxd74Rm3X8EnRXKWr0GA7Mc8qbiv2bRfJApG9RF6+qxPn01
	tAKgWkp4o0aFlHo9r9oeQtxQ5H++U/X74eaUCOtd++owJvlTaUeMtlG9J2vuPbW/jOopEHzw=
X-Received: by 2002:a17:907:73c2:b0:c42:2d07:4c38 with SMTP id
 a640c23a62f3a-c52621f7031mr108073666b.26.1796378373564; Fri, 04 Dec 2026
 01:59:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-6-64f81c876c15@tencent.com> <sashiko-outbox-248490@kernel.org>
In-Reply-To: <sashiko-outbox-248490@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 4 Dec 2026 17:58:53 +0800
X-Gm-Features: Aa3M54pNkOqtUDal27se75CaoPHIKdWQeYSc_4YlkEmmWXEJG_OcgAaSU4Jfct8
Message-ID: <CAMgjq7AGyVcxwsurhLRfLr5XS2vO5TA_h33R+1Mk2xTNy-Y+Lg@mail.gmail.com>
Subject: Re: [PATCH v8 06/19] mm/mglru: skip the flags cmpxchg when nothing changes
To: sashiko-reviews@lists.linux.dev
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	damon@lists.linux.dev, Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, 
	mkoutny@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5D0E620014
X-Stat-Signature: zudo86o4njha79z55sj8gogrbu8fdy38
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796378375-734450
X-HE-Meta: U2FsdGVkX18Z0OsB7iEmslLdB2FGvWSV+ELgfDLBJDFTWcAUOAoMwC7ayCDIsT6KvIpjzsdT8NV2osgNZ6UijiQgZLLNQfW0beu7weyEWevacpQ0OqQNdiARdOE6WI/xaKZaM9k5OZDPhOOiygJugQCFNUP5inJHmgemQI/oHg6rl3gWc8ICNMLLkByH9iU1iBqv/LSCUzvSvPlhu18312rpDeMCDCCXp+X6OpkKiHPw91E/+PyM3Q97L9ty0urZ0BHtZuCdHz4KahK01OE5SvPIusAgjrnU2ulZJjUD2hHygTQKdYVlTpjMxOX3Yel4OmAJkiYp8Tjb+2/GCj8bFO9dnhUq7iKtVaWxTXhIe76YXqU6ieM/5fJEOHrnpVv3v5HJn2zZippFJohMcsbFGlrTBrKabhQrde3D2Z9jTSqRzgzhEwEqjT0xIV/wU9+vek8WtKQS+9QEuokwoiB650O5dWmsoMWcil0djhwN4LOLOciksO2gaL6f+96Zvi4+ShvUcvoz/cMDdciDW0vfXgTGp/TLYYffaBjYCaBuWq5fGWTQcAjdpb7qDr3rchqPeeD//ApuWs+HCcC+uJ0dA1xiCmOhb7E2x3SJV+BVGE3m2fapzfHQOlzdtBnMx940HkxX+JnGL1+9wsrqdLyTxq4epQdCDAOp63qsvEeXAre6vyQBQn6sCBa3XdmNxK74ZJ/ppIr5+aCPVHSZCERr6IYz8uJKRXK+31kd0LRUkOlduttjlry6suM4Ra+l5q4ZU2kyryBT2ipMq4Li1A+5ybrSmlPZyIV6t3OD2/JzJjgMt1IbK4LVNZKCa4uFS773rHUNzmCJrVcX14fFasTJZUSuRGN/9RxPVl78Uks+Fyln4vImf1qmXgmVYZuc/x/Mlw9dE5DAJYejXuRrGz9eqaT6/p977TmLOk0ejgugfhwraRYKGsE5akuN+ZTbGSU8K5dvtpvxdBXj/bRKGHC
 8UMwmhsf
 3uMX51sMSvKcYiXhXdoCO78jI9izA5gWk4qt0amx5g+QlQDfBqB8/PXk3zM8LB0JCW/NIJ+2BzM9ZkYq0DNyrqwBQcOcaBK/1XDzvm+r/JYHZYr+xt0HKHScsyLoUz2A8VHQ1pZZ4ZIwQbjsAVbbxQFjDa5YcvbXWs19YQgM0cir5UBu4EItfUqYcw6kkF5AkMSkCdzeZ1u+BIRJrLwnikmHUisO8Pymel0f06yogjvg3/LOLWlqnG8EHIr2gE2Wz7AdnXbX+Ci24fzzvaSJIc2mYB7QP8MJO97CpGvfTnov/ykdwKVrdU4JbY/iAVIACLoGw4tWOL3I5PMlBeKMO2C9oWIWlt2iRAJd2xI/nTrRGbICWYwVuqj97tKS5f3TElSfl92xIAUEvdrUeawr4YDuviblRG+7U77UTjL2qtDkePmEhvkxD8VzViNZ5usZhjeFiszMktpju73WmGbSuzc4oOuSmuiGBYUmpPW8dv4jVSmqqUJAs/0zcy8JssZq56VkzrNeps+YafcT2gkeXiUl6+RNPpj+ZDh0t7QZ5DkbH46FPsiYyAQrTaUk/0+y8v1rhIBkJ8Cbw2QPEGFVRgmj/rkqYezs7thFbjQ6yOtlf5Fnz8+RV93lGrND+p0bflLnrA5atG5el8Mbpq0uSPSsQaRp2aZo9GIgM0kricCqZcrRzjm4jXRqRZU2jYkWekCyVuwXjEE0NLdUmVcKRS6TMTA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 3:21=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm/mglru: commit log wrongly claims eviction callers hold LRU
>   lock
> --
>
> commit a5317d3a157c2dedaaf6eca7c4f4d2e09112b99c
> Author: Ridong Chen <ridong.chen@linux.dev>
>
> mm/mglru: skip the flags cmpxchg when nothing changes
>
> This commit skips the try_cmpxchg() on folio->flags in folio_update_gen()
> and folio_set_lru_refs() when the new flags value is identical to the old
> one.
>
> > No caller relies on the full barrier that the locked instruction
> > implied on the skipped path: the eviction and isolation callers run
> > under the LRU lock, and the others (page table walks,
> > folio_mark_accessed(), lru_gen_clear_refs()) only care about the
> > resulting flags value, which is already in place.
>
> [Severity: Low]
> Is the commit message accurate in claiming that the eviction callers run
> under the LRU lock?
>
> evict_folios() drops lruvec->lru_lock before shrink_folio_list() and call=
s
> folio_set_lru_refs() on isolated folios before move_folios_to_lru()
> re-acquires it.  lru_gen_set_refs() and folio_migrate_lru_refs() also cal=
l
> folio_set_lru_refs() without holding lruvec->lru_lock.
>
> The change itself is still safe since these callers work on isolated
> folios and do not rely on a full barrier here, so the commit log could
> describe that instead.

Right, just another commit message nit, I can improve it a bit.

