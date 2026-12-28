Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB268606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 03:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Gh2+zNvv
Received: by kanga.kvack.org (Postfix)
	id DC8216B00EF; Sun, 27 Dec 2026 22:26:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D76D16B05B0; Sun, 27 Dec 2026 22:26:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C8CD26B05B2; Sun, 27 Dec 2026 22:26:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9D08C6B00EF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 22:26:04 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4132E401E3
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 03:26:03 +0000 (UTC)
X-FDA: 85591953006.09.FB15842
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 65C2F4000A
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 03:26:01 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Gh2+zNvv;
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798428361;
	b=qffmGlUliJ/PGqzSeQxZjhmnLnRhzRzaBZ3fRHWyHoI3y/XCrx7MEYEdqV60o6d00WM+kP
	LOoMRVjG+SXtlvpmim5vik09f7Htf80Hg20mDwlrK57vmydn71srEfgdTV/tZtDWRVpI3F
	l8CqWt8P54pRszcd0EpZexPA3KftfSg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798428361;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3F/S95C4JkxKi5e+eqACOH8eil4uR6ILFVfJ9w395rY=;
	b=1TnsScCKAR08FN0V022GouUfORoQ8qnZR/oThfLvroEzKWH3hTuYBkePTf7fokKNm+92Nm
	gt0h7n6St+T9kZXobI5I+0e5hKpiLSdSw8p8JBn2iT3vtIAvAI4e2eCYxL5Q//Gg6yMPwO
	s6eHnHDmbf7rV9+5abtWRBPn+5HOPfU=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Gh2+zNvv;
	dmarc=none;
	spf=pass (imf12.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C415D43BF7;
	Mon, 28 Dec 2026 03:25:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27DB61F000DA;
	Mon, 28 Dec 2026 03:25:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798428359;
	bh=3F/S95C4JkxKi5e+eqACOH8eil4uR6ILFVfJ9w395rY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Gh2+zNvveCIf34YKy5zerqKGJASIbPai9R+5fhurA4/XABLtkM4Im1rPchvk2hk9u
	 CtvBLpGbbNDPCpNabx426vG8baIoLPPchVX5IcR0F6IIQAPKlsMDCLyNgACFJMaRbV
	 y/QsyzgGaeYYcW98OJrJwQGm0/AK+fUPapv9xiPA=
Date: Sun, 27 Dec 2026 19:25:58 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Xiang Liu" <liuxiang.277@bytedance.com>
Cc: "Ridong Chen" <ridong.chen@linux.dev>, "Johannes Weiner"
 <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Barry Song"
 <baohua@kernel.org>, "Baolin Wang" <baolin.wang@linux.alibaba.com>,
 "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>,
 "David Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>,
 "Kairui Song" <kasong@tencent.com>, "Axel Rasmussen"
 <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei Xu"
 <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>,
 <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Message-Id: <20261227192558.949354bdecb16afe88423eed@linux-foundation.org>
In-Reply-To: <20261227101357.990838-1-liuxiang.277@bytedance.com>
References: <20261227101357.990838-1-liuxiang.277@bytedance.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: cic1jpkufh3na8wnkc6ry4eduy54s6o6
X-Rspamd-Queue-Id: 65C2F4000A
X-HE-Tag: 1798428361-4751
X-HE-Meta: U2FsdGVkX18kGVwHh1+yauhXvSP4yFoj/RwhgOLj0y3dKjBzFo36XQ9blKjVCsS5yF74xrDgqlUlXxJRnbhtOKBiMOemtyfW93iSOQ+tjNs/hhmLAsuBA2b/gp8mr5E9EoMdCnRLo+TVcAH45mt0h4Q3dYy60g5+FKkrml/KCU+J8w1lRHljjLMnbW+jy79f1UZBOSUT677gejJmoZI0oxSSNqjdT5v0S8n7UveND0cJwxvrFANmvAKwahF16pSSoYIv2Sr6bzNVLwO2+YM6qb4+lBLZQb3te5teWoAQyxulMcGVuldt2LCdPXqarU9iSeqaNetisy0cvufiyWt3Jid/cqVrpLkUhY9libJAk3/qTXGvtQZ+KURIZNV9xhFTOAqOF1Jaqmh6L8Q1oVMQdBueFx4g4EebAMnrpxh7W2HHk2kJBpYT03TYqyMUer3ovAYrs9+lXbOFbl0qJZVKsRZDAUmjVWTfxB9S4PB7r13yfmdC2Y0WH6gvpUb91AWFggOeiq0qm/Vuvj8Jly8vcuQ+bGbydwajFhvVt1ym8ljLPSWD+RvEkJzcbj433i51iIz1Uxf+Fev0SJSxB4G0hxhUsbvHXTrOASaX1ndlM7qN+FYMHRCHRFMlXUIpX7jlqrClWCvTE/F//2MUKy507WF5Bv1qf/KNFUjwFqxav94Tv99mG3RtfgyWpzClKueIFMftAZyzfQr89xG1Ww2xTmzBImJj2TmZ3j9BbjUcaMJYqv2hUS82Y2u4a5C5u0vwn4s8vsj2s1lg0r8n7mKZKnSpYpkTVdLC7rZ/QayeUYzXj00rX9aN58tuQHMAezgQbKQX6Jx4GnMuX21FrcNXlao0Yy/5COGnrm4BF9pEJPW/E77wI5wTTDyLvdJw10WHD+Q43NaGd5qauLNs+tOTZ35F/Byld3KuCQEl+8/5lfjb/+ch79iQ/YZgpAIYCi3H54BfAYyG4z1zKBaoZE7
 cETAo0Ly
 xkG2pyLBU/FYUy0iVf66KhkvpWaWEDRxhAtlP2yPmkPsKaqhoYn08yS3GmPqjhYwBn/QQC1Anu9/tSladhMHjPeWzrNSl5Pwyo4ghSiv8i5gGq78LnnCX7jruN/mgLeBSDZiR6xkEF8Ap1cgv/gCOFqmgqzLWphA+AKD9NL2Bw+Z0DOYfoY1deyjWIlBynnCVqKDuCWDhn15zrHuZGmSc1VLzaPIXIj4syev2/HnSbejm59AI4s1toQV5C+eYqTejWN8IxrksTlw/K0F4p6tAoXx99w18+9reNcTDfcegHJAokkhGZxI+l9Y30BdI93ex1Jzw6KbrD7IS4KZuX9zu36UEA71vFDrIZx0EMWoC5Ie7jo388qTJbWcVAatUuXLX7mDGeLFTYPKRL0+ece1fEq8tWtnoXrUQK2xm/3Nt9qhrA1kEvniR3EYg2b24NHX+iX4Vdxamy8HBuBk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 27 Dec 2026 18:13:57 +0800 "Xiang Liu" <liuxiang.277@bytedance.com> wrote:

> Commit 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU
> tail") restores tail placement for folios that may have missed
> folio_rotate_reclaimable() while isolated: when do_rotate is set,
> move_folios_to_lru() adds a folio to the LRU tail if it is inactive,
> unmapped, clean, not under writeback, unreferenced, and has no
> unexpected extra references.
> 
> However, move_folios_to_lru() does not check folio_test_locked(folio),
> unlike folio_rotate_reclaimable() which explicitly skips locked folios.
> This was noticed while testing that commit under asynchronous I/O
> workloads (concurrent async swap and file reads), where
> move_folios_to_lru() placed orders of magnitude more folios at the LRU
> tail than had actually missed folio_rotate_reclaimable().
> 
> Specifically, both file readahead (readahead_folio()) and swap-in
> readahead (swap_cluster_readahead() and swap_vma_readahead()) drop
> their temporary folio reference after queuing asynchronous read I/O
> while keeping the folio locked until I/O completes.  Such an in-flight
> folio is inactive, unmapped, clean, not under writeback, unreferenced,
> and satisfies folio_ref_count(folio) == folio_expected_ref_count(folio).
> 
> When shrink_folio_list() encounters such a folio, folio_trylock() fails
> and leaves it on the put-back list.  move_folios_to_lru() then puts the
> still-locked folio back at the tail of the inactive LRU list instead of
> the head, so subsequent reclaim scans immediately re-isolate the same
> locked folio and repeatedly fail folio_trylock() until the read I/O
> completes.  Just like a folio with an unexpected reference, a locked
> folio cannot be reclaimed yet anyway.
> 
> Skip tail rotation when folio_test_locked(folio) is true in
> move_folios_to_lru(), matching folio_rotate_reclaimable().

Thanks.  I discussed this with LLM for a while:

: The potential downside here is that a cold folio which is locked for
: only a few more microseconds gets another trip through the inactive
: list.  So we risk reintroducing some of the cold/hot inversion which
: "mm: vmscan: put rotation-missed folios at the LRU tail" addressed.
: 
: In particular, speculative file and swap readahead which is never
: actually used could displace useful memory.  And the new test covers
: folios which are locked for reasons other than read I/O.
: 
: It would be interesting to test a frequently accessed file working
: set competing with a streaming reader of a much larger file, both
: within the same constrained memcg.  How are the working set's
: throughput and refault rate affected?  Also reclaim CPU consumption
: and the streaming reader's throughput.
: 
: The reduction in pgrotate_file is encouraging, but what are the
: effects on overall application performance?

The promotion of currently-under-IO pages is most concerning.  I expect
that the kernel will often perform readahead on pages which never
actually get used.  Oh well, shucks, we tried.  But giving these pages
another trip through the LRU makes the cost of incorrect readahead
higher.



