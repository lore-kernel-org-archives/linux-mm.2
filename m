Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14202606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 17:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEDYUbl6
Received: by kanga.kvack.org (Postfix)
	id 0E1C46B05B1; Tue, 15 Dec 2026 12:40:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 091D86B05B3; Tue, 15 Dec 2026 12:40:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E79FD6B05B1; Tue, 15 Dec 2026 12:40:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BF1D96B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:40:42 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 55A931A06A3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:40:42 +0000 (UTC)
X-FDA: 85546932324.19.0054E8D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9EE0C8000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:40:40 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eEDYUbl6;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797356440;
	b=O1Z2r3UAkhaGEN91yi4Mvol9P99RUSY1N8jhnqQPfIYOVfUF0OHccWD7Y6Ms0NeUHaFcFp
	12i47cDrempDijFxCAzRDfdA1a0KpZtoakysz02ZdZYa0d3ZI4J/0oJDdx+qcid2cjYpBu
	nBW8Ok7pfRQhZqMpbED0Q3buDiNbVgs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797356440;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5YVBIKO2QTsrMyokrolYKR2tA4kfKhbCje1eiERtQUE=;
	b=EdNLzODUna7l1p1UEV5G1nRdsXmYgXN8LAhjsYIv/CMFZ14N5r/HuOmEt5ONMPqGXJCGkL
	HaqpjmtsI6EADRwVDup27BeXJBBupyAn8JTjK2t4/w+rkTsqWf6PyKmIUHnRlnv1smSkmI
	YQWN8HsLDFtB53nqk/9eJDRqXfpzBFA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eEDYUbl6;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6DE1B4391C;
	Tue, 15 Dec 2026 17:40:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB1121F00936;
	Tue, 15 Dec 2026 17:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356439;
	bh=5YVBIKO2QTsrMyokrolYKR2tA4kfKhbCje1eiERtQUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eEDYUbl6knZ1uyXOksElMo5CzUh9t0p829sVB7hNf4XtwDUCB9synIyCclJQmYQga
	 5OEyIs+FbHqBgPhzIYVCZifNBgCqnQLlCbD12I7OGBbfeO5k4yEqKUaJ3UGj6nSVi+
	 MN+cxQ/8QDieVEJmLt6McroQFjfic7TkyfBxj56N9kjpZe1sUIgRlPr0gKBywl5SbW
	 pqhdzgIMYfPfBlukIis13g2rA2ujErLJpqVs39RUMQkfTPxiHdSCGwfDQet9kDPNcE
	 doJn4Md8CPnIUU1E1bgV+Jl+/Rfg0ZvJIL5TUOQbbKzkrmYaxBdtjrRgTBEYhFQotI
	 ez58SD/YDDjDw==
Message-ID: <sashiko-outbox-271179@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] crash: fix wrong reserved CMA size in log message
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sang-Heon Jeon" <ekffu200098@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Baoquan
 He" <baoquan.he@linux.dev>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>
Cc: "Frank van der Linden" <fvdl@google.com>, "Jiri Bohac" <jbohac@suse.cz>, kexec@lists.infradead.org, "Liam
 R. Howlett" <liam@infradead.org>, linux-mm@kvack.org, "Michal Hocko" <mhocko@suse.com>, "Vlastimil
 Babka" <vbabka@kernel.org>
In-Reply-To: <20261214174009.95841-3-ekffu200098@gmail.com>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
 <20261214174009.95841-3-ekffu200098@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:40:38 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9EE0C8000F
