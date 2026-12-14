Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89BF5606A33E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXk5qqMi
Received: by kanga.kvack.org (Postfix)
	id 959366B05B7; Mon, 14 Dec 2026 05:50:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 90B946B05B8; Mon, 14 Dec 2026 05:50:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 800D66B05B9; Mon, 14 Dec 2026 05:50:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3ECE86B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:50:56 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 89B4C1402FB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:50:56 +0000 (UTC)
X-FDA: 85542270912.26.B6F9ED6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id CC97CC0002
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:50:54 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iXk5qqMi;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797245455;
	b=zk+KzjdSjBLussGar+7Flq+9wh7pou2hgB5ViaFQdVfAnCd4Fb90PB6ayjZ+QKV07MN/+2
	IGM+5MNarYeE7woRPVj8f7i0knWd0vjDkGRqvTMT3oBbYSVBodGboIUevS16n+Al9PAtVu
	fuTSOOZgskuJSU368cCrc/AH4ocqZaI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797245455;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HKh3MR/C4h1JY2SlJPaNqve7W9xqFpJQLqlEHLJzfXY=;
	b=AkFURiLt4Vwqx0hCk/U4jyXlb/m3gufMKV2pPKrdBDw7TohV7SQVrBo/lWwipUy3PbpFOx
	NIWQoe8pBDUhQuauiWv+m5i51hDV6yqxGXFSvz4khZzdqXgq1GcgiZEjFcTF+5XzkrSA1n
	Wup/nu1i26xRmjmXfR/iSn6qFOBtzJ0=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iXk5qqMi;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ECD4D43B60;
	Mon, 14 Dec 2026 10:50:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41E0C1F01565;
	Mon, 14 Dec 2026 10:50:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245453;
	bh=HKh3MR/C4h1JY2SlJPaNqve7W9xqFpJQLqlEHLJzfXY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iXk5qqMi3TeKCxXVZIOdS7YfRxT+pyNBFfuwW/TwAXVwgY5EzxbaJdb/EWU6aBpJg
	 z4BqOJChBxl+KGYXxhV6zc5t74cXmfysx7clGwzWDkIanjevCQJa7VcrmBPNE7hSCE
	 3UUiv8Z1vXg9IqhdwJCfHRLI/whe2c7UEbi+dP1DZZ8EZ2oYeAfZv0md8LYMgUBmo5
	 ol0vJzxg2rjMWeNQEDO+NlkzEabtpyf+uGTC4iDPs/vO+4i46SYln/VrO3fmBsa+rc
	 nUFnKhgRbEAMB2K0cEVUvbJtfcx7ka//iKB1S4C5SNYFJXuieyKAfnAnV5w6s7YpM2
	 Ai6C+IF//M+9w==
Message-ID: <sashiko-outbox-268335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/mm: wait only for the signalled writers in
 charge_reserved_hugetlb.sh
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kurt Lin" <lylin1023@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, "Mina Almasry" <almasrymina@google.com>, "Sayali
 Patil" <sayalip@linux.ibm.com>, "Zi Yan" <ziy@nvidia.com>, "Song Hu" <husong@kylinos.cn>, "Li
 Wang" <li.wang@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261213105029.4146866-1-lylin1023@gmail.com>
References: <20261205-hugetlb-charge-multi-cgroup-v1-2-e88105afc12a@gmail.com>
 <20261213105029.4146866-1-lylin1023@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:50:52 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: CC97CC0002
