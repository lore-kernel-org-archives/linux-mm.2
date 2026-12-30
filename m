Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E27E606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 18:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHFAt9yY
Received: by kanga.kvack.org (Postfix)
	id 77D586B05B0; Wed, 30 Dec 2026 13:47:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 707B76B05B1; Wed, 30 Dec 2026 13:47:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A8E36B05B2; Wed, 30 Dec 2026 13:47:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 356876B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:47:59 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A5030160154
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 18:47:58 +0000 (UTC)
X-FDA: 85601533836.24.916371E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id CD7D48000C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 18:47:56 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kHFAt9yY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798656477;
	b=qtJwtKPAJxMtwNCFwySSfQlKnzG2kD40F4nWEe6paUnzOvA+g2Ciht76FDfc3bMwB7Q3dP
	jVEz5XpQi3laojYxdVWPDvr7S6H0j7xsThCUf8+NAVbF0lSZ7JdQL8sLC4+zY/eeHPguD4
	P9LmTkp/CM0PfHaCQYnnaErWiF8tmaU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798656477;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/qIDDvqQBVMORF5ApocTDqXhePDDNxxuHg99msFYmEY=;
	b=JHw/LkvXqSUWiLvSWbxnZ7EMvNgB4lLBPuMj0SjuE09EdFbKldV0VDKhTZzk0fhraT92FN
	faKRU5dSevbhrdRkZIVWoSKtO7TQBgH35st005CyCvFqFTyOlSinLT4JWkZtvIY/V8G075
	GTEBllH0I+dm+FE9S/cpPYm7aDoLFcg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kHFAt9yY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE127403CC;
	Wed, 30 Dec 2026 18:47:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5B9D1F000DA;
	Wed, 30 Dec 2026 18:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656475;
	bh=/qIDDvqQBVMORF5ApocTDqXhePDDNxxuHg99msFYmEY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=kHFAt9yYwqcWYGu8fYlt4HT+y02EHDSgxVma+1qqFI032ztdPA+4zGVLG7j/pIHsx
	 8vc3lb5YrjUGaI7Ezx74Q50GdEdZWa8Fqqm0qk/X9u4c8XyVZMZyBG+qJ23xj5Nw81
	 OOpXC3SSMDpJqnsXk0T58ZvvEC33U2TbZr2B1hpkGIwB3dpsxA54TuOCj54/Ufb7AI
	 d5dRCAsdc5eFHwzV+Z8zFZ5z4X3Ho3NLD9PQpNvAw5mltGQIiMTS7OZq5Ehul8WN/o
	 1dDEyOMjRme8ZhGNrUXCEP1wOiwso7wgZTHWP32rD6IiVNcS2v9JLOqkvvyZwC/tvK
	 MEnlcqSp8ij/Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 0/3] kho: fix FDT property access and stale handover
 data
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, 
 saravanak@kernel.org, devicetree@vger.kernel.org, graf@amazon.com, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev
In-Reply-To: <ay699qEcHm2aYxlm@chrisdown.name>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <ay699qEcHm2aYxlm@chrisdown.name>
Date: Wed, 30 Dec 2026 13:47:53 -0500
Message-Id: <179865647351.942462.16040865126715343593.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=883; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=WKdFtllIhRICU4VYKVuxxV8p16c/xqcTNScjB5nETbM=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNVHZVTEYZ+RAd1yK0aujLBuMBk12nUQ64A4WU
 Kxgf3Bv/siJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazVR2QAKCRC7dyhM23N6
 3o5LD/42rOsVV01r0qTOxF/jhvDe+M8GhbAIDp/0D14TtNeG8R7KLQ/J5LeYzHPgOlRA18cuR6/
 DY4HZstExwJyzF6ik/DSG2N/cwUWpMCUfPeDIJUgNSBjwNs1V0/jeFOKASFvskp4YGvRYWdhtTP
 wML8ItgugWAcY00fDyRPDJ+HsWImrn8iYBT64tvT1X5dKydq1ph8vaVAaIOejkUn/FyYYN/122o
 5neygVQdtMZapemTIbqauV+cEnEKabkdoJmvYLjpMdkdAd1GY3GLPkoIy5e+1y8httxvVl1JQmt
 +MVw2xd0sNBXun3Tr3OGm3OvoAFVSGo12ccAtOdqWN18zPkek6r0FM6f9ZkFy6R/vfvRSI51WP2
 M/wB7OhhUcpgi/ABayBCGYnBfrriq4Galu2lOCd9Gn4IOGfrosZ6unWh1ddt4OkTQZ/qKQVPZaV
 5Bq8lnsGMnFZq9GjX3mWF1vXwSpvwrt3Ao4pvs3/v5Lzlt6Lwf+6dov9DRoEuJmnGAhYya3bRPA
 wgz8ZO9kZXK0Af07BhF0utlBy+jELIS69Ql6frqMgeHkMgLTPVEdvQ4UVoLqmPbl8DuMENQeRkY
 Ho7i3e7X2zMfZIs3mvdMXZ48hxG4Em9WuNVxm+pPB0nyDJXgD7qPwKMRuGnGKQ8eAws5yqGDyhs
 D81+VkVAXviyWcg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Stat-Signature: uocdqnb4cct1od4inxwkzjkwmxsa3qsr
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CD7D48000C
X-HE-Tag: 1798656476-495465
X-HE-Meta: U2FsdGVkX19y/UZgMNCIZ0+O1it974Vy+Wpt+Ofi7ze5f3E3MQnQlMi7rwMgJPg0El1DIEcjvcy9b/GMsmtmUGP4wkLdiTB9HSE+cU0teZn6iSw76jz3n5dASevLd3J5YRkRbdWDmxWNVwlSxdChoEYErQ5P9Btbi4aytBcxIbqhMBtJyDmGkGNdATV0N8Hl/tfXXxUAYiZTKiClnsHUiv9up90AMEL9DIIQFVSmFyCcL+b1n3HvJT+wHBKeWgMoJ3tOHhUCsMpMMIrXfB5+7AEbGPwaYAS4VbN2i8C1UlBIK0wj9e31YOZUQ9slm3gkGDt+qtJYW71YqkM3GJ8FXclPUae8LmOb0BCj0AFsjFdCa7kWltVLialKV+S4rv7tNKNGrozVr6id1KyaVNtZUbz4/U8zf2iu4b6ScwQgI7Ew/Q2SJ25Ybw1Z75jm1LHG9xaY/Z06mJNcDsQKst2H9TwExV192Gs/DW5z7krsKXMhp/t4hw8yMH1JK2+eR3O0P95vzjge3w5DkITuzpZvYOBOrImyczEDRXqQogd4fDjbp2b8gMCDypTWIVcoRAXHZKDVVwmHax4130XdZ/Yqkr6LWUVkzPQYX5fFq/Bg1ulfFOhC75+Y5fxpG03zxOCszUttw0kGgnqaLRrARCynUePXq8M9OeTjCs6rQd8M0OJRMgW49C0DCi0ZMM2Ea3APsOcJfnffuiQEgcLYE+EG3f1jODPvCB/sGs0X4K6GjnofilS5+MNA/PncHQkb1TMdjZ4Isy5MSSCrWLo4Hma7xAbmWpr3ae8LZpr2mqz7fwGsnZimhiiToMCg9iZCgaP/DDFOHuPFaY3T0qo3W6Mtr+k7gXHut6XDGyaZr4/hQ7Ea/YzXUksd9MITRbyEqxK84gm5vrMbtY717CTT6cYLKv/PRp+Vdo6mcRJ87MJRuC0X+H7UWhbIeb9QaUDyIK22Y0OiKE4TTXz9r2Zd39k
 0rK3jgN0
 Rgp+c3W3K8v4sFv7wQNO+1aN/M7AgD0Qa9vekgUij8gzaGeMW26XLvBaBSagJ8yiTn39cHtbOSz0uTfsZ4gmTbMyPrEWzRVsdNCh1No+3/5V7ZJ1zh2rD7fdo8e6vGAXPrdacBjt5Tl007yKzPIfXsIj1+lULeCMPHusneYDfxGZwDukgodwrNv3qpoD0pJ3jNskRuAyYvYzOTG1Flf0wT2YENSgMwpXXbujdZvUydL6VnmPnUlCu6WTxNoK4MRWZOvEToEhUBxT5NQsmemJoldxePwtP53MLLJRsOCQlQvZsXryFGG0pJtbh5MzJmsDdNPYvtBL/zh45w8Y7TSkI2KUENWiXH95ZGoVuEqXlg+By0onU7ccAkNCeiqHpMNsz+srS3jjFJV8WTLnpR5yISaHR1pQ2mrTeG872gBcLFGhSUUlEhyUpUirfzmUkMWT0FdNd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-25 19:03:18+00:00, Chris Down wrote:
> Hi Pasha,
> 
> Thanks, these look good. I reproduced each of these and have verified that
> this series fixes them.
> 
> As an aside, this isn't necessarily something for this series to fix, but
> stale properties can also get in through kexec_load() as far as I can tell
> since userspace supplies the device tree there.
> 
> On arm after kexec -s in my tests doing kexec -c from the second kernel
> ends up passing both properties on, and the third kernel then oopses in
> __kho_radix_walk_tree() during early boot.
> 
> By comparison it booted fine when I removed the two properties from the DTB
> first, so maybe that's something to think about as a followup.
> 
> For the series:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Thank you!

-- 
Pasha


