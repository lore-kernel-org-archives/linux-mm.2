Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9029C606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCGbvrws
Received: by kanga.kvack.org (Postfix)
	id B753A6B060D; Tue,  8 Dec 2026 09:59:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFE136B0633; Tue,  8 Dec 2026 09:59:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9ECDF6B0634; Tue,  8 Dec 2026 09:59:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7F9306B060D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:59:32 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DF782A8B7C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:59:31 +0000 (UTC)
X-FDA: 85521124542.07.D44B7A1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 217DD14000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:59:29 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PCGbvrws;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741970;
	b=8LqJ1GrMfH10ITc8cfiZulYYtFTd61pddUTJId5e3M/fAKqKkKuWaCoYQpmkYmz6fv8MAl
	WTsc8sr3uqZbcOK8HhsyLcMcIjWpaKY1VlGCgwawE8vtfsbJza7SJO5MdtSvbJ53GKqASS
	GfdTglfmALTfITALLEnKbynaV6F91q0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741970;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KLDEcWrOkxSL7iBvemSb6hi6O+3DOdkfm2T13R8SFlQ=;
	b=63WbkLQxLpdntsF+mx954blkzsLua1WolhP/r9S59LGgd3soXiR1qz7RpZ9L5nc9vvlpPu
	oSiQheIXwBEocmbdNE41sOMwm09lsBCoIB1m29yUv8g9BG+kDNNaXB0qoqaZY4Yc2CSHAg
	mQ13fpLUIoOOrGf0OOdQoLO/LzXCw7g=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PCGbvrws;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A8F526264C;
	Tue,  8 Dec 2026 14:59:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F9221F0092B;
	Tue,  8 Dec 2026 14:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741969;
	bh=KLDEcWrOkxSL7iBvemSb6hi6O+3DOdkfm2T13R8SFlQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PCGbvrwsimyXxz8IgsM8bkchQnauYequgkq6WQQ5CxOrNYeAairrpJ0jYcu+LvP51
	 imOrtikByL/Rl3fzmGTlJ8yjrcGPsAx+nOq3i2cpS8IhiLx1/ArwUZS3uX+RiwdOdp
	 4jea2VrziahuqLfDdmvXafWlbs8bFay5aJ63qiNa+ndODYZbgAZQW9yVU/RsS3O3Tq
	 uNbNqeGke0FgSvAiFftjJPz3h8FWMkbzCTslXYmZ8qCasyew+nuAtGxTLYUzahxuaW
	 Oy4w9v1AxmiI9AIrt2NPOnBgZ8PL8qB+DW94JPF6StnTqWq/RETTxXgndghwDPpjqK
	 Zi+jZLWmSLoBQ==
Message-ID: <c9840d0e-0b21-4dfe-b220-988d68ec938b@kernel.org>
Date: Tue, 8 Dec 2026 15:59:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hugetlbfs: unmap private CoW copies that race with
 truncation
