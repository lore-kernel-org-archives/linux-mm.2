Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EE11606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3mgKsMk
Received: by kanga.kvack.org (Postfix)
	id 012266B05B8; Fri,  4 Dec 2026 10:17:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F31526B05BB; Fri,  4 Dec 2026 10:17:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E40D96B05BC; Fri,  4 Dec 2026 10:17:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B61766B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:17:56 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 49C1B120480
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:17:56 +0000 (UTC)
X-FDA: 85506655752.20.D1563EC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 9E1911C0011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:17:54 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R3mgKsMk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796397474;
	b=rbiw/X0qdQvH34TqReSDC+R7oZfs0P1QppdbTpA4ADcUDaWCVrPJGwKEOyWyU7NbjlqWwy
	6lRnbzREpwbfVKdPQ/ruNqbwwKvx5mEaB/D2WtygHviYWT6crkRWXwteFOdTrZvLo2jo04
	OYxeAtaI37gk/wEAIbBugOpu3z6zzmk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796397474;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oQm71FEa7pSQ2h8K1PoeaOIKkTHDDhWC+nTxJyArwxk=;
	b=DOmiXdpue9vfM+MiKcbHbSt2ZuJ0PK2aHqtrnm0tQwthuWIp7fUQICEvDpX0H0aunvEymI
	kWV7j54wpc1D6zlv+Wi//Ix9NT1IgPNNsqdQfb11zjCa1LqZMYv6y8pNWu9mVlGjXSCv5Z
	qSBqMv+q/4eBXf+QaMkswVSSwktM12I=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R3mgKsMk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE64D419AF;
	Fri,  4 Dec 2026 15:17:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CED761F000C2;
	Fri,  4 Dec 2026 15:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397473;
	bh=oQm71FEa7pSQ2h8K1PoeaOIKkTHDDhWC+nTxJyArwxk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R3mgKsMklT9vDQkXOsYN3O4Irs6MLwQNhb8929+AxT//hqsqv0DgW7whyjb5LX3Aj
	 jXhutf1GZhfS5J+YN0wJAuP5RDzjdO9JCrDSpV0s3oAaccRiBxVEZnvJ6BOobbvcY7
	 mMLzv5vtqIiLFkemKUnwogNyVq5v/rpQYvLsMtljqLrnTwu/h5/S/7bzPLRECfnd6p
	 yIUgPEyLTMYdMAR/e8sVMo2wydHNWXRTqjW1QYyVQlT8GL0mEbk7gdw6ga4mlpLV3v
	 gZbG3y6KiyzzAY6lbthbwlNKvnqzL//DVzTTasYcR4BOUqpPr3rYOSWSoeyrzWInFW
	 UgupxYmFXAqTA==
Message-ID: <sashiko-outbox-250080@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] mm: gup: remove unused argument in
 populate_vma_page_range()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yeoreum Yun" <yeoreum.yun@arm.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, linux-mm@kvack.org, "Jan
 Kara" <jack@suse.cz>, "Josef Bacik" <josef@toxicpanda.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Jann Horn" <jannh@google.com>, "Pedro Falcato" <pfalcato@suse.de>
Cc: "David Hildenbrand" <david@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Harrison
 Crosse" <harrison@crosse.dev>
