Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C926606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OL9IEI1M
Received: by kanga.kvack.org (Postfix)
	id 4BD796B05B5; Mon, 14 Dec 2026 03:07:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4946A6B05B9; Mon, 14 Dec 2026 03:07:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3AC366B05BA; Mon, 14 Dec 2026 03:07:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1F40A6B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:07:31 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 16AD6802C9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:07:30 +0000 (UTC)
X-FDA: 85541859060.15.6AB76DF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 6D37A20011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:07:28 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OL9IEI1M;
	spf=pass (imf03.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797235648;
	b=yLanNzzuO2b90ADgfT0IZOQQ0lQPlVjKWqeaRLihshy01qIBnhYwdNoVAUuQnZqxL4dBmp
	bxejakzWlTMDWNwG7SnXXnjFbZ87rLvgsNaMvkTOBGd7HtmSTqywID+NYdrMj0o+S2ZbFe
	2YXNGsoZU4SoFo9oy+DViDZvLN1B5Fs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797235648;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EDHTSUAf5aRfLo44PDAkloUs+WUvqTmzbr5n9arVfR4=;
	b=YP0QOKUjyh+BXdXUzqCfzFJlePWdEEeOIxuhcBaPngH+jpF1a8lCxxpdw9O1mecTrnnd11
	okoZIfpGHgW5hLKwTTYPVKHQ0PixdvntTEMsHNaculv7rWMReetrjR1s2SxOtdkTXvFRSl
	IVvFlFFycvm3hS4KrULvZ1NEpmw1r8Y=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OL9IEI1M;
	spf=pass (imf03.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 07F0A60118;
	Mon, 14 Dec 2026 08:07:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD9121F00936;
	Mon, 14 Dec 2026 08:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235647;
	bh=EDHTSUAf5aRfLo44PDAkloUs+WUvqTmzbr5n9arVfR4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OL9IEI1M0yipu8NC1NpvUqg72+y3myXPpqME9vcWWwFJs4TZ8PEI0BzbjTj6b1fLm
	 ZtL6NYcLAQ7SYiIyIO02+lHCCy9S/O0n+IT1gncKrZOu5Vdklwb/pRLwz772cUkHvi
	 XjzDFzH1irpLYfnavIKoLSVy7CrF9poVncxzFO8fo2FN2StmEjAsPegXj+0+e8M44/
	 nIA9p+JDyjLA3GfQMGq+zGJUfNRY/4wVlHg8+EZ24dE3ON8bT04taxjUWi4Z2fIA0Q
	 9JFxhLrG6ecDKqdnGnKRAkWs7bgv7BlSOMJ/b0q1SqOKBgSE4WYIF53USOeo/KIKj1
	 WcSF0UY2dtBcA==
Date: Mon, 14 Dec 2026 10:07:21 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, Peter Xu <peterx@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	"Pavel V. Panteleev" <panteleev_p@mcst.ru>,
	Shuah Khan <shuah@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH 3/5] userfaultfd: don't wait on a missing entry for an
 RWP fault
Message-ID: <ax-juRL4iOrPvI7A@kernel.org>
References: <0fc41fa96449475ba93e5606298fa1a9.0@linux-foundation.org>
 <0fc41fa96449475ba93e5606298fa1a9.3@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0fc41fa96449475ba93e5606298fa1a9.3@linux-foundation.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 6D37A20011
X-Rspamd-Server: rspam03
X-Stat-Signature: wz11nf87hycmxecek8bmmp6xszqstxzd
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797235648-732748
X-HE-Meta: U2FsdGVkX1/S6q8M48J751sGTYY88HOuODk19WvJr4I77x9scAglgb31EBfQJimdVwRjKh+utjCglFkWeWaRiwP6Oxq8lGzN5oGZI1Q1prtSBRmt9lukvNKnQYSFpkwfeVPsaiDohIrS68I/yW1w9B/lk1jaeH+GrhA5/VSk8OEIYuq9Dci4M7H1DPRE/V64d6xYodywEDO06/koNRpbvURXNorS866CvqdxSVS5uJdU5OZtU9AmCTjf1a/IW3TcjMmw9dQ1p6WY0zWQJGfcnGCGDwZ8rzigqNKMRMeoOITSYHm0KQELWhHhC3srEFZDEsUprDL1uHYMPLH5UkRHRCW3MWBbc5a6EBhFCj3p4GjML1JbCKq1k2pBXYseuQAPuCIaRPphHfGrOvi7MCsqxP7xImr03Smk72jKflzhVEtd9NEyS3L0d702/PFp2ZAI7ZBvuPEQOyC4ahqaW0CZ+5VvUSa6V6LRyhHQ9RPk0hejrxSA+ZA+N2UKXEoNv+P/ANeARLUa9jHSOh+WxLUqbknlnU62qNz4Xh7m/rldDlTDUQgsiVkrRLqRKJ+qZtX/Q7AM36pk01+vYU7BT/ICSg40oOL6yfedZ0GafosuezLfIVNopt4c1rpusJJcN1DPCi6tugRUCEcBTo/LmfJ69j7LiCjWCnnqbEPun39J09Coe7hv81oSNyzSWFowlXPGl7/o+llEHIHU/riPtnpmLUH3bOZGDB0XIH5y2v2CasJrJUZAVYHJmBMa7af2h4QLdV077dXXmx2JY6Zt+IWZfSeZP/kPfkZ5653rvf8kgZFhjuU1E113ilnX/Bt+o3uHVCWNw30/F5/Y9iw32F6x9JJMSiTaDoS9GyOqANdma91+ceMmSAk0rX9wrlKpaOAls2GR9J2Wr4jXia7oKq0SfOMiZMCCb3SlbGggODs7K/bgob3EK/ESUe6Uf65FEq//WX6jHlPxv17V60+qoOj
 eFF673Ze
 YtgRsWnxu4MyxbqzwzAbJDQpicEReALBrNJiRGurab9b0k5/d6z7/btvmPaKzVTI9n6R3YbZYu17s1If/ufeDM4m3Vi08uZ6/UjU3ZZLIvsB1wsh7MU0T43o5LeHlhDt7vT+Wg0Qh1p/7cmt0L7ilTCoBwAvUU4w+ioeEDxAdiHxnlZ4jtHc56qK9y73DDYOuwWHEMh0P5Iheez6ER9/srKM8gtF0ArEnIrSwAgv6ybBtmkO4i0atkVELjV6ZKGNWzpLORXu2NoGowZsAtvlda1fbkhOj0kBZkKVltf6fLfmKGU9LSIfz59qS7bvlNg4+7kCxuo0LlGNfJKB6ePXR1YjuZkPYxbYEG4uzfqyATRjD4jrq1X4S6r7+ronwMhKpXJBI9f/YAwq/A3D0oK0hhSIdnl0NK6Z17tXzC42TqlJQQc9VWZG1USqyzvmN8gYC1oStLE/ElrntMkAeh50Hvhiw8BucomV1P6jzkTu+QWh28Wue5LuR44X1/yTWJ6hIW4CFJaacyCpH2luwZqsqDnrDe11gtKeab3b9xuztzRChIF3waeS458RGXzsRdS0YPIHqpFa7RV0i0WA+pU4W0EQICQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 12:09:43PM -0800, Andrew Morton wrote:
> "userfaultfd: don't wait on a missing entry for a write-protect fault"
> fixed a hang for VM_UFFD_WP.  VM_UFFD_RWP faults have the same hang:
> 
>   CPU0 (read fault)                    CPU1 (monitor)
> 
>   handle_pte_fault()
>     userfaultfd_pte_rwp() is true
>     do_uffd_rwp()
>       pte_unmap()
>                                        madvise(MADV_DONTNEED)
>                                          zap_pte_range()
>                                            the PTE is now none
>                                        userfaultfd_rwprotect()
>                                          mrwprotect_range()
>                                            nothing to unprotect
>                                          wake_userfault()
>                                            CPU0 is not queued yet
>       handle_userfault(vmf, VM_UFFD_RWP)
>         __add_wait_queue()
>         userfaultfd_must_wait()
>           pte_none(ptent): return true
>         schedule()
> 
> RWP never leaves a marker in a none entry, so a none entry is not
> RWP-protected and there is nothing to wait for.  Treat VM_UFFD_RWP like
> VM_UFFD_WP in the pte_none(), pmd_none() and huge_pte_none() tests.
> do_huge_pmd_uffd_rwp() and hugetlb_fault() reach them the same way.
> 
> Fixes: 2d427bb01639 ("mm/userfaultfd: add RWP fault delivery and expose UFFDIO_REGISTER_MODE_RWP")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>


-- 
Sincerely yours,
Mike.

