Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C89B606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XALRQbAb
Received: by kanga.kvack.org (Postfix)
	id 7BA046B05B0; Mon, 21 Dec 2026 16:42:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 76B446B05BC; Mon, 21 Dec 2026 16:42:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 681E96B05BD; Mon, 21 Dec 2026 16:42:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 44E8A6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:42:17 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AB84B141767
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:42:16 +0000 (UTC)
X-FDA: 85569313872.06.8A17BBA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id ECE18180016
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:42:14 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XALRQbAb;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797889335;
	b=u7E/2oeum6l1ClBSMHEyxWR3Kl9CYVeiT954KDH7G8SCMJXfnKnbvvmqA2f+7XZIVBTokQ
	6gAfJTBi8OKzzCLiqlTsh1ByE+F8EFuo5bDFt0FaL8C9iqnyFWLgZceOmu+87W8zj/VcXl
	KUoHIr9x6eqb17LxsvvPSv1VTKbIOdY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797889335;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lnwPjVuqnrS7zgRnhr2KcVWOQmIRzXm8Hl1KBjfFkXk=;
	b=eJENgsWW0HJO6RAN7EJ9gHVyLqHcVZUK/4BC15F555mPSX+SdUqhXlqpE8RWktoTKDGr1T
	yzlZ4ltjaB3uJ/bMJ89U69Lym2tlaoRtJZUQAExYmMoi0E0dc5CR406g7UY3JjFNhNYgSj
	3weWfBeDjz7mYrDnVKV4peZIfikYBpM=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XALRQbAb;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 83C6660121;
	Mon, 21 Dec 2026 21:42:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC43C1F000D9;
	Mon, 21 Dec 2026 21:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797889334;
	bh=lnwPjVuqnrS7zgRnhr2KcVWOQmIRzXm8Hl1KBjfFkXk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XALRQbAbQX0IpsdyyWFScGJSYWY4NwCv3fc96KX2azpgEZf/43gHoN6Kpkh1Bl43T
	 opSv2lt2XezanRenaU/Z/o1YwRq5suf0N0ACTa5iSa73hvIcZ4OVdwBTlD40qX7+AI
	 2yUv/f3JwW4TtjTikU8ktzGiSRRZM67KcOhEr4vx78IoiS4wFfyCX3fpC0Gho37lrS
	 7En9s7z9qsumbRIw6iuaNtdnuPmqxXR2XBb/cqOGPIBVOjFslEHQkWk63uqk2VjGQa
	 LhD0wXP/mWp5F+QXcY88TIxF5Aon2FMJKiNi2kC4sARR/3RP4Rv/XIu9I7R5kWo0oo
	 PYkcIB5hPEjhA==
Message-ID: <sashiko-outbox-283355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in
 sysfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Pasha Tatashin" <tatashin@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, "Baoquan He" <baoquan.he@linux.dev>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, linux-mm@kvack.org, kernel-team@meta.com, "Breno
 Leitao" <leitao@debian.org>
