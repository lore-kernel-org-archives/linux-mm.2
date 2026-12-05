Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 327B0606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtfi12sD
Received: by kanga.kvack.org (Postfix)
	id 561D06B00EF; Sat,  5 Dec 2026 12:50:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4EA406B05B7; Sat,  5 Dec 2026 12:50:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D9146B05B8; Sat,  5 Dec 2026 12:50:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C19D36B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:50:53 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 463A61A067E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:50:53 +0000 (UTC)
X-FDA: 85510669986.27.3908611
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 9BFF2180005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:50:51 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dtfi12sD;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796493051;
	b=uviW6ApbvuQoAnyrZvl10V7CKj89Upcb/1wAcKeAaQkCAzBYN9qvgUKNe6EwiHfRHtuBgs
	H3ia9QoZJeaI77C7a9/CkaSBvqXbyx9SCv0mpOus6Yd6kbi6nAOINucbaffWE+ijnywRYr
	0WqbH11iyganNzQByarrf+kHT4TJqyw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796493051;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kylmOl14byM5MWBfcDtL92+gIFtHX/qfmW5YjGb3bJM=;
	b=4ap3xIQchCoS8NhEBH2PhJFDr9PktqrA3KHV/cubn3/twQyn/hq3CJTEKe1ttgWH7aMsX7
	yCr2ItTZBEssGimsB6tcR1jdZPBGDQxWklI5vX9D+GsunIciHfYBqAmnlibnjvHPoL+Aml
	8Jdeox1xB95XKNQTJbtGw1HffGGMj1o=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dtfi12sD;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 27F786124E;
	Sat,  5 Dec 2026 17:50:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A89D1F0092B;
	Sat,  5 Dec 2026 17:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796493050;
	bh=kylmOl14byM5MWBfcDtL92+gIFtHX/qfmW5YjGb3bJM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dtfi12sD/UcdGB3l5BDqYfpzfBVVyxsKpFb4Tp4QHGSoWnM4p5DxJxludEsODJJQ4
	 b+u4lw/7xjR/TklrxSdGviPMVv/u9qIBGluSe9tWSoQT2QF5cbbwd97xkMIuahGp3G
	 +pAYEPzhdvwHUgHcJ0fz07fAefV9Tc/POUBSphO/D6pnciUBLmcAnZVSN0iFHc+Hzb
	 r0eQhYHE8fzPqrNpN3nKDdt4YMU8PaOUxofzFnR+klyNCy9facq2q/qpKEdW42e2J+
	 WLgHPDRE5XDuPw+TqeMjZ3SWJZ9YegJ9s5Bikis2mOU75MSSUj/qJ//XVC3iDpqzsi
	 v7DqwdzyAM81g==
From: David Hildenbrand <david@kernel.org>
To: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Nico Pache (Red Hat)" <nico.pache@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Yu Zhao <yuzhao@google.com>, 
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Usama Arif <usamaarif642@gmail.com>, 
 aarcange@redhat.com
In-Reply-To: <20261204-b4-ksm_fixv2-v4-1-c5053d804e00@linux.dev>
References: <20261204-b4-ksm_fixv2-v4-1-c5053d804e00@linux.dev>
Subject: Re: [PATCH v4] mm/ksm: prevent zero-page remapping during
 ksmd-triggered THP splits
