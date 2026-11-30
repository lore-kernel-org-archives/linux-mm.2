Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38840606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=voCYCJfY
Received: by kanga.kvack.org (Postfix)
	id 378F86B05B2; Mon, 30 Nov 2026 10:56:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 34FCC6B05B5; Mon, 30 Nov 2026 10:56:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 23EFC6B05B6; Mon, 30 Nov 2026 10:56:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9E9B86B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:56:10 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6A07380ACF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:56:09 +0000 (UTC)
X-FDA: 85492236858.18.C6F62FE
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	by imf10.hostedemail.com (Postfix) with ESMTP id 73333C0012
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:56:07 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=voCYCJfY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.49 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796054167;
	b=OI9IYbdSkP8LHy42zGmouA7DAlzAOQWdSWayOyPCo0jfBiRIIIsmcWWeYmTmixsY7y2Oi1
	K5gN3546I4+Zgq7lingkLm9M9YmN5TQd5n7YMsBmHWKcEoof7r3wC5uTO13l1RfbneiHXO
	dqs+K91V9hlU2PabNhTeetO9cbmWjQg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796054167;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vGdj1Jzc2FPEOXs2AOJ7AUhJ2VdPIPp+vA3XQMfg2rQ=;
	b=238xvh8piwAQL+rAWRQ6XjwHxKRFZ29iW4u3lMpZqFu94BAd1Fh1O2q9nIXZhDtgOPZb9K
	tVI/P0HLqi3jG7xx8rAxM+Qm2EzAhnkHgjywie1not24RNrsPd7aR4CRDaPbo8MQNd5pgD
	4lMl/wkMaPw2EM11AVnSegQ8IVIf0Hw=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=voCYCJfY;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.218.49 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c51373ae637so731523366b.3
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:56:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054166; cv=none;
        d=google.com; s=arc-20260327;
        b=bj3yxmy0cIDe8NnxCMh3LbAhLkX6IIqAjUzlv8gnK7xizUDQ9fJMoe2qhl94qp/nox
         Mm+Ob3L2e+VwHkyPNG4BL8MrntgoqnWGhxg8tZy/5bH8VyKe3n20Bs7ySbz+eE2QQpZ2
         L5Zrrpn+tFcpx0j1fUBZEXpRVP8WsRVR9rMNJGRcYzM89bFDb7Bke1QNgRZcC52eoDux
         w5Rc72wmkhwxwZ6EiXoSz9octUgZrJDAmIPVfemEEmyYwmAVDNfDqREWSATa56XbyQN8
         X9Im4qLugIJDWuTCk1ms2yM9KtWRXp7PzVHzXvzVeu0clU7rs8wD5LOPtHncidJElarY
         nryg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vGdj1Jzc2FPEOXs2AOJ7AUhJ2VdPIPp+vA3XQMfg2rQ=;
        fh=2Qzu8DyiZ22IExV6tvGYn14ueTBhtudXcBm1nhxeHaQ=;
        b=TF/h2rlJlHUypZtYrfvDwGCvmb4v2WxGataaJO+XPOiiFB8Wx8l+Po/EMYB105kc4h
         1CncVx38nkjaDq8FuZgUbP4Us+BFrVU4gLyScAaxH2GY9wJyq4Um+yBNqf+eid9NyPt5
         4weUvqWA7ycgTXwrbFq2v1LB+wGsJrUsZjkQN2NVH0bHINcSh/6SNvP0ibIMpJW2pcGX
         /l7lo5jn+L6WpjhRW0WxYC+FBQOn4puLrwBPVWVZJn6mk+sm7LgLkMawd4+ilqFX+NLM
         sGY0Awwf3gYTkVbDj3S/6qgOSAdrOG/0xZVmJGZfFgg7KHKi0Io97TmLFOoWkmlRokXi
         NTEQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054166; x=1796658966; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vGdj1Jzc2FPEOXs2AOJ7AUhJ2VdPIPp+vA3XQMfg2rQ=;
        b=voCYCJfYHgGwDxGIPpW6asfJej53PIjWfNlOfSQCNlqcEn8l4kGkD8cMz3YNPmEgoE
         ALWryczQKarTINDqW8FPQ5kOQ9iTl7gulUm+5nGaF/ezYvWX48o49oSwbfraCdQgAGHH
         MktSMiHnEkhetmxHSfJAncMW8dlrWoOBPzLaW+TCky8IoHfcjiiDovY/5Xz5OKyLmYeF
         hyPs5MC/dqn20XHe6UqBQd8tsXBeT1qr+plAA6+8hnm7nt5L99SJJPX/nYvpOatgxEOn
         VzqnRVY2ZofrM6yCdOkXDsP9tx5+WsabcgLUvu6kqmQv0XbZ16pjyQKnN2T5MYBfs+fD
         uIyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054166; x=1796658966;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGdj1Jzc2FPEOXs2AOJ7AUhJ2VdPIPp+vA3XQMfg2rQ=;
        b=C21YJzewAaWWZdONQC+lKWYKbLsu4IHvyfVZriXC7L2bpcGTyUpYbDG69uJDJtyFjB
         8DEFtlKshSLsN9rVeL3q9Mc63uZ58iAMYaTIcUAJ5AmUeVAbAke0xH6XckjPWxi3bpnB
         iJik9TAP8LhiwZ8npiXJ5Rv1QaCqW3cb+tOfKIakyZM01rFSINgPbCTl6I5fOJOL4hqa
         RCA4zkcSWFgAAvPIGmxqRMUI6WnyOPWV+vcl//Y9J8mRwzI9+wzKBq9Z35im+b33oEGB
         C/h4BG3i3ll7TZ4aKbxBKO/9z4M6ll8YL6d2Yr0qCy4BuSN5qY6yH4S7gkP7Rmo7TseE
         SyNw==
