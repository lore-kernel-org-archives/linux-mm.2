Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F31A606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6HSV6iH
Received: by kanga.kvack.org (Postfix)
	id 5AE086B05B4; Tue,  8 Dec 2026 07:58:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 585126B05B5; Tue,  8 Dec 2026 07:58:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49BAC6B05B7; Tue,  8 Dec 2026 07:58:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 24F536B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:58:41 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9C54540C62
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:58:40 +0000 (UTC)
X-FDA: 85520820000.12.26A7F68
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	by imf08.hostedemail.com (Postfix) with ESMTP id B82D016000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:58:38 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=e6HSV6iH;
	spf=pass (imf08.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.52 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796734718;
	b=Ar1jVxf5KpgL8MU57rFlbH3PsDOmgFqQvwyiinfuyrWo6SMrn7daLazEjOW05iUhRjyEra
	5eqL97xx2MSE930OKrB3ftjTDbguFoyM0Hd6k6oFK2mMu2u0PJ8T1iQuqn5xvp9MhuU8z3
	Dqf/PenrdMqyCzTXpRYdAo2qQ2/zqb0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796734718;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p0ZbIbJ1FnojOqB4zGiSDIBA2E67vIoqW+AB1T9fACs=;
	b=vvcHVLjA7FUFRS9RVBNh+tnoHICU6oIBxmeSXrEMjFMFVEF4XDOrUUAgodOUsCw6WdgtOE
	PEnV0Gk1oELIfReNE3sBFCWu0V9IoxAE1k4PSZmSWIIXJ2HeXtRS8JLu0tYZaQk1vRH0AK
	hqld5BPThHqWF609exD9iNqOAcZA/zg=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=e6HSV6iH;
	spf=pass (imf08.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.52 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4d3796f9f13so2539471fac.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 04:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734718; x=1797339518; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p0ZbIbJ1FnojOqB4zGiSDIBA2E67vIoqW+AB1T9fACs=;
        b=e6HSV6iHmCWbsdSKnlUun5d21aFcfi4Pn8rjTTYLcllNEJ1hz6xSO6YesgZYzBOk6I
         M30ASgIFmmsCzObO+EVNkzTj/v1qqDjCvQKatTItluzo/PLQcBT7eABzYV3WqiBxr0tw
         Anm0yynXbN77C2e4+nDMBeY9jjKZytkFUCM4UR+p6hj1r1aKWcGu6etCn7djuUtrC61R
         um+la4siOKX1ijdNVrpOsik0wUa0jmyHAX7Rner6HbGr2diEWm4ldeVTwoZNs+hVV/xj
         75SdBkKEhIJfFdRK+qAUpeA1F2EISlUxeXSFBI59JpWJf9dT7KH/xkKbuvbdXAGzpqxj
         04/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734718; x=1797339518;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0ZbIbJ1FnojOqB4zGiSDIBA2E67vIoqW+AB1T9fACs=;
        b=vmM8bLsqodEg9dT2/RkPwMGjT2XUDvO9HtMTZlmxM8rkpQT0E3i6I8KZIg4cbbDBoc
         NJJLYPkJldwAJ4+QeNV8aeScKZTB532HwivcZhINZhTtdYindFrtfMxZY827VehoyeAh
         sYm0Os+bdFaMN4gGfm7BlzEftcwVC63/4UyPl6dLfWCFLiXAumT55zwtfuW2gh7AwEKN
         iaed6FreEAocij1ZZC0VvX5iyDa+vxtq7alCv1MhRYJSdpWJoOhnZx3YNmUSeH/PU2Lb
         BVQC/c/D4xWaHR5bQtZMtl2FzsNIX6X4bztmgdPL1XWncubpDlCZUoCmv7Xl8ptID75m
         /kjQ==
X-Forwarded-Encrypted: i=1; AL+hErGJuFo7KMvzcyhUIBbxInw2sB1yw3id4q9EWjjBL6qjBUvISHba4VIKPUIOBl/kTDs2oF+dkp7eFw==@kvack.org
X-Gm-Message-State: APuU4Z+SHuDv905i0nhFnkPu5i+f8AwzcVCNQ7W2cMvRa7DY8xMO5BwT
	Qd78J1d0N1ruDdqbuKdMYJAB89OmSPyzpSgEcFXzGmEdJWJFoM8023ea
X-Gm-Gg: AZFdTZeTbkIXsiZJev8wohdFkjeXsACLmrWwJ7dsKYJtOEvDdq08RNQyqVEHvFbIE8r
	xWfThfXzT2GBa6JYqr2o/7AhUJqji+Z7P7iKBQ+s7gp3mAq2hq8db67cZSVsOyDXTzexwUsv9fA
	62rPh5+7IT2DUV4pWcPnWFlOgIKVX/88g56n59vHFEC37W7eh61JDnfa0if1NkoLOj6JVaodRVd
	lKByjyJMyCA1wnoB3bM2cbGkIOq/hHlq3rwV+VbqKaOL9dYBYZx7ivsGKdkZhpPaZ/VGUOOw5Fo
	tOMUsZgRKx4Kzv5ynywhOlF0wLHOigH2EEOEDENyP0W4CQfBhMS6IliOMWL8QI5U+iZbzJKq0qD
	fADCOgCbuFhcZ/JlYuYcEf3CFrgwS4tB68tYneAN37IsPmZsIIUwbG5OU4/hTRD5k9q3OtXORCF
	g4NW5v133VZ8WRWA6vS8eylUsGI9GKEX/dquiTiMa1gjz5Q7ItZ+fbgiPKWQVPiQLJYWDsnHEaJ
	ptxtw46x6iD2HInPWeObDrDkJ8CHZuJMhuTsx8ZHB+GMpIgRlgCVLEoiHPmZXlW4RUL+88mAHmF
	BUn0pZYY3NYRxnUnjobWYcYS0GYEKqCIpPl0R8h5Ka6YieYD46dBb2renV0=
X-Received: by 2002:a05:6808:1308:b0:4f7:8bdd:b74 with SMTP id 5614622812f47-57f2087298amr11414088b6e.51.1796734717638;
        Tue, 08 Dec 2026 04:58:37 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:70::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f66752csm9917395b6e.3.2026.12.08.04.58.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:37 -0800 (PST)
Date: Tue, 8 Dec 2026 04:58:36 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Chris Down <chris@chrisdown.name>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-mm@kvack.org, Vlastimil Babka <vbabka@kernel.org>, 
	kernel-team@meta.com
Subject: Re: [PATCH 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
Message-ID: <20261208125647.3155944-4-joshua.hahnjy@gmail.com>
References: <cover.1796670031.git.chris@chrisdown.name>
 <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
 <sashiko-outbox-255281@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-255281@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B82D016000F
X-Rspam-User:
X-Stat-Signature: prbeprqc47tqwq5qid8rucag961x8ts4
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796734718-582364
X-HE-Meta: U2FsdGVkX1+JbK4FFxCzNFoYjBZrKRRZf96+mspL9fODIFdzDvYuebdcaUOG4R0hpIP9BAnCS8nYdzFwXwPXTIKhODLfnMh9Prfw3y2khjXoiCHZCdr5EwVSqhGvYlAcf5RTfRBHmXGWFHvpw1+7sjFeELw1MIptj6xlHSKaq/J0S1vdvM5VVizREulkB0plAkpVnYTOB5B/5bnFiiv3ttw1ftEGrgbY+Dh62OwqUjcUQg2YQMMN5aYFDm3BNSy7j4z2xuQVaI3Vlt6YK7dYprTZ1+1d+uYs9exfhJTH1qUTCmUYm4ZlpXp5iP1e7wYMHD15hqfnCOGO4EWRV36rX3TnJPFmozEAutiajR5x/FEgZpf7zP4aqf5aPZCx2ZCJs+sLoa5DFO3KNqQVztoyloh7CtqYK+SJF4BoYtAp/qGhvwfpypqGXR/cLJbSSVIECVQGdZ8KaMiiY4mmpf4NQVlDCslSfgh5ffxhnCu9ERQ1+lq3W+dvoe3hBCEJN4No06MH/xFZNDTaOth8kuoxKl/0WSb8o1UqoshduuCxbD6H8e2XT1mEA0BHNJY/T3JXkC2NwMdekIIIbibvBp+p6Tv7h/InPlNmsWJlWMJWlHGKT0seuYpjcXppgrULyWwli6/vjB8bjPLEt+fOUMv+H6+/IaCOB39EFm9m+aev9MkULPB1tK8OUzyqDv6DasxLiOrFHOPeSH36XmEomXS9als+No+GxbtSmNzIc0WEX2hW9B9S6w6nFs0TSd5rVTe30SGtoXkF/o5M51IOoRfD0J1xuSmNs0jnOYoyn/XsALZhSnIeEZNvLLu5FoROLQFAnRfsE9UJcCN84elzNn6dKOyprd/Bit7F7b3l5H+o7Fj4Hmy1yLDdEU8XvbABvI7pMM8zSdviNtQi4w2PI30EHT4WufeRWuD+pyGNvMTTZRbwyh8LLS/lx9OM1QbnWmMtTuZQtNtrAR8ZHajGIxN
 alF07qlS
 luyBzJK5lIAoyEeBxIbTMWmQL7e1OEgKK7+kzWhm9J3j79SHGrFb6ZOOE2YoCsLjEg/OG2071ojyRqpK8CoYQAKjNK12E3tclILX6+CFU5EOfaxvR0r2O8hJfPdLGIpuuQ83LKb7h4l0xUUj4c84cC4d3FaWK9hjKBKQQSuO897p90VXqZw8zJDw1imHsmieOg4LFsyvwSPbEnszQ0v/lVO/YR3m038injMtc6qjyeI+hN5hrHrzFWLjKlyDRDtVmGXGvjkyh/C60U3xpuQAHTy22GyoZpTfKorwVvcR+j4v1tPBKU4pohI0MP+LY7XQB7lJl30ThqiJ4fiiqgNpdtjjLV0gvM5KpVemcK5qi0FyBqQ6qAPCs3yQBFUqmlGB2DHZGqauFweM0ce4qcRTUsb5wRLSkYq7LMAakyonyiq+i6l0PgXjo4bUgiDmPvq/4jnRIKmmUKQMKyEetqSELTrQ7TZoAan8vwNtQ7kDKU1CYoyQE2ay5k746PQd33R80Qcw/B0/cOi+NlJx/gGCqA2VJnppHfYIQSrdHGlIjBykEKHHI6MP5yS20/hA2fFVv0g1sns/u40me3fk87BR8zvLx1PiBYGN4rMMKTQD0DJWxy1SGxsZXj/L5r4NGV4hMiBR8iaGfN3xBenbvOahzM8W87mMumIXmY5+LO6OXXtkSqR8KopxLFuc+iOA6VKTHQc3FLNNYzn72TQSz+1Kfo7v9dygkl+ADJXTuOwKRdtD+fwdki3agx6S7Co9g32SHBs4NpPZreq/VqzAFSNuD+30XFTUXp+4tscncd0OmxlusNHTbHRpfgen4uSANC4bI44Zndnlo3fy45k6OUVXmOI/pPBRZLfHg9N2s
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:25:12PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: uncharge_folio() leaks root page_counter for reparented
>   kmem folios
> --
> 
> commit 39fb612a384f067328a12937db46e8d8ee3dfca3
> Author: Chris Down <chris@chrisdown.name>
> 
> memcg: uncharge kmem folios with __memcg_kmem_uncharge_page()
> 
> This commit routes kmem folios in uncharge_folio() through
> __memcg_kmem_uncharge_page() so they are uncharged via the per-CPU charge
> stock instead of uncharge_batch().
> 
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index 3d040fea074ac..b2bbc1c0fef8c 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> 
> [ ... ]
> 
> > @@ -5575,6 +5570,11 @@ static void uncharge_folio(struct folio *folio, struct uncharge_gather *ug)
> >  	if (!objcg)
> >  		return;
> >  
> > +	if (folio_memcg_kmem(folio)) {
> > +		__memcg_kmem_uncharge_page(&folio->page, folio_order(folio));
> > +		return;
> > +	}
> 
> [Severity: Medium]
> Does this leak root_mem_cgroup->memory.usage (and memsw.usage on cgroup v1)
> when a kmem folio is reparented to the root cgroup before being freed?

Yes, but Chris points out in his cover letter that this is how all other
kmem uncharge works anyways. I think that should be an orthogonal fix
and shouldn't block this patch.

