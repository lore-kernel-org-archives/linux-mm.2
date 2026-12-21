Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16D02606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfIWceSs
Received: by kanga.kvack.org (Postfix)
	id E123E6B05B0; Mon, 21 Dec 2026 16:17:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC21C6B05B1; Mon, 21 Dec 2026 16:17:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD96D6B05B2; Mon, 21 Dec 2026 16:17:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 621626B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:17:51 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DB19D1A1672
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:17:50 +0000 (UTC)
X-FDA: 85569252300.07.74C6C67
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 1CD6040011
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:17:48 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OfIWceSs;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797887869;
	b=ZnuX6lihZDNE3s+winVs+Zydb+Ze3Gs0zWtQ5cE3ACQZ6BlNwwalY9RDhBiCbwkKtaxVfa
	jWAsdaQ/Lh9WNIqw7HWqXxUXzFh/x6ofZ9fqQhhBCg78rEUOPLb6iQ333G6g6Hnbsrb5YQ
	A3GaFB63OsW6hyVA7ciE5sSmgguGNKw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797887869;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ll2S88ZxcSdRvtEfw7Z5Mfwou2UoSo4EuO3ARUvtmu4=;
	b=7V3+OiG45uWjTkn8XinofZiNNF9xUVzbXqR/8vSXH4eC/5BmmGMSFnluW5u/zPv3RTqf2n
	gHuLvsxyggKc23O1SEUDBCu6qNDA99j1ey5ac46InHHCtdUfVNSHK2Zvv89AaR29QsRz1z
	xP9spKH2hB4+L/Y1totuuZdvvLouGYM=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OfIWceSs;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9578F60D69;
	Mon, 21 Dec 2026 21:17:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2534D1F000D9;
	Mon, 21 Dec 2026 21:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797887868;
	bh=ll2S88ZxcSdRvtEfw7Z5Mfwou2UoSo4EuO3ARUvtmu4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OfIWceSsYi1uOBO3t0ranVQ/euoblXNBLpdvcR8bSmITNdFdC2wDCwERIdYleJtpb
	 guxD0f8yoXkJqsDch3LpUisChnb3YERPeN5BzcDdgvQxWHt9PmG4CMkE8dJC4TF+vQ
	 XciYsIdK0Su3+8mMWAQqqhif/OmcOLkmH0D5/RQsqka6+vbKgw6j3zOt3M+g4KKDhh
	 H23RrS0U6542xMnNGQxB6frFu4Frhk4q1JfZ2AGHXf3g+t9ExjS8XRsEDUEt3KdL5K
	 vGopEaPqtwdVIHlqiH9M5SNQRYMcrsN5TFBXXDqHW2dww9X95G6R8ItWJEebMkbL8F
	 rEsjqNwm6q0Wg==
