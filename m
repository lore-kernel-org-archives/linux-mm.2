Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43D1E606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Po/YqAld
Received: by kanga.kvack.org (Postfix)
	id 2A2DC6B05B5; Thu, 17 Dec 2026 07:48:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2535A6B05B6; Thu, 17 Dec 2026 07:48:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1905B6B05B7; Thu, 17 Dec 2026 07:48:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id F098E6B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:48:14 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 83F3BA01C5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:48:14 +0000 (UTC)
X-FDA: 85553452908.18.0F154F5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id D6D1720011
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:48:12 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Po/YqAld";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797511693;
	b=jrsMy8oCBtCOR9cQJ74Qv6/gaPjsKvD5Cihtj1FcRC3MIqtpOSqbp4P3ZV1TOPphLfrtPm
	YIhVXEUx0N7tSiWkZb1CDhs8sI7h/4lHQ1K8OXSrlRS1OHJ032XxCgvspSqAxVb5v0ZP4C
	VeaKYmZNFu4n3PNFVi/eVqAcBBRL1kU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797511693;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TsMVFT7uFxkHWg93wN70TgeVINTiu3Ad1gQ04b/s5Mw=;
	b=sLRAXwrkoPUMHKfsAc14IAZSToMez2koNK/gq9WlgnEMscxf8EyiGnTOhvlByMH/VZSAWE
	CzNLy3wFdVyb3RTYdZRtWMnyJqTlybe4mEn6viT5ZedU5F085DUztYhRblnsI/J+yPQSCP
	8yBxlYsoLjGgrYMOKWELw66HH9lzAEo=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Po/YqAld";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A239A452C2;
	Thu, 17 Dec 2026 12:48:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E3AC1F00936;
	Thu, 17 Dec 2026 12:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511691;
	bh=TsMVFT7uFxkHWg93wN70TgeVINTiu3Ad1gQ04b/s5Mw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Po/YqAldmLtqGjw3leHa0sZ6gTa1AhEriPvrZTRMsTATirKIy0gB7Oh/g0RNI897V
	 QkrQjF9aHw0Yo+unmFrgyG7QxgfPADwZAFREpaF5yuUni0MRK3/5nzh3JdU0O/ay9r
	 OESKXHwp10mrqfSycMZ3LH2Da9YzATxzm5bvp3fJuF59pimS88DddWpYp4OyjobT2A
	 GrGR2iM79t4ayl8Dlcr4wo4ShYl0t8mhAjcR0+vhgcNIRQT7qhzoaoVppjJ2d6QQDt
	 2cicE46O80tHwPnO1bTn2FWG+F8ZnxZFePivZWfUxVPPjiikYHzHO0dVS9Qg4L+hLW
	 ZNWIoBtanyrew==
Message-ID: <sashiko-outbox-275252@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] mm: kmemleak: pluralize messages in
 dedup_flush() and kmemleak_scan()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Antipov" <dmantipov@yandex.ru>, "Catalin Marinas" <catalin.marinas@arm.com>
