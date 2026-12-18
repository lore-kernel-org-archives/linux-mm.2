Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18672606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 04:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYYPzH8x
Received: by kanga.kvack.org (Postfix)
	id 90B556B06B1; Thu, 17 Dec 2026 23:44:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BC116B06B2; Thu, 17 Dec 2026 23:44:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7AB2A6B06B3; Thu, 17 Dec 2026 23:44:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5641F6B06B1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 23:44:54 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6EE7B1A05FF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 04:44:53 +0000 (UTC)
X-FDA: 85555863666.20.2E27654
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id BC3AA1C000A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 04:44:51 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZYYPzH8x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797569091;
	b=knZ+Tmw1kLyjK772PdqDfaNdYILhk2HDWhJy5+pLchiuyk9KpDv5WlY8Q/TrY+fUiXYTZu
	KFp3tlA/15eyV2PooC249OaSJGylcWRI526VjLXZC/YrwHuBMDRrICGvK/NdWvPifAmtJM
	ikeDGvKN9W2eDEaIF9A7FoOqUOS8wMA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797569091;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WwjbUkZUg3rfRxoGJYRk0gV6b9YiU78td0imVrl8Q5A=;
	b=PCZPaFqAhD+AVZWb0wrrN26FpsHAJT8e7uVV/ChfRnl2ZGrFuwxH8Hympa+0GYUnvCLX3t
	BSB+nDOuULSiOaMgl0Hm9DCxK2nueOMSP1XK3/ukK4PWg+WaPiijRYN9M+J0l/r1NVMchr
	7R9sPJ20czHYCNWVlPIHoapDrs3zNTo=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZYYPzH8x;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 99CDB41861;
	Fri, 18 Dec 2026 04:44:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E37C1F000DB;
	Fri, 18 Dec 2026 04:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797569090;
	bh=WwjbUkZUg3rfRxoGJYRk0gV6b9YiU78td0imVrl8Q5A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZYYPzH8xyRf885ffv7BglVFqhHcR46F5UxiyW75GzmaK5NA+Yx5YVi6/7grhs9FI+
	 WiZS2lcDzWE0IVWPX/RVutS6EFvc5dine0V9sePFa82dPZH16KvNrYnVSeKgh9hSzC
	 j3lymOnHSt/hotce+JkNJhV+ZfdcGaNF9i+WeQt1S0v1AROHgAIIceU4dPB3Jp67bV
	 GyAJPsXRHteU510qpYEXZIRMgSC6Bf4CXQyzbjljXayaEhfqdND0vMq2ynNPjcpD1J
	 pjnB+wxaBlWO+0pIRS7Mh/gEGEJXZRqEHcD27PAEt8LqnH+b+o/ot8bW0lNlhoFdcb
	 LhZ0YVdNPp5wg==
Message-ID: <sashiko-outbox-276723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 11/19] lib/test_hmm: skip only a dmirror's own
 MIGRATE invalidations
Reply-To: sashiko-reviews@lists.linux.dev
To: mpenttil@redhat.com, linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org, "David
 Hildenbrand" <david@kernel.org>, "Jason Gunthorpe" <jgg@nvidia.com>, "Leon
 Romanovsky" <leonro@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Zi Yan" <ziy@nvidia.com>, "Matthew Brost" <matthew.brost@intel.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Lyude Paul" <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <shuah@kernel.org>, "Madhavan Srinivasan" <maddy@linux.ibm.com>
In-Reply-To: <20261217044208.3464597-12-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
 <20261217044208.3464597-12-mpenttil@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:44:49 +0000
