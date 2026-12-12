Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4BD1B606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 19:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIsNG+hF
Received: by kanga.kvack.org (Postfix)
	id 216606B00EF; Sat, 12 Dec 2026 14:15:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C7266B05B1; Sat, 12 Dec 2026 14:15:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DD7A6B05B4; Sat, 12 Dec 2026 14:15:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D01636B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 14:15:31 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 25D87A8B5B
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:15:29 +0000 (UTC)
X-FDA: 85536284778.13.2CFE325
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 8C25D10000D
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:15:27 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SIsNG+hF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797102927;
	b=uN4UF9+BhM8T20QKS7CZhuxZGyqD2rQ7MkHYa2Oz5wQh0yXuyuPQH8TpgGwZpC9OpAs7tm
	iFMRPywwp/Kjq3TarQJ86pfEwqmJ9jXHF/w+ipDMD9Ain5YRovNcWkAxXpu6d5Wn+/q11Z
	8SQWECwC2zeRXXgBTAUkK1wUbJLwkR0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797102927;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=29BNqsGte3B5g+bwfoAIcYlnWJ19uU6/krTY5eDgZ9s=;
	b=i0y+0psFfUSbw/fp4xCCvOky3SynBYhiilTKHoS3O8HmC10S0edCZP7lymG30yC4SFneyE
	dV0PEVEArBRNetGJ8h3NhpF+sp1ta5pBHPNef0Rj7jGO000AVV5Kpe+G94EGE5T7eh2GOW
	TYRlsSkMnvSeNm7tJuvtNy0YFsaT6H8=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SIsNG+hF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1E50D61297;
	Sat, 12 Dec 2026 19:15:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A8281F01566;
	Sat, 12 Dec 2026 19:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797102926;
	bh=29BNqsGte3B5g+bwfoAIcYlnWJ19uU6/krTY5eDgZ9s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SIsNG+hFv6BYnDZ3Z65K5mi5t1A0E+L4OlxafipLbW8KmFuW1Q5+AL68i4cufhXJC
	 LfcNELpWJUqdHnx8WFgPrtHqrqhbS0YOMO3ctv0eFOsdcIcp4C6aDZiK67SfFvEnaF
	 ExrkLnlhGMHPQ/eFm97X51pW1AiagaMv3HIX1XInh60ix6V7wrf1zRVs2kMlzdFLfS
	 4LFFD+QH0yJVBHgFhh342ZBCJQugGr4QSZkm7r5oDAaD+NBJbv1XSkbhvcwiRnFdeC
	 8eVt1Zkxu3wkmBCMJmizjdfBsCCEEljqzQ/xMJ4BQq73r2KLuel7PsRWsK54PuA+9t
	 CsYvGcHhZAmLw==
Message-ID: <sashiko-outbox-265949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] kasan: unpoison vmalloc with page-granularity
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGllcnJlLUNsw6ltZW50IFRvc2k=?= <ptosi@google.com>, "Andrey
 Ryabinin" <ryabinin.a.a@gmail.com>, "Alexander Potapenko" <glider@google.com>, "Andrey
 Konovalov" <andreyknvl@gmail.com>, "Dmitry Vyukov" <dvyukov@google.com>, "Vincenzo
 Frascino" <vincenzo.frascino@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Zi Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>
Cc: "Catalin Marinas" <catalin.marinas@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Jeff
 Xu" <jeffxu@chromium.org>, "Ryan Roberts" <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, linux-mm@kvack.org
In-Reply-To: <20261211-kasan-poison-pages-v2-4-8f41913b6705@google.com>
References: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com>
 <20261211-kasan-poison-pages-v2-4-8f41913b6705@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 19:15:25 +0000
