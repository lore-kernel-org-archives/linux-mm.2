Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6592E606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=UTu9m3mo
Received: by kanga.kvack.org (Postfix)
	id 4451B6B05B4; Mon,  7 Dec 2026 22:28:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 41D4A6B05B5; Mon,  7 Dec 2026 22:28:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 359AD6B05BB; Mon,  7 Dec 2026 22:28:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C561C6B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:28:39 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3BD2E1A0940
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:28:39 +0000 (UTC)
X-FDA: 85519383558.20.4A0EC76
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9B68680005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:28:37 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="UTu9m3 m";
	spf=pass (imf30.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796700517;
	b=phKkl5My8nxTNoCOR6tFijocw58wXnx2p/LLz3TJnBlejZDkQK3rmeqPRx/aOVZeBD/nY0
	zakFhAV4+bWMtcXT0JpZ2fwV67pO2Kpzuz5ebQSPrMs61bU12yn3bDEYBurQfpJUv8soEF
	/hwqdDPevuJ7cGxNwC14YWF/WuTPoLw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796700517;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q3ZeGT58VUeuu1otV3V7i2z/US0oQmMnng2Zj9VANBw=;
	b=Pr8+3GFZeww855Fr8vZLrJGnxxhhT42KbTatCb+AncLIl3r7JFU4G0EhjBnQ4muy67u36s
	kEXCHVdTMnzkTlg8fmayIiI211cDP2CjKLHhm9ZKCc/1nPg/Y6T673YAKJGjYGil2efUBC
	0x0uNH+Gn+eZd+pBekusKP3irK83O0U=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="UTu9m3 m";
	spf=pass (imf30.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=q3ZeGT58VUeuu1otV3V7i2z/US0oQmMnng2Zj9VANBw=; b=UTu9m3
	movn/avbtTWj16mB6i78L4byB2Fz220ZTu3pVOqXc2jvIciEdWQjfhUKbdmgHZq/v2awbtCJCnpTe
	cwKWbCkagi1v+CdhZ5B9WMK57QB0RzOHu91kOmUmkFbIgHS/KbvfgNO6NeKEFn+XGf4ldCcRCv7cq
	DR3OKjmWC9R6HwENVbJIj2d/YmnjrV2urRJliJYUvLYSOKYUe1/+8iS4o+Pnaya7oa4t1snG1v3jk
	cdg4HKEkj+5UdQWN27pnVZ+z5hkE3hiS9GfnOgAqNENgl4nJj1KF1gG64VLHjGBGHXovDmi6H8d6d
	0EnHpy58VwiV0nWI+GOZdUrXKI5A==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xalra-00000003FoD-40hT;
	Tue, 08 Dec 2026 03:27:34 +0000
Message-ID: <2b1c728205ccde84078c38a41f3421b67b103065.camel@surriel.com>
Subject: Re: [PATCH v3 5/7] kdb: don't read the parent of a reaped task
From: Rik van Riel <riel@surriel.com>
To: Chris Mason <mason@kernel.org>, brauner@kernel.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 bpf@vger.kernel.org, 	linux-kernel@vger.kernel.org
Cc: Felix Kuehling <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org, 
	akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, 	tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, 	yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, 	emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, 	danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net, 
	sched-ext@lists.linux.dev, linux-mm@kvack.org
Date: Mon, 07 Dec 2026 22:27:34 -0500
In-Reply-To: <20261207195925.14861-6-mason@kernel.org>
References: <20261207195925.14861-1-mason@kernel.org>
	 <20261207195925.14861-6-mason@kernel.org>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9B68680005
X-Rspam-User:
X-Stat-Signature: 41oy5i5gokbnttj1z6y8wwksomo5ypna
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796700517-854078
X-HE-Meta: U2FsdGVkX1+ZNNlPPNL92qCHMcaDohHBsdg40kL0bMTYMJyv2eFdx7lBJYZqVDa9vC8PaoZ4uSxu6Je6s3rKGdf4hfBkr8mY8uRaQHHb8I1a22ZhE0XEJVRvZeSmyWzSQPWVfmFybmVXFpN15znVhkZGY0peRMUyeSsdZLDfPNR8ZxutOapKE4XeDkL1RQk5CNx3eUGZn4JcJ2hYVpFxnmfvT1lkdsHo/AE++XiXQJLwk2uZjGhYAIFZOko79BwkllGh2IVxesmHMInX/zNHbMmhnO6qwoeKAnd9uKH9FlmBOR+ucEsWPfAyLbP0abSK7tUGmFNTTjLQe0VCjT7Mw7h+sDBq5SFUH9l6rFkwfAtYSp2+MMZIvmidXwZU+dtrDlJVuph9G3KZKBiN5zJq6lP7haEZNIepF0QqaJB7hbJiawJwPByNeOf25hzLLjhFtkYyhQtp66c0wfobpsxEvwnd5HuhWyrejCw2dMrJoKWNysoyUnG5pc1BLmo2MkTOd2eVOK3lw2PWHEhUY8ETfXu/w6LG5NJxZtE6ZaFDPsvppA3LVeCTsbq+GcNksuI+81/8QdMXtkHUzLWrssaX13bZs2ukAhSPHVOqZOJE8Nst7chZKH9HQor09vJ9tSpaJjaaaE2kz50ShgiysiOpCd1KWyzgxeuO1RU9G2Ik7FdAlJfmPIrwqqJ5T43sS/rJfdlaYqHa5HrRIxcExhYTzhuEdWljyLLWVq/aHVmZnYoeo3Fx8EdUD7xa7OoL4312WhDnPzII8CAqMMj0GJkGHiCcaFbO8ih5hORWPsgudRAFOlnYrVV6tzhokNVxxTb4T6q+5Uq/GDDup6r+qvFBceocOYjRnqx6bLjCIa8rbCFS/VuwwQGYYtfPdxvpnC2lNYerpOXAipNZn4Owu/rbM7GLsNCBqAzo+KdNgs7K1JCEEjelhDkmUKQIfeKvcb5bqSjZtBiEIV8Ee6BEWuy
 yPYekHCY
 Qat+R0zUufYVF1xngnM6yVCd8Emosw5qf3DIDuun+kjgFLJGnU1jbwD5hEhAiDb2a9LIy6mDziYsZC6+w9E+H9v+nOLiDdOUhAYzrL2wVeZ323R/GnnlEB/KHgijORg4HdICQq8t35XkQxOoUKDDyy/4j1uV40781XG2fJtoC5HwKebC9fPFhV/sZjx/lLo2P20xgBGRltGu8uvVsBSVPX7exNGdKXJjnFsGACcZfanPfCK0upV7UC/3O/QCKLBBOL6NwqOQxSvVT+ORGI7qLP7unNSMW+km7mEDxVTyfFO+HXjjHxr8CxWTsduzG2CEpyFpUIsZsKlzAF1weA0IBEuACN0TYVdN1kJRC0LEizHSjuGiywpp2fJTjFbLI6Bqm++4AiZIeMT4YCBrLzJQKw+8IVf3k+h5z8a4OihaJzPZ1J7jn00EKGuY6rUe5eT5EALBtDgGgZDSUdH/ygxZow/9LRRkaUWmcc2weTTuS7xYbwUoG0kLpWc/PIOKerMp3ujts
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-07 at 16:46 -0500, Chris Mason wrote:
> kdb's ps and bt commands cause a use-after-free if a CPU is still
> running a task that has been reaped.
>=20
> A task that nobody waits for reaps itself in exit_notify(), and runs
> on
> for a while. If its parent exits during that time, the task doesn't
> get
> a new one. kdb_ps1() then reads the PID of a freed parent.
>=20
> The fix used here is to skip the parent of a task that has been
> reaped.
>=20
> Fixes: 5d5314d6795f ("kdb: core for kgdb back end (1 of 2)")
> Signed-off-by: Chris Mason <mason@kernel.org>

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