Cc: "Breno Leitao" <leitao@debian.org>, linux-mm@kvack.org
In-Reply-To: <20261216124702.213160-1-dmantipov@yandex.ru>
References: <20261216124702.213160-1-dmantipov@yandex.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 12:48:11 +0000
X-Stat-Signature: m97pqe4hkbnnboewbnsug9hnxmdce8rz
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D6D1720011
X-HE-Tag: 1797511692-259803
X-HE-Meta: U2FsdGVkX18w6Q6fAYaSA9Zc3rpI3KO+nsavYxFDq8TiT+ps2frFgAkku8iVkVb9m2hEy4i7vhkghqwnWoweYDzY+dxngXEFjDMSECk0MNRxSIHB5aAWeHhtpRJ4I8Wiw8nMAy0YB96s/YS14AzF5XmofnidofjGFQ7EvDue78SkWi0dS2bQnA2NOmKG3epy4QXnd6VK8daaQakCEkMKGG1ATIOh0JbUvIM/PrGbiXaMYNbaz6Ww227vz3ygOOa/msRvAlmzMMPOT9Fkwf626Lao/eYxkPZ4qCB3RxjfzYS0DoicXjKjbcaTGZArqSggYNkMoZ3GpIOVA/zoRQ4V16vXmwH01DLypJk453skrbkoxigK214awE9sUwHg56DhjS2wZQgwdwo4rFazQqnF6PUa4/YrXPRG6ABZDTSB3e4rcbQVUhH/bBynxrXDPQ/yg6HqgfcI+YmeWrm2JNh8PhNASHPveOAy9M9oGHMyVVwM9Cwkqz9/Q8gL5wjx2ORHmPPQ0zDfxnDknJSGeVLwLUbmwE+sAZfht1GkXK8jXVv6k9qPu0VOgTjgyvNK+02qgqN+rzXe7moDGl5hNs3HauJ0G1CFjyHVUShwdhQnX3CIPbhNMs5GAYtNoD5KyVaTsOrYHRsvb66+sPv5w/EK5b7zAqooNTGoN21nllm2UoPauuOP1R4nuU8Du+SpDVUKhS7SnjbsRTyD9Hw8Z2J3cLi22VX5vLPev+qUAxwCzN9bg+AJSvC46e2CgpYQBUZsby6oGDg0WgcprexiKUiHDN/fyNy6NwocS+TASfKBj+QjYkwdeZ1Per1JwS7xPJ0g1eUIdSDnWkH0/E8pYJr9nspj5ABdyIxLTfvEn4dh+7F4r5irmJICELzTYgy/1nIvNPCgsHHCLK9k9suj33v9YYMuqCY7vk7toEicNMnDq5kwVopErwBxUiQ+vVug2KhURk65HbTIWlr0NEmRFat
 M0hggwo+
 kkBUe1awU7i5zenW42g1Jk5cBzsOuG5zJbihAIvNEucmLpNSysuvu+quX9tHXCaoDz6pjfU0x3lpaiqCdnxhJfe17I0cXqNN3O+BEsOQ8uSY1+n/3bcg0kTsQiLAmLm7yZsQdV/N8DMDofT11hosCvM7qdwFwUnXqy/x0h01KnE9gjapBZPtsfwHjXu3P5TIwMYtmSNuAS+CT33yO8pQ7AtaaxOjlGSL2iUADJKFeW+4Dqd6KmZsg/MvKaYqXgR/vRH89nND+ougrBp/O66RQT+DAjaPCQEynVu0ImKb9ZD6TTUeVspGCXBzOOAhZhSbkKbCBS00xYg7k1ZVauRRCnZDzpH8UlPihXpakH0ycd6hTY1hhDzWRKxHb/zlYVktZo/YD4/7xNGab7cL+B0LCtIEuDhQua5Fqi3VHCIr/oWiwGgSGok77XGCIupMIpfoJqNOjro/LpRT2AnWl8TDuXdH3gLY9fHNHz4sj5/PRzb/lL6zSEP7vRbRzOJqk78NtsnHcw6gqAlQPzKiA0wjpwQku+sCCGj2RZMI4z6osFbHaFCa3qoLJNcHh17dVadJf5+eUImn2nHlW9LZoMYTDAfsUDXoLP6oxA810h21XWE9tR4CpdDSQrSwBv0bjONj8C/MxE4L829WiMz6lBZYL5LN7msWT2BgSALA6y0ngEkzx/uuusmMq76iLMVECZA3Aqsp2btdYFYL4BbfHd1sZTRq69EMF2uYtsdczlK2RXI0HaKrmTPtC7hf/52/qxldo7ELo+oCR84ucwl+QZRecryhOt9GpNoPyjo+fWLCm4JWxLA3ySG36EERr5InKvxtCxo3o
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: kmemleak_scan() pluralization breaks
  ksft_kmemleak_dedup.sh boundary
--

commit d30b21b40f9f2e7d5636be003e885904baa18ac0
Author: Dmitry Antipov <dmantipov@yandex.ru>

mm: kmemleak: pluralize messages in dedup_flush() and kmemleak_scan()

This commit uses str_plural() to pluralize the duplicate-object warning in
dedup_flush() and the per-scan leak summary message in kmemleak_scan().

> diff --git a/mm/kmemleak.c b/mm/kmemleak.c
> index 0da7e64e217b4..4d83238e8eec2 100644
> --- a/mm/kmemleak.c
> +++ b/mm/kmemleak.c

[ ... ]

> @@ -2237,8 +2238,8 @@ static void kmemleak_scan(void)
>  	if (new_leaks) {
>  		kmemleak_found_leaks =3D true;
> =20
> -		pr_info("%d new suspected memory leaks (see /sys/kernel/debug/kmemleak=
)\n",
> -			new_leaks);
> +		pr_info("%d new suspected memory leak%s (see /sys/kernel/debug/kmemlea=
k)\n",
> +			new_leaks, str_plural(new_leaks));

[Severity: Medium]
Does emitting the singular "1 new suspected memory leak" break the scan
boundary match in tools/testing/selftests/mm/ksft_kmemleak_dedup.sh?

When new_leaks is 1, str_plural() returns an empty string, so the summary
line no longer matches /kmemleak: [0-9]+ new suspected memory leaks/ in the
awk parser.  Commit "selftests/mm: adjust kmemleak verbose dedup test to
match expected output" leaves this pattern unchanged.

Without a boundary match, flush_block() and check_and_reset() do not run and
seen[] carries over into the next scan, causing a false test failure when a
subsequent scan reports another leak with the same backtrace.

Matching /kmemleak: [0-9]+ new suspected memory leaks?/ would handle both
singular and plural forms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216124702.2131=
60-1-dmantipov@yandex.ru?part=3D1

