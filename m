Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBF76606A339
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ailsVUaL
Received: by kanga.kvack.org (Postfix)
	id 94C5D6B05B8; Fri, 18 Dec 2026 03:57:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 924986B05B9; Fri, 18 Dec 2026 03:57:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83AED6B05BA; Fri, 18 Dec 2026 03:57:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5D6006B05B8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 03:57:31 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CC0A11C3F45
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:57:30 +0000 (UTC)
X-FDA: 85556500260.22.F2D7AE1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 29D571C0017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:57:29 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ailsVUaL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797584249;
	b=b2eyIKg5YqFb8U/I4w9jLFwWt3Fo4bYzeM6pfP327BW23AWSp04+xYD4JJTe0oHV1OUKtA
	PdYvc77PFzgZqHB3yucFuvRtP2xEpmB+gzfr39utDhEDaco64ivjgaH5vboBavftCJC+57
	pe2mBnlWFCVtjY0iBR4jmtKOaAPLdu4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797584249;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ofqshlvklsFKhxl2iOtDlpFAZT1AbbES4C/pUZ07+1s=;
	b=M2vNJ1vq+pyn0B92VI3zhEUhYE8Y7sxeJpVO1fIHXkPrKHPU4tcISb1igLv1jj1YKiTpWa
	LRtSFA0JHhL91w6KynKt84VQlHVRIoX41hM/KaIAPUqZYJT3xPrpcsD16YCXcVKLzKXPzl
	sQmuQ+Mc6SEJ7F/pKmfuSNXBcAmKfOE=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ailsVUaL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C52A40E2D;
	Fri, 18 Dec 2026 08:57:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F14561F000DB;
	Fri, 18 Dec 2026 08:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584248;
	bh=ofqshlvklsFKhxl2iOtDlpFAZT1AbbES4C/pUZ07+1s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ailsVUaLbZE4rrzL9VUEskaQDXhf0xL8JJMTRpsHC7rTdTRiVzEJuNgBNcjwobtp8
	 WxNXxQR6N1qSNjoJp3h9Y+lgpDzyFlqRgjot0Zjobx6/UlW38SCEOz5mEGnfOv2aRt
	 wkkjyCfg6Xtq5BRqm7b67uqxZQNUN5tH+dv+NLhaXss8HWkE2zHJ57GPaxSJDvK9bR
	 LCe0cFUbCanQB6EJC/0cEwhhCQ6FAk79KzN9TVl2UYKwFwfYFHeYw00by4pp3c8Amc
	 s2F7kKl+eX+ZYHRSOvFp+AhsOjhO0Xi57ncUF2UKAEGATkdjpbIZsV6KfWn6SH4P5A
	 wEk9Rbnp6b+qA==
Message-ID: <sashiko-outbox-277077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] lsm: skip the vm_enough_memory hooks outside
 OVERCOMMIT_NEVER
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>, "Paul Moore" <paul@paul-moore.com>, "James
 Morris" <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>
