Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B51CC606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 16:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLqXMVIu
Received: by kanga.kvack.org (Postfix)
	id B5B8C6B05B2; Sat, 12 Dec 2026 11:50:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B0C186B05B3; Sat, 12 Dec 2026 11:50:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A21E36B05B4; Sat, 12 Dec 2026 11:50:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 83F5F6B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:50:32 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 157B6160998
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:50:32 +0000 (UTC)
X-FDA: 85535919504.24.B60894E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 6A91F140005
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:50:30 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OLqXMVIu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797094230;
	b=7XSnqLkExQ6/sTMYjuQkGq7UeBvf+KrQTAWkSIHFCzLjne8uUhkSsbYjOaH/7Tk6tUox9/
	wBgZitYBr5tGmildWS6AAxYtc8ZPa25443x31b+SI7hlWvMPE0zzhvapSrbIIHGzL2WzMN
	6L77lnyjBIXVjxnGiktVpI/b2YjwgtE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797094230;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BsyEpBYI7QHoQ2aejUXdsjExdx+taGJ/9vtHAGtAiFA=;
	b=nFqwDDkepW+33rMIuQaKgCxdqnhognVs8WDR26Jgm9MryXuol4buvVoieQu9FKW95pC8TR
	2yloM8PXYXzUcnOr+P2st8rWZVsJ1EZYHtEZzVuo9EVxB9HBb6o3o5yp1EMJ8ceGITmaJs
	bi+OMqzrPp/OOXSJrGqwvAKqNorFnOc=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OLqXMVIu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4DD3644690;
	Sat, 12 Dec 2026 16:50:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFFB41F00936;
	Sat, 12 Dec 2026 16:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797094229;
	bh=BsyEpBYI7QHoQ2aejUXdsjExdx+taGJ/9vtHAGtAiFA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OLqXMVIuXFZhYZGJH0/YYyELs9qYniaZGt+Yz9NuZahUrPGKSZi6ZZDADBj1NCNLS
	 dB91kDqD2E3xphdNqcGyc67e22OWdFdEfWhndGbpj+dH+hTdSuXasn7IzCBtiRsI1w
	 HlEZEmqIlAi/TQPZf4ld+8Eh4pJRyAJUjoko50cv0OUY7BedXW8WnpIKrugSMPCplQ
	 DbG/SZC66ZFOGwUuKWYa9hYlEtTguwwe9O8qscLJXmu1vgUu7SqNUWR8PBTZRxpGMu
	 K8Ikj2i/KnVWWAlTDBG7PJ90AFkLBazQx2t2QlANqmnQEzixQ+wQqtRA5e8sVfRIsH
	 4OgTkEcP2BtTg==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/2] selftests/damon/_damon_sysfs: support 32-bit systems for size range
