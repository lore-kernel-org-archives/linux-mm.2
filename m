Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 330AE606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 03:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qf8tDZP0
Received: by kanga.kvack.org (Postfix)
	id 3B9B76B05B0; Wed, 30 Dec 2026 22:14:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 342F56B05B1; Wed, 30 Dec 2026 22:14:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 20CE66B05B2; Wed, 30 Dec 2026 22:14:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EA2D26B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 22:14:15 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 480F01601CE
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:14:15 +0000 (UTC)
X-FDA: 85602809670.12.81FFB9A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id A423980006
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 03:14:13 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qf8tDZP0;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798686853;
	b=smtgnDGRXTaJZs8/Y8aCdxNNYKIZEFkEo350jgYUufPlE5SQzgOHErQrWlkNW9LYZv8e14
	631io8g3hJ9nvU9bOUeBF/qqz1c3m7rnGIMqPhlMMjVBJvhuqpaLzLfSRpP3zWDx0aQSpA
	zdh6l73Vvfdj1hmoylXow9svL5WCk1o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798686853;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CzdyzS3bqthdIATAt9jY+f2McUlTdV3uaVG1K0x9AaY=;
	b=IT9PSuS9/RXt2pxbC7vKav2g6nJ5r9criFlFN9rYS3CCOsZxvJGruf/W0iEQrCMUQDBG5M
	P55pH6pzXuQWvyosj1sBKtsODj3DpD56DQhSL9GKdAjbTV2l+k9bR3KLipCCVjMr/JnjlP
	VVipR/5We+2QhLrd3jtILFafSyCNeWE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Qf8tDZP0;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C241B4039C;
	Thu, 31 Dec 2026 03:14:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 151AE1F000DA;
	Thu, 31 Dec 2026 03:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798686852;
	bh=CzdyzS3bqthdIATAt9jY+f2McUlTdV3uaVG1K0x9AaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qf8tDZP01FeS3wgJ1qvZi8GaK4jM3qUT2A/aTVWVNubVnhRwx5yztAt0jBTnRYlJZ
	 mvfTk7F3HA35e+7GWdzFbYNe891/YWjqYyA66J3tyoOUnziuukpbYXXluQIktd0+Um
	 JLhzmbum3DmF5GHK6Qzf9QYphXrav/0345pxTb5VNlNVDRISaY58oLYAe4FhSVbzxq
	 u9D5HHU00MZa3gXWCo3C1iOFA6inAiSto3c/Z+eYT8P/3oTlrahSI2jZ/PRo4056vz
	 IEYxAU6udZtl4vnFJoMzX07RbCXXJmXhZjDdgrXiG5pwFVEglM51xb4T2dzme/HCXg
	 h4W/xdmzoH0oQ==
Message-ID: <sashiko-outbox-293519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/sparse-vmemmap: reject unexpected PMD mappings for
 HVO sections
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Lance
 Yang" <lance.yang@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Sven Schnelle" <svens@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, linux-mm@kvack.org, linux-s390@vger.kernel.org