X-Stat-Signature: s918e3fwodhax3jo5xeuucmmmpqx9uxu
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797356440-716467
X-HE-Meta: U2FsdGVkX19lVBBRa/33zS5YtvzFpdGamt/Nw2pn6QBOtfzcS4SNyqgS6PRUwUTipDJKCvEKn/bG+VlXCWQr2lItDRxLIWlnMH/hRBWWdadu9c/GEiZOMNxaZPBI6LE5UPv8ioPAmmy6lxGzWsa6ALSPTXU+YcmZyahqpAwfKfJPBALbHtm2egtZl55nELkgZrGaDvJZh8PupUQtLbgI+1FkOLDE1MwNk36+WeY3jQvbhxk5RNS6SPVKSzpzYtPKnMD2F5bNnCnDTwtHoEXHFyenIlZIfol4hrplGOKpbEPKKs9YbGE1piVpmfpy8IQ6rnWB0tHHZfWzf76qCFIxsT7CVcznES7KjZzBGw6AgdVRJCFLQtn7KLXcUzRNUomfIn7vKuAzfcER92pWeThXiNOikkEO3EZpPpIaE5ie/efd/Y8tcZUgjd5lRR7n894tyFRjeL3emLMFZwp/1NE6RToKsJEGGZrfFL9H9U2/fCwMn5fWIYKoAvyRnX/miNNAwQbfWcM/VCQumyQL6HPskkU316iw77Dh4hKYooM+ppx6VqnnvUpsHpx0MxzKtw14dXxF0oEa0gz5u0haJpjiFoQRFQBH7eidXs/rQhiNDKwMBiV8nG7WNhdbrk0+NQHYL7ZeC7RhcEUIqWLxENNyvVvGekeyPXBCfvFW3spAESYDDcJDN+o5Kizktokz1yCmhLcWOdRXrqohJ1lg5V0lSIsi3MvpVeVD1C+69wNbiILQnTKeW98MlxGwzDgq94NZj/eVWBasJheQXmxrsKFEAjBALOXbduhbT9jXIXPuHtx5BDPJG/JZr0wetOnuG9oZ0D7tPMNSP8uq/w9X1wAMQTFD+8erCAWXWGiIO3651pO8UIm3WfXSnlFzYY3hiKTPZ9OIWcDZFh4j4UecLSE/JYGX2NIU3g6FSSaoG1AWCJHJ+sg48Mxa69jqdgPn3pNm8knnRY10bbzt/lpKhZJ
 req1voXt
 xLmZ9vZcIk+xp0xu55rSUQlgMA65zBM7X7auvIScxowDNFo/7WRTU/kM6D3O8qH7Lx2wJKp8/Q0R2w9YUz/1d2QbvBMcQd9Mpcnj4tl638Rt/vMymZKglk1aYumm8HxM44kCFR/ReBmqUUBF18mjTueflc36QEdHj5QUeyx6QiPSigVHFZ2HV2nJz+U/OFGVmtHl8tEd7VS2Nhqc1S8O+qwUira2UOlv7qVrT1/s/8Z+W46IpPiAoxoTCJiDC8VGfhDW9rNUEhPzQ3MniBXUk5lRV0FdZqQ9E06EI5cPmz1Rw0ttl6twdBTfGJl5xsDyBKmg+6m1VxFcxzGycvzNz8F/PoL357x2tPGf5+LjXwohyPZo6TSkjTZnuKqFQ9PkNatZPqIgnIVC8iI4lGnM2fmNVPgNvmipmSuNFzuwiLpU5VPADXMD2iHFX126tLDzgYDzSyEuhj/Qf8egcjCSqlye38zApBwbUUAOoC8fd48oa9WPWdko2B9YrXAGivYHHPNk2f5I7rcYDeqcwITLk2z5JGa9QURUluqybqo7CoJ0koGvV+VJdcPvftERkIP9W6MY2IFL+lOM9fPZ54CTj9O26nk+Uc2PJqMJQQaYLYX2/D7yqrzD4eyLPx91YaGZj9Ga8s/8R0EfypRCwZ881E1xpRjz6SfjmW0VV78lf6g3PDeY2/zLORoLAQJ9vxuerKQpMEH3lU8YRMgPlW7DlftIRX0YSMsyes7mJAs7k3VjBHK6K4SKybU4CD3dU4F3TSmu9VN8GiOrOf2GDJ/WHhsz3yw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crash: cma_get_size() 32-bit overflow causes CMA
  over-reservation
- [Low] crash: commit message omits loop and failure behavior change
--

commit 02247abca935dddfab89a841cdebd35e795a7ac6
Author: Sang-Heon Jeon <ekffu200098@gmail.com>

> crash: fix wrong reserved CMA size in log message
>
> reserve_crashkernel_cma() prints the requested size, but the reserved
> area is rounded up to CMA_MIN_ALIGNMENT_BYTES.
>
> For example, crashkernel=3D128M,cma on arm64 with 64K pages prints
> "crashkernel CMA reserved: 128 MB in 1 ranges" but reserves 512 MB.
>
> So print the size of the reserved area instead of the requested size.
>
> Fixes: ab475510e042 ("kdump: implement reserve_crashkernel_cma")
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>

[Severity: Low]
Should the commit message also note that this changes multi-range CMA
allocation behavior, rather than only the log output?

reserved_size governs both the allocation loop condition and the failure
check afterward.  When fallback halves request_size and CMA rounds it up
to CMA_MIN_ALIGNMENT_BYTES, adding cma_get_size(res) can stop the loop
with fewer ranges and report success where it previously warned.

> diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
> index eee37a11380ce..84b8d31cfc558 100644
> --- a/kernel/crash_reserve.c
> +++ b/kernel/crash_reserve.c
> @@ -500,7 +500,7 @@ void __init reserve_crashkernel_cma(unsigned long lon=
g cma_size)
>  			crashk_cma_ranges[crashk_cma_cnt].start +
>  			cma_get_size(res) - 1;
>  		++crashk_cma_cnt;
> -		reserved_size +=3D request_size;
> +		reserved_size +=3D cma_get_size(res);
>  	}
> =20
>  	if (cma_size > reserved_size)

[Severity: Medium]
Can cma_get_size(res) overflow on 32-bit kernels with
CONFIG_PHYS_ADDR_T_64BIT and cause reserve_crashkernel_cma() to
over-reserve CMA memory?

cma_get_size() returns unsigned long (cma->count << PAGE_SHIFT) instead
of phys_addr_t, whereas cma_declare_contiguous() takes a 64-bit size.
On 32-bit PowerPC with CONFIG_PHYS_64BIT, crashkernel=3D4G,cma succeeds
but wraps cma_get_size(res) to 0.

Because reserved_size no longer adds the 64-bit request_size, the loop
repeats up to CRASHKERNEL_CMA_RANGES_MAX, over-reserving up to 4x the
requested memory and falsely logging a failure warning.

Widening cma_get_size() to return phys_addr_t via PFN_PHYS(cma->count)
would avoid the truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214174009.9584=
1-1-ekffu200098@gmail.com?part=3D2