X-Rspamd-Queue-Id: BC3AA1C000A
X-Stat-Signature: jben6f1ezms4bnzb3a8xjpzdg3s5hrsm
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797569091-791393
X-HE-Meta: U2FsdGVkX1+Ycx32n9J18jwTQkAt5tf76aDX7isDVERASYpxuT5PG4LNXjg2//55MZ+3VrKPBUir57VQSOTKBrO60vWgrSsbASDs37NPdHv1ILjq0Wk09EEmhA6Aae1bp8RSDj7vhOlmt+rOM/inxg73qvxLuHE5yy4xOPPDZFMgylK+oVkAtk40CQlJw7UNMwi9Zg7eRSHvydwsvmfNSntTwFCJzmFNCAKbzLWShm96S/BxUX/eDdBYD3veYj3B4gwaG7SIjrGo6XwjzVg6JXOdNeGKd/1sEeB+/aU3Eh3By8LmwMnrtNSp0tiJymCTGIjGztCIEwTyPw1MzTq5Uam2X/PcmXcxsAVkU/hFeQ1f+ob3p97pwlwS4kT9g5t5lDvd6+1ssztyHPMzyA80ChBenvi3LM4p1zxKc4dBwXSEpmQI2nQXT2CanobqkUxIXdsX16QXE5dmKp8Wzy3OAwEBet3+8Rq7CAICjkNNTu/9kw7VBZk5SlaUWsyzpQhKg5ibNXmpH7xTKb760KpyLKJxpF33knD+J9FCWEB+9h8WIO9LMU5R5Wd+v/sJVADI1/mmMVOBmJtDr3UYwWRff2yFxJRERkJtNYu96KghFN8Hd6IZntLiqmnED2JTs9RJoMVGXCWQjrEqIpxpq5+NBI2ja97ltdp5CNwsolOSa6ReemWDHua6E4rLx1joWGak3iBtFyhs8z3MGloVLlNVUr2qKwZlrXgn960dAYJJn6BdmkrYLhUVJKH24UEzypjfHsiwdncXARkIu+4wr1tht7r0YQvr2vw/1A23GY/EuVPhF1VatZddNFVYH/CtQ7oYg3ti0tRUttQr6EzCi6Sk2rjmsLWKlA+wLvj9qlLImM8i24Y1yeT9Ydp/c4d4UEFfMaM3sJBtk0eq/Ki4j8NW29YMw3aXQFt27rc/o9nlhtMcVMxvJZJRNQAaTKdS9EWFka9puAJbmAQbg2/Joat
 2oZP2IYp
 93qdLpy1tR9jO6KDlMdQ181dmaAbIrbpjjnc/00W8DF4EJM4hSipdMHTWFZrg+lq+TC6GiqHv/Jm75z/LmPoESrKkXVpZEd9Iui57OY4RdMHd8zELzzrrVnmpV4I3XGaV78NbMJW8R1D3KYbuLutRsKGZiajmVjh+wu8/EQaYGg5kKliR03s5UsIhOsCpQaGtP9/vvTselOPhCoj0NWqXEpkmG3SD2rnZBf7zHHwOG9CMKRRBUxqhbFQ05cxTa/Xa0w5+WWwI4e0QWJcEDgHAgbZpuWlrrFdV9GfM8b3l0uJSY7VY3Ufq40ie1H6HVI+ze07qOAdnM1WFvcc4pG4HqQ9K+vJQnDYvTAROqiq35/r67TA1pfJx8NJTyCbJM4QTxPKu8moZ69N/moLLaCiTDZT0Dy+/sbmFzn9ENpqVbeWPjRjVS+SZxulYoW2KE1JkGihSQhlYMeCSE+b5GdyCCi6h2DEsezJpQvCfRqvIYQSG5N5tHD07RwPnYXW5KFO6+RgNhskEkhoHa3X/dRLZ02jt77P2aXKpDd6JlDK5LLUYHBBC1CBfdai6gS9usS75I67xiTRn+kc5JVB6NulxCrZLzPZS75INZUpdYn8lF+yC8Em8lCNAH6+ojukl2e+j7h2BanmEADZ2fBSiatOt81to00mX9EfNI/Mp9mHlKp00JkiIVjy+XqG/rw08HPSMcPHxgqKcpcoh4tuHkLg1lku3iHgYGAJsdiMKRqUW73dFGVrqIniLdbMn0srCHwHfa0VmB2BgQwbs9/sSW5CN5i3OyH8JonKjdyVNjcKtyrXw5z8bLdGEZWbWJcm7W/j1kY3d
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] lib/test_hmm: uninterruptible ioctl_mutex held across copies
  and uffd
--

commit 91351e489d4b90819a907122f344974d2d2dfbfe
Author: Mika Penttil=C3=A4 <mpenttil@redhat.com>

lib/test_hmm: skip only a dmirror's own MIGRATE invalidations

This commit records the task running a migration in struct dmirror so
that only that dmirror's own MMU_NOTIFY_MIGRATE invalidations are
skipped, serializes ioctls per dmirror with a new ioctl_mutex, and maps
the backing page for device private pages in dmirror_do_fault().

> diff --git a/lib/test_hmm.c b/lib/test_hmm.c
> index 545e4d39e6214..914dc212f53e2 100644
> --- a/lib/test_hmm.c
> +++ b/lib/test_hmm.c

[ ... ]

> @@ -1634,6 +1659,7 @@ static long dmirror_fops_unlocked_ioctl(struct file=
 *filp,
>  	cmd.cpages =3D 0;
>  	cmd.faults =3D 0;
> =20
> +	mutex_lock(&dmirror->ioctl_mutex);
>  	switch (command) {
>  	case HMM_DMIRROR_READ:
>  		ret =3D dmirror_read(dmirror, &cmd);
> @@ -1676,8 +1702,9 @@ static long dmirror_fops_unlocked_ioctl(struct file=
 *filp,
>  		ret =3D dmirror_read_unlocked(dmirror, &cmd, 0);
>  		break;
>  	default:
> -		return -EINVAL;
> +		ret =3D -EINVAL;
>  	}
> +	mutex_unlock(&dmirror->ioctl_mutex);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Can holding an uninterruptible dmirror->ioctl_mutex across the entire
ioctl switch cause unkillable hangs or a deadlock?

dmirror_read_unlocked() passes a zero timeout to
hmm_range_fault_unlocked_timeout(), which can wait indefinitely on a
userfaultfd handler, and copy_from_user()/copy_to_user() in other ioctls
can similarly stall on userfaultfd-backed memory.

While that thread holds dmirror->ioctl_mutex, any other thread calling an
ioctl on the same fd blocks in uninterruptible sleep, cannot be killed,
and can trigger hung-task warnings.  If the userfaultfd handler itself
issues an ioctl on that fd, it deadlocks permanently.

Since only dmirror_migrate_to_device() sets dmirror->migrating, an
exclusive mutex around the whole switch also unnecessarily serializes
concurrent non-migrating ioctls on the same fd.  Using a killable
rw_semaphore (write-locked only for migrations) or keeping the lock out
of user copies and unbounded waits would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217044208.3464=
597-1-mpenttil@redhat.com?part=3D11

