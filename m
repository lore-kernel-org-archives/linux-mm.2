Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C7B6606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNG2d2iW
Received: by kanga.kvack.org (Postfix)
	id 900BD6B00EF; Fri,  4 Dec 2026 08:26:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D8896B05B4; Fri,  4 Dec 2026 08:26:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 814FB6B05B5; Fri,  4 Dec 2026 08:26:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 182296B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:26:14 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A6DBCC03E3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:26:13 +0000 (UTC)
X-FDA: 85506374226.21.430B2CF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 0E52012000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:26:11 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eNG2d2iW;
	spf=pass (imf29.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796390772;
	b=6XkMjOoNe9p26vkPXa/wgWUJpea8jgL7ehC0VLmuz9+Pl8hcRLc3W6ieMCAnWDBMl5NRpT
	E1FCZwwMjzGF0BtDYHNf49qFONFs6gs3euDvTuJ5WcJ26AE2Rmw9tJDSGsjO2eWcBAOpzh
	kUErOZ3x9LeUjkWpEvjwRxEQjNbWkCs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796390772;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/Ffr78ZLI17yCOi4ZJf+HFLrua58KyNPeeyJQuWJdHQ=;
	b=LTzahzjEw0H5VmRj0n4FXLAjnn2Ru5uZ9v3A9r2B9bzuFW2cvB0VJBK1YhzOR7wYu8Emrs
	xTvxA+wbHfNGqCjqzeIqW+UZL66YOLChwZy0TR8B4qfVWosE4LgtRWPYuUkQ29bsSIy9Bq
	Dz151q67VF3FPE2vPOpj0I3XceFOms8=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eNG2d2iW;
	spf=pass (imf29.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D49863417;
	Fri,  4 Dec 2026 13:26:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F5E91F0092C;
	Fri,  4 Dec 2026 13:25:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390770;
	bh=/Ffr78ZLI17yCOi4ZJf+HFLrua58KyNPeeyJQuWJdHQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eNG2d2iWg0XhCIfiagfASGPyvzxSBbgG6N7FirJr7jVxiD98E4wFBMh0gZMpSCoon
	 2ZZPYmCWbdUv7Egz3YNed4wJmONuRrfEur3FTbmKV6KXQu9aw/Fq5lT3QsHCKvW2C1
	 W/YG5scWgz552ztPuCqVUt/lt6tx6mEMguye4kxAWgJ9jy4BDVOnjHWjxf3L3Ehhvb
	 /X24MSWtB2cZoB3gCw/aGfkjcUWHEiXukMIJ6JPyG6DmwmsnZnfDQy9QFun9Sx5Ztc
	 6NnbxTt2+U2KpVMUl7/bpLrp9r/BZd17SqYqFeOI1bSCVvVYVtgYbp7Cp3Ci4LTCgk
	 HNLJ0d+nk2YrQ==
Date: Fri, 4 Dec 2026 13:25:56 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Kairui Song <ryncsn@gmail.com>
Cc: Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Hugh Dickins <hughd@google.com>, SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
	Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
	Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
	Xiang Liu <liuxiang.277@bytedance.com>, Ehab Ababneh <ehab.ababneh@intel.com>, 
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Lian Wang <lianux.mm@gmail.com>, 
	Joanne Koong <joannelkoong@gmail.com>, Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, damon@lists.linux.dev, 
	linux-doc@vger.kernel.org, Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v8 14/19] mm/madvise: adapt for LRU refs based operations
 for MGLRU
Message-ID: <axK_Nog6MjDXGHqx@gremlin>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-14-64f81c876c15@tencent.com>
 <axKudfuJamQd_i0G@gremlin>
 <CAMgjq7AZDLegZRjEXNkBEw9=33Tp_qbHbTPdN9GYDRdRXvDaQg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAMgjq7AZDLegZRjEXNkBEw9=33Tp_qbHbTPdN9GYDRdRXvDaQg@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 0E52012000E
X-Rspamd-Server: rspam03
X-Stat-Signature: obq69p6ydkfwqg4nudp4rywi8k8ssqeh
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796390771-311337
X-HE-Meta: U2FsdGVkX19I1YrvwxwgYL2vtxPJN0567lXaiPvXqfEFlVkfs2anI2t+n3NpjxpFtGo7j/+QTLo4hBdekBH6RkGU8zaZ7zSWZGr6g2IkiRKjLk4aSGvojGf2o4L98kvvxh5+HvcfIi8XsLkY+9+m9kPr/O+NTNdXYQ0ipjupttbpB5VXL7WY9DiUsk0+PvaUPrvnNuvS8PLaiTo58jrxwGh3o5j8EWweMixoZasGM9311bAxMmUEo3Jc/u3yFmZEYFdBHp46t+jblQkIYQtcymzzHM7TvQ+IvaAcc+ZtpTbfzuXan0jlEQe75DD9Q8MgcOgrOsC9RjNbNJK+wp7EweWhhehm5zMoVwfrExcOpRl9c9oIfV1/zxK2SLkG1wpO3eFyY4LWEbjpQdTaDpa2lzCC2Sxf3PB6iee5IThLbRfjxmQkcADRP0fSPetwIO7rKAfz8BH8I5iYs7Zzwpet3wQyOK+erwG1ReW3AyOm5hWoBt2+O5uhBJM4CxBAI/sU97DOnqlD7qX/9j3j03+NkJU02xrMAQpkBe4y86Bz/eBrOs+TJIMGacbVmv1NovQ58hw+aMbrH3+mtG9XsCwKeJnHas+HpZ8EpY7hbUnmXrm7MldbGF7u1Wnh0o8l4Rara1i6ZMH3hTZGlffc4cXj2cSjkzghOgCAbCn4KvWRGKcRFAy30YROs5g9HyXjESp8aCbzYChZOvHMWpr16rBu8Pu4zTOM5mrYDTk0fuN3Q+kdjamzgWtUVcjWgPhXk49K5BdIUwIF2XqvKe2B55zOY1iZgWiTiQFoJ8/efwZGXl4tW+Rzt1x/Mp/zRuTG/V7vliPTFLCw7di2+1poNbqDFS4SgG/hopWDTLDJ4Nda7kj+yOpDFCkS18s7RqdYPyOr1S2YF12hgk++4VNmYkfG/saFpr4sUc6y9nOig1Bnjp9BKlOF1LMgDR1RU8Z6LCz0o6h37bLA8mFD7FXSSBc
 fYOvIN1n
 aBMnTjxNld/QXkz4yy4NirZKGPzYRnbaKQJvmYpt/SXhEVEApR158b3/9Slq2FK0iI+RhmY23RGVcwPzvtcQOJimp1l7H2NHU8Ll20rHyceK4UNbmDl/udtmKc6KgEmUnnKiysbpgvWoTYERUOO7+sKnF7rRb7FtSNmUxu6uRSx/XFKJV3inpez8yXL9EDbMvma5wJNkRpsRcr++5myiD1JFi6cT4prcmuMsUfrInHIDl+/wGFeeH0X/hRr/it/Lr0sNUyAk7dcAa3tv4tUZsPmtUE2xxYocnz8BkVCOjtxBV4leRL5w7JzrZ5Wb5c8BBZ1VKhvSP9ItLh26LcS9rakVlLqXFvs1WAEkEeldiS1Hb7ST/wfR5ttl7ADMTOG1g9AGSktI9NxGMKZF2yJpmbJ89vFO+VGRfqWVJemQdMahEA0FKN1YGSCpwzfQh4Mv7XqJfx4LSQ5hDu3JKIQcyawzKvI9Jei0zmyD02izDIlds1vHPqE4lJ5i0YQoxjPldUYfmEssrb6tyfONI7kNnnFL4vyEamCznJTOr25ZtWoNVt1pTth1IF/Bj2kfg0bhdr4+ax+UMAc5Uxb8ZS5dKGvYO8dJFgc1dLGJrSaRpTgokKxIZYGUtL0vYmW34qwOoMo4a/GJv40wOj++5Bpcmp8PpdkS3K8emeqtI7pDQYcCwpUWMpKdsnjcTAoPbWuVkQ6SvcmSCgHNuVg4DRnq5W2tkX20dIzCDwoOqw+qKzunc+/hUeNMt4/VwufvAKLTjasSi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 09:11:19PM +0800, Kairui Song wrote:
> On Fri, Dec 4, 2026 at 8:19 PM Lorenzo Stoakes (ARM) <ljs@kernel.org> wrote:
> >
> > On Fri, Dec 04, 2026 at 01:02:45AM +0800, Kairui Song via B4 Relay wrote:
> > > From: Kairui Song <kasong@tencent.com>
> > >
> > > For the active/inactive LRU, madvise clears PG_referenced so that one more
> > > access is not enough to reactivate a folio, and keeps PG_workingset on a
> > > folio demoted out of the active list so its refault is still accounted as
> > > a workingset refault (PSI).
> > >
> > > MGLRU keeps that history in the folio's refs count instead, which now
> > > lives in PG_referenced, PG_workingset and LRU_REFS_MASK, so writing to
> > > those bits directly corrupts the count. The two hints want different
> > > things:
> > >
> > > - MADV_COLD resets the count in folio_deactivate(), which also requests
> > >   deactivation.
> > > - MADV_PAGEOUT clears non-workingset refs and caps the rest at
> > >   LRU_REFS_WORKINGSET after isolation, before handing the folio to
> > >   reclaim_pages(). The hint marks the folio as cold, so the
> > >   eviction shadow records the capped count and does not inflate the
> > >   eviction/refault counters of the hot tiers that drive aging, while
> > >   folios at or above the workingset threshold keep their PSI
> > >   classification.
> > >
> > > PG_young is cleared for both LRUs as before, so the referenced walk does
> > > not count stale history as a recent access.
> > >
> > > Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> > > Tested-by: Andrew Morton <akpm@linux-foundation.org>
> > > Signed-off-by: Kairui Song <kasong@tencent.com>
> >
> > It'd be nice for us to figure out a way eventually to make this modular re:
> > reclaim backends.
>
> Don't worry, anything that looks not so nice here won't stay for too long :-D

Awesome :)

>
> > The implementation looks sensible and you're breaking things out sensibly also
> > so not objecting to it though :)
> >
> > Also hopefully Gregory's rework of the cold/pageout bits can make this even
> > nicer (I realise I owe review on that, swamped etc. :)
>
> Totally understandable :), BTW, any spoiler available for that rework?
> I have quite a few ambitious plans for maybe related parts, mostly
> included in the cover letter and previous discussions, hopefully,
> there won't be too many conflicts.

Am thinking of this series, it's on my TODO for review but my TODO is
infinite... :)

https://lore.kernel.org/linux-mm/20261014183024.2075709-1-gourry@gourry.net/


--
Cheers, Lorenzo

