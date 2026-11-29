Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5ADB7606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dVJTphed
Received: by kanga.kvack.org (Postfix)
	id 6A73E6B05B5; Sun, 29 Nov 2026 14:51:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 658226B05B6; Sun, 29 Nov 2026 14:51:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5456D6B05B7; Sun, 29 Nov 2026 14:51:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 29AC76B05B5
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:51:30 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B134D1608E9
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:51:29 +0000 (UTC)
X-FDA: 85489201098.10.C8797A7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 0448080005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:51:27 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dVJTphed;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795981888;
	b=GD645LuLP88wSU9qBKgOeujJJCng5v09Oea7P3wpzvdhjpKpKVECiz7k2TSCHlahCcaPwr
	XlXm+GV1WH8q7KIxMVdD3ozFuiu+7s2q0UmYFAMi398/qCZCushnfp724RifUSWH6sc3jg
	Fq+bJCUdF/e5tvpf1KKiRIZzU/DzQNU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795981888;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6c681xm9NKrFnVwb6RjHHZZ5E1r97mn15lXSPIQh1Bs=;
	b=bHs9zNiwfNSPqNx8iqDREMOcuLuZoqHuvZlmi/N+aYVYEGi2ftuGSfAB+ZCnRyGyuywKQI
	/gplPIgZlWu9/WyiV4VMtRrMDmkmVnlJ9ICK/Odj1VGZQWLXHxBwo5CLUlBJkB+HoL6Tsk
	x5sMH4I/JQVpaHxk2pQYJcp0SXpJpT0=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dVJTphed;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EEB1744488;
	Sun, 29 Nov 2026 19:51:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EADE51F000C1;
	Sun, 29 Nov 2026 19:51:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795981886;
	bh=6c681xm9NKrFnVwb6RjHHZZ5E1r97mn15lXSPIQh1Bs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dVJTphed0m9GB9uaKJHucgbNZzwGs7OUWhmiqooArt1goflA7yYNKIlUrLgXAElzZ
	 7cjkr+O+awZnuw5TMnGTDdPYoJlzAoZyrlXm6hfJ6NN5aNPXL2igfnYc9+SPe5mOdN
	 IC+37NuulDyHE2SwzRsZnq7mBD/RFYAdVEmaNRwBU1lbmy4EZTPlpl6kWgJQ8VmB0z
	 6RWuTJmK+ZxHNhrHYrUFaARYlmYOplxfa6WqtlcniYKdiNp7aWLoXWOaugOd5vCAc7
	 kUq8l91FNa4UEzRpfFrzb6BmvyjmL0gdBBli+dMldTua6yt3Ey8OpM5eEpyQqcB/zf
	 mnDFX6EdvQoSQ==
Date: Sun, 29 Nov 2026 21:51:19 +0200
From: Mike Rapoport <rppt@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Chris Down <chris@chrisdown.name>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, kernel-team@meta.com,
	Breno Leitao <leitao@debian.org>
Subject: Re: [PATCH v2 1/7] kho: Reclaim the metadata page left reserved
 after kexec
Message-ID: <awyCN49XqQAof3Cn@kernel.org>
References: <cover.1795857773.git.chris@chrisdown.name>
 <4015fa169046f1ac59bf3d8b0218a2c2e6c7ed22.1795857773.git.chris@chrisdown.name>
 <sashiko-outbox-239902@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-239902@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0448080005
