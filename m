Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6077F606A322
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 11:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FnL0mV+C
Received: by kanga.kvack.org (Postfix)
	id 4F8476B05BA; Wed, 16 Dec 2026 06:30:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A9916B05BB; Wed, 16 Dec 2026 06:30:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BE486B05BC; Wed, 16 Dec 2026 06:30:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1A28D6B05BA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:30:52 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A07B7C0F2F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:30:51 +0000 (UTC)
X-FDA: 85549629102.30.6C4E4C8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id EE3FC2001A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:30:49 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FnL0mV+C;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797420650;
	b=MD4E8zY1jFEvbJ45EtttHvGZ7/H0t33hCEwuSC0RAlfLjKZ5naDRzgS8WJK3E3HxuW0Yya
	T7ihqRiJ5dk4ASX+manyh4pK7k9Y10W0LfDXEofFiWGnPkldcGdFoGHMFrIgmLEouydS9K
	7tANOSW7Z+XZ/H8K/jJLnc3Z2aF4u2k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797420650;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FJgJOjcWnMmfZ+ArrWTpzoDskjge8NAw+58AVi9YuA8=;
	b=mUAn1CDqjPoCiKIMdSxDrtB0pU47dmuercVAaV82UOEBBUac8ZKz2TYLgpDZzyXLL7BJsi
	or670qRG6PDGuV6B2NbW1XMMLXhSJLN8uYdwbZgzsOsZCbB9ebSR50L1jWQub2ezv4g8A/
	/veiTyKOO+zNsttlsnIogP9bYPXXeRE=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FnL0mV+C;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EEDB142E73;
	Wed, 16 Dec 2026 11:30:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3DE01F00936;
	Wed, 16 Dec 2026 11:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420648;
	bh=FJgJOjcWnMmfZ+ArrWTpzoDskjge8NAw+58AVi9YuA8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FnL0mV+CZBS/UC/VN0cs+GFht7hRi+byYb/okLItuyq0pS7wIwqK0PfKgOR11skzL
	 YBV0MLl1iWCCkmIuwK+vM1DSsYQAX1xDnWxujycza8/jdYDgVX8svugWlDO9RbSooo
	 g77q6eZsv6hToFCpDcoueCoY8TUo1LstZeeLfVDIqxM5BRoojBWWTgH/y5PnRi68Jz
	 iPeJfEKIvMdHTW/ct39QiWV32sUQ1J+/03pFleNrFnMeUkyLsoH6ntH9uKIgdZoS/Z
	 ZbOx590MfShDOTr8Erj5KqyM5pc5rBXUvrDN7PTB0ojvJ6bYfONVp4bJYafgwGRQIi
	 0LAHZs/NGPL2g==
Message-ID: <sashiko-outbox-272898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm: kmemleak: pluralize warning message in
 dedup_flush()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Antipov" <dmantipov@yandex.ru>, "Catalin Marinas" <catalin.marinas@arm.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261215112954.117200-1-dmantipov@yandex.ru>
