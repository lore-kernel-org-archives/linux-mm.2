Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A0B6606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 10:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=moBSFtF6
Received: by kanga.kvack.org (Postfix)
	id DA9FE6B00EF; Sat, 19 Dec 2026 05:23:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D5AE26B05B0; Sat, 19 Dec 2026 05:23:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C242D6B05B7; Sat, 19 Dec 2026 05:23:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8CE956B00EF
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 05:23:49 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5A43CA0C1E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:23:47 +0000 (UTC)
X-FDA: 85560346494.25.38E11AB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id AA1021C0017
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 10:23:45 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=moBSFtF6;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797675825;
	b=cRIcda6hKcHfyj5MAYshd/MTOyUztS3xLqWauvVX+/odfmgmqsQZ/iXfK8MunLB+as8Euv
	Js1ZbHfThIqi66QAhc5619F7j3TbtJYlCDeQVXoYi9tcUMVz696pVbezxj7eeYg4Hdv3CF
	UhKWcrj81jSlVcqoApDgrBBIJDg4r/M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797675825;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iQ+Nj0Le0tGZJm7/wgzTl7byz/KJQ5EGpsvmLsfKYxU=;
	b=0/WIZDovO4tZJfcCG8kHWhZTJ6kH+sbh0Mn46BNzosLtjcF7zHd7TyCk7RYbWLFt0vQhNs
	e1pWvrHn4qzorki5tuPOHwGzrkKoMTJbTYy7MR17prP9QmLF1RAkcF57Z9RtUp5bNqj/CK
	tksUvXFQgUmgnVeNL091kAfTnSygekY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=moBSFtF6;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1032760576;
	Sat, 19 Dec 2026 10:23:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8444C1F000D9;
	Sat, 19 Dec 2026 10:23:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797675824;
	bh=iQ+Nj0Le0tGZJm7/wgzTl7byz/KJQ5EGpsvmLsfKYxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=moBSFtF6S6LX2ZgnH4GKovupE/HTbr26VBRhodiktN0MPy8I8LbyRttFZCJoxDbfF
	 NKDYKisfRz7g4UeukIJVWnB79DvpVa5skj2hJzQWUzWzSVm59Q9aNsPDwhZqm77M/0
	 nZ093csGi8qRKmyhvq80/zYE9AxQ+Ae9tiodX9Nrt1kbQuAGS6H+kqsabDYoBUPEJ0
	 kCZsCcphlWkiSUu/2ncxnRsVBVYirJN4k/YI/XaJQG4Y8AN3o16s7Lcd42Aamw8BwT
	 olR3SU+aaya5hw+x2/rB19q9oZa6czm1NGPIHBzOlaOnMsKnX0sCDo7BrHH5bb+SZi
	 pUR2FQTCm0PgQ==
Message-ID: <sashiko-outbox-279339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/mglru: clear the idle flag on folio accesses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aveline Noir" <jm5905938@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Axel Rasmussen" <axelrasmussen@google.com>, "Barry Song" <baohua@kernel.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Baoquan He" <baoquan.he@linux.dev>, "Brian
 Geffon" <bgeffon@google.com>, damon@lists.linux.dev, "David Hildenbrand" <david@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, =?utf-8?b?SmFuIEFsZXhhbmRlciBTdGVmZmVucyAo?=
 =?utf-8?b?aGVmdGlnKQ==?= <heftig@archlinux.org>, "Kairui Song" <kasong@tencent.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Lian Wang" <lianux.mm@gmail.com>, linux-mm@kvack.org, "Michal
 Hocko" <mhocko@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Oleksandr
 Natalenko" <oleksandr@natalenko.name>, "Qi Zheng" <qi.zheng@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Kairui Song" <ryncsn@gmail.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "SJ Park" <sj@kernel.org>, "Steven Barrett" <steven@liquorix.net>, "Suleiman
 Souhlal" <suleiman@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Wei
 Xu" <weixugc@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Yu Zhao" <yuzhao@google.com>