X-Gm-Message-State: APuU4Z85scoxHKj8DYcB1P8eP9beb+1pD0mZWg6yh3lnbDRfAoQ4vJ5q
	EFFmnlQjgDkUMmQiXnB/ZfcYPnV4Ukm+EX1Z+Hs4PfbIARl3lfdNZ48XRsdRQPAfcv5ufiU1OvV
	2O64AJbDtTVfQbqn+UibQ9aL3/gn/Rvs=
X-Gm-Gg: AZFdTZfz2k84fKJ89b0n+ssDD2xI04v+sWTOyM4Z3IXPn1iDuKInEaiB5Y/gdQvWokV
	zYgmqQCsXETYOpLQXIeJnfxbMHB03tVailowlcTP3EbVd4E2xXNHJmWXXevP6zO+lqsUQHTJh39
	Q3SDPV5ToZ0WNJH9NwKO5TqzETPFghiaUZShtjKjVUFwq14FHhCv73db9/46XqSL8Rga/aAKtDQ
	YQJHNEAMp+DveWJ8EDlAUra0pjQBMhlzJD0ULm0nuNXewQudNrTM5TKblUB3v46TTTuSglMzzGu
	0EO9PMOcAgB3jfCR07KYsHbdM8B+GJ+HNF2LeatSFHlDEbP/L3smt5g9obEBpO0MBS1g7u483TY
	NZDx0+eCNe8O9HD/vdF+1cXF8JJdPVdp4D3AA+apHsxHV3TLSHIszupNuFHNqDBLptXmOFw==
X-Received: by 2002:a17:907:3e88:b0:c26:1648:a06b with SMTP id
 a640c23a62f3a-c513aae0416mr2780461066b.38.1796054165690; Mon, 30 Nov 2026
 07:56:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-mglru-fg-v6-0-8ffea39934a6@tencent.com>
 <20261124-mglru-fg-v6-7-8ffea39934a6@tencent.com> <04b1403e-8c34-4045-a75f-6c40df113af3@gmail.com>
In-Reply-To: <04b1403e-8c34-4045-a75f-6c40df113af3@gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 30 Nov 2026 23:55:28 +0800
X-Gm-Features: Aa3M54qnfrSq7id4k2CWR3e5017uD6u2PbtYy1yYz8qOsNUvGAPCN5x0em4a3dw
Message-ID: <CAMgjq7AML1LeAm84P6dSA1Gd+2GxDObQf6h9_W-c9HnxVVXgaA@mail.gmail.com>
Subject: Re: [PATCH v6 07/18] mm/mglru: frequency guided workingset promotion (MGLRU-FG)
To: Vernon Yang <vernon2gm@gmail.com>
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
	Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, 
	Hui Zhu <hui.zhu@linux.dev>, Maxim Muzafarov <maxmuzaf@gmail.com>, linux-kernel@vger.kernel.org, 
	cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
	Tianyi Chen <hi@tychen.cc>, Ridong Chen <ridong.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 73333C0012
