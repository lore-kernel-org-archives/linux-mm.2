Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFD8A606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtGwv/+s
Received: by kanga.kvack.org (Postfix)
	id EBA416B05BA; Fri,  4 Dec 2026 11:48:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E1C746B05BB; Fri,  4 Dec 2026 11:48:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D31EF6B05BC; Fri,  4 Dec 2026 11:48:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 77B7A6B05BA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:48:23 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D5A241A0436
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:48:19 +0000 (UTC)
X-FDA: 85506883518.09.CFBCF2D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3D9F71C0017
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:48:18 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="UtGwv/+s";
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796402898;
	b=yl4SZ5k4DaRB1PXTZDirdriSkVrLGS6hUbvK9Um0mMoJnvNVMzWmjVsm6+Ag4XjfohP4d8
	/rJSMbzvh9JfvFXWX3clkJEJAhlq6i7den8FkEQrdPnQxdPabG9bX8D4mrCRWr1YLSpp5t
	ahpyDGnwsM/QSaOMDSFsTWrr2gluUis=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796402898;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OSDdUgA9qRmWT3QSeLmNnlk03ivN/IkJCh2m08zp3uA=;
	b=VWB99CTl1NVBa5xHFuDsBbKIbaQ5f1q0a3+xgvOe8eN1Pif16qmodNFpFeD9r/2JpFltU5
	jFY3/UNubYxzZ2eD2BxFRiBYDbY2mSx3xefd1Li+r4gYFCH+CwYqZUdmQ7bmzlOE8UUNss
	7VbACwvXCWg6COikpwPBv5xWohk26Vg=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="UtGwv/+s";
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3D228450CD;
	Fri,  4 Dec 2026 16:48:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 223511F00931;
	Fri,  4 Dec 2026 16:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796402896;
	bh=OSDdUgA9qRmWT3QSeLmNnlk03ivN/IkJCh2m08zp3uA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UtGwv/+suh1Dp5bbDDHfhdCUpQjRLZgeC8Rw4jfeTNPoqxGSoNQy34Der4nY6KVsp
	 0YHsKORjmB4iBXT+d218DtLX4GokhuCmDWZwUn77xE52kRQLLYg5jySSzBQLmdZUUH
	 sHP1DpyJ5aPnWE08Kry/maMkuZmyNDiREU13sU3EIJIDwx13qGoDwd8238XWc/N5Br
	 Z5LB4dM2qwOBWHR/TjQiO5mbG8sVTg+aZbTLW8WAYJDJxgTkAwaJEj8FhhcNDCroLD
	 NfjxYcVNNTX5zkDCymqXPgjr3xGX4xrUsPzEjMNg+jMVvmz5qrs0iNS09rvXT3aTjy
	 Qb+QkdPo7Vt8g==
Message-ID: <sashiko-outbox-250221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 03/14] mm, swap: refactor free_swap_cluster_info to
 take swap_info_struct
Reply-To: sashiko-reviews@lists.linux.dev
To: "Baoquan He" <baoquan.he@linux.dev>, linux-mm@kvack.org
Cc: akpm@linux-foundation.org, david@kernel.org, corbet@lwn.net, chrisl@kernel.org, kasong@tencent.com, urezki@gmail.com, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, baohua@kernel.org, youngjun.park@lge.com, kunwu.chan@gmail.com, klarasmodin@gmail.com, "Baoquan
 He" <hebaoquan@kylinos.cn>, "Kunwu Chan" <chentao@kylinos.cn>
In-Reply-To: <20261203164336.864691-4-baoquan.he@linux.dev>
References: <20261203164336.864691-1-baoquan.he@linux.dev>
 <20261203164336.864691-4-baoquan.he@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 16:48:15 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 3D9F71C0017