References: <20261215112954.117200-1-dmantipov@yandex.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:30:48 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: EE3FC2001A
X-Rspamd-Server: rspam03
X-Stat-Signature: iubgqfyg8b3cfsz3bqarc1qb1ryq565y
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797420649-489775
X-HE-Meta: U2FsdGVkX184XNQmSSyCoTLWCNjtZmhcBFc2tBu/Wlc7eru+TZJmggNYJMoyqT0uVoHAVHFIl/DfscdmIR6dygkdL6+00bAauUazHcCvJF97ZzYRd9U60GqDHlfQIT3GIDH7DnpwRm1CueDPx0GtqScmPDwlVy+VWNVpf3/rpDmQiQxYJBaa99QqGmnVI6pqV0ly8dcEIF55bZR2t+SWK+wpXC1+qp9CLRIO0Bm3Cs7EC/FAF93/+hO04ubFj8dacFXhJN64rPL4Wu3rJoTZpjXzUrADIgs3DbplFcKGgcGVty3C4QTM8Ike/EEzb8So6L+D3E1jnL3YZNQauMS0N2xGq3fLjuFxP9u9dkwEK3Db99TizHg6WD6GsjNGyk7TGLmY+WZCX4wjKzdet5BcPV4pvo4Ksob2UhbzUkWergov+094RLi2nnXGqHi+OOnSAok7zn/dcb9NRdlofuD9kHSrt05DRBbr4f/I1R6goi5yvHCmEm3xTJvkRL63evDrRdsNKXRox48hU7tOBHSZw64B46vVaen0tE1To/V48ucEw7a3FzvU4DU1YM0cn41V7mPDig06FKaqDQU2ScLM2f79TvAiKDwByk+ktrZ9irOmQhVJpeJRWKRmuROcXnVXodnTuVGVNGqKawTPvzBweBq/iqNI+2B9GWcFgLjn6su75+G9mHff9BhE5VPvT9mFEN/0w9o+mM2cc4DLUVeOwZwXL5JUZE/ScoYnBi2hifAN0EV3VS+2T2YZL+m38FIFLDO4qf03gNQ9h+CnTpf2Yu/Xvh47RSq/XfSofLL7kYiEytswz/Wjn7jUhz3+mKJVzGFd4Kdp3hoHak7HQNGhJUcUfG4+BMtX1jrQQjC0TeHoKZ27f9H6bpOsdFYQ7ECvhuUz2b/y4MN0sQyReTbz4GNVCXd93mJJzuZilvZrqV8QgaihQvOMJGYziYk0039gAnfjallFSJi+ODRPfWb
 hRP1cBvc
 WpipoJDdEGuBkO47NXjV5qRegU8HUqI7sf5UKYH4bbDtJAtFjkKUIurI2A5GFiS6n6N7w9Q3d7NJ9HFt86KuuyRDXMxUrYHy8CI4m2nyBM7S8RdbSaNbJNbC9eLmqaFGjFHu4YsB5ap6Plk42sLDWQl7UmPEe7GjkEAPx/O5IFyaIcxMi1lrpQ7qk+a3qt5ywSmqvTYgZ4MYpJAzXUBoiCfd+fJPRRAlE/iIF9r8+2Uj6yyA8KEpw8WxINX0id0O6XiXcMponDNg8d4v5ceUNQ2kxgtELvSiXiso6MqVhm6gsag17OImgHdrNITrNUh8k7Ga/Jn0PKdYHYz1j86zxibHyRAMn1G8iIiV7c48JcgtZ6aQmoR6Whhwc9ARydohax8sLOQztMGvVAcoci6IyLk8a1Hnfma/GqdRXDDRfUdg8sJu/6A2FGOirEJc5aZbjGnvI53m4OBBPe1DTAu9CQrHlASEdEZHBttVcm2l7jBPdWSO+fAzCMZ+iPAvTLF/cfo2DkQzSIcUCAkLetPZgHhRe6FBTGTW2aZ3RAaCVPKrSIBOu5SPUfafxTrdT13WiJD4jCigVJDopsHhAWSf12krILqYoscvGdgJyqoU6uZZ3siFaFlbkskTpEmzzSHdSSTqO4V3wmEis9PqdiNY8ScnJEf9jcVcbf3HLQKniydlsPuGDfAIKRPuAz4mRFEuH3C64cWqT+fHQdOfuoc3vbgmUNFj+IPN6PGPUUZCsdG4Xr28mipoKXWFvqqKh8+EyUAXg+aVENhYXwApZITvHIOhgYA1Ft9byT0QVKc9CR3i4PQYM7Lt4CoE69RkagDDRUFvB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: kmemleak: dedup_flush() format change breaks kmemleak dedup
  selftest
--

commit e82e01f7d76cfb6e8cbb545c90e67f30db4256ac
Author: Dmitry Antipov <dmantipov@yandex.ru>

mm: kmemleak: pluralize warning message in dedup_flush()

This commit updates the kmemleak deduplication warning message in
dedup_flush() to use str_plural() instead of the literal "object(s)".

> diff --git a/mm/kmemleak.c b/mm/kmemleak.c
> index 09de0eb84e7fd..3833d74787dec 100644
> --- a/mm/kmemleak.c
> +++ b/mm/kmemleak.c

[ ... ]

> @@ -1900,8 +1901,8 @@ static void dedup_flush(struct xarray *dedup)
> =20
>  		print_leak_locked(object, !coalesced);
>  		if (coalesced)
> -			pr_warn("  ... and %u more object(s) with the same backtrace\n",
> -				dup - 1);
> +			pr_warn("  ... and %u more object%s with the same backtrace\n",
> +				dup - 1, str_plural(dup - 1));

[Severity: Low]
Does this break the summary line check in
tools/testing/selftests/mm/ksft_kmemleak_dedup.sh?

That selftest counts summary lines with:

  grep -c 'more object(s) with the same backtrace'

With str_plural() emitting "more object" or "more objects", dedup_lines
will always be 0 and the test will always report that dedup had nothing
to collapse.  Updating the selftest to match both forms (for example,
grep -cE 'more objects? with the same backtrace') would keep it working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215112954.1172=
00-1-dmantipov@yandex.ru?part=3D1