X-Rspam-User:
X-Stat-Signature: kgf96yx3ehakgoaqpidohmtxb8itexat
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1795981887-421172
X-HE-Meta: U2FsdGVkX19z0kP2osWgQ8N6dIs75P1PdufdhsQQ2VoDWvzGZj0zc8x+KQqcNAxKs2a3GuO+OiAaoIm1Um9cuqAepnCp8C7HsV8PGYfkDnv1+BO4kji7qH+44PDUkxS57aIheMJ3d/MU8qMW5bEBgJwgLMCvF+wEJ24v5bh3o3I1MDLTbe0JQfWO+o7tZt5RrL2YYBeHLEzpa5+gwjq2qQHBI0RMvTnBft52VBVt8ys10DGhWGoDoQMCjDXtDMftgFB7OKcoqOO4U2bLs/12hRGufBdNZtMwxHP+UUDI+zp6ZmtxQ/K2W5+pSF/f+BrFa96tCysTueu4BowudS543Ox0E7pyGadYuM2joiRhGe9KaH4crOtqr8hjasPx+I2TH2lfV3j59izr+fVe9Nw2mS3N1+P9jm4oJHoBp9QXmCoZJQs+ocVjJIGiQTWzQBlKARbOvCSnYhadfhbfRLFiGThth+P5GL6np3xTyNBzBWx0RT12b9ZW22bhtB5c4JlkgXvXcwvqiSnEgjFZ622/X/r/QoCj7RQrwqeFHFnb7RS8levA+YOqrhGIIhrKlrHMJ3ruOXPNQuuUAr2b5G8UzMrjNinchFWuevGbienXpCivCrvwBW9bKK+BKtb6bJ4QnnQiybhTtjp5AU32K01uwE1AbUxwu2dSfQiU9ZtIebvArSc+mp7NLYNN//pnv+KZsG0GEyacwctJjHmP6zllxFbuKJM4EYvboyeIARUvn3NHza4hn6RNhFkVs/928hNphwyS8D1BoQKoF3XYev87E5JyzkeVuTTUxiY2F2FyuxhmlhWrhQS4HlbCp+2FbNQBgoQxc5uM8urt8BmMV/ihqFfvXOyl3RmX/C0mbxzQSLBaxvG87DUhUm3amat7D2n9epEK4AryLRedeYVfY0X3i0HBrEGFfIzXjq/S1lVevy+j/TlW2gdjiDR1YKLw83y+FwfA36jL28vBwYMqxFN
 94Jf58JC
 A0nsfDEyn+Z83v2arJXmjiTLudrm0XAF/UcJK+xlaBVmvdPwjh1+eTqzQPIC/9g8m2bJ3rVfKV2Ec0cn+cH1bGfNdw3w9s6VcZ+1PfUgWYp9MMBdrd9klf7Qi54MTrJys/HZhVRUvzTZ+oJzJQqkwIpkJ/Mgv3ZZJKMO3nMf7s88GUXxG5JOwtnDrV8sSkeQ4K8E3/fYG4YKfvoAOSgt7bIez27cIxwm45r1cndF//oATongC2SW5S1Sb0E4mbYJ8XJVnvhKZRbv3yzoREfy6sL10pjmvNrHHAKWjCBCjZU5xIr7JIYShSpaxrzqN05AaX3XtyadUmgl5TUU4rE3P0jyELVgDyZJIXqqZA0wpmGTaqVfl9jxPIwdGpq2+Dsh+saSt1+T49C4dkdA/Cm+r0zshcQYzKkVKIAeqDB0VPDmyrSmK6rtkNfywU181e+M2Slgtg5oA99ew8xsWNvFDGCx4+oYWN9RZ5lmf2mucC2E3v2LwK6cpyE8i91XqFR8nctLk20bIWLtDau4PG1mvp53Q700B7Ivbf4lThpOLKonYPvCfN091D362p2F7yx0AjVnaX/hABdbFzFWpMzR5NCHkd1iwqqZsvKt1wqasn6fW5Fxd22ARo9I1Qhkxq7064jU+4rcDRWwIYmZBrq2aP4dyKJbT3bw92pFqkikU6EF4ARg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 06:28:32PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] kho: missing Fixes trailer for metadata page leak in
>   kho_in_kexec_metadata()
> --
> 
> commit 7e9850ca466f4abcb7e3445a206026f7ef5a38d7
> Author: Chris Down <chris@chrisdown.name>
> 
> > kho: Reclaim the metadata page left reserved after kexec
> >
> > After a KHO kexec, the new kernel keeps the page holding the previous
> > kernel's kexec metadata reserved for as long as it runs. It only needs
> > the page once, since kho_in_kexec_metadata() copies the previous release
> > and the kexec count out of it at boot, and nothing reads it again.
> >
> > Free it with kho_restore_free() once copying is complete.
> >
> > Tested-by: Breno Leitao <leitao@debian.org>
> > Reviewed-by: Pasha Tatashin <pasha.tatashin@soleen.com>
> > Signed-off-by: Chris Down <chris@chrisdown.name>
> 
> [Severity: Low]
> This fixes a metadata page leak in kho_in_kexec_metadata().  Should it
> include:
> 
>   Fixes: 76aa46b9e404 ("kho: kexec-metadata: track previous kernel chain")

Nah, it's not worth the hassle.
 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/cover.1795857773.git.chris@chrisdown.name?part=1

-- 
Sincerely yours,
Mike.

