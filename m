Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D80C606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 05:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+4Q5MLL
Received: by kanga.kvack.org (Postfix)
	id 5C06E6B05B1; Wed, 30 Dec 2026 00:41:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 570846B05B2; Wed, 30 Dec 2026 00:41:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4111F6B05B3; Wed, 30 Dec 2026 00:41:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AA0AA6B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 00:41:50 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D5D00A0234
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:41:49 +0000 (UTC)
X-FDA: 85599552738.08.D9ECD67
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 3510640004
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:41:48 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F+4Q5MLL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798609308;
	b=ZfFlHnWWiEJk19rC/lUb280VsHGwwAXDL5T/3VXkzdTC7b7zjx3lT4C7KLr6f27kAeO/dy
	P0jPpVAOb2pkE0qtlzG6Ha9pbuLHrWzXxcOzWIe3NEJMlYLDRqdLYJDsvl/3oRYul4clM4
	KnIXkwAFX/FuWTU2LnsDQv65zVsrj/A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798609308;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I1oyuhJz8tc0deCp4On5quKu2YvPSkeTq68r1OWFKYE=;
	b=AkjIoBi64Vea0bJWTIadjB+CRb48BgAOx4uOJw4o4XUAczJMSbXx/VByyVjS3RnAmRxQYn
	Ny4PxqFzhJLeKLFS/41et8R8KvrYmf4yp5Vi8AJvxNQGwC579qZSTuh/Le6F4uWjJ1etnC
	oyZTwpQgvqimFgN+jI4x3qLWF7tDiUQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F+4Q5MLL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6B703444FE;
	Wed, 30 Dec 2026 05:41:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB9C71F000DA;
	Wed, 30 Dec 2026 05:41:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798609307;
	bh=I1oyuhJz8tc0deCp4On5quKu2YvPSkeTq68r1OWFKYE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F+4Q5MLLPIHYrFxo1+hmvjL3yDyRkLWm6hjMmuh7gbxzLNBHeQUeSgLHmf7Uo1J8w
	 KwWvgcXCEPTAF33IegoLruTtqY+ryHOQ6oGgTOWeasKvM/POXX3O7UxYMP4/928yxD
	 8zY0PNqgQbuc6QnQia+LpTbkxd7Y2UtjzRf6JaEzzbnizjeECkAI28GBxCMoVeppVB
	 xJzZ8AXuRAzR3ND07fdVuYzeFqX9OuKYYWzDBODmugFDJ7gA85XymDUz6C3kwhx1nG
	 0LFDhcTiqt0f9wcqBE5vNM03S4hvysro6FaWSGXai6tzXWCZzw24SY8P5a3bwH/NQb
	 0yEvvzu8S6l0g==
Message-ID: <sashiko-outbox-292319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] selftests/mm: test soft-dirty after moving a page
 table with mremap()
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Zhuang" <i@dz.ax>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Pedro Falcato" <pfalcato@suse.de>, "Shuah
 Khan" <shuah@kernel.org>
Cc: linux-mm@kvack.org
In-Reply-To: <20261228-mremap-softdirty-v1-2-3c73d5dfbedc@dz.ax>
References: <20261228-mremap-softdirty-v1-0-3c73d5dfbedc@dz.ax>
 <20261228-mremap-softdirty-v1-2-3c73d5dfbedc@dz.ax>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 05:41:46 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: o38onuae9j3iq9re1rnmawnohthzd6kk