In-Reply-To: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 21:42:13 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: ECE18180016
X-Rspam-User:
X-Stat-Signature: kg39kfhmkgjq6enau6nda1e9hnmj4fn8
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797889334-218902
X-HE-Meta: U2FsdGVkX1+jHqC3MgROlDWRZEb9jxnr8Ni5ArTCsEd/aMSDEjeriqAxfBeo4fLjqQhI3SIh/ayei6+t84eRo/7629fTiIVom7O9B6MKtTydHcloee/hRCUu822e2xgrntF3dbSpMjjkrgh+TZJAuOLPQAWZ0eJCJnJM8a3Wiqd/EcWRitQCX1DmhLjBbzwi62E2Dy6uH3v2v28tAg3aJKhw0V1slF46XDmeVYOCbfJu5LYMLgV51mfmdho8hDWyL1VV2k6Nv1NqbBoqjk7ijpehsX5n/ynM69tHd1zfDQYdUqUZqUi//kQEbcgIiKEk45iWJVcnc2BtXgNdTvyvIqkAA95dCy9Ru9ErBDfhbcredhOocq63kle3dScLh7udpLAhJP1ZlKSVomdiHerKYanyFCnc6JAvqXYJB73+UFObzburUe1wjH666olhMlDtA9aqAcfPwDCGFXcjV4yKX49QHhXrYFw4WBfupD7uU+uOWkDHclkAPFcr0y7hyxp+7JQcTn1oicAHl566fvg9P5T5GdvpC0ZkJtwpFBsN9BpwTeTNoENYCwRtghpD1Ffr0W/1H+C3dVJBn+FB1bf5u69yJBO27pJZJ09YlVo6RogKzJOI3ToK1wx9hgyBPIblvlBkG7/slAJnr7cnzQK4jsKpTPT6985ToGL64kiTPiMfb521VgfmqNy+aoKr+f9qeV9dmrOproOKvX48d8jB1bsELsErYoPcdfg7TqksYPDvNo8QpM4y5bYHnTlcKLqg9z29GrJoUIQxCknM63/sny3dVvEubgYx5fwA8syiKoKLWtL5wioc3fpnMwvspc//NnbPzCYn8buiKwTjN17Oo6A8t1SgaIOw5t6ZTQrMN+9vtreId7lHa2U83AYO3LC4mtvgLV5FopRLZKKdMH+tniFtKdRiyGVWIoHxbzr6Frx7ujzEvbOph3wa4cOzHzqfmpIUeWUyWZtQGqrB7SS
 UcMOSTC5
 7jTkxAUYhmPh70ZPIXwCRXHojJ8u6KZEZhgU8QWHtwkZmUkhBU2jybcmYKusR1WynPJ18gHz78cj+YbeZZwLS2PkWprpqb/r73Ywnwt4q2NgdEK29o9MMIjgPaoJIvmnmhxebAstot/xOhk5n1Y3m6ycQhJgHJSfy/moABrQRDGJ8rvKmLB8qekjAEyvJr5nxK2QHobhqNdvXWoKsU7VcNFAkExXF1hYr9joy/mPP22yYM+PYI8EU9cCpgXGmB6oPLqVj6TwMtCuPyNFidWaVBdwTclGr5fyIJbuozkEuWnT64M9ZQmQeLMgNUFQoRSsx7ff9GFfQt/9KjOdX4mhWZnZP9AR9iWhPxyKJi7Ac5JSms8//5OCsR0PCk83bUgG3/fqK8xqrBNxs/zYcfW0YGaNOt+6e2nOPocLEpNZ2Rtn3xX5GRaOVcTHoVXQWLbiD/oTf5i1wqrOeVGYMO+n61fIlDm94qM4ULrIwUHruKib2occ0nRM+urdgeG2CqAX7tkUOgIwRy9XRxJRr+pmdaJcs0akyxrTQCSYnE7famf885wgSujDQ+CO5wXP5KfB0zvMkxhaftdaJJTbi9oIp0GdS/TJDIkba0GBFBM3Jwvis5+/q48xMAqguP1NAixWU5ZG9FTjYrL4kvWjv37qYW/4Dmcs9ivoFf0R/kC7ZE10WC1RtXnsE4ms8pCh4t98BqQiyiy1DPrO5NsUjBO0vN+UTpyf3g/6HpJNNS1kJSjeaoNeqIyLPOEFbSQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] liveupdate: luo_sysfs_init() leaks kobjects when CONFIG_SYSFS=3Dn
--

commit 80d7043fff4ae9e4fbd9e152f2a2e60e65b493fc
Author: Chris Down <chris@chrisdown.name>

liveupdate: expose incoming session state in sysfs

This commit exposes the deserialization state of incoming Live Update
Orchestrator sessions at /sys/kernel/liveupdate/incoming/state via a new
luo_sysfs.c file.

> diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
> index b73e19587f7fb..1db58ff72bfb7 100644
> --- a/kernel/liveupdate/Makefile
> +++ b/kernel/liveupdate/Makefile
> @@ -12,6 +12,7 @@ luo-y :=3D								\
>  		luo_core.o						\
>  		luo_file.o						\
>  		luo_flb.o						\
> -		luo_session.o
> +		luo_session.o						\
> +		luo_sysfs.o
> =20
>  obj-$(CONFIG_LIVEUPDATE)		+=3D luo.o

[Severity: Low]
Can building luo_sysfs.o unconditionally leak luo_kobj and incoming_kobj
when CONFIG_SYSFS is disabled?

CONFIG_LIVEUPDATE does not depend on or select CONFIG_SYSFS.  When
CONFIG_SYSFS=3Dn and liveupdate is enabled, luo_sysfs_init() allocates both
kobjects with kobject_create_and_add(), while sysfs_create_dir_ns() is a
no-op stub that returns 0 without linking them into kernfs.

Once luo_sysfs_init() returns and drops its local pointers, nothing holds
a reference to incoming_kobj, leaking both kobjects and triggering
kmemleak.  Guarding this with luo-$(CONFIG_SYSFS) +=3D luo_sysfs.o avoids
both the leak and compiling the sysfs initcall when sysfs is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797802756.gi=
t.chris@chrisdown.name?part=3D2

