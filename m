Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 304A9606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cyKOMkrt
Received: by kanga.kvack.org (Postfix)
	id 08A5B6B05B7; Tue,  8 Dec 2026 16:11:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 014306B05B8; Tue,  8 Dec 2026 16:11:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E1D976B05B9; Tue,  8 Dec 2026 16:11:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B35156B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:11:00 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3479C1A021C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:11:00 +0000 (UTC)
X-FDA: 85522060680.23.BF75159
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	by imf21.hostedemail.com (Postfix) with ESMTP id 5083D1C0013
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:10:58 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=cyKOMkrt;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf21.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.170 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796764258;
	b=akwlXYF7tQpmb1rSwZxJjykKMhZrJqYWqbkJaK/tNJGOYtCiI8fZbwocfIhObtMniAdQEw
	IEbPzCL3dlCyjhYB+JPQpe218sincvB65RdeekrJJA63CixZQbusTDkQ34v3JkSfnkk2JC
	bAPoeeXrJh5bv0e/HUl0ixyzBUzmi0E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796764258;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jvvYOjAecnOMmGFIWaC/b2pJj2HtWF5Tri4OvfybwKg=;
	b=hAgLuunx9lKKIqlyY0oHw7vkoV3JYKttzT9hcEaK1JkrGy86MbLmg2KjeCptnyv+XDz6ru
	Xchq1zWFWm1nKqRs4elldtdjkxwyn2sfRZpLplmcGgMKHkuIYQS2vol/dA29XPsg0kC6nq
	ka2HoCY1+jmNrf05T7T/Nq2xhMJSnYw=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=cyKOMkrt;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf21.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.170 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b0dba37a7fso2924507b3.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 13:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796764257; x=1797369057; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jvvYOjAecnOMmGFIWaC/b2pJj2HtWF5Tri4OvfybwKg=;
        b=cyKOMkrttff2eM7/b7EgtO6b9TTif4uem1pOl+i4uVnhHBAy1aV77jYPl/TFizMGIF
         KPhGXys6atI6G4xi8XfzBPcRb4yo2cgZl64ImsiHQYbSjcxLsNhdnSYnxt8IbQKVzhBs
         CfJpC3pQtESTjg9IKC81geHYr8gAIflZdOZNE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764257; x=1797369057;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvvYOjAecnOMmGFIWaC/b2pJj2HtWF5Tri4OvfybwKg=;
        b=FocYxEcBVLMnR0i+EPyLeFkd/N1LFj4SVk/L9FniuxnKnVfdabxJkvm82pYycIZPHV
         EdcHPsJyWv6vmJmuhfEwQ/GINhG1RCpIQbwrxdtUgh29Im1a2WkElwejOZ8nZq0kbkLN
         qjPnAb6By235CJPljWjKoeN+DvHT6gQVUv3kZ6DRC/rxo76PvFPPzIwDLMOXPP5VGk27
         tRwU7Xl6/uwQ/Zp8pKg+z16ji7K8ZHmt2b3mmnxslNFyi3i+hRTKXaegchZGJDRXMF5x
         ZaKL8sN25jdGBDqrL5X3nu9EE7bePEE+yUOOpx8peVAAXMVvHFrTHFEgxqPq/pyDVJsq
         m+YQ==
X-Forwarded-Encrypted: i=1; AL+hErHRNt4swuNeS7jI87bzTOb1q2woPNwDofYkZ7zEUHtyHcYYO/mqlSUrSX5/GL0PIf6hxLtkrEUodg==@kvack.org
X-Gm-Message-State: AB4q+uFS249pvCk6eqTHcTQl1McfHmvA2LaS4qbmFGmDmG+nPW0VOvee
	Ej2dwed6h5oU5X0NRuuU9fJZxWEyqdxVddOU+c2IO6t+zgzt/KAajZrxLf55CXkuwL4=