In-Reply-To: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
References: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 10:23:43 +0000
X-Stat-Signature: qxhw76z659e794j911frmgsn8646k6up
X-Rspam-User:
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: AA1021C0017
X-Rspamd-Server: rspam01
X-HE-Tag: 1797675825-419425
X-HE-Meta: U2FsdGVkX1+FRmgqPnQ/oa0dEe6OsL1XD+YMNWuR3nFJtzHdhzJKqkk1TlDzJe3sGvM9mEHzv5yMO9QMT1jlAPjOYuw16jy0JAKSeF3Jbt0C08E0zsOyQcZg7oI04EOqwpyhthhF92xy4RZpELdnuCNWL4llkWOplUiNyNP5WjEM+D7nHy7w9iVPcInA1l1ErPj7RzkDlXoeh29ExbiPHRFKdwKGk0wVPUmR0aDsZZsr5iMkoGanQIZuSbtXZGLTECjSNwOb905NxlcI8Xt8kF+b6lGj4Vr9gJGadVvoJfwAj/YZEmIILbzyWEiOc8Px+ZHqXcWuV9PILo4lntCEGtGKpVTHD6fmOvNiltVp0Lw+OEa6rtNcPuaHyALjCZlur4YOGBMxM4cCtW9yXYLl4kHZc1Vc1SJj5+F3qOcNmLiSAfkUk/y826upVKxTAjLeAM4xm5XDIn/U7y842e/ITcgpS+HEvvtytN/Kcmc03c5u/K2gY/VgDqfgQ8AYAEzMsIv/Sv6UwVHM+rj8F75z4vZtm486UlcaG9oo3MYYj4nNk/tksrRZcRbazCOb2cX1VIB4dcmQkedz9HVqP3pqlVvqB6bXBGE2x7gGPYLe+I6kY+OynVxqJEgOUz18Sx8epPlLStNMDmKKrrF1zK2MGbhQa1sepKgR38sVjzdv+J8aJCAO77AqVLcKDEMeV6/gd8gohKONtDXy0Y2LLcqEvBbty2uoMf1wIsFF9PGBg3aZsUsJn4LM4jYApYpxk6egVga/nBudialrGMsVlBpVvPXTwwymwqmibEAdlNLL/gz0pp4ctAn9lZrGIpZ6Q/iS1J4nHmdTXQ3SKidsuzDqhtLrsVRT2O8pi9s2+fy5bIhjQmgFqy9poT4hQmcsZ3/xbsKfGKKsBnEsGX4qeWIBxzN9L1iBW2TMrtb1D6+mMwxDfB5IOCbfDiUtwmvq39NO2R0zuqQwyCOYQEADnvI
 ZF2Z9Gau
 yPF3jiGRkTEN+nww+LZ1lZg2xM4KOTumpP8QXboEAuaLHwkmTmKvItw1vVjXwtDzE0lMKL9RW13/WfpxibpfiLGSeWiNVpw+Hg342AhWnqmoxYa2HP3/q30PSpjn0UTCzwhztZ5JQghk7Kz1FzawU2ppANIVCIMhs32lFCURxomCZBXUKT+qWAIK4E5lRV8ZkOvetAyoht0VLYhq3km5SE2kXOfCKmADMZuj2Ez3IbKNs2FO1TZPSR0JgxMobLF3Fm0256k3GP9RX2p/2Ui7icqMTasR4EHXImsQXUZK0Ac4uJvIvAU+fff52Kip4xIzaEy+mueozg4nHu+OaH46HaUy00rQspmLVrT0t97rSE8z0iJjd1uZQ/qKJ8Z7cwP9L43g8TnbrxxYQPSx+XR3OXeQPe0lOavxJj4Fi09KECFvHOj+06G47IudjOg3OF0tvBXQTrXNQg5obLVB0Dnzjl8XwadUqE0bd6VquPAsC7Y4xfWAQdK8fNp9LdrASdNeS1O6apo+L1YnKXsYoAOM8RD9NnYf7R+5A9SQlMGmSDc5K7+IrRQBVYrk7n2SCSOUioW6jMxjVMEUnmcR8ISLHTDiuWTHpoOArOSD3nKyV+lFDQpoI1sPCAhk0FEyRVf4dvB7fA+1gzu9fbCqUacZaQy7N816JI6vwOjcJisol1lcwY9aJESsSnM9jARW1+85yy5amMx68TV4evq7QugEXs4lll2L2hFpMKTW3zcV/Fzfnagcot6Ohi4kbKiNxm1cESvyo7rOMrtUJtg1WMcRaXdLZZFaPuc+/MuSR0ZMZq3rZoasPoEt969NQkilFWDKNoFbsDz+Y9aoevgrsJCm4B+wwonFLRa0iEhG3cfNKfZL9/qCrJ1faIRRMIeqvLY2K944k
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/mglru: 32-bit page_ext lookup inside folio->flags
  try_cmpxchg() loops