X-Rspamd-Server: rspam03
X-Stat-Signature: ingt6rseuypz4oebsdq7rs5qu1r9ajei
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796402898-45710
X-HE-Meta: U2FsdGVkX18fJpORkfU15oiXNE+FxzBUw2PfTbTlavialOQkwwOHRwyNlbSnCdFX/f5snIzPkbKi5eoLhVcBM/Wmar5ZUVgT7e77+uAVUyOj/MmnMaZpKbzDtNtcXNAz63qp8UA1jJGGRpiQWxbcXXSo1DLAitjTa8Sf3EHUYr9ODfTDfkImV7tapt6jg1BIUHx/5+hx6FAJza4am8s7tTM4kOaRCYwk23lbwiDTPupG1ecKHMhMIca2EYtbPO1HqYA4+cM0Oq2uH7IPpBH3mRMfq1ywuviJA3n+jZhstbV7THFZHQjQDOEaPRmaKvitI/zPDh6+XvnbE3Ny8gHms7MlajTYuOskmR1ZJy5AKNBW9fInyddqEjpBt/WugFXPNu+HFQjOnNVfKkuI/CO3sjHPg2usscgu4EpxHctJOtb/1My/vQWPu89Xocl1d8RECkTEKidI5+jrVMZiKJJPk/V+2drEwU2q5/I8XsncUOd9Vlu3gXynaWilGt9TFC74ffWtRYCQWw1Xn2mPKpdKqghJ7l558qUkcHuiR2o/BukIFu66owgNHADygdVJR1A3nb88ONU2boh7Ae4uYyT/RyPmSz1WsgTiLlZvFGGqcOYnbw2CgF4SekTlic0x0lHwN1+KI9xP3kOuicw8GF2+q7pH/yXJAEtSZusbtRCb9yY5cB12dzVWIcIu6m+JtUqDFYaLKaIlNSOhg/XZa0KZCJ6XRWsGP9iPuShGvkkHtkhmmO0XcLHZT4Uh5Qe6yQ2EMYNUUBD2J93BSQZnv5fMRkIpNkymQW/Z/KWtTnULkbXsgZPCtEK98iOSL4xvKPNqVv7MXC4oJeaybI4mldzd/xlVTorr8VaNUboq4/WusXumuaBv4kE9J94/Tpqglotp5zcjkcc7taMLC3yg3Co58ZU+LLnylCTrnk6rsn6cN5C7LHQMfMX2D9vBkMJVYAyaZqIej2HTb/EvmFglPyN
 dllpId4T
 RLTmcG+hSO+GOANgTPCuggpENnpckUA4jBUWRkyDLQV6iFOKOvao/22/2cBLSSrRZLzaocy/kyCqqZVWar+bOvNrLZHdKgsYoGhiMYShiWQpLgu7vIYR+Yabbu4gPP7mKjroBQgSQNGw6pwuq1i6ouDwhVKPvFpfnNXUseq3Y+XKWn68O8jA30e4E213rdwhrBbCcXUHsK4o3wo0S6lYOY/pE8X9WOp7F2z0fHBGHVDDgFF84xE4G8RgRLbWjq+V9QH763Ik8MIB4X1LPEdhcPHNf8IzhKQxla/2N5XIahqsbjTx8anqJ/OOK5/SqawiyVcl6djKeIYoRWgT+PEapRnSbI+EYL2K6SUDFSTF/OL7wdYu2KdH+1aL+NPgoyZCLSzBHUtsHNnqBQ5bArROQDHWQj0txS6pQc+XgGXLGokdfD6FT5gbXLGhU1e/HnEXsxYuvNAWz0MQbNVOBeWvni0ZWgdDaZjEy6/1fKEKg9dZ3Zn0l/HXQv7MASy2onSTgcdYcUHwSvWY76xG3KO4GGVKnxoV4eWUyg2llv/zoJNUo0P8+lL3zICTYDsVuuseZb6kF7pF52mgEngNflBs46P+4gMCJFpG4qxTV777HPG2aEZGp9tesvgRpc1uuwl0uuBmYPJ6tWzzxpd1T+ACN45iF7YLARgRdnFczJrWxqGAHxT6LMFD0bdFvMdlY2/4Zdpt/+Wg0Jwq7jrEukuRn7k5v02OQvYaBP03Cgstos6YiQUiKP1g1BtFMqhEvkkWGlc7frpatWj7H2VCAHSoAL6bPWHwlZKkrlDdhIeBT5n3P5l3lYtNdPz8M1yOlFhhJTRVwltQ7p1/JAQFawcc0g0Aarb0ms2lmUiB3BOS0KdKEOsTeq1/O3hB+Cpi5akhgmlwIjTemRvst30bXK0Tztf1IWTFebKa9Qqys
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
- [Low] mm: redundant cluster_info assignments in swapoff, swapon, and
  cluster setup
--

commit f9d22060727a70e6e930f46ace975242c7c96f88
Author: Baoquan He <hebaoquan@kylinos.cn>

mm, swap: refactor free_swap_cluster_info to take swap_info_struct

This commit changes free_swap_cluster_info() to take a swap_info_struct
pointer instead of separate cluster_info and maxpages arguments, and has it
clear si->cluster_info after freeing.

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 558c4b75bf928..35a079f2bb767 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c

[ ... ]

> @@ -3361,7 +3359,9 @@ SYSCALL_DEFINE1(swapoff, const char __user *, speci=
alfile)
>  	mutex_unlock(&swapon_mutex);
>  	kfree(p->global_cluster);
>  	p->global_cluster =3D NULL;
> -	free_swap_cluster_info(cluster_info, maxpages);
> +	free_swap_cluster_info(p);
> +	p->max =3D 0;
> +	p->cluster_info =3D NULL;

[ ... ]

> @@ -3791,7 +3793,7 @@ static int setup_swap_clusters_info(struct swap_inf=
o_struct *si,
>  	si->cluster_info =3D cluster_info;
>  	return 0;
>  err:
> -	free_swap_cluster_info(cluster_info, maxpages);
> +	free_swap_cluster_info(si);
>  	return err;
>  }

[ ... ]

> @@ -4013,7 +4015,7 @@ SYSCALL_DEFINE2(swapon, const char __user *, specia=
lfile, int, swap_flags)
>  	si->global_cluster =3D NULL;
>  	inode =3D NULL;
>  	destroy_swap_extents(si, swap_file);
> -	free_swap_cluster_info(si->cluster_info, si->max);
> +	free_swap_cluster_info(si);
>  	si->cluster_info =3D NULL;

[Severity: Low]
Can these three redundant cluster_info assignments be dropped?

free_swap_cluster_info() now clears si->cluster_info to NULL before
returning, so the trailing p->cluster_info =3D NULL in swapoff() and
si->cluster_info =3D NULL in swapon() are no longer needed.

Likewise, setup_swap_clusters_info() now assigns si->cluster_info right
after kvzalloc_objs(), making the second si->cluster_info =3D cluster_info
before return 0 redundant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203164336.8646=
91-1-baoquan.he@linux.dev?part=3D3