X-Rspamd-Queue-Id: 3510640004
X-HE-Tag: 1798609308-400387
X-HE-Meta: U2FsdGVkX19wG4v1blvkFEahy3FDaMcCw66UU1A/5vGj3rXkYi9O1KmakurVbOI+pbEe0QHxzRuXAWxO0NoxtXZJ928H4hrzF/i3v7/6g6wtT2djil7vsMuX7mGAnUePe3FYv+SV+4w80V5HoedSIGQxmA4GnXVGaO2suXjjOmkTpGOm/TNlUWRTd31LYrHCnbyA5W+rxwQzxbeg8yUtCLHs+Q0QZOoXGMB0/5RNIpeNc2q0ez335aD0ZHrhhVDHyt7l+x18zn7jX0qLi5rfVDXrAy1uAdUvVCX9spSiprY6ytReL2W/vMph6im4JfeIA36yhs+p2CQ3f5JWmRfGZvrAcyM9CBsAYSts8IVrZ49oHCNwbt79LyxwBGXPSOiaaDbIJtRhNwxaLXbt/lKvUwAWArRv+pmk5eOhwEYZh3Aq8YMxKJp49Jp2y08d3yxs60qzpKHSfUaax9KkCNc2Jb3Mjt0hPIfCA5UYLJEtcJa9rwYogjPHlv06eM1Q7dHzcfYja7XrjnX37JfzEdC0i4aLLQhxOmfUGnAtAb6ZiDKDg8a7uDvpbeVlAHdiPKJtRvvl/pvZ520K+oOqSXVIIak+eE5FoxjmsMCcXJlxFRR5fYzIQaMBSOsEiMeUbW0lzCbWzc6PXOw6yJ+UwhFoTkwNDswMr/8SHR9bumPFSrhouc5TtvzIEhVEtBbAzjbMSgC245ZQlhSPae0siNlagFCtuIcHbUraJUoefrJEakOoJZnFeh+mDOhCD8MV0WzulICdlUrFtSEZDKHInIuSzvxvKxE1qQcED4wlWaDDEpmsVotLGocCip8I+Q1BJSXISZSfErQfQm/g2G3kXgJnLcb0YofXZLMaWl4/TsOIWiDbfjmGDX6i9X2t+RuJOewsQn4MjGIKlbE58rhGnU4RCLPTHpku4/NN5yOaOGOON4BOiL/Bmgk9NqLimLum6FyR+ULtaY0L7ksetl77Feg
 Fsi4pjve
 UXR2N9LbeOQgLlz8n8A6600Rip2TudWvgg+VLv+5blQXFzl2SLwgZ5WkDCg4Cr3LvQCvmHoBqzLIAaW20vOSNMdZ3q4JJ40VhZoJt/PSN5Zzhp3PnTxG7J5K7XRVCkrBGEYWIubDsSB8xF3fKXaE3kFQO/N7Gsxjj0WSlM0ufjKnZYL0mXszaxdOJMOO9sb85y0/+GZuUgMiKJQQNCEN2V4TSMhu4CPAbcIwRgIbdhG19KxSsnCOVW4MXUnFUTpkSu1z+TqlHuT5km0TDztTeBGsLXGSE4QgfDQddTrMhBB20xSRgPDYsnmprJ+OGJnksveXqd8Cswi2VsTnaqMoUMTMNp4rpeYHT4Ml8tZx/m7SgQB281IqpuG6lNJIre/8/NkisofMqjp3z+N7fDHXsb1ehPwqgU4wBpxQTAAuFKZKcuhdsARp7vdrpaebv8mEtZVvLJSe3YDZA7o8T+m1BOcUqzJfiF8T7KALR6GVWsZbDTni5iVG9LA6uKdL1NOfI4jcDsxmctc39rfa5/J5tgGJvYwPODI/HwGw5Moaq0Siq5pFErIVjnW41tGZgndKzRnZdSTjgwcT9BhKcyKHiDmNQApvMliSkIAvcL5BHjTMomlQJcNhIswJIg1VkaTMP3fcxAGn1usYIb+aNwFqvnPeDOMGqGjcjRmvRf4egCiyKs06SV8sDLDKigF/jFpang0UG8k3/8ukwLJ2bVOCX+c+12GHzDaHIzyVoD86PQlOLM5g9ok9gcslInQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/mm: missing skip reason string in test_mremap()
--

commit f71c30ac48a4d11e0d10b82209799efddda5de44
Author: David Zhuang <i@dz.ax>

selftests/mm: test soft-dirty after moving a page table with mremap()

This commit adds mremap() test cases to the soft-dirty selftest to verify
that moved base pages remain reported as soft-dirty when mremap() moves a
whole PMD-aligned page table (with and without MREMAP_DONTUNMAP) as well
as when moving PTEs individually.

> diff --git a/tools/testing/selftests/mm/soft-dirty.c b/tools/testing/self=
tests/mm/soft-dirty.c
> index f9fdf029829dd..0d3ee7c9e0eaf 100644
> --- a/tools/testing/selftests/mm/soft-dirty.c
> +++ b/tools/testing/selftests/mm/soft-dirty.c
> @@ -312,6 +312,54 @@ static void test_merge(int pagemap_fd, int pagesize)
>  	munmap(map, 2 * pagesize);
>  }
> =20
> +/*
> + * When source and destination are both PMD-aligned, mremap() can move a=
 whole
> + * page table without walking its PTEs. The moved pages must still be re=
ported
> + * soft-dirty, just like when the PTEs are moved one by one.
> + */
> +static void test_mremap(int pagemap_fd, int pagesize, int flags, int off=
set,
> +			const char *name)
> +{
> +	const size_t len =3D pmd_psize();
> +	char *area, *src, *dst;
> +	size_t i, nr_dirty =3D 0;
> +
> +	if (!len) {
> +		ksft_test_result_skip("Test %s %s\n", __func__, name);
> +		return;
> +	}

[Severity: Low]
Should this skip include a reason string explaining why the test was
skipped?  When pmd_psize() returns 0 (for example, when THP sysfs is
unavailable), ksft_test_result_skip() prints only the test name, leaving
no indication of what prerequisite was missing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mremap-sof=
tdirty-v1-0-3c73d5dfbedc@dz.ax?part=3D2

