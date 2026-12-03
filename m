Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95B00606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnZhIdYG
Received: by kanga.kvack.org (Postfix)
	id A8C5B6B05BA; Thu,  3 Dec 2026 14:49:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A3D4E6B05BB; Thu,  3 Dec 2026 14:49:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 953786B05BC; Thu,  3 Dec 2026 14:49:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 780056B05BA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:49:30 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 056D1120118
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:49:30 +0000 (UTC)
X-FDA: 85503711300.23.3F9B1C6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 2631B2000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:49:28 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XnZhIdYG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796327368;
	b=kP4ZiWG5wos+pm2dwyPgBQ9e197ybG3i40MgAU9z9Uuq6Wbr4pmTizWcQaymyvj9JfC7RY
	aPKWWtgWviA1KAu2oUSR/QoKHJuMk1m7gK97jV3Qc8MqAgZd+Paxa7LPt/y6PDOzJDeeC0
	7L5WID5tAJNcBLPyrKp8XfyndNhM3V4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796327368;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TQtaUzBgpKf0crvcRvIHuCf1xfIo1iXwwmRtcS/quew=;
	b=GghzH16EYi/UF2RwZ0avbOKqcL+mQiDzcsmtcOAZQETVKGm49junxDLl3bAlYdQ+2hdTSK
	IKOPGpBU8lRVjk9ky0Y0kZfoZWe9i4kUSYC1pztquJgqyDLdcMK0KldwTJhMwBbkRLkTpL
	1/M5cHR7u/weIEer4n2zxy8/VZ4gOXM=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XnZhIdYG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5AF14459E7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:49:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41CBD1F0092B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327367;
	bh=TQtaUzBgpKf0crvcRvIHuCf1xfIo1iXwwmRtcS/quew=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XnZhIdYGhwI6QoxUAP39XpPRN2saJnn5SY/yQqizWwYu/XKaFNpPT0k81B8m/dYXN
	 E2axZy4g0NiiVQ/+c/SL005Thxkv/Q6T5mHKHK9GrS2Tx2PjVt5kwLiLimS16LDhFt
	 0tlfU0fJyi4m1VOfYm6nLspGpkBAVBEbjJkP1sU9Lozn0pFjoXArrael1HkyZe208Y
	 q5qd1UozndGSz2Mmbazrezz4+uiH9o8iJwZVm7HsyXC29/XxcCer0IkqDtDfRLvO9y
	 ZaZA0roZU3JVdvuOSISRR/7tVeT6TDlLdl2LgCaZQlReAuQmP1nxDUPZGsSDZoGN7y
	 WgXAeugZVGX8w==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso40620166b.2
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 11:49:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGcgq3A5s+b8wMz5U9JAK+jnkaHNUoHCcyigcxtFRivHGT6at/pH+zagdrhNPdcl1tVzkih/gid+A==@kvack.org
X-Gm-Message-State: APuU4Z/XwSUBID2+/jblXqjm/9saLG1GZHzmtpOveFpVA1LAa3nruXBF
	w6VOQ0MXZVfiKyBbTvex4Pl6ktnsvV7cv8dl61VcEEqmzJC8KMDuS9Y0a/rrS3yCcrSVrIkWBGT
	CAJH5u9LS8Nm0FLDIdh8xhWkTdsL3jaw=
X-Received: by 2002:a17:906:4546:b0:c41:5a0e:3356 with SMTP id
 a640c23a62f3a-c513aad0fc8mr2532965066b.41.1796327366015; Thu, 03 Dec 2026
 11:49:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203180253.2129141-1-usama.arif@linux.dev>
In-Reply-To: <20261203180253.2129141-1-usama.arif@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 11:49:14 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPdzxLy9h1aApff9hyFH_pY8S8RrF5iv4gabS+5x5B3zw@mail.gmail.com>
X-Gm-Features: Aa3M54p-XNHNoC9VXv8GwnKCLqMc5Rqw52zDuNsf4__HqKqZDTufY-H1fmUGkQw
Message-ID: <CAO9r8zPdzxLy9h1aApff9hyFH_pY8S8RrF5iv4gabS+5x5B3zw@mail.gmail.com>
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, hughd@google.com, david@kernel.org, 
	baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, chrisl@kernel.org, kasong@tencent.com, 
	baohua@kernel.org, shikemeng@huaweicloud.com, baoquan.he@linux.dev, 
	youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com, 
	shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com, 
	atish.patra@linux.dev, dgreid@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 2631B2000E