To: Jin Huang <studyjinhuang@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, David Carlier <devnexen@gmail.com>,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261208144146.611017-1-studyjinhuang@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261208144146.611017-1-studyjinhuang@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xkfysbwhs6t718ha8oj1oac9tntsoauu
X-Rspam-User:
X-Rspamd-Queue-Id: 217DD14000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741969-604627
X-HE-Meta: U2FsdGVkX19XCeeZnQIrjqm1BctZ31rub2jLTBdP9wx267AFgPDWO4+ueo1dYjB0DknUXs1XEtB7vAjwnvZrhE8jdNyhhQ0sRkuRJJ5eUT8lD+5yrBsezmrlLpwXroSrv0wJ9gXyHFJjsL5VBpm3w1W0Od7kndl98ijZvULEoiUxMwdFVxDxbYULDkShLSnstG04Ez1OZ6T3DiaSOsHyyxeeSCQwT+Ds6wyFCO0sjjYwQHhSiw++hmnDt68lsOKj532u9O9sbDw87oJgp6AAvTHrpqbyVu8sx+6ri/RvkbYU13pnkIBq1QpfJR4ucAiezCufcci/EzgvuZUQqtg3+uFzDSISZeXkeB3AOljxzvawoeA9AGZSpqB1kQPHqNvnKHSZC80gJwoRqMtsWi5M3zKKnw/mvfclTYojxppx9KrUFRgk0uEPyWlDH2JR193xvp3DFU+eFVwDeMK/F0Nt6A2U4Osw9Rr1ZUVYPow/zYn1zp8bYDV3Napve5pACsJ2/rXGoKobn71IlHDQU9FY33tAElZjpwHfvZG8PGM13BQJqzPvz4HQJCJsDLCxSqpemXFs8MS90yHNgwLNS1UmbfEPeYsKKs5gK+rdjwUf1fI6Wkan8ow50wcVPZc0Psuog4fMn1WfTJ67PqC5HTglAFxcaRCVKrIEWj0mn4kD3AwZ/8W1E3fZ+DwAWS1Ag913vHEd3+kxNE3/sRy5vhUxQXO17bMsX8RxL/0lKMfENxlNrCJFYPXWZ6Fv9kHCgbxCN070vj+DKXYmryyAzbgJA+PVJoSYPCzsfo6kdqh1UePoB0kDR70Knpa7xNvZDtWvvZhWrqOiAMLTzOsUPTdkBV2WMIuOikfb9MluempK2XjnaDT87dNjvtTzRJ57nV6YqRsXFj72i6rke/HMNhgyCkTsMobpO25xCOtnAz3BJaULI20JkfRiwCfLPjbuHfQsuT8Bs2MrD5+ylRGb+g7
 R3eaXeGy
 gnnQsiy5eSSelfe019kAcRR0WWqWt47n6RdB2NupjcweuWAW8r7sJpHrHpSUuGz1nFwZwmu29wfR6/2wTWtja4MSq+E9/SVfURF5lWDw1RNDWO6HGf8TuLqbNU4eDpvddcFI4WI+NTlnuR6Fm5s2j8r55GjU4y4JqK8lkMddIrEPB5wJHGKrXwh75PfRlw2xGBwUvcV5Cg01dAda9JV5ztOZumMHonNZ0pcHkpguBNDhyLRPnOq8GDchN3MqDfJbauaa/rKzfv2YOK91WUMTbKVNMOqkkdipy0pyU/E1QgpXD/wgfYzM8BJvfLhrZ2NU0ZguqdDledO3D9rnvlM11QHUkRbloZiCmt3sVXiw7legEnh68Ukp90F1qMJSpVMRzMBUhZgc4mIifMc3fy2/5Xfh5822TRTwXnOCpsMjpXZuDJgZP3NGmSd+TcPqPIt75TN8DVKORVN1uFlvGLemN+mcMvBmtaP9rXsR8gaZBnZFn03F3+RNBYzbJzprd2ZxtysSIiDxDNqjGAzWLA70uwQrkEcdX3g1cAUHbWo5r0eicluOJmFGHxG/H5pX5X04myIC+AaExyuLizZGolf0AhmdiZQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 15:41, Jin Huang wrote:
> When a fault in a MAP_PRIVATE hugetlb mapping finds a folio in the page
> cache, it maps that folio, and write faults replace it with an anonymous
> copy: hugetlb_no_page() does that right away, and hugetlb_fault() does
> it for a folio that a read fault or UFFDIO_CONTINUE mapped earlier.
> 
> Truncation updates i_size, unmaps the truncated range from all VMAs, and
> then removes the page cache folios under the fault mutex, unmapping them
> again if they got mapped in the meantime. If a fault maps and CoWs a
> page cache folio after truncation unmapped the range, but before
> truncation removed the folio, nothing unmaps the anonymous copy:
> truncation only unmaps the page cache folio.
> 
> Consequently, the copy stays mapped beyond EOF after ftruncate()
> returned: accessing it does not raise SIGBUS, and the process keeps the
> folio until it unmaps it.
> 
> Before commit fa27759af4a6 ("hugetlb: clean up code checking for
> fault/truncation races"), hugetlb_no_page() and UFFDIO_CONTINUE
> rechecked EOF under the PTL, so a page cache folio could not get mapped,
> and consequently not get CoWed, after truncation unmapped the range.
> 
> Fix it like truncate_pagecache() does: unmap the range again after
> removing the page cache folios. Mapping and CoWing a page cache folio
> happens under the fault mutex, which remove_inode_hugepages() holds
> while unmapping the folio and removing it from the page cache. So once
> remove_inode_hugepages() returned, any such copy is already mapped and
> no new ones can be created, so unmapping the range again unmaps them.
> hugetlb_vmdelete_list() does not skip private VMAs, as it does not have
> to take their VMA lock.
> 
> Faults are not affected; only truncation walks the mappings twice.
> 
> Fixes: fa27759af4a6 ("hugetlb: clean up code checking for fault/truncation races")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-389d5e1c-e977-41c0-81d7-9e67d87447ed
> Cc: stable@vger.kernel.org
> Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
> ---
I'm reworking the relevant fixes right now and will resent them. So this should
be left out for now.

-- 
Cheers,

David

