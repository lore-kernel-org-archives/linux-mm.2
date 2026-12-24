Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 137D1606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 14:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJJC/ZT5
Received: by kanga.kvack.org (Postfix)
	id 0DEDF6B00EF; Thu, 24 Dec 2026 09:37:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 08FA06B05B2; Thu, 24 Dec 2026 09:37:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC06E6B05B3; Thu, 24 Dec 2026 09:37:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B62A76B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 09:37:09 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 11E7F80B83
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 14:37:09 +0000 (UTC)
X-FDA: 85579128978.28.400E8BB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 59AA940007
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 14:37:07 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HJJC/ZT5";
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798123027;
	b=thH6uH4mZr7E7kdZEz/xDtaJbhLYGwfR5zLVEvBmJPxV1sxaLe0QqryQ8+NuJJlbGTTd4V
	Hvo2xOnDWmAxlKbl+uP/pnNw3+TJYsQRD7OD5yVgUGfyL8vIYkDcyF9miQCeaFtclYgOkf
	xl6Bfy4I+fLqIpUAbNka4W9XQy0t8X8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798123027;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mJuUbQcm8E+K2seJEWj/jAZ7BP/Gg40OK5F+odYa14Y=;
	b=ugZTTmjDusZe0tgyX8V2ESmR7uc9B0pmDZ5dsyvghLKGbY43Cpc2KHjg6W81s/kcOM1ev2
	CzutvFtHEV6ZlVObw4alCk3ngHcfxhu1AARlwRYcpqZa9RodCrhnJHaXaSI73KXGvf4mVS
	iydQMvTlstcQdyncLZ6dmwohjbr4J7Q=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HJJC/ZT5";
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B6B6241B40;
	Thu, 24 Dec 2026 14:37:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEFC01F000D9;
	Thu, 24 Dec 2026 14:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123025;
	bh=mJuUbQcm8E+K2seJEWj/jAZ7BP/Gg40OK5F+odYa14Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HJJC/ZT5y/A1WZ/BCtFS7NJc1efZh337J2Ft1+nj8p6P2bmzexYmKQ/3eTb0j4lu7
	 rPvEI5o9mS64rT+3/mfh+S4blFgd29N83IAQ6PRD9yoQGxVvXi+fqLUdk5XNyMw0fD
	 xFbjSW1ps7bDajKyZ+OpSMyk3oDdHonCHKo9C3sDGB11hZWQ+D7DhGrZ4IG3OJVVdw
	 4Z4ZEGmnW5QFkXiq2sO81mSxTzOtqIHKltYtI6COg1xTPAg1gmyOkxe0Lo5x6sEzZ1
	 vKyooU38E7rnMiuJQh/XwmRjjUEdUJzVBgGl+I4JC4Km7qZNOW4vheR0DhDSdV0w9H
	 UmEsb1A3nBjXA==
Message-ID: <sashiko-outbox-287432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] selftests/cgroup: test memory.zswap.max with THP
 swapout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Shuah
 Khan" <shuah@kernel.org>
Cc: linux-mm@kvack.org, "Shakeel Butt" <shakeel.butt@linux.dev>, "Joanne
 Koong" <joannelkoong@gmail.com>, =?utf-8?b?VG9tw6FzIFNlbmFydA==?= <ts@perfloop.ai>, "Hao
 Jia" <jiahao.kernel@gmail.com>, "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, pdaejun@gmail.com
In-Reply-To: <20261223-zswap-max-recheck-v1-2-4303ee403756@samsung.com>
References: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com>
 <20261223-zswap-max-recheck-v1-2-4303ee403756@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 14:37:04 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 59AA940007
