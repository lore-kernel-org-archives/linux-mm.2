Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02BF7606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 11:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WksnIVPy
Received: by kanga.kvack.org (Postfix)
	id 1469B6B05B3; Fri, 18 Dec 2026 06:41:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F80F6B05B5; Fri, 18 Dec 2026 06:41:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00CA06B05B7; Fri, 18 Dec 2026 06:41:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D3A236B05B3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 06:41:39 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 527518071B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:41:39 +0000 (UTC)
X-FDA: 85556913918.15.A072273
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 9580A40002
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:41:37 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WksnIVPy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797594097;
	b=Md0PpvvrlpghzCV+At0L36y9PAd3AEQhc23iQ5Yidlh3ey5+i+AuP1mbd3y+Etq72nkTsS
	xIF2DOn17kGa0+n+Ismy1jrUUQOR9XOLUXN0+gW9dlbfKwucZkyCcGiJGXzN15KzJ96A6y
	gsWLwLlV1oqRpalt+cESUVl+fZx6uyI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797594097;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=846k40VpZSZqupp6vCxnXMVvfKW5FoveRIvvz0YyHj0=;
	b=Nt/sj0P7u2hJ7XGG3yJGiXRNzyNdV5zDQEiqEp3hZiMMDLwB8r2//2HBpLK+vH2ucO9bit
	ow+gkxzUtIIy4qvvxSau0sjWur6g8iYDyRLvED9VP3HZm6qyDq8LB/UkklhVWdS7jEfTiY
	xP+7erLW0EePD/njhP5NgE1cYvA0SMw=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WksnIVPy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8B25340B4E;
	Fri, 18 Dec 2026 11:41:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4261F000D9;
	Fri, 18 Dec 2026 11:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594096;
	bh=846k40VpZSZqupp6vCxnXMVvfKW5FoveRIvvz0YyHj0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WksnIVPysOOgjYkaNvqEU+mQlPV1doNFJoan5EwPH+E2ReDbDfIS8bBwfE+Tcu7DR
	 GC2qPANwRO8MHQlwXzK+q6fCylSYLjpdaReYZEf3Wk59EfClT3zm+y7rhex0Q8SlX0
	 ry32gLLA5RDnm+n/0dIBtGtDXUoirbtR5/CdLfHzGH2lYved0vAKv32EvkCAEOHHVy
	 pl0I3ECfayyMhDAgzleKIWnowIUt6kWx40sHOHzXSrrg6OTviExIr37dZ2dq5FPkrU
	 7cdUA3XsFyFCZ3h7E8RH3hT2H4VvpVRxRIGOA74RybLqrgFDCkDPINXokp9wteIStK
	 jMb5h0XTgMk3A==
Message-ID: <sashiko-outbox-277477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] mm/memfd: reject seal additions while the
 mapping is frozen
Reply-To: sashiko-reviews@lists.linux.dev
To: "Long Wei" <longwei27@huawei.com>, "Hugh Dickins" <hughd@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Shuah
 Khan" <shuah@kernel.org>, linux-mm@kvack.org, kexec@lists.infradead.org, hewenliang4@huawei.com
In-Reply-To: <20261217113820.220143-2-longwei27@huawei.com>
References: <20261217113820.220143-1-longwei27@huawei.com>
 <20261217113820.220143-2-longwei27@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:41:35 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: d9sifh6xhhqkp87antsmqrycobgo3ho5