X-Rspam-User:
X-Stat-Signature: kxfwq4j4zg43m9t9p866hdgr1cgpk15k
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797245454-575241
X-HE-Meta: U2FsdGVkX1+n/INryMZotZV+XSnSiVlqkPciVkuM94UpP+1J39qAIwQIfqWqDSgHRuUBisqsbVeRKfqSuFed+yqbzYFzHMm6OEvGmcgfmtETGmJ43JWsvitiD+eBPOWaXlqMfpk/En9uMCUA5EFTiQx5kITZu9ukN1vUOtf827m6t52xSUhlyh0k8mFQfcpJ355ogSK1pvioeREEIu2kX/+thIoKePOOqoIYnH7pPGCNWqJ2s+ag+6Ei7UXlwR26tfcRDJ928idxtBY1myulOwhOhe/r14vGdZ3eimCDD9PPEFGIog6VVSfu++D6f4p90Hb6+T0PaEfc51qsA2ByV+10PLpCr88pBiK+n5jIOym5rfnRFfRDeTs3wDcQz0lLlH36HqpbYR92MLpCEMBb6UPMrWi5oN6kIPRWe+YwknbprQtXBG8JOgb/CXZAQFIEP93A2meCUltbR/+IobIxpNRcVmoKeLAJw8j8xiiXtnGN6Ge+Bj3pNFrjRiSgheDXz3uql4EoI9BUeM5xV8M81pBsVObi5JhcYCEoomkvHXghKO1URey5Spdq1MjMLMlOHYsOmVNRKE57xN+lbNonL6Je/oSJmVUrmQNG1m4BX4in/gw3U4VRFKD3h8+hat7FuAUn/3jQP4mZ8+MyQdSuh70WhlR3agBBIZZf0AJBmiheUC21mcS7kXmNNtRPHr6b92zFsGfg1xHmTdES6DEhXwOj54XIlVZWundKD9HVWN5JDGZrl2k6K+lK21Q7Jc9c+RnCw22G8VU6uwZ6RBUcRowinZn34RURz739wye8/jpYiQLIiRRd/e6wx7wDGX6qvo+lfBOxOC0vYkHzhQznLYME8PXyTe9/H3GM9ayaGc3r7HnyFFmLUoeajtW7gAVOurDj/YSrVW872ya3j8sYR9JIk6ldsWWQvgpQVMNK9GmnKxkebdt1x2XhR5rQgHr5xuRdhVPAFxQJCTnAnRs
 tIVoTrg8
 KtR2cZP4GaJB91hQxfNHe1GAxFR0tZ7XutNVPYaQ86lYo6dcNvAFZxap3+FieYQVx6sDniCRDvbKXH2pR2TWSsk6uHpd53qKdom6HLTqpiG6lKHeebzPNY7o/h0CrPZMtHETGWV/aAlm9RCF3HqMVdfS4w59iPQSbicBdBK7scyUSd8kDaM1xaTRIQ8HCA/nLBvDsprV/7mxVTaKpcbkN6O1wi+CgEpCm6OiK8aWPO/pwVngSeH3I9oet8rpWsTajTGnm660RvCzjPbD3BntHk+M7oh7e6AP+RtrGWPm7vkoPAIJcu2N8Vl3cElf65W19Hz+u+UOTtSCvMwgIgTMg5cNeI/XLm1kTkakQ1M6wkMiTBeTHcqvmVep88U4sr6lzMl9pjDRtXeXF6wZRYzMPwCAb0V3o/uKegQLWYLcGNomrMlklWyTdYGT+oDbAfgeG5hkLDAswAPuLCj6VQTb0LCQdtWOsmUliHLYErR8GVjAG5EMhoeZl3gj0fOEj3GZOQBHH3N5vPiPolZHB2FDYRG4Kl2OWLpeer2k104PklD2iC+Z+g3xvuiMcjs+wmfaQbjMezYcQnrlJihkdQo8hv0BQe+c819xQCCesgLPuwgkVfn/VFtQNjpSSZ9zPqlatP9N3UExh5jtLvyPuFAI2JwDa7oZ0ZD4cuj4kXjuvWF1BufoivKkk3Jjj8O/FKfH0jN40atY9xdGLiCrr4ydrOH1NnF2gZdc7x4eVY+QVsN5Dbu1L98aWzI6BDA0klniQy9aQIsO9w0EeeWYF5aE2o66VYUc0xyy65wB7jOiF9P5njvt/5YUfb4C/nbdWJBsE62PMIBMzM9F5smJgT/KgOK9sxA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/mm: missing Fixes trailer for commit b5ce349fe8b1
--

commit c393d8b24212a565a5ed3db46fdf73c9d5c898cc
Author: Kurt Lin <lylin1023@gmail.com>

> selftests/mm: wait only for the signalled writers in charge_reserved_huge=
tlb.sh
>
> pgrep -f matches any command line that contains "write_to_hugetlbfs",
> so cleanup_hugetlb_memory() now waits forever while, say,
> "less write_to_hugetlbfs.c" is running.  killall --wait only waited for
> the processes it had signalled.
>
> pgrep -f also stops matching a writer as soon as exit_mm() has cleared
> its mm, before the writer has closed its files in /mnt/huge, so the
> following umount can race with the exiting writer.
>
> Take the writer pids with pidof once, signal them and poll them with
> kill -0 every 0.1 seconds, like killall --wait does once a second.
> killall is no longer used, so check for pidof instead.
>
> Found and tested with the help of an AI coding assistant.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/patchset/20261205-hugetlb-charge-multi-cgro=
up-v1-0-e88105afc12a@gmail.com?part=3D2
> Signed-off-by: Kurt Lin <lylin1023@gmail.com>

[Severity: Low]
If kept as a standalone commit rather than folded into mm-new, this fixes
the pgrep -f polling loop in cleanup_hugetlb_memory().  Should it include:

  Fixes: b5ce349fe8b1 ("selftests/mm: don't use killall --wait in charge_re=
served_hugetlb.sh")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213105029.4146=
866-1-lylin1023@gmail.com?part=3D1