Message-ID: <sashiko-outbox-283333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/exec: check the relocated AT_ENTRY in
 load_address
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hristos Nenkov" <nenkov2004@gmail.com>, kees@kernel.org, shuah@kernel.org
Cc: linux-mm@kvack.org
In-Reply-To: <20261220211637.367431-1-nenkov2004@gmail.com>
References: <20261220211637.367431-1-nenkov2004@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 21:17:47 +0000
X-Stat-Signature: 8b1yd75okgmmqqktnpr8ariow75h56o5
X-Rspam-User:
X-Rspamd-Queue-Id: 1CD6040011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797887868-170223
X-HE-Meta: U2FsdGVkX19m2IkSuXlEHXJP2gNHlKoLtd2/s0j2LDa0mrgyDBGetX0MjE4AK2bu3w54QY+2+/UKGZs2Y+rfrBZdgZN9S3SkRtYlPY4Mqe2HC6LPhscHZxgTBmdPcn+sY2XabTLvvXo3VDuptzR2LpAVEYq5q9Cc8mT3AP2y6PAiNj6DjK0NI8sMSelMVP9dZ3F+Asi4E4mN7v7sigEAJHqQrIPFmbX/8tGtz9TAUzypI4J7DVwBME4LhKxAYo4q4gKf2xac9HENrExbmHQVWGAiQKUt8YT2UhTshLmRkQVo2SGFwxGn25LNp5OqU8k1ZXOQ5ZRTkwQWtJV7iZidbPgCtrY2Bs0xwPP5Bsml1tvw5e4tFt0i73gDgasw1Scan+uGm6aNJR7jDsd9ZjZg1xestIW3OmcCBxc1LtQ06eXxD2ap2LvCNTICM26qi7bemMUzMqNGcu9nSvk62ktN9loYrBDZPm71pnC0EkK1Uj6Ixd3ABj7FGF7OEpQYy9e14ElRIndBbKe5pPhflFXMeWfRLulqIICNlyw1+wmjsP4BISiUA7tv3cWHeLNsDYpOVYbxrOOV+0rQCU3kmQS4FFkPJqLq6IB1axDDl1u5lrNoTfmbeDdO1VFhMdXs5S8ex4JF8pTTtxKHZQFsHo/xYF62/SWvnOcEpUEZxVdI/puMP6+MFZ83LThRcEQ1Ss0pXJ+mHCEobqUj0UdVMmVfF76XMohZ6MXX6BXexT6qBk63DYfd6YtU5XAQMtU5fmhd+shOBkl16zKicQxrysxz3gkgmbmnfW8yviq0phRYLd70EM87FPjF+lxaW67V9tgjn/+6f1fGvB+E+BVT5XKaxuwKTxSXavsMBAtlsgb3cKE04ysn8t3Ke26eNI5tpvVKaCqKvp77zIH/iR/PGb2mqnB9G34Bcnjio5AtlLp9qNz6TAuTR5KLVOFoT92LlFhODUGedhH0nmhu4B2fM6E
 GsaWyFKJ
 5PAqBKmWFFBUgLeNUf0iVJDvTHxDdSvK5HwVayB+JWCqW3kks/cgk5h3fZrBvA2DwTaryANJ+RdWOar8V1oRkP2L82BC1YPNyytpQE5KkfpXFGEK1fr5YvWGZAHh+q/A6Wgaxx2J19YY136dDPUnXdD+AFYsT/ahPmdqcwknpHsizHLqDzDllxJNCqXvpEDBHSZDF5RkvZHyxoxbuC1Mm/1BQKQ0NbGfbqmKcsLWnafQImcrFXgL8ooBazG3h0LXiK5EHVKA5gKNlZgKmx8pAzybVjvNiKFbRHXwEeJVX+FboqbipyKhR+pu+H1MINRBwv++YWuYf8rpDpo/72LoQNsdyeLha0UFT7asM7sX0GApXIdk5WmGnQFEYsuVXjL/vO3rhfDfzIT8pXEvM2vhktqEmqsN51cXW1hIHN6Av60zXgeROf6vRqh6wUEidrW9GvJ3EKtTolu0yYJA6vXBGTKCxt6bs6vOW2agJRREzgyLeAwEjSw6C56VxmK5wIZk5iaHtZB6s5nfka/nm3eUxbUNRN7odma2CdszAFn+nnhiI03snVPAWZD842YdH+fDxkCyF4AbILEo+3Al/pmw3fZlyynGGca7nijaRKqQcMFb8U24WRP7lh9NvCQAFieZSL9kuS7ymkw2nwLnOkgcXmoIBxvgErejLe6TuRrXE2K2ZUcOXSr2q3jheXfSjNPAo8+nv3I9VurX6hwTHCwpnYBkW4bsDYvrdcPRe3OmYE1EMoMzWiozY6RgibRcYtYF/PqzlSdGUAYTHPYiXWmAzhZ2i0tSYxsiuQXQuU5Pt+TNHLhoTrI3W/KriuCN3eN9wf1g/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/exec: check_entry() uses ksft_exit_fail_msg() on
  fread() error
--

commit f32655102f13d6dd616295ae72b1be8b9db5bc7d
Author: Hristos Nenkov <nenkov2004@gmail.com>

selftests/exec: check the relocated AT_ENTRY in load_address

This commit adds a fifth test case to load_address that reads e_entry
from /proc/self/exe, adds the load bias from dl_iterate_phdr(), and
verifies the result matches AT_ENTRY.

> diff --git a/tools/testing/selftests/exec/load_address.c b/tools/testing/=
selftests/exec/load_address.c
> index 55fd3732f0294..fe82d733ab960 100644
> --- a/tools/testing/selftests/exec/load_address.c
> +++ b/tools/testing/selftests/exec/load_address.c

[ ... ]

> @@ -47,6 +48,29 @@ int ExtractStatistics(struct dl_phdr_info *info, size_=
t size, void *data)
>  	return 1;  // Terminate dl_iterate_phdr.
>  }
> =20
> +/* AT_ENTRY describes the main executable even when it has PT_INTERP. */
> +static void check_entry(unsigned long load_bias)
> +{
> +	ElfW(Ehdr) ehdr;
> +	unsigned long entry, expected;
> +	FILE *exe;
> +
> +	exe =3D fopen("/proc/self/exe", "rb");
> +	if (!exe) {
> +		ksft_test_result_skip("Cannot open /proc/self/exe: %s\n", strerror(err=
no));
> +		return;
> +	}
> +
> +	if (fread(&ehdr, sizeof(ehdr), 1, exe) !=3D 1)
> +		ksft_exit_fail_msg("Failed to read ELF header\n");
> +	fclose(exe);

[Severity: Low]
Should this fread() failure call ksft_test_result_error() and return
instead of ksft_exit_fail_msg()?

ksft_exit_fail_msg() bails out without incrementing ksft_cnt.ksft_error,
leaving the 5-test plan short (5 !=3D 4) with error:0 in the totals.

Closing exe and calling ksft_test_result_error() keeps the run count
aligned with the plan, distinguishes an environment error from a test
failure, and lets ksft_finished() exit with failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220211637.3674=
31-1-nenkov2004@gmail.com?part=3D1