X-Stat-Signature: c34kuxbgdcdpfk36k637c9bgzi43yock
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796054167-967122
X-HE-Meta: U2FsdGVkX18XUSX+q41sax3c6Aez8wRyAnF+/nQJZLi+HPG3tQ7UYjl8DR+J4Nmf6eit2kp2MK8XYxzmtSwFNmhGgvsV/Ei+p5PIsj+40cpRgqxQeEed9cJp0b6PPw+W+LTPby/JBpRaT8+WKjF6SlCp3WQEliWJsM6X/8hU66lvB5vegtODzyMbEhMAkIliG7b3pBySyRRER/hzWFRNS8Rf/rl2tEh0KmLZ0RDLA/fzLuoos/4+aJA11DKcUzgZ1Xa8XvXDwt0VCM6ujBZyUJJ8JhoXWm2fGDisJRJnaXdH2VhwJaEerhRs+J9HHLjnEybQbvkD8E0IjK9iaGFBcBk+38apwFD1mRZA2eejH3mCqwaoLuuWd2L6xqtPEbHfqJKMXd88Hj93U8o08dULByfbr9YraXmLA/jEhkD7NdS2tdg8nUx9TMG81ipqUUcItZuGLeCdmF7jV2gYuiOX0CEBw0QeHy2cXeJqI6IvJeSG0pOBymfjkrQJDMX3MQdCySuBpKzktryc/s8qG8MeWCtomEaCdKZC+FED/Qj06R8UrdbOx0r26Zqn3Ay4NI+xCXTrX593aXHlQmJJfGrpOGm4x0RRjZWH4vK2xICpS1b6APgmunic0zwPnGQh4zbOHclI0RVaUFFWqo/xcLaWibkoFS2xiOD4e46BNd+0qQn2jjJUovnovI0k6TjKnPuKzO4ypNeJxsULDTD6/jiOtXSRsf470zdJxjUBruiJxk0dSBd1wgeJfDOCPN7YGhZ7YmOCZGf3rwP8NYrAoPXj0f8RPNOly765bxB20MhovmWMQnMxltE+D1S8YrmeyMBgJ1oWb9ecXHky5wJGgSn5VN/BRKDYYLjwihYwhJ8ZFn7oWorZ/stWR3KjkzkGvFgOxbL2hYUb9Yfn60bgdqHgWJ5X4c5Q6J0z6UeqkLgaSWtN7ASSXlkPtCn95Smt/5rCVXxRQa4BHG3preEFk6n
 zJcSQaQx
 1em8ZwSxVGYJRNJCSwFqEPl74mg724LB+BG5vqr9pf18XAxHdO06J2Wk5YhrYSnpJXt5ngW16dbruNWrHavCjQzzO2y77x+NjVI6G6HC8uU9yI63yb1sgwgq7uIbfdB/+J2aB9CIBzLsV7tDRlznm2QunvMzpq3wAO81lOPh9bNuQgKXdF7rR6CHaED1BPi9pdBvhfqgAk8eqWw6DAxQ8dt2We3SGruOywSV1reYlAb2ghJ82tmo80YflWNIHz4JjDEyHYXF/UJKSY3alF8WeMOA7eh0b0dTTXpT+XAOhNqPZheiJT5m92yHv9D96q9RYUt8PbF3Ev6meBVXz0z0ZsraViS6uMmGNdrWvbULIxqNmQ+NH3+fKBgY36uO3uO+70qkIjUA7jPWkt+jKq2ePltb8sZJ1fjUtEvevlAsGetprMNEtFdjrZX5hAn9lQc5Iam/MjufEjeFxQ0iLo8fiMAGtMIjS+LvfLHEAQ2f4xZzxZTJ89vp0W8TFEivdDEVBd+3NuMfNEXoSO/P4xghDX1JQyJ7a+3+1z4Pyu4eGd2DCZvhczdRI8X57Hf4NE/h8AAqA/1dyUXHuET0zirkfxuZ4XpT6EM6smDiXzXYFpkIzCJeqC3FtwFaREOWXJazXW0tQDsrGdv4UT3HINi1mz23dI0wqtXP0Am5KK2XVgdSJpgkLZEOzlgiOkR8WNGMQL9AMz8bPiMnSM7FFXiotw+Bsc76OIqwkh+g+iK4lnUVpB710nAi/UAk5YA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:43=E2=80=AFPM Vernon Yang <vernon2gm@gmail.com> =