In-Reply-To: <20261231022320.2555944-1-songmuchun@bytedance.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261231022320.2555944-1-songmuchun@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 03:14:11 +0000
X-Stat-Signature: 9ws38fb5xzgsdwmdbjeoagr9pemgarcb
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A423980006
X-Rspamd-Server: rspam01
X-HE-Tag: 1798686853-610365
X-HE-Meta: U2FsdGVkX1+j/uPfNHyqKf5y18KxtHcrmKPpzfJiHJYsZzBNnxVZ1/aGvGlkJv6FYdDxeZh4+UhBk7xRtiM4Zz2zpdq1SHq3dTKCZtCmIC527PyqGxbXU/LmSKyDCc6eYl0/tdzP/YA3kQV9yf+2Vzor0iHywhUg4M0gOQ8guIgC1eSUjfMVIIBo5JH0az7eH2BfbV4i25MdD4uXxWuPwnKyNxOqJWhhwjkXzuIhSOC9I/AkgoYnVIgF1RVmYbhXmye3QrqcDkx116SgK1rf8FZtVaJv3/azBu5r/5jj1qFZp4v6LejS45ml9C2wwUTzk8qyAaw2xRV8aMZnB/p86SQiY+pEBdI/kBLcDaJ3YbRpdVG3EGKJEHqqLwUuXrrgBY2mL+Y5rVfIjRe96oUwwwEq+NrKFLxzMxfH4MAw+18P43wcS1sJ3OHSzrYM4EEg3FTb6DrC+biWu7fIFWZjWOQFzj11QlAPjibowrykG4FFBN9wIEVCKbM+/5EJP2dISkcFgXy5DdKk4WMgq8UMDojrwi8HI1HEvHrpYWDwVVYLcx5syNhpagrUW6m1F7Aa5/5blQcXSOpxztciIFOBIE1BscDOWiTwUH9aTuEuua9G4/u2X/eFdl52OdHG2Wxo+tn3F61jW8ojEn2BG1VIIFiKaL8hYcwC9ch0ly8RNvmUuCXwuvItn3iHGNEAMiDV9WccGcIxkPKxTVx5sBnM3sMqc196Lvhj+EfsmYn8yFoxgYqsQXGFNnW8JfAJpvfdgbNt/s0HYoeHDiNlkvExJv3oQ5OrjVvbPPR4Ki9YQo4+4YZlX5aHI0Dp4Ar52ahoIfHjFagiWh7IM0s0VCq8VTSMhr7ueq8B1i4nvGhpwYADAkw4Oj8OXWVTNoLlSbkoD86B8KOn6eGErrJHDUjVOl2v0ihFBPlLhHUa0EytKSZZqW/oW7Mdt8nMruMorGE8OtlTA91q5XfOgvYYIXX
 2z8KtQb5
 mBS0HLFKBIBJMHks3uvnyL3fTPy3xRHEypKir79enpckDS+541nNEmrpy518sZRHUozq7RJRCvW+cCbLWuex03H/2ZOFmJwZM5gU9Lv4g1iLfb+ab4y4ieS7X8D3EO4bF5PMoZmzYUy+9pccBDFM1VCKfbvBvagSiV+VskT1+yHriCO6I7bjv94w3K3slVIkQ/2C1wxgvNAgsg6g0TVGBqjOr55vmcc5KrcVPEYfL7jT0Ih7CN5MVjV4GbNnL0+6UcFbHXWCMoOKNRZ7QZakw2g3NUxZi3IOSj41IknxIJCxCF8qIpjTxgx/x4ntE5WLNIFLKJc2ordcdB+Pq+5lqmEjDNAQRT6m3+Bpv356Erfdk/DkwI0AbDoK5s5gNpfZGOSMVwLEA7fEtI+kAtNdCmarSxN5eOzcaGHZOwi7GafZIe5k/d274wgUciHS9MXXVa6cHJrP+DiqoKuam2ZFynYhGGvkDTx+XDg9gwI0x8CcWYZRB57lNCxVZQoKdC+zQpSHCacvWxdrIpNxWC2Y5JXnlbab9fu6oqEs63xW5MJcJ7mpi8JLTDU43YvqiIEwyFk8nNM1NdJNo3yf6tZeT/jF912qmtxHB7SjShwCPeSzubDrh2046vmjPZGz0W7r+3P05GYLxmFVFYUiaAQmjpN2bnsGrQomeIdG0TIjM7RHvKBZ6jZmLHMPmSxyw9jEaBb63ve22ghZzIkino7gtzpp7m2KW3brETbZlZ786Fwp5EC+oA7UVtCVbBnVyA4PmrItnJBRgxm6bpqRoDBUZhqq4lw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: missing Fixes trailer for commit 65044d30c44f
--

commit ff8109d47bd8c326899d9403e8407ec375ad8679
Author: Muchun Song <muchun.song@linux.dev>

> mm/sparse-vmemmap: reject unexpected PMD mappings for HVO sections
>
> An optimizable section can span more than one PMD even when each of
> its compound pages occupies less than a PMD of vmemmap. Finding an
> existing PMD after installing shared PTEs can clear the section's
> optimization state with read-only mappings still in place. Later
> struct page initialization may then write through those mappings.
>
> Reject an existing PMD when the section or compound-page vmemmap
> covers a full PMD. A neighboring section cannot account for that
> mapping.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>

[Severity: Low]
This fixes the incomplete existing-PMD check in vmemmap_populate_hugepages()
introduced when commit 65044d30c44f ("mm/sparse-vmemmap: support PMD mappin=
gs
spanning sections") replaced the section_vmemmap_optimizable() check with o=
ne
that only tested nr_pages.  Should this include:

  Fixes: 65044d30c44f ("mm/sparse-vmemmap: support PMD mappings spanning se=
ctions")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231022320.2555=
944-1-songmuchun@bytedance.com?part=3D1