X-Stat-Signature: dju67fprn3w6kmgd941eedhzzux5pxna
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 8C25D10000D
X-HE-Tag: 1797102927-446029
X-HE-Meta: U2FsdGVkX1+rGJ1JPpuObp3ZCs19oJuYTYCpwwGH7Dsed5mW/jLyx950Ie99iOm4PeE9xpM2GjKPcspWC178B+KEzxA/U0VFc2gB5UgFNUV9EZNse1IdWgcei4KSa+zm9q6aSsIOe8GgRSNqbtRJtlJvfarot7VUWrUxXf58nG/JdESz0wo2t6AFBvR7XCgdDcuPKTdmcp/bNrRQdS4GyQaIjE4rgrMvdrNG5VEi4YqRBrarr5cMDHG00teIKT0Z2ZQzdRfqhvt0jAlAbk3aOEpvXzZ0ygDwMua67cmgcQ5FdkKAC13fiFrcjioAIXztEmWF2YCprVSWR+4wT4JVU4ihZfcUhw5SQaxOfzDTpN6ElZpzF0iTWtK0HOjTXlI9tFZJ0eantLeswte3KTydD8rFTnY3gNbjfYXk8t/qWKod6wQ8PYEUdkRbfcD5Wik95L9zPUyXxGbDncNWIUbHCp6BDaSD/aM25jU22NOLXq30POz5azsXAoY8Z8Cu7Krta4mV+tlrfkWN94t5aL4sovAQIrm58o+G895pw4ljXRfYQsgfU7zvj2MXGYePSarR4kJpocA1PL2slfZY7O1VJMfsPk5Eq6fbICmOKpj16cVYjeaI50ppbAGSc+eirPU79KvBbPyy1Bu9XkC2Yt5PUWXxGL8LtdJZ5U6/JQ1fgpLwhyKKtqc9ZFybSBS6odH1LEWu4xE071+fqGHh4HHuWUBpGa9xlx6dKA1hSeujT1JYFEtSJ+vVkrMuX5Fw9C3YOKstKrHEX1lJ+KBT0sb1Lq5romjJob+adiPYYNmfaklOeCQR37aJESkQvgACPkgRn/KrlPlFLZKHaW2IYzhd1LQqsF4yTDt1pQ+DqjKXkitzHC1Ep1swO9IWGaYDds4t93WSP3WPT1KQaN0sb3218410ziK+CZWNH07o80HXjgBKJcKTV2FsTCHlHzHin4c5ha8jcM59enLwLuXWTNs
 lvV7+mXm
 WZfKfdYxihQwdz1BsiH+54wIQPDDDmEVrJqq45VaEaI45GX5SXQ116phs3NfQv5+42fz8u4iqUEny63sNoA89CK23HkIzrYxuWqFLUG6tUXwuw+Ak+q3mCPGyExJNRiKWzHNFe23MVfG7e1tEUNVJ6Tw3VcadOhJ/Z090vzadNnAsC6LtHmEVfeY9+pwEC5oHpxSUhsVeYfzDh8D+gaN7FNSFqTRpX1Bfc6G+Z26Hsb91PYp/wQ4NZbVqDLDPmghVBicidQnzsbaqM/d/HpeHeoIB6z7wzw3HVAcNX5BinxzUMvfVLsh+fWoD3HLlqHYxVKR8XEayuvveOj15idfiaVnzfkZBWqO1SkhuWYnjoLydjlqZM7sW/Fft7kyDKbDXnZiUAY8m9SRDdd5raKp1WBLnJlnIsxcqm7TLKmRibTSl4561cEMmx1WixfmVzWlXbwQtwz+HLyZ4mTYxEfbuZfxMxJaL0gm08jJOi1vIdon3/wS/QbHCdozCW9kV00otu6L/ru/fCFOQpbI1AO+a2kYGjg07rleu/xHZbgYKlCBI5PjqCkm9ndIW4dAuLCrfjYo2cxwjRRdtN/tJXWmk3ei5T+3dIGQsSMODgKgsUwYA6aIg/rYy6Aa58bZW5IiURjvDFlzYEY4MYloMntj/0KY1or3i14VjepPb4TtmshX+bXvy//wFPYOsYJWdGcK13cVLEOap8dn7QimxPGsKWQ+RdG6yIYOq2vLOAXsQgOLnTc5n/Uf+lgAP2pvPSJLp9jG0tPKYTeeWD1mPxRoFEJQUhyquDWoaARwKhsnAWSU8bmtsqxn+qs8z3MU1Sa0e1yRwoHiOrGdiO2HbepEOmJBZJA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kasan: redundant zero-size tagging calls in
  __kasan_unpoison_vmalloc()
--

commit de2a4d3ec41475a6ea3ca24b0115502752c3c844
Author: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

kasan: unpoison vmalloc with page-granularity

This commit splits vmalloc unpoisoning in __kasan_unpoison_vmalloc() into
kasan_unpoison_pages() for the leading whole pages and kasan_unpoison()
for any trailing sub-page remainder.

> diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
> index 4dfbcf7c6937a..6d1ed2e98c5e9 100644
> --- a/mm/kasan/hw_tags.c
> +++ b/mm/kasan/hw_tags.c

[ ... ]

> @@ -353,14 +355,19 @@ void *__kasan_unpoison_vmalloc(const void *start, u=
nsigned long size,
>  	start =3D set_tag(start, tag);
> =20
>  	/* Unpoison and initialize memory up to size. */
> -	kasan_unpoison(start, size, init);
> +	size =3D round_up(size, KASAN_GRANULE_SIZE);
> +	nr_pages =3D size >> PAGE_SHIFT;
> +	kasan_unpoison_pages(start, nr_pages, init);
> +	pos =3D start + (nr_pages << PAGE_SHIFT);
> +	size &=3D ~PAGE_MASK;
> +	kasan_unpoison(pos, size, init);
> =20
>  	/*
>  	 * Explicitly poison and initialize the in-page vmalloc() redzone.
>  	 * Unlike software KASAN modes, hardware tag-based KASAN doesn't
>  	 * unpoison memory when populating shadow for vmalloc() space.
>  	 */
> -	poison_page_redzone(start + size, init);
> +	poison_page_redzone(pos + size, init);

[Severity: Low]
Should kasan_unpoison() and poison_page_redzone() be skipped when size is
zero?

For page-aligned vmalloc() allocations such as THREAD_SIZE kernel stacks
in alloc_thread_stack_node(), size becomes 0 after masking with
~PAGE_MASK.  Unlike kasan_unpoison_pages(), neither kasan_unpoison() nor
kasan_poison() short-circuits when size is 0.

On arm64, each zero-size call still runs mte_set_mem_tag_range(), which
reads DCZID_EL0 via asm volatile and sets up range bounds for zero bytes.
Since pos is page-aligned, guarding both kasan_unpoison() and
poison_page_redzone() with if (size) avoids the redundant calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-kasan-pois=
on-pages-v2-0-8f41913b6705@google.com?part=3D4