--

commit da7603580376277b78c59f787713de0888d23de8
Author: Aveline Noir <jm5905938@gmail.com>

mm/mglru: clear the idle flag on folio accesses

This commit clears the page idle flag on MGLRU folio accesses in
folio_inc_lru_refs() and folio_inc_lru_refs_walk(), as well as in
folio_mark_accessed() for unevictable folios.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 6dd70ee192253..b7542c7591aa4 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -856,6 +856,17 @@ enum folio_references {
>   * LRU_REFS_WORKINGSET independently to make full use of tiering.
>   */
> =20
> +static inline void lru_clear_idle_flags(struct folio *folio, unsigned lo=
ng *flags)
> +{
> +#if defined(CONFIG_PAGE_IDLE_FLAG) && defined(CONFIG_64BIT)
> +	*flags &=3D ~BIT(PG_idle);
> +#else
> +	/* On 32-bit, the idle bit is stored in page_ext. */
> +	if (folio_test_idle(folio))
> +		folio_clear_idle(folio);
> +#endif
> +}
> +
>  /**
>   * folio_inc_lru_refs - Update the folio's LRU refs and lazily promote i=
t.
>   * @folio: The folio being accessed.
> @@ -929,6 +940,7 @@ void folio_inc_lru_refs(struct folio *folio, unsigned=
 int flags)
>  		lru_set_refs_flags(&new_flags, refs);
>  		if (gen !=3D old_gen)
>  			lru_set_gen_flags(&new_flags, gen);
> +		lru_clear_idle_flags(folio, &new_flags);
>  		if (new_flags =3D=3D old_flags)
>  			break;
>  	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
> @@ -1071,6 +1083,7 @@ static int folio_inc_lru_refs_walk(struct folio *fo=
lio, struct lruvec *lruvec,
>  			*new_refs =3D min(refs, LRU_REFS_MAX);
>  			lru_set_refs_flags(&new_flags, *new_refs);
>  		}
> +		lru_clear_idle_flags(folio, &new_flags);
>  		if (new_flags =3D=3D old_flags)
>  			break;
>  	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));

[Severity: Low]
Should the 32-bit page_ext idle clear be hoisted out of the try_cmpxchg()
loops?

On 32-bit builds with CONFIG_PAGE_IDLE_FLAG and CONFIG_LRU_GEN, the idle bit
lives in struct page_ext rather than folio->flags.  folio_test_idle() and
folio_clear_idle() therefore perform out-of-line page_ext_get()/page_ext_pu=
t()
RCU lookups without modifying *flags.

Running them inside the try_cmpxchg() loops widens the cmpxchg window (also
extending the page table lock hold time in folio_inc_lru_refs_walk()) and
repeats the lookups on every retry.  Hoisting the 32-bit clear outside the
retry loops runs it once per call while keeping the 64-bit mask inside.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-mm-mglru-c=
lear-idle-v2-1-a582530ed932@gmail.com?part=3D1