Cc: =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, linux-security-module@vger.kernel.org, linux-mm@kvack.org
In-Reply-To: <20261217-feat-lsm-vm-enough-memory-v1-1-8374dda97f3c@linux.dev>
References: <20261217-feat-lsm-vm-enough-memory-v1-1-8374dda97f3c@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:57:27 +0000
X-Stat-Signature: dqta8mzb7wu5nnnqk76mcdq3df3parmh
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 29D571C0017
X-HE-Tag: 1797584249-653323
X-HE-Meta: U2FsdGVkX18oK1JupcUMNuJRI2RfXMSVxOmVoyr/YEKKy41NLFKY23Bvpd1CnJ4brmAc2w/skSraADgi6kpcj1DGnbJzN8xVPGGVfPH/NlV7/+vN+NWd3OgTxeGbmGFu9WASGpdNyidZZs68sUaq2r06MMsPAOfB9PtzEWjfLSvKa6wFxNR1nURJt2pYczM+tWs5w+a+N6qRjfZ92ZRmUHAOIYnBEudy8BxI58p/mkuFy40FG3v1js+fOKcYXX+asnT6JIfQhurro/NuinxtVywMdeythPquYWtwCr7wmEyv0iOs5uo8eiiGBgLaEfo9kYzI1FxN4KssDROtHbJcw4pwH7LdjYzXg0NoUcLYJYHEZWym5XVwvf/HSQ4WtKFaORbEv59BZRZGg0NI3Sac+7TaT+uGlPMOkBBdeQiOxMsC4ohY0iJ4qGamYeDX5QV67W6wz2Qg+gGQ4ZXpX1Rwz7zhvoXif1AcCKdU6zyoxx5fkzd6OMhaASARTabHjDs+glMTuWD2uz7C5l2dHFQMogMfzS5yA+P7FrObzAy+5LNGEbp6GW+nIt6CBAG90OaK1Xd53DKhXjNwUZr6VToYK1mgaY8lh097iwMzJMqnMWRJcls1Tj+9V5fRiD+2JxLUtgmAeZ70S5dlapVTglvORXtsaleya4tf6zJ43QFNx/GeaYU6XhuuYIRKdVmXQRIEExIjjLLd79n6dsz22pxDDNW0/ObauAVCkCec1wNxMbWWAC5gbkLeiXwXWl6OOcvPrswCdxMfVXD3O1cPyN0XE3P0BwOF+UHNpvAS2AJvl1UJo1uefxb8LaYBDXRSduk/M++7wkBcwfcRgBClrGNxklGdZVMuk8y0rh/x9dzEywdp/GUxkRm2jLHDe/MfI+VfkGWRpGeQubvR9OJlSh0gM1iF2QwNa1TQZn800QnWrOs3+OUuLQmqXXYTJE+fi3/ePUenzo2yPyDXbz2uxBl
 RhMUHpAc
 xEjyH/aZQ9jw8qWPN/TbUH4L9UgUMFjOS68lty1U3lS8InRGH8B296G6wMydowDPy/dMjyPxJhLm6+A6+xyL3IuxASkplkpNLZipsXb9DRWIaWIh0bGYJEk89DxPfyHB45SsMWlyLe4MQKdFFK7dBPdr2pkRhtlvoa7StiNNvi5JmXKE5vctV4UewmAlbdVPSa/TItfSC3tZHiVUzxSbktZYBmqL376q7JwcAuuKSCB4rOAiSMLM9yU+oNSAb8ojqsW37FVnU+SLSmQ6oEhR6Wn6lc19LWP3qBhnaEiRrCTebrQL9mtV5pKH2J2Mrz+dbWrldX8H39r2e7WePJVVQXXvasRk2BQkHJkJV8U5eqHshb86xppk3Ofy1i4nITpb8b2QVLbXUAjEbjw+ZXlwtlbaqaW/g988LlfcBZhrBK/UWYBSCC8ZDLh73IIhhaKzkhKgG5En4j39NkxGW/ADDrXzw76RT6RS3MsfFYNfmUJAalTlKx/MaKs64lr+4vZZkH8/KYfW+t97uIQ2fyEaNazRU5k9WohjQ7/U+zmv96MDgExeNoOpRfeUfWBGT7ptBCeNKjRVmS1bwHt806QZp9aiumkea3wPWFoYhZUdR9m6dydhAmDoIgpEJE77qFwaZrD0tZGK0NMvUuG52wtd8uJNgmOwvK84R8pCQnTdTyB9jMjDoy2VzRTq93r1mRzWQHwJJM3BvS3tGewXTiU7GvdQWX6Iq3tzqd50cIKP+4/NEVb/Yn2TCEHsWc6jQCIsBNBJP7QVhkbsTVHC2uuAZhYKSqeaE6ZO/Vme4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] lsm: !CONFIG_SECURITY stub of security_vm_enough_memory_mm()
  omits fast path
- [Medium] selftests/landlock: cap_audit.other_hooks skips
  hook_vm_enough_memory()
- [Low] lsm: duplicate linux/mman.h include in security/security.c
--

commit 888cca4daba1118b0b2b7ec8e978e4fb8c24c7b9
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

lsm: skip the vm_enough_memory hooks outside OVERCOMMIT_NEVER

This commit short-circuits security_vm_enough_memory_mm() to call
__vm_enough_memory() directly with cap_sys_admin cleared whenever
sysctl_overcommit_memory is not OVERCOMMIT_NEVER, avoiding LSM hook
overhead in the other overcommit modes.

> diff --git a/security/security.c b/security/security.c
> index c50f833d55a6a..20d83458a6619 100644
> --- a/security/security.c
> +++ b/security/security.c
> @@ -30,6 +30,7 @@
>  #include <linux/overflow.h>
>  #include <linux/perf_event.h>
>  #include <linux/fs.h>
> +#include <linux/mman.h>
>  #include <net/flow.h>
>  #include <net/sock.h>

[Severity: Low]
Is this #include <linux/mman.h> redundant?  security/security.c already
includes <linux/mman.h> earlier in the header block, between
<linux/lsm_hooks.h> and <linux/mount.h>.

[ ... ]

> @@ -752,6 +754,14 @@ int security_vm_enough_memory_mm(struct mm_struct *m=
m, long pages)
>  	int cap_sys_admin =3D 1;
>  	int rc;
> =20
> +	/*
> +	 * This runs for every page charged to a NORESERVE shmem file.  Withhold
> +	 * the admin reserve in case the mode changes to OVERCOMMIT_NEVER
> +	 * meanwhile.
> +	 */
> +	if (READ_ONCE(sysctl_overcommit_memory) !=3D OVERCOMMIT_NEVER)
> +		return __vm_enough_memory(mm, pages, 0);

[Severity: Medium]
Should the !CONFIG_SECURITY inline stub of security_vm_enough_memory_mm()
in include/linux/security.h get the same OVERCOMMIT_NEVER fast path?

Because commoncap.o is built unconditionally, CONFIG_SECURITY=3Dn kernels
still call cap_vm_enough_memory() -> cap_capable() on every page charged
by shmem_acct_blocks() outside OVERCOMMIT_NEVER, missing the optimization
and diverging from CONFIG_SECURITY=3Dy in cap_capable tracepoint behavior.

[Severity: Medium]
Does this early return turn Landlock's cap_audit.other_hooks kselftest
into a silent false pass?

In tools/testing/selftests/landlock/cap_test.c, cap_audit.other_hooks
calls mmap() without changing vm.overcommit_memory to verify that
hook_vm_enough_memory() emits no audit records.  Under the default
OVERCOMMIT_GUESS policy, this early return skips the hook completely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-feat-lsm-v=
m-enough-memory-v1-1-8374dda97f3c@linux.dev?part=3D1