X-Rspam-User:
X-Stat-Signature: wbzz4i9fac8dtq3t8n7c18csum455mys
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796327368-443712
X-HE-Meta: U2FsdGVkX194P+0Mcw1KOdMjCfHY9LCIHuKRzA56+MBYMiXDpgUFE62QIHVihMk2LvgO4GxHvLXl+u26tBcwqY25bijhRuNZ3AsC2X7pdgFIABw7glyApKyWcXsDB997TlBCAD93v2rDfhVtlZzMAOhZV4D3tv+oGtwzMOg2x+Aoa+8YFTwW6DbBqPuEDaoDEviZdJUhWwkGYlHtaYQr/ABp09OJJYI0Q1kXwwYVYizaiHFbQe3xMHm3DJB4wLgkL7P02z905K55jU9Sm5JNOUDycp9+WbQRTXSbYkNMii4sFe8NYpWgY2XZrBjp65OOhU7FS9osEHduDIgeuiGGibmG4HzDQ5J+oCchpf8BuWc/A5WdP88y7qetMQ8NgiVDIdnYdlk5NI8JdkJSoBdRicaCih7r+b5ZCaDo+ZQyL2wATgtHCBzq2L3lOv6NSOLfDcbcL2wpREkUwubPq+d7eYjFgtu5G0QE19sSCJgUzmVOqExVLe5kSljAB3ODZczYxPu65SmoAUrvIwldjid8KLsUPgN6fWmTxxTDmi/BKZktZlO+X+69Bfwyp0yB5rSClSgtDvfAXgIiJ4wnXZcLZ/SPFh97f43KgmOpIj2n1FXkZ5lwxnqk0wnMAQ2W8pXzd6cE85TvyCPMsePrlAZ7tdJw1Bj+zxwdbZDf4yDVh6cAWuLuxko0DJKBZp/0uCYku/nBjB8PX5Gda1Chyk5BzwIl/7MoGaDVVYg39yFCJ3f00UXeuelbAcdEKhnSgcwQfdpglY8LPWOe8YIw1d9OI84avLSEI+rgrKru6EresxyG+Nplh4oMHj8z4ul/YrY9ZcH0KvSqdsmg+SdT0hLPXd0vMJhTj1vHpGux52yYYJ1FukMD0AHZ35OIrzxzKP/9JZPjyegnSisbkYVRk1MB1bRBbHAseuAWeZi+QuABtswOZfFtLeeXO2kH2aMqFeMsU/JQD05oXM2oSYqwdZ5
 cXDbi8As
 i7AplXM0Ce1oSEHg37jRqVDhDCf+zuqiEHMmL2DE9HkKA4BIDY7rP2BdPAYj6Xnw0dzEq/9eddwJg8sQAYO67j6ENA3+hoJtsfOhvJSpFn/CxfIRzopzxgMD/rxUIUra3KmKPoajErnRW+qokDrfoZ6e/o57BEd8gdnuIb1GGDWfrY9XkLmJ0mzonn9zYUCRzL8X7ZjLf6Dt5iTr1AB8JGj1tAjSWvVyGuV2peL8V1cOsT+p4ziP2BWLGiXLXKBMaYwOWWb0jfJGEx7ALzffE/CtZLsEUnGiM9UyygyG0sWRgJjfHaEsDMiQrkzh4DO5wbvGCL1mPbkqq+ZsKaxVNjCti2lNyExVN2RKDf79cnGvDR6s6ZhWQ/+w3cH5rnBwORd4ns9Ed6FMsHJZC0TtDawc8W1RwpBfGk9jMaWDdGmZXRriHtMczpZu1THenuWIhs52315xasCr4ilshOHKW4uXTJQS+ivGaSA9u2QWWqVL3Ts8Q6VAmr3qASyy5rkgSWbIUmts72zoxn6HbeJ7MbeBHAm3jaereenRT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 10:03=E2=80=AFAM Usama Arif <usama.arif@linux.dev> w=
rote:
>
> Commit 7ed825f0f766 ("mm: bypass swap readahead for zswap") made
> do_swap_page() skip readahead for zswap entries, but
> shmem_swapin_folio() still only skips it for SWP_SYNCHRONOUS_IO
> devices.
>
> zswap decompresses in the faulting task, so readahead has no I/O to
> overlap and only slows the fault down. And since zswap loads are
> exclusive, pages read ahead but never used stay uncompressed in memory
> until reclaim compresses them again.
>
> Use swap_entry_synchronous() in shmem_swapin_folio(), like
> do_swap_page(). zswap entries then take the SWP_SYNCHRONOUS_IO path,
> which already uses order-0 folios once zswap has been enabled. Entries
> on the backing device keep cluster readahead.
>
> On productions hosts that run VM workloads backed by shmem guest memory
> with memfds and swaps only to zswap, about a third of shmem readahead pag=
es
> were never used. In a QEMU guest with a 2 GB memfd in zswap and
> page-cluster=3D3, faulting in 10% of it left 36 MiB in the swap cache bef=
ore
> this change and none after. The memcg grew 24 MiB less and the faults too=
k
> 12% less time.
>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Reviewed-by: Yosry Ahmed <yosry@kernel.org>