X-Rspamd-Queue-Id: 9580A40002
X-HE-Tag: 1797594097-256378
X-HE-Meta: U2FsdGVkX1+iV3+VqAhRCGIgdHLYyjwrG79MfjyjiNMeskKz8dUlTvAsNKTRqNhsZdxfxDtLxJHSMvA6ZIjb2opKdltkWf898lAEN5H4SGuT9s551fhO1CaA9+F7nl5KgLoGgleiMxAndH8tY9MIE2YStFmuh6O8zXW+AZoIFXEyTndZjL/rJg+P9rEIfe/MRkNIo75ltl4DtmT1kf4562W0xiMG6sjPgGpbwIAkEpnRSX6vVWk3oeRtPyWmy1OmGn/fQ83VlR6Dt4jbgyp/2nLt3ooosQSHMybX2oHaioNzzbKImYcWQVGf/1RtKceR19/OP2Vg7lvIj/6RK+Cosm/D2Ssw+fZLKCoEDXCgpp6ea9cV+WlQ2gIC2Rwvaqyfqtf4PnKtMuGtdsyiKzgK3JD42ZxHtXuB4clYrajZ8ZiOcRttmYvUXpL0kZzO4cS4CcmJ2pkIDO9foVFPnAuLbso7oi+KMWXz3BDXN1G8NdOB2/1C/V+1dC0AncMGiO60kdO2+YEk82TFRVf3KSNTF+ySenGIo9MhHqvGkbF8zPsYrCDMIQP3Pk2pqEre1XASINkT514Zid/WOYBnDvcG4cltjmK6UmwcvLfmrgBwOOjBZJNsbk3Zb905URt0Vm1NL55sqJm2njFl+0JgKaSrz6B+yD8NOm53SZcRDqqhI15DI7E+r6S4TyzF7xQfbBQfK3yZm+7Y3AVQoyLxt1dp5dPuIxstPEtrDWkumYq6mQEWZUA+fnY7I+sgunYvOIrMq75kjJajm2XjSisUQSItenFuFPljL0Odmv65TWug33NaWSPtrXBad/+M2TT61YNEntuYDLIB5caPqMyZ/sQeQ3sxd758WheoMf4QI1nWgAJ4iu5onK9Bo9nyEy8r9NmVIeRWuGJ34VktJn6uWMe/Ndd6ipzJovk9gtnxxMzFK6p4lmUH/b4r1pcxNyWJVdARYdqTHeKlNoXJ86c5o2A
 9/xrIVnS
 Ok+U3ACLJoa4Q1i3YYZdHtQKwhzIkGfVj8s/LgjzA9hE6BFw5sMKnVlWtfiDPePut2yaUuXR1NOrQ7464OZ+GOpHS76ZX5L8a7TsMesTkAZiAcD7cUZq2tWJwGKd8f/Pl5lN3tlT4c65Ys2YwmSkrlI9fINdXVqWquPYx43xeLsFnrPzvR75n1kCmQcHB270BDX880KFsD89aUe+Bq5aAeDReYpar30d7kXbel1uVIPnKpqIkfuv9lshtPG/kzoKxS/VrvI/5SZ0s0Hgzo1pppBJ2SI50BkWGBpqehYi9UqAjRB5De9rUsYwuoh26Fq/1Uu5VpMbgIHHiAGlxg7t20pkAd9qEP5v8I0OKBf7cbX4CFloNJkt9WgyL1L0a9fCWHkJRZxm+XLOx/a6o+pr2TrmXDfCRCFemVL6+df2JL82gld1zL51WWzCCRg95OFa0Wy58EgkQbVA9rE9u/+TY4SObzTU9pjPaf61Uw4UoBrcBNW2JQFtiZuU4P/nIm+tbuDknBkTUsE6RfS+8kKACQyIy3zzqTC0EueCaYum0P6uoY3KdnlMWdWdCYj1zNqJdzyqHMJynWoW+ybX5xFB08zXRY6zazXs+T79+RbquSrdl07PU0sJVy9c+IDVxU+iq48aSv/nTqRzC/E+T86jQe4ZJ74FVCtOM0vrL2za4Lxo3rywG/3jvfCCBTDjDIPeSmD7+i7sHX0b6swjON/6uQ6WRSkYOHH02C7v3khNJcO6F/xIyP28pF9WI62a3vaKBP4vHcFKl6wfkLaalaGDQKPL6SQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/memfd: frozen check in memfd_add_seals() overrides
  F_SEAL_SEAL EPERM
--

commit 7e80d939233b6914985187b973f6373b90c78921
Author: Long Wei <longwei27@huawei.com>

mm/memfd: reject seal additions while the mapping is frozen

This commit adds shmem_is_mapping_frozen() and makes memfd_add_seals()
return -EBUSY when the shmem mapping is frozen, preventing seal additions
between preserve() and unpreserve() or between retrieve() and finish().

> diff --git a/mm/memfd.c b/mm/memfd.c
> index f9a01bacb2fd1..69e2cfd4ed697 100644
> --- a/mm/memfd.c
> +++ b/mm/memfd.c

[ ... ]

> @@ -292,6 +300,11 @@ int memfd_add_seals(struct file *file, unsigned int =
seals)
> =20
>  	inode_lock(inode);
> =20
> +	if (memfd_file_is_frozen(file)) {
> +		error =3D -EBUSY;
> +		goto unlock;
> +	}
> +
>  	file_seals =3D memfd_file_seals_ptr(file);
>  	if (!file_seals) {
>  		error =3D -EINVAL;

[Severity: Medium]
Should memfd_file_is_frozen(file) be checked after (*file_seals &
F_SEAL_SEAL) so permanent -EPERM errors are not overridden by -EBUSY?

__shmem_get_inode() initializes info->seals to F_SEAL_SEAL, so a default
memfd created without MFD_ALLOW_SEALING permanently rejects new seals.
Returning -EBUSY while it is frozen signals a temporary error even though
retrying after unfreeze will still fail with -EPERM.

Checking before reading *file_seals also rejects idempotent calls that add
no new seal bits, such as re-adding an already-present seal, with -EBUSY
instead of succeeding.

Existing frozen checks such as shmem_setattr() evaluate permanent seal
restrictions before SHMEM_F_MAPPING_FROZEN and skip the check on no-ops.
Moving the frozen check after (*file_seals & F_SEAL_SEAL) and gating it on
new seal bits being added would preserve -EPERM precedence and no-op calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217113820.2201=
43-1-longwei27@huawei.com?part=3D1