Date: Sat, 12 Dec 2026 08:50:20 -0800
Message-ID: <20261212165020.158703-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212083126.596414-2-lienze@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: s15mtp8o1epm55qwo76zxkz8j8xs9dob
X-Rspamd-Queue-Id: 6A91F140005
X-HE-Tag: 1797094230-821718
X-HE-Meta: U2FsdGVkX18YLgRoKFQ0k0dwdIEBNzZKpGJ+NmNxgGAfckuC+QliwUDgmETGSYyOnydexf+GLGw2ZTv81lmhTFW+rD2yQDLAjbTLT++S6y5K9WkHoyWJq1/0psjxx1JEi5wGdyhUVwlNjuIFJ4j8clfNYwRX3ArQQFV9p0uWmUXy7nP8K4mI2CchjNp19HrBOAk7qDktgPZOa7ZwuUazX60Kj+8TYLwsDrQgRNarP3hsKLgb8STFFoD89/2ip8Z3Gh+lioxX2JHxlEjt5n2iPT6Bi4HtCWYty0Spdm6RiRvExJzGqhD+2SXY2DAscjwWH17iE0FHbh7qrgKYUnLAARFbl0bWm2kg32aSILoy+eH1iv+cuJnHi6JYd66+3h0YATVOQ+AWPvDsuv2i2DFfKSsl2083s/0VOJHK1c2u61m4fMuwjdadFyBWdVkWo96qlfeQR7Q05CjcSy5puJfhO2NUkBtdf5TjXGhkBWs2vBTc1WjKPii+yrlQg78KFiXEo2XpKYb/J8bTDeLuIeIH3uRBDoanaMj7Yafcue4+NtYWJWbp9kHub/x1gE6fKuGAAGq+RBEcLWutBHJHqg6jVqIdTzWXY2VumpUpZ9y9llt9f4VWMvZtlG7E6SQQhMiZ/rYJzTvSWrkHlNvSDAA9QHYWVuW52jY3hogY6dGhZagM2gu1vODKKuxK6KldBUlZX+qEoQMyW6bhA4YLgtemTFxeuQbekBICxpc/obCGmzmHtKIajZw5aBl0BYC28VIARORox/Z7n75JqmpmvQVjwF3N1vLd/yQKr0tNpzaQYLqdnaHhGjDhoPBQuDgu+Cdj2vx8IvD023pWlOeBDm3qf563NqmOyJX6hkfz/vaBh8DCFm2jndbMPJXmWNndBcJT5cQgra1Vu2CtVY1soqZ9+zRuYvFy/S0jO+LsP2Oty3RgJIQOAJzoa7gPzAi/hjLpyi3ewfqMlU/PSSKFcyR
 FMPxKHvf
 lAWioUu6gp2c9Px1/TCIGlgtbytwEmmrsxLs89xHneWIgO+MXK4g/3dnKYaA4NlWB/Oo31VbbhtmUKXmPq7SRAG6odOu7oSr/ciTwMbRSb3mKGtCCQClliPxror/4/d1nYnF8wRUQnycpkCZTQJrrfF83f7Sk377daAP7Admg4jsbVeVMrDb7NOxWVMcet5q0MTnVOof+Qq7Hjx7KED9duIgFS/qFHXgI/9f7pZ32UhNiouEvJSc8ZLeZBaiWLySmdL9llBZbQ0bzjtAABnG7bZRF8T4vTzvNR1oroAipJGcQCggBY88HnxxaNCCtjgUvhh3LE2w4pVg/wpx34K9UM7iWW69veB6xHELc6Eip2pJ2NyaxBebZyscM5G55gidPGaHB+VQUuyzC25FZ7WGA43U652izO0cIiNC/853Vu9E832Vvz2elQvdBCI5sdmE1UKSEEpNjBvuSYl8HPIaxF5/aNxsXdXQVABo3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Enze,

On Sat, 12 Dec 2026 16:31:25 +0800 Enze Li <lienze@kylinos.cn> wrote:

> The default maximum size of the DAMOS access pattern is 2**64 - 1.
> DAMON sysfs stores the value in an unsigned long, so kstrtoul() rejects
> it with -ERANGE on 32-bit systems and a default Damos() cannot start a
> kdamond.

Thank you for finding and sharing this issue!

> 
> Set the default to 2**native_bit_width - 1 instead.  This keeps the old
> behavior on 64-bit systems and lets the tests run on 32-bit systems.
> 
> Signed-off-by: Enze Li <lienze@kylinos.cn>
> ---
>  tools/testing/selftests/damon/_damon_sysfs.py | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/damon/_damon_sysfs.py b/tools/testing/selftests/damon/_damon_sysfs.py
> index e7095c336524..ed31438e515c 100644
> --- a/tools/testing/selftests/damon/_damon_sysfs.py
> +++ b/tools/testing/selftests/damon/_damon_sysfs.py
> @@ -1,8 +1,10 @@
>  # SPDX-License-Identifier: GPL-2.0
>  
>  import os
> +import struct
>  
>  ksft_skip=4
> +native_bit_width = struct.calcsize("P") * 8

Let's use signle quote for strings, to keep the code consistent.

Also, what we need to know here is just ULONG_MAX.  How about using
ctypes.c_ulong(-1).value insted?


Thanks,
SJ

[...]