Message-Id: <179649304313.16922.7821244475773235500.b4-ty@b4>
Date: Sat, 05 Dec 2026 18:50:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Stat-Signature: 5z3t7xtp1r9trudo1jdggwuenwcyekib
X-Rspam-User:
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9BFF2180005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796493051-967285
X-HE-Meta: U2FsdGVkX18PEoZ1gD4BvzLlKYt4KKjreb+5Sa215BvemaLmtrN3HHJXiWXDXrkbrL2+vK+0kHTknYr6DNRLUX7fio5VDt3pR6sMpN1CoDtJ2DyYnYn5lQ10QP3XLF7mQU5KRPRH8bEiM3StyQeD0E7wGKmD79AWF7BxbnueNpeNC9fZjEE3hljrRh4lcKlKbj10Ji29aYMRmUgnzQAdtG3UkgcVnttQN97KKPqhqPwzA8zdUiRmqJf3eVISZy0XuojmOs9pxiN1lXE+h4ipq4mxNwDf97pT3Nf+33kj+FBOllqbjxVi4Stq4DHu1LSvE4XPOvpUZqOCazA9DL1IMqVuhYsTVHgQVB8oPuewT7a+AKqMDJ7Wbdqkgx5hlIpSYwlBQojEO6zDhPfAiz4qdhjAcygkySAS0sLygbky2zIvr9UvxH289yVi5L8wrqflF1u6wnHGOZ1dy/DZbh09a0GEc9VYhHjDP2FxhNIyY8XD9FJWqLJyLCo17eg3KUJunvmzeqIu4U4YddQ5qb/f7iLR2HJUgZbX0w+LrUCepPWOgLObj/F+y/E4j7mvvdi1kR7sgorsOzs/DKWWzb2i9cFW44Az67wyyiSQoJsr4CmID2EBILeovJH4Bf/Bc63bNS1h5UCERd8DikSH3udzWTS/cem/B1PNqXGEd22w8kRs+I6j5DBnbm0mw4fLSLAyhs5WB2zYe5VEmVkSn3mlGW+DVqiUH4BruKheHlB50t1s54nXwZAWhdNXsZou2mjE9w4USc6fH61ykyKBxR0E9KIpBMxjlLoRm2FdR/Qq83ve0P/BkVBctHLw8earGAcIwWKS1FD71YsSl4+Aj7tXctJ94HAxriotey+QHFI63F/zPz31FjkEPE6AW+8BqKoBd2C7jKR5kmmUilb4dVrVeXzMPzs2pzTwepKIiV78RcK3a7Y2aFsquxzwmzO7/nPA/y+6Q34x9hWYDIvYrYg
 yqzelD6z
 nlDfBgqBfjQ4Okt1F06kFT0n+7ax+Q8CcWmtA5GNypyawAEDw+GoRgZP8UYs8v4d6dhXbVL88KQZjfut0duPOf52c7srFPWgPgLDW+5vSWLg4qOj+2VPhOfnAXqWUbh44bJBdw0UIc5aBABbB2n3NaotAVtDLqfMJ91+IQa79rOHxZHGaAESfwr7KwJsDMrIWaktuGZbw2Io9IfzOJEloV+PJlDspKyXlB7K9CSxLFQrU4TKJSMuVo/aZTekfFZxaoyRWZRzCBh3N70gtE1I5g8hekTLRhiSNmjQs/NbfEAPpXnld1bTqkX3rRpEQ3HO45edzvSUXJXfvHOUUnYceHBSbzdEjCvvi9X5fRD/yuQI2AAzcpf7aw6MmChwpBVr7vq138wlAtSpVo3ADs+6ULgkzviFmDVNBQkG4fkjKSvhKA7VSwunMT8ZOl1rmtdvaFU/tUwXEVhc1HVuDLHySl9Nz7OoMWUKHAt+cDPS5Unoh5zwjK8fc3h7I5BK0Z4oWf6dlbwEkwfSXAkeGX2ZAwK0z8BJen0bH8zIj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 19:57:24 -0700, Nico Pache (Red Hat) wrote:
> Since commit b1f202060afe ("mm: remap unused subpages to shared zeropage
> when splitting isolated thp"), splitting an anonymous THP remaps all
> zero-filled subpages to the shared zeropage via TTU_USE_SHARED_ZEROPAGE.
> This flag is set unconditionally for every anonymous folio split,
> including splits triggered by KSM.
> 
> When KSM is enabled with THP=always, this causes two regressions:
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: ksm-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/ksm: prevent zero-page remapping during ksmd-triggered THP splits
      https://git.kernel.org/mm/core/c/cc37f689

-- 
Cheers,

David