In-Reply-To: <20261203-infinite_mm_populate-v1-2-da5f1bccb3a2@arm.com>
References: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
 <20261203-infinite_mm_populate-v1-2-da5f1bccb3a2@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:17:52 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: zxbpugh9tk6kk94384w3j6oue6cbpizm
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9E1911C0011
X-HE-Tag: 1796397474-556574
X-HE-Meta: U2FsdGVkX1/Wc0t2jNlpBlXRgolK5fkZxcO0CBpPC3pHys571nprKUcDVUT5jnN+FLP7vWMeJUwyzlrDEO5JZ0faZ30z9OYcx8IEFpTQYE2upLQQrit69czQFCN9fGsfkHJVTwzqQQiXBBzCu5iWIqSC/2fVgxld0OTx46eJvla+DUENhl//vZXo1/kW0KzmchYQGBmwcgHbArxwkY5RkycDcvXafI9RMfIKKGFmW9cf8U2hmRUQQkd8hYJLArR8lN+HFM8I6NRaZ6GK3FLnFFx/3pjDOfQ1mcTqP1qmmE3HFhrz4nZasdogdZOq1w56CoxkZCu4Bpt17qUdtxRxOz+obhxtMl58G7XENC4D+h0p77v08at7EaHKOm3h2jKySIEgRlFXCez+4+UKznGC+VaLRHrpUstMg23VbmkLBTsXQXZgSwndbs3YXIbaOD06cp4RPEXy5hA7mGQVVWa5LKIjy15+O/i49g4kreirhIf8TCkyh/wfQb2232/a+h9awY3ftWHFKFnHRoN07ZHRSPfqFoyC4KoQmWVM9jjo8nzRT4078ScnC+4Cj67u+kkKCFSoVE1GE+bulgdZNNPGBylcCbbp5aAWHD/fim0WQmObFP86l4Q06MfNxWfGWvXwU9cr04iaRvpXlMY80Rg+QcLeLrhdtOO3EjPQ1ZdX7BZuWtTA0C5ODKe4ux7lLV42YrLT5/Hp+QYRNMVUrgaCFaunBjkVOpQpCSXoXWpIN/70j2VkWMJH2pfprx0Beu43ExMt4mA4zwhIN6eETeLm6m/ns2bcIBdNL+JMNnPd/+IDT/OpJYZVAnu1+Z6eO/uRjTntoJdehJygQuFz9dvZPMbWEV+HwFGe6NhazijojnwYPm2BkTrTPHnyR/9OxWby7cqePi/W6jGaaZ5dzDMM3ivQF2EQR/axZq5+pk3hV1X8DwoUe1e+r6Br7bwHgRoN+q87vQlfm249nhDd9o8
 EplHfr6o
 LLPV82GjqOK8kco6OSrJ9r5hxZHJ0e1Se/rGs/m09pKq0ReRgS2L5VrcE7HJhMZ/IDgHfQwfFuQLd2e6VGQQ86QmpRsKjbLwZmBdDhFUa73ehpcXXXNJOyjYa3EXav2tWPmlDACx5uqQN495NW1A11EtfH6B9W1FQzPsrtOFi3NTLqULaNNszYAy9924EY6FnEnUOX7OLyjykTHN6xW+NU2MYAdwbZkXv3JuUl74iw1svXX1FNm+B4ii5xgPh2pXcsuQnyvO0vr2EMpIFObx53WhZLFYAXWBf4dTwcnlo7PVZ0OfpXHK0ool8yqu/O9tL/1SRqNbyLoO+BfkX4ncaAU5YCidA9Wp+syQ6eGPJRgjm/2m5XcurPHq0Nz1MVPDDvxj/uAmx0uv+MvIrwXTcs7yjP9Mi/2hXfVVhX4CMuFDTltWoB2qUOggs8l0vkzmdcKl3WQF9+HSf+7iOoqCotQIn6fYhsJx/tQG26aw8k8WcBIAAx9ExzVgCvN/gP0hYfkOzFi/gl+CCzowiv18yiRX4I4RecILR5ln647uzaptvX1OdADDHK7eXbyadU0t13QnxP3bXrOzkEQvcYv2vJVOHDdy8QMQM0si5QxGzm+X1CKjdlPNzKlhRz4txmIFZoC1mZdsG5nS7EvHzBksZrQOtnX4reQ1lqdCMxY/wfaqP+Zy9IQFIzFeNa6DWUAy1lxoiaGEG99gO/Jl6QAuX1K2mQw17rXXxbUtJjvEqYFfFfBXwpaiY6AUI6tv2DjPaH49zq7m6y15qtmturdyAk/4hbBhzxCiR4Xs7c/lZkRC3A2BIozPXM/Kh0eA4bd2igrRkRSRPtbbrASncwxsYzxSt/GLylravd+3bGLwO2shGdWr9xF9K0D5QYJirePUEtZKjU4GIGaxQalk=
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
- [Low] mm: missing retry parameter in __populate_vma_page_range()
  kernel-doc
--

commit 2709f07a148327588fa4049cd5dfd07e980cd0f9
Author: Yeoreum Yun <yeoreum.yun@arm.com>

mm: gup: remove unused argument in populate_vma_page_range()

This commit removes the unused locked parameter from
populate_vma_page_range() and updates its callers in mm/mmap.c and
mm/mprotect.c to match, passing NULL directly to
__populate_vma_page_range().

> diff --git a/mm/gup.c b/mm/gup.c
> index d2ff0b667e377..4c0d00c37c21d 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -1966,9 +1966,9 @@ static long __populate_vma_page_range(struct vm_are=
a_struct *vma,
> =20
> =20
>  long populate_vma_page_range(struct vm_area_struct *vma,
> -		unsigned long start, unsigned long end, int *locked)
> +		unsigned long start, unsigned long end)
>  {
> -	return __populate_vma_page_range(vma, start, end, locked, false);
> +	return __populate_vma_page_range(vma, start, end, NULL, false);
>  }

[Severity: Low]
Should the kernel-doc comment on __populate_vma_page_range() also document
the @retry parameter, or drop the /** marker since it is static?

Commit "mm: gup: handle fault retries in __mm_populate()" renamed the
kernel-doc block to __populate_vma_page_range() and added bool retry to
its signature, but left @retry out of the parameter list.  This triggers a
scripts/kernel-doc parameter mismatch warning on W=3D1 builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-infinite_m=
m_populate-v1-0-da5f1bccb3a2@arm.com?part=3D2