X-Rspam-User:
X-Stat-Signature: adbk48eo4f1a19z4uq9dtzze6rqez5ej
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798123027-436948
X-HE-Meta: U2FsdGVkX18f0onF3u+T12bc8c7Q+srdaLt4wIZRFDesxJTuDEUfdgqQ0eGdfPJPNcv4dXlxBFN/y4c8DyMVKbjTdA/kUhZPuhIGrGdubowOHftDhg1LQ9dCWEe1EN3AmccQwG5rzt9bEdDlIdERTJOk1vfWzKUekL8+Dz4Gmj65T/slV6BEwZxKeZHbHTi802qLkfMgWKO1QzRsri7ko3w1jOB8SJKK9P4enjFDyKq8+NRjiKXyhXdPzHiUwV8ZmDHjedBRxIDTdWxLJo5MY9IyFHlg0Bcxuwf4sm+uPU1ldZT/3zFcqkX70xXCIo1Gyp+7wWyGEoT3NdBM1kUGerbl0menM8DUWwFzFefSrGze8dYLQwq0t5VIBrOZ9tPxNQLIpmhpLnWjsp0BuxGpw+fDGlOoGqIC6to2bWRUvQPWw5YyhQEhFxxnNKkacqrmfRpvJOEZmTsMlCZV5kB0ivVAwGTBs+3zNfrYVrna6MnO3PFUTn3mOTDSw669PzMcrA1fCI+YOXLpN5PI1jZHBwd/iePNxopDcIbGaDDK9K488unmfKpwoUcYKYJBbfBdmK7UqtSEChyWWWElmzWlLRlQoi37XFE7Up69YuMGd4b1SfU9aIZ3Ez5dZvPTpIGR8vaOclve/tQnmiC/btCTFF75EwSFCPizYTNBjFVQ8wGw9Tm3dCKh+YHT+2TqtZvTiwf24lGeEmEo0CFex4wOx7H3b8/Dm9GHLgj/sh9z12+SwXw9HezEIL9YYhvJLfGZYwuPt/2/iIXbyEj9/pet7j7hkVnrJu5cyeLOLj1mfFuyZTAL6T4zs0KB7yUAv20vo5e0t8qM811hr7rziDjIbWICJqJ4ABcwhRQYmh1+/fkE0U/sGjYO765AtNpymGUqwjXp9G9DYQETxxxwJjsGIQm+1zW5chzLQF4bpqUazE0vt/PBIH+DjAp799rRBja/TOlBLugHeHgJgTP6SOG
 q4LCgDkU
 w9baqnvH9iJH0JPyN14CbvLquiaQzv+e+GuV+Wm+xk3eIJAH9IlQVo3RG3lTmXiq+qrYDhA95uBZd1aTFOSnRFS7/86tH227Hn9ylJ5cXFz84yAuIhd6xzifhOnnP34jmCcX8Hh0l4a63lsBHFb8l6jVbh0QDty9H0zEkBjH4AIznjkWvvr2AijuJrsSqHDLGGbXVCsmEYf2zVsXs2mKNYoVVBWBs6kj8Pct5C+NMG1X4eaSeyIJPpgNUFu/HN8cD+1lpuGH9aien85wje5fyqf4503vlkEio2oHQ6aZINg0ObnITyGz+GV5ob/2nbK7o1ZK3BCPlaSL050b+4dexYgxlkubrNlAT/3Jd67d39dAKdfVwYiEugCah6ods5iWaMpRVcIsNj5yXMxxYFTvtZy/x3QwzcOjxzLcTJ+Hl+RLqWmdPHGDm+x9U+NPL5Nf7NnWWK2+jVdTxEMb8Uk14yf/322Ia1D4obd6D6mkyo2oIJ7pqZYtKoHeK6FLbq5Qrt2lhaSFWp7pVe0L8aI9LrYh0mRDmfv+kdea8OODX7Fhe8Yf/x2vMnsfladp0xUc+YGlBZQi2hJQulxa1PjiocIzfGUYO6zDNhjiM6Gu+qE+R2cHQPopMcTlnR/g9GINx9EKEfyAcTK0UpReE7btDmJE1KloQfwrAAx8Y/kW+KPWCcL/ESuoXeWc7awNssKWVtvel5+OCbM1RoDSKol+5Z4E62kGa76mzS7BL6nJ3X4v3+j7GDs3rTH/aa7QgpUX/dBJVGwx6KFnQnv7BFcH8b4fP8z6knF9g5z6c/20paksSywELK6384azABg8tqYFnvH6tC8BnawNbGSnJkLqwUqyLu94m0LjZl7ll
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/cgroup: 262,144 getrandom() calls in
  zswap_max_thp_child()
- [Low] selftests/cgroup: futile full-size reclaim retries in
  zswap_max_thp_child()
--

commit 6174f355680197c613ba0d45a41922049f60c704
Author: Daejun Park <daejun7.park@samsung.com>

selftests/cgroup: test memory.zswap.max with THP swapout

This commit adds test_zswap_max_thp() to test_zswap.c to check that
memory.zswap.current stays within four THPs of a 1 MiB memory.zswap.max
limit when swapping out 64 THPs.

> diff --git a/tools/testing/selftests/cgroup/test_zswap.c b/tools/testing/=
selftests/cgroup/test_zswap.c
> index 751cb22866100..b123928ae0a76 100644
> --- a/tools/testing/selftests/cgroup/test_zswap.c
> +++ b/tools/testing/selftests/cgroup/test_zswap.c

[ ... ]

> @@ -559,6 +560,138 @@ static int test_no_invasive_cgroup_shrink(const cha=
r *root)
>  	return ret;
>  }
> =20
> +#define ZSWAP_MAX_NR_THPS 64
> +#define ZSWAP_MAX_LIMIT MB(1)
> +
> +static int zswap_max_thp_child(const char *cgroup, void *arg)
> +{
> +	size_t pmd_size =3D *(size_t *)arg;
> +	size_t size =3D pmd_size * ZSWAP_MAX_NR_THPS;

[ ... ]

> +	/* Half of each page is random, so that it takes space in zswap */
> +	for (size_t off =3D 0; off < size; off +=3D page_size)
> +		for (int i =3D 0; i < page_size / 2; i +=3D 256)
> +			if (getrandom(&mem[off + i], 256, 0) !=3D 256)
> +				return KSFT_FAIL;

[Severity: Low]
Does this loop need to call getrandom() 262,144 times to fill the 64 THPs?

With 2 MiB THPs, size is 128 MiB, so populating half of every page in
256-byte chunks issues 262,144 getrandom() calls.  That adds avoidable
overhead toward the 120-second cgroup selftest timeout on slow or debug
test environments.

Since zswap_store_page() compresses each page independently, filling a
single half-page buffer once with getrandom() and copying it into each
page would achieve the same compression ratio without those syscalls.

[ ... ]

> +	/* Reclaim may stop early while writeback is in flight, so try again */
> +	for (int i =3D 0; i < 10; i++)
> +		if (cg_write_numeric(cgroup, "memory.reclaim", size) !=3D -EAGAIN)
> +			break;

[Severity: Low]
Can any retry writing the full size to memory.reclaim ever succeed after
partial reclaim?

user_proactive_reclaim() starts nr_reclaimed at zero on each write and
returns 0 only if that write reclaims the full target.  Since zswap
writeback begins only after memory.zswap.max is exceeded, less than size
remains reclaimable once -EAGAIN is hit.

Every remaining iteration then exhausts MAX_RECLAIM_RETRIES empty scans,
calls lru_add_drain_all() across all CPUs, and returns -EAGAIN again.
Subtracting already-swapped memory from the target or stopping once
progress halts would avoid those futile retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-zswap-max-=
recheck-v1-0-4303ee403756@samsung.com?part=3D2

