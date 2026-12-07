Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A6B9606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFldowM2
Received: by kanga.kvack.org (Postfix)
	id E409E6B05CA; Mon,  7 Dec 2026 16:42:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF0096B05CB; Mon,  7 Dec 2026 16:42:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2CDD6B05CC; Mon,  7 Dec 2026 16:42:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A69506B05CA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:42:04 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2F04B40B17
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:42:03 +0000 (UTC)
X-FDA: 85518510126.01.5AF26F3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 914521C0003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:42:00 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YFldowM2;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796679720;
	b=MN5wKxXioV7Elv28xEkCohYNMoI1Xj6D6Be7zQHimqNMDt8IN5QEitMAoqaTVOvDI9o1cF
	UoKc/FvY0mN5uPxzk7DIvHTttLbjqF+tjpn+WeL1jBUjQ0/zm4E5Mpuo5b/4VcrM7wszO+
	vwgc6qAZ30q6UK9p6JDsNH5nC+0ARco=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679720;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d8ytlPGBBGD4JonOUHfZjIiOI5GgkUm/GPrlwqbs3aw=;
	b=56Oxgtr63gWhz1+Y3JiCsSE6QrmKTHRr0rznqEznHVShakpFAendLWDowcvxcQRZIuqgMn
	bE+5mugF8YY2T02ioJ8sohRnp46wDYcEEWF6qCTZml7JD4zCMsbNkF4+fw8DGxtflfQPGN
	LdmI1Zp1PuXKVjpbRDUywKN8ReXZ3yg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YFldowM2;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D49DA41B1E;
	Mon,  7 Dec 2026 21:41:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBAC21F00936;
	Mon,  7 Dec 2026 21:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679719;
	bh=d8ytlPGBBGD4JonOUHfZjIiOI5GgkUm/GPrlwqbs3aw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YFldowM2peRkL03pxra0jDkK+bECXdhWFzx0ZhzQ+aUjADoDejpdYjYMn96gr+L7N
	 dYz1O/Rc4v60hUNfFhZGoH/rGJXNJN2GQHE91NWA9Iz46ztdjeKxc6Ek5GrXQiaKRQ
	 QeHJWfhjBvKqvJHEKqYhcNXolABMRUxLJe1tFEv4khW1ROyVWg/Ynk1mM+3Y5wJEnm
	 tEK1sdMcCkd2iJ3/+2+Kl6dwRNDulwrC0Ik/rncJJCpsvpGLX5Fz/hsVJ9WGCJFZ5H
	 XO8sI2TV5N/eOVuv/vBUZ8t/be2zU3iizeyXDs0cNhH7sTit7hM01voMXojy4c9S9V
	 nmXancKHTk91Q==
Message-ID: <sashiko-outbox-255196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/3] mm/cma: keep hugetlb_cma areas out of KHO
 bootmem
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Michal Hocko" <mhocko@suse.com>, linux-mm@kvack.org, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Alexander
 Graf" <graf@amazon.com>, kexec@lists.infradead.org, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Frank van der Linden" <fvdl@google.com>, "Tarun
 Sahu" <tarunsahu@google.com>, "Samiullah Khawaja" <skhawaja@google.com>, "Suseendran
 Bhaskaran" <suseendranb@google.com>, "Changyuan Lyu" <changyuanl@google.com>, kernel-team@meta.com
In-Reply-To: <1551e5c9a0655c307015b88380590c8bdb86c891.1796592593.git.chris@chrisdown.name>
References: <cover.1796592593.git.chris@chrisdown.name>
 <1551e5c9a0655c307015b88380590c8bdb86c891.1796592593.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:41:58 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 914521C0003