X-Gm-Gg: AZFdTZdHqhvhekBp25l24GzVW9adkekHW2nZXlMKEFHl/srgyRhh8zQJY3FL0U5sUq5
	Ml4vltCm1Vda8bxyFTV1dJf+lA9Idg5+aK+iRvdtEIaJFIR+Kd3Qpi7FBTpmfK1D7mbn9MZC9Wd
	Ap9Mz3VwJLhN66A4PYbh6vUBEQQMEujpac8U6+61QfKT1ZU6iwCnE8Oz1+DASIgF7SGWY7nsvXd
	HEO9K87fIBEw96SdDQ6Q0Ysy7jyomX1HTUu0JpmZV8rPcBD9m+kGaOmv/pDt/RgQADLX9nA/tDE
	tlBrgUMT/rSA13gAUSk9OSFDJLPvUKIHarQQbfnTDcbiGCPrK5ZnZhsKIvOIjdhii6ViwKVwlkF
	TGZ5yzmQ62lROa7mlyS6wKfyNKS6RwS2uTHtqsBg3S4R6k110DFk9yCXak6DpgSlxQhs3gHMyYO
	R0Tqe2fTocZBSaGY4eKf/8wV45hERypVvislP41/nOcHZTWC3WAqRG8ZtZ4kU7yXDMLuNncb3mo
	9ddZQV0vXl86SXNuSC80pz2lDbJFYH2L01FI7N90pP+cQDkZQaFcaV8zV0ZPGtXn9d6jDPjj/G4
	PHien0XUDe/3yZVkyqcwuNTcp00k6jNhmW/Jw4eG9iAl3eYZDj5dUYoJTCsnR0kbbZpReHTWwMR
	dqpFNbS1/YDmNgyOP96S8It9rcPYSE+MPdQnIjwG51pW+UU1Nls+AhV++R0XgMOq56NeyDFXgpT
	D7675zcbUlcfl27EhQdoVUZhA4VoUS249jHTyObwMgeipSrtphrsHJHfPfSPzFlGNbM8PrUUWv4
	5h5mcUgVQus/HRvprZavtAvtuotfxahk+JMOQul
X-Received: by 2002:a05:690c:6611:b0:8b3:b5f1:89b4 with SMTP id 00721157ae682-8b735aa01e7mr2066527b3.28.1796764257406;
        Tue, 08 Dec 2026 13:10:57 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366aeadasm1228927b3.26.2026.12.08.13.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:10:56 -0800 (PST)
Date: Tue, 08 Dec 2026 16:10:53 -0500
From: Chris Down <chris@chrisdown.name>
To: Muchun Song <muchun.song@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 kexec@lists.infradead.org, Oscar Salvador <osalvador@suse.de>,
 Frank van der Linden <fvdl@google.com>, Tarun Sahu <tarunsahu@google.com>,
 Samiullah Khawaja <skhawaja@google.com>,
 Suseendran Bhaskaran <suseendranb@google.com>,
 Changyuan Lyu <changyuanl@google.com>, kernel-team@meta.com
Subject: Re: [RFC PATCH 2/3] memblock: add memblock_phys_alloc_hugetlb()
In-Reply-To: <DBD5CFB8-41E7-447E-998D-87C0A71BF70D@linux.dev>
References: <cover.1796592593.git.chris@chrisdown.name>
 <34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
 <sashiko-outbox-255195@kernel.org> <axd2FNBrnj0e2zS3@chrisdown.name>
 <DBD5CFB8-41E7-447E-998D-87C0A71BF70D@linux.dev>