wrote:
>
> On Tue, Nov 24, 2026 at 02:52:59AM +0800, Kairui Song via B4 Relay wrote:
> > From: Kairui Song <kasong@tencent.com>
> >
> > [...]
> >
> > diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> > index 4e85bb520f76..27ba7fa6ddd6 100644
> > --- a/include/linux/mmzone.h
> > +++ b/include/linux/mmzone.h
> > @@ -453,57 +453,103 @@ enum lruvec_flags {
> >  #define MAX_NR_GENS          4U
> >
> >  /*
> > - * Each generation is divided into multiple tiers. A folio accessed N =
times
> > - * through file descriptors is in tier order_base_2(N). A folio in the=
 first
> > - * tier (N=3D0,1) is marked by PG_referenced unless it was faulted in =
through page
> > - * tables or read ahead. A folio in the last tier (MAX_NR_TIERS-1) is =
marked by
> > - * PG_workingset. A folio in any other tier (1<N<5) between the first =
and last
> > - * is marked by additional bits of LRU_REFS_WIDTH in folio->flags.
> > + * Each generation is divided into multiple tiers. A folio's reference=
d
> > + * count maps to a tier as shown below (with one extra refs bit):
> >   *
> > - * In contrast to moving across generations which requires the LRU loc=
k, moving
> > - * across tiers only involves atomic operations on folio->flags and th=
erefore
> > - * has a negligible cost in the buffered access path. In the eviction =
path,
> > - * comparisons of refaulted/(evicted+protected) from the first tier an=
d the rest
> > - * infer whether folios accessed multiple times through file descripto=
rs are
> > - * statistically hot and thus worth protecting.
> > + * MGLRU (frequency guidance)
> > + *  Refs  Tier  |- Refs: observed accesses, capped on promotion.
> > + *   0      0   |- Mostly cold pages, readahead, etc. [1]
> > + *   1      0   |=3D LRU_REFS_REFERENCED: Used at least once. [2]
> > + * -WORKINGSET-+|- Workingset floor, unless explicitly reset. [3]
> > + *   2      1<-+|=3D LRU_REFS_WORKINGSET: Classical workingset, access=
ed twice, protected. [4]
> > + *   3      2   |- LRU_REFS_PROTECTED: Protected workingset, promoted =
pages capped at here. [5]
> > + *   4      2   |
> > + *   5      3   |- The tier here is MAX_NR_TIERS - 1
> > + *   6      3   |
> > + *   7      3   |=3D LRU_REFS_MAX: Promotion candidate. [6]
> > + * -PROMOTION->-/
> >   *
>
> Excellent design! Unifying the scattered PG_referenced and PG_workingset
> bits. Thank you very much for your hard work.

Thank you for the review and comment!

> >
> > [...]
> >
> > +/**
> > + * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote=
 it.
> > + * @folio: The folio being accessed.
> > + * @flags: The type of ref: FD access, or mapped access optionally wit=
h
> > + * executable access.
> > + *
> > + * Used by both cache access (flags =3D=3D 0) and page table access (f=
lags =3D=3D
> > + * LRU_REF_MAPPED, optionally with LRU_REF_EXEC).
> > + * Context: The caller must keep the folio alive by a reference or the=
 page
> > + * table lock of a mapped folio.
> > + */
> > +void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
> > +{
> > +     int max_gen;
> > +     int type, refs, old_gen, gen;
> > +     unsigned long new_flags, old_flags, max_seq;
> > +     struct lru_gen_folio *lrugen;
> > +     struct lruvec *lruvec =3D NULL;
> > +
> > +     type =3D folio_is_file_lru(folio);
> > +     old_flags =3D READ_ONCE(*folio_flags(folio, 0));
> > +     do {
> > +             new_flags =3D old_flags;
> > +             old_gen =3D lru_get_gen_flags(old_flags);
> > +             refs =3D lru_get_refs_flags(old_flags) + 1;
> > +             gen =3D old_gen;
> > +             if (old_gen < 0)
> > +                     goto out;
> > +             /*
> > +              * Lock the lruvec if the folio is on-list. We are alread=
y
> > +              * doing lazy promotion so in theory we don't need this,
> > +              * but for now, concurrent aging would still corrupt the
> > +              * size counters.  This is a temporary limitation and
> > +              * will be lifted very soon, so the lock here is not a
> > +              * performance concern.
> > +              */
> > +             if (!lruvec) {
> > +                     lruvec =3D lruvec_live_lock_irq(folio_lruvec(foli=
o));
> > +                     lrugen =3D &lruvec->lrugen;
> >               }
> > +             max_seq =3D READ_ONCE(lrugen->max_seq);
> > +             max_gen =3D lru_gen_from_seq(max_seq);
> > +             if (old_gen =3D=3D max_gen)
> > +                     goto out;
> >
> > -             folio_set_lru_refs(folio, 1);
> > -             return false;
> > -     }
> > +             if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
> > +                     /* Promote second page table access or executable=
 */
> > +                     if (refs > LRU_REFS_REFERENCED || flags & LRU_REF=
_EXEC)
> > +                             gen =3D max_gen;
> > +                     /* First access only defers eviction of an old ge=
neration */
> > +                     else if (lru_gen_is_old(lruvec, type, old_gen))
> > +                             gen =3D (old_gen + 1) % MAX_NR_GENS;
> > +                     refs =3D min(refs, LRU_REFS_PROTECTED);
> > +             } else if (refs > LRU_REFS_MAX) {
> > +                     /* LRU refs counting overflow, bump the gen */
> > +                     gen =3D (old_gen + 1) % MAX_NR_GENS;
> > +                     refs =3D LRU_REFS_PROTECTED;
> > +             } else if (lru_gen_is_old(lruvec, type, old_gen) &&
> > +                        lru_refs_is_workingset(refs)) {
> > +                     /* Defer eviction of just accessed workingset */
> > +                     gen =3D (old_gen + 1) % MAX_NR_GENS;
> > +                     refs =3D min(refs, LRU_REFS_PROTECTED);
> > +             }
> > +out:
> > +             refs =3D min(refs, LRU_REFS_MAX);
> > +             lru_set_refs_flags(&new_flags, refs);
> > +             if (gen !=3D old_gen)
> > +                     lru_set_gen_flags(&new_flags, gen);
> > +             if (new_flags =3D=3D old_flags)
> > +                     break;
> > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flag=
s));
> >
> > -     /* Promote on second access */
> > -     if (folio_lru_refs(folio) > 1) {
> > -             folio_set_workingset(folio);
> > -             folio_set_lru_refs(folio, 0);
> > -     } else {
> > -             folio_mark_accessed(folio);
> > -     }
> > -     return true;
> > +     if (gen !=3D old_gen)
> > +             lru_gen_update_size(lruvec, folio, old_gen, gen);
> > +     if (lruvec)
> > +             lruvec_unlock_irq(lruvec);
> > +}
> > +
> > +/**
> > + * folio_inc_lru_refs_walk - Update the folio's LRU refs and lazily pr=
omote it.
> > + * @folio: The folio.
> > + * @lruvec: The lruvec the folio belongs to.
> > + * @vma_flags: The flags of the VMA being walked.
> > + * @new_gen: The gen the folio is moved to; may be unchanged.
> > + * @type: Returns the folio's type: file or anon.
> > + *
> > + * Similar to folio_inc_lru_refs(), but for the page table walker and =
the
> > + * look-around. The LRU size accounting is batched by the caller for
> > + * better performance.
> > + *
> > + * Return: The old generation the folio belongs to if the folio is sti=
ll
> > + * on the LRU and not in the newest generation, or -1 otherwise. -1 me=
ans
> > + * the folio should not be promoted and @new_gen is not set.
> > + */
> > +static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec =
*lruvec,
> > +                                const vma_flags_t *vma_flags,
> > +                                int *new_gen, int *type)
> > +{
> > +     unsigned long new_flags, old_flags =3D READ_ONCE(*folio_flags(fol=
io, 0));
> > +     int refs, gen, max_gen, ret;
> > +     unsigned long max_seq;
> > +
> > +     do {
> > +             max_seq =3D READ_ONCE(lruvec->lrugen.max_seq);
> > +             max_gen =3D lru_gen_from_seq(max_seq);
> > +             gen =3D lru_get_gen_flags(old_flags);
> > +             refs =3D lru_get_refs_flags(old_flags) + 1;
> > +             *type =3D folio_flags_is_file_lru(&old_flags);
> > +             new_flags =3D old_flags;
> > +
> > +             if (gen >=3D 0 && gen !=3D max_gen) {
> > +                     ret =3D gen;
> > +                     /* Promote second page table access or executable=
 */
> > +                     if (lru_refs_is_workingset(refs) || is_exec_file_=
folio(folio, vma_flags))
> > +                             *new_gen =3D max_gen;
> > +                     /* First access only defers eviction of an old ge=
neration */
> > +                     else if (lru_gen_is_old(lruvec, *type, gen))
> > +                             *new_gen =3D (gen + 1) % MAX_NR_GENS;
> > +                     else
> > +                             *new_gen =3D gen;
> > +                     lru_set_gen_flags(&new_flags, *new_gen);
>
> I see that when folio_inc_lru_refs() sets gen, it checks
> `if (gen !=3D old_gen)`, a similar check may be needed here as well.
>
> > +                     lru_set_refs_flags(&new_flags, min(refs, LRU_REFS=
_PROTECTED));
>
> The old refs may also already be equal to LRU_REFS_PROTECTED, do we need
> to check that as well?
>
> But I also looked at the implementation code for
> lru_set_gen_flags()/lru_set_refs_flags(), which are simple clear/set
> operations, so I'm wondering whether the check is really necessary?

I tend not to bloat the code too much for too trivial optimizations..,
aging produces new gen, so a next aging is very likely to have to
promote privous folios IMO :-)

>
> > +             } else {
> > +                     ret =3D -1;
> > +                     lru_set_refs_flags(&new_flags, min(refs, LRU_REFS=
_MAX));
> > +             }
> > +             if (new_flags =3D=3D old_flags)
> > +                     break;
> > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flag=
s));
> > +
> > +     return ret;
> > +}
> > +
> > +/**
> > + * folio_inc_lru_refs_isolated - Update the folio's LRU refs
> > + * @folio: The folio.
> > + * @vma_flags: The flags of all the VMAs that referenced the folio.
> > + *
> > + * Similar to folio_inc_lru_refs(), but the folio is isolated.  Only u=
sed
> > + * on mapped folios upon the final eviction RMAP walk. Since the folio=
 is
> > + * isolated, folio promotion needs to be done by the caller.
> > + *
> > + * Return: true if the caller should activate the folio, false to put =
it
> > + * back in an older gen and wait for a second chance.
> > + */
> > +static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma=
_flags_t *vma_flags)
> > +{
> > +     unsigned long new_flags, old_flags =3D READ_ONCE(*folio_flags(fol=
io, 0));
> > +     unsigned int refs;
> > +
> > +     do {
> > +             new_flags =3D old_flags;
> > +             refs =3D lru_get_refs_flags(old_flags) + 1;
> > +             lru_set_refs_flags(&new_flags, min(refs, LRU_REFS_PROTECT=
ED));
>
> When the old refs already be equal to LRU_REFS_PROTECTED, the following
> checks may also be needed.
>
>                 if (new_flags =3D=3D old_flags)
>                         break;

Same here I'm not sure if this is likely, folio_inc_lru_refs may hit
folio in newest gen with max refs frequently, while here we are
evicting cold folios.

>
> > +     } while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flag=
s));

But I think we really need to have a variant of try_cmpxchg later, to
skip the barrier when the old equals the new, speculatively.

Anyway, really thank you for the careful review!