X-Stat-Signature: uidkhzwc764n9rf914o17pixnnbxjkg1
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796679720-738024
X-HE-Meta: U2FsdGVkX18VIV9ITLR+RAWg7BgEnf9a9YP/m6LDOQCySDyQAownBVgFJ3BqtJtHGHHKjeusl3IxIsN13RVSzNkkwcbmF0ycNC6nqIqzJeTywExsItsxyO9G4WOo2Ok8PCGYcQEZ2KPMVcXOtc+6OONCRV23uAGoXwJ9onIMgMwkYjL4WwPxMGYyoyY15ZmGFWzetKxD1YqNgQbTWkrrxL9sRX+Uv/Bnps/O12fOM9MDgemNeskXtxJsxG1+h4OtGyQoHOd5l8EuBUD6hG/zfNdT0DVwbVn0MuKiShHPPR5NYRaVp0ZR76KIvPTw/eJJ2xSDQOUBSk2hnbLZ2nAhQ3ZtM9LSQWa9HmpBYPncogwWYfoqWHT26GRfa06hQqKShWl2EDSzoO6y8NvNGFoShy/ofBdXWIlGUcK2yTT95V0ZZYoWzU9HyPJFUy4M8vgdbq6MABlwZKWN7el/wQMsR3ubQ2PW65Gu8SXwp4zeMpTK7ucXwTQPJDyDdTNHP4joccqvDT/UZSTFQB3ryyzssUI2FQDbQ/oLid2VIl9mGZoMWmdqFyN+3urRFIMaVb44eXp8x91CbFzxkeIWllPgpW0GevjMPHC6siEDGhHiy0cRKirneVmn/1ubP1sSmpzlI+/bTdIcEj5lo+pL+6drcdD5ev8TF+E87lVZPPs+Gu6ybWMT6lLC+8gKP7vacGeXhDfB3J6WUnBd25UvtVsah8YUxKsKWAer6d0MjkUIGe1MSbGmbqJ5slg1ZD22MH/wKgQUN26dW9bt1N2Qb8yUtRojfEKf52LUZ95qRH0ESDX/MOkrDwHA/5IR/Duqp44rPW4DUPblVs6FfhZXH6oXZmbHj7MxpwbgPl82ddjQ8bfaNGYvXkABI6T889KPBemWkbqT9XiHlZE7V0bLaWRKyDmGUkfVc2CBS4hXc0QGWlOCDFq07xHWyk3Zuzcdqd+kAVRfdzZlRYwJ40Fa0lI
 X+797gxn
 qx0aNAhqNR5wHBP1xaZ73wvefNTP2C2rqDLIztlU8RWRH1KOTH4tLk6U/VQamzjCu7oXeY5v4kvhSOXJzm8ffY+MxZiercBbUWCkWvn3Eb8+ukX+Q4flRoHeEFAct0a8M8Z6N2pAduoHvYJUtuAV539ZVmSna53Vj0rhitgjIDRHYs2239PJl94taHOWVpVWdyLMO7OKh+RTI1FNdPEsKZhiMMmeO5IA2RezoEVLIZuyuSpJeC/I+EiCxPHDNf/ZXXbkhNq4MIF5NaBCysLqlBwj/rGBpPQkU/YZIXu3mAVbALoFmHHthvQbeyE+eHAIu+wg5hyDeuBxrZ3JNnXGWl0UyJdz4e6+/GPgJVGKN3xtyeDLs+7/zORq2IdPpoNIn+Zzs1yOqoNdrPC7In9jZ4FLPuRYQbVmRi2n4nD9ctHjcADjonYIis7OKoGYhh1iqzdyM/P/2Fk3Br1lxDn/8y2llanFBs+CvpZu1LMzBX2zJtd6NZBmdLxChe5jzGGFLKWDUosnNmbQedKpL/HX1vtBJpUnvm8ZdtoMALA9zPAmpCFGEA6fPA6hJPRTGHOTBIem8Vaw6FLsuC9568fJ5McTK8eh0At592DQ1E7WtnM2ddvYDsh6ku93CEjyNSSQqUgpRIx/y69hkup0gi76hHaqe2ytkfk9TVua4hMXg2IN9yxxCwIxBTACaWOGRuyGdfEuRx3d5/LM9+ln3ghCg8YdgR4rqYIELaDnGA55MgWgpDZVbc3R9sL4FYSrMkU1Vwqg3f6CFbrplsSxEv4rcPmk83flX1drGdKbNoY1rHSHxlAGdUfzzPTBt1tjJNenrSxfBDCDspSbmJmQqHxhdUjpZ0A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/cma: commit message misstates multi-range fallback KHO
  bootmem sizing
--

commit 2d3b8c2b0e4f4a50b4c9ea55ca0ddd36caaacd02
Author: Chris Down <chris@chrisdown.name>

mm/cma: keep hugetlb_cma areas out of KHO bootmem

This commit switches single-range allocations in
cma_declare_contiguous_multi() to memblock_phys_alloc_hugetlb() so
hugetlb_cma areas avoid KHO bootmem and are marked MEMBLOCK_RSRV_HUGETLB.

> The multi-range fallback is not changed, so its ranges are still sized
> as bootmem.

[Severity: Low]
Are the multi-range fallback ranges actually sized as KHO bootmem?

cma_declare_contiguous_multi() reserves fallback ranges with
memblock_reserve(), which passes flags =3D 0 instead of MEMBLOCK_RSRV_KERN.
KHO bootmem sizing in bootmem_size_update() only counts regions with
MEMBLOCK_RSRV_KERN via memblock_reserved_kern_size(), so those ranges are
already excluded from bootmem sizing.

What remains true is that the fallback can still allocate ranges from inside
KHO bootmem, as the new comment above cma_declare_contiguous_multi() notes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796592593.gi=
t.chris@chrisdown.name?part=3D3