Message-ID: <axhyXXPZeneAOmjR@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: ccn6n4ac95x3a3y1hmqme93qbg65ahob
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5083D1C0013
X-Rspamd-Server: rspam07
X-HE-Tag: 1796764258-5891
X-HE-Meta: U2FsdGVkX1+xFki2I1aAvF+VRndgyTUGO5bU6qmZfTqqX9NcsTO2jWwCZytONoNOWYaAtLsYb3cgQxxP7ZqvSApo25h3l1bwbiFZnS0xkOlsAjGSmlMzqLqW9KXXZFDbGAnu0dR4y2bxWA8k0RFB2iqmkJ1nDqwhB4LgM1Use1HVHetiE9xKyCOXVsSmczQy+WaK1JfHsY0NN4pXDgqN4GEZyNEQhD88wrjumM9N8wRVZy8XujL2M4U+3SZsBrOaj2xS42tIbMrB1P6H7c90VvGQsE8a/4kJ7ZD9ByyEzrZ7A4g7yePS8jC7lPMM3S/RmRqHvKDeWg1CuMivoqn1g2yVtAYrlOUpEGWL6KfUKbO9KxLK1VCvJX5LBLtljc+lvFBJX6fwJbggPnfZUvU1v7Gy2ybgmuJcJKexO2CNyYkTUZ4QD1+8o9s/kyXmo5zcMFeLGHAgcGYhhVARgQ2IHeIlgFBLTQx0zDRfcS1oIpO7ZPp0GX+bCqRVzJBXLokSAfU/EUIti4wHUN3Xw8G+IknPR8G2xcAVXrYSxeUeN53KFw899KyK4S+T5cQbe0WqersW9gNBjnprox+wKreprHl6pSlzD5e8Fs2JWO9gCJgJB+Lpz7YvgljHJVcTQhzboj8jTX3MFZKZPImTYE9Q6VDGN/kJ3YwaBYsrkONTEhFzIMSb7i8/T6nonh1wLylP8VHZgr1yxUn2fjXPRF7flzAQW24UGRJUewJeQEWVmSAwmiVgsSWjlEzZDKwW5RTXcgh3H5TQmFmvJovtT5pI1qU9F9e8Baglo1QmtzkypcPGC3FflweSqv9Yhh2ngX5FUBxMBpCqm17Zmqx+ioqIRC7QvQQsK/m/syCgULKaL8ktM8bVp4HJ7RLDonYW2WCqicatM/z8Czd8lyvevfCBFkpy0N7dHzwt4MxRgkN/ff264NzNWnJ38NTNysIIVVwsYvYIFKOZvPyRHu9LIEq
 eSZ3PxNr
 ILF4Ku64ixQFDJE+OSm/wKodtLifYzw8uuhIFZhpHDJR6nDgvaRHeuPkONT970gkKEyaLrIoMdzDnfqsP1YieC5eDqYX+62TwaITwQLaUq7sDJGDUnoWcpz8f2v8kA+UmcT/7QtcIYm51q9ym/iemBwwlJoqMp+DBfuhdT66WF1qitMtH5q4i+qheHrf5MWsBLCNGmXfN+jl2TY2RxLCG6kO7H+UBp2DkSvTvS+zweDP11HKuEgQ+wtJ9RcINcGOlY3VEbFzbMoGoEvWYfj0kLbOLaDBKCo+0bF8bx1EaSOuPF3tDFZsSpgVLvFG/YR0FQJQ/k/bJSmEGmk+YrFcs7/vCLpuJsi3SVnW3MHYfOD7ymZkXDxuqFGr1PglE2qmWqlUypV0ycSkVYMzy7Fk70agw50RAuXHCl41+yeVel6SF5rhLSoYXYKGOHNlYwnbY3jXK+MKDvISDEP6IHhOoMn1UzFCp3b0NPDwgskIevjDvUxzMTy274Si8+B54rfLX6a/zvt8DfBJYJ2/KPT19yZv7yx8A5cXKWmB4m0ZFzGd9ulOvXEBX2CyBaEpiWZbMoRA4a6STB5S2SfSoCKq0MXBt13K8PqG5QxrjRuMRb4QFkP8mSkwYafvYjQylwRagClxN9vrjZX1nXD52O4AFbIAhrtOW5xy5ZT93iifa4LYLIJY3FyT4oowohpMBbXDGlQKyotokBVWP5ABlApVPyzu+Dv+s6I4c8/iFx+92f2XCDRI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Muchun Song writes:
>Of course, I'm not entirely familiar with the KHO; I'm just sharing a piece
>of information based on what I know. The arm64 platform supports a 32M
>gigantic page. Because arm64 supports contiguous bits. I'm not sure if Sashiko
>is talking about the issue in this kind of scenario.

I am also not 100% familiar here, so I definitely appreciate the pointers
:-)

From my read with 4K pages CONT_PMD gives 32M gigantic pages, but the
hugetlb_cma area isn't aligned to those. arch_hugetlb_cma_order() on arm64
returns PUD order whenever pud_sect_supported(), which is just PAGE_SIZE ==
SZ_4K.

So then with 4K pages the area is reserved with 1G alignment and the 32M
pages are simply allocated from inside it later. And in that case the
retries only happen for that reservation, so they still step by 1G.

With 16K and 64K pages it uses CONT_PMD order instead, but there that's 1G
and 16G.

I would definitely appreciate hearing from anyone if I am off base here!

