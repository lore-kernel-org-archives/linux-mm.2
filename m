Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E45FB606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 09:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EDmzmfW4
Received: by kanga.kvack.org (Postfix)
	id 083BF6B05B9; Tue,  8 Dec 2026 04:14:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 05B686B05BA; Tue,  8 Dec 2026 04:14:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB4D86B05BB; Tue,  8 Dec 2026 04:14:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D27C46B05B9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:14:06 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 65C80A89EA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:14:06 +0000 (UTC)
X-FDA: 85520254092.05.CC15B63
Received: from mta1.migadu.com (out-63.mta1.migadu.com [95.215.58.63])
	by imf07.hostedemail.com (Postfix) with ESMTP id 4DAF740007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:14:04 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=EDmzmfW4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.63 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796721244;
	b=DWNjm1nlpRhVJv/xXEG5K+AXvavzm63KFK3vryVFAdXV98HnL/PMtR11+yqu1OvoKKRiyp
	2TMDYhA6lTgbZIh2Zy8mKqH3SI7hqsxBq9yKFLRIqgIgevrd/IsvQFmhRkxyAyZwe/STFL
	m8JhahY7ssYo9LTL3YyCzWmA4F8C+XE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796721244;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DWyZbvJbxONVKHiNDic6UX7iPtQF8q5UjgmSkLTniXI=;
	b=VmvdR4wXwqwmY9gt7KQLno4HCGRhS4XXrv2i5d62qjN7IGXBcPqugc5IwdB9G+oiJb1cBz
	GcN6+mpOCmqYj8Li/JRoroc3cyme3Kri27rC8tIBS2FXvx4/ym2LdHpPEv5ODu1VHxprwb
	t3xnot0qY4LCHs0y/p5jOLtFge7uyso=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=EDmzmfW4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.63 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=2BjKCzmBHilJg4O8hhXAZXM2hrUYR68d5oXpM25iS5o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796721242; v=1; x=1797326042;
 b=EDmzmfW4rVsPVSZuK1kmNmJISF3xYxNLJLH1ipqLnDQ9OUbzpuF6TpdmVLpBiKgmNM0f3SeI
 qxMH4KIbdMcUfiCskLYvGHC85V6QjKssmhgDIziYtirqyC6TINZTrstnzxLANDrKm3i1an5isu9
 QuteRJq8Vz2KXAS/yLmgf+hQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0ebe4d5b115ae74d;
	Tue, 08 Dec 2026 09:14:02 +0000
X-Mizu-Trace-ID: 0ebe4d5b115ae74d
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] hugetlbfs: report MF_DELAYED from
 hugetlbfs_error_remove_folio()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208-for-truncate_error-v1-1-c9325c3cd376@kylinos.cn>
Date: Tue, 8 Dec 2026 17:13:44 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 James Houghton <jthoughton@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Yang Shi <shy828301@gmail.com>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Kravetz <mike.kravetz@oracle.com>,
 linux-mm@kvack.org,
 Hongfu Li <lihongfu@kylinos.cn>
Content-Transfer-Encoding: 7bit
Message-Id: <6E81A05A-8C3A-4153-8D7F-C3F6D6AF24E9@linux.dev>
References: <20261208-for-truncate_error-v1-1-c9325c3cd376@kylinos.cn>
To: Hongfu Li <hongfu.li@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: w1u6mnddqf71ocbtewfipp7gkyxdnfem
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4DAF740007
X-HE-Tag: 1796721244-626371
X-HE-Meta: U2FsdGVkX19HG+EYXtgIdQBh8MCSBi66IjaDJ70a84XuWhMIuY+o2oyFba0DziB2DfEqnGFZRDMuA4l28b74Q9jxxDiMtrwjRU0JfMexHmX+Nm/RQqBQQ1yRHEvIuTWasWU/d6CX9zm61gCzh4IK/hQfWn/TuCqbY42TisAVBAcl4lVBfXk/vucc7MuM0MUvvGk+1ysgZ2mi6RS/doS74rskmt1PX/P0TlXtz/RoXeb3GpZ2RWEw4BsuPRUd0s4NOPLQXoMV0I1UYy2xcenLdzneAbD9Bk85HA975BMAuo/gpM2tHSy2jYoO6N9O85y6UJ67VWMp8yVOF5q8pbJ2xgPyC5CzS83bRypxcqMt1VwNip/QsnedbfEvMz8LoileFpZFf5mEWU1XNlSxTnFD0hUS/q1pNswiqHazfxQ5IbdTbFEC400jFv52vo9OLDCSg78Zc8jPzHDhN2jkeywkNmm9ALWNyAYovfanzBNnq//gWqznJTlKDrjx8f05hVGGyHC/UKlT6wzXnxj7iCM7AvM5tsml01HgmxPkgb++cO8jnJTobF6NKRoXdF0+ESg6wN6aaURxT9h4kxNWl7zO17alTq2xEsEDsp7WHjz1wJVM/AJ9vnkqhhQpOKl15ip0jEKJdaPMbAZ4ZiBfUh+rEoGcKWlsyx/FUKSVFuu0wC6puJ0wbz+u5KdxxGSK7W2bOBHlSVZF4ah/0SAkAIvniHZo8xU/tSLUtlS1M4Ov2H5HviZmdvQCdGSxhlHiHPODXOi+518lZ+ZUOaNCIWblFfwacTuczjCWV0mIB0zQUygE+/eETlThnobNCiA7aPGYJMz3+5IzCshfiRp3JcH3hMyf9nURAmsZF/N+IgfCWdHj4vDMQctbmdMFQu2UJI1LAJjAvz3uRKIVWF8LCdt4vVWO6kSp3hOI1XLJHS2cGqKrtXtNQ4r+MKm7kmLhFWz+ON7kNLKasnEocZ3nSA1
 /UosmnGH
 6CD1ghPW3QFkudWMa8CbMsCVlVjaNzD+fWerK11daiJmji5Z0UQ+XDGF8t9yJVtSWzpWUxVnty615AR+a/LLoChghy3Ta060FkP9Y+q6cLklyQp6xM4pU0MarAmpWJCKJx/O1ObMpu0buMsg9jvrmcTNsGnckjC2Go79HNgoOVPkBS/SKtJFuuP3CLuDl4zFtLU60oVRtqRNq+W2rKvlTGAX8WpgYZt6lnzAVqAeS4pARAcfG/XVvBOU4j0i/c2DcJgggXD377O2zurq7/NMLzE8Mr14a+5oUylxehuCFxG+bqRFIOfLuXigqdLc0S5yfH50VtAZwuYHXvHot+PKVMpktTkhjh8z/At7EssZhxJsUjxgWyLGd9xkb5fsdZ3WeABPY38zavU/wshSanM0Xe2yBlv16/u6k+phFWyJ8zHR5lB1X4/Jr31JrUn8dJjXprVGiEBfXfllIUzE/u84qZVS3grQ60uiCKiEKY0OMuq1evNE066AnVHNw9L21FjTELU6JmSIYIFX1yoz2unI359+NK7v2XRvP3njzFU93NUSDJ33s4u3O8bj0Jgcv1514BplxyENfvQwwpfc0fbklDKYlQA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 8, 2026, at 16:53, Hongfu Li <hongfu.li@linux.dev> wrote:
> 
> From: Hongfu Li <lihongfu@kylinos.cn>
> 
> hugetlbfs_error_remove_folio() unconditionally returns 0 while the
> truncation of a hugetlbfs folio is actually deferred: me_huge_page()
> keeps the folio in the page cache and sets extra_pins unconditionally.
> 
> Returning 0 makes truncate_error_folio() believe the folio was removed.
> It then calls filemap_release_folio(), which for hugetlb has nothing to
> release and returns success, so it reports MF_RECOVERED. The memory
> failure is therefore accounted, in the per-node statistics and the
> kernel log, as immediately and completely recovered even though the
> corrupted huge page is still around.
> 
> The "return 0" is a leftover from commit 8625147cafaa ("hugetlbfs:
> don't delete error page from pagecache"), which stopped removing the
> poisoned folio from the page cache: keeping it there is what makes a
> later read() fail with -EIO and a later fault deliver SIGBUS, rather
> than silently allocating a fresh folio and hiding the corruption.
> 
> hugetlbfs_error_remove_folio() should therefore return MF_DELAYED.
> truncate_error_folio() already has a code path handling this value:
> since commit 9d442b019b0f ("mm: memory_failure: Allow
> truncate_error_folio to return MF_DELAYED"), it checks the callback's
> return value for MF_DELAYED and passes it up unchanged instead of
> treating it as an error. me_huge_page() is written for exactly this
> situation, keeping the folio in the page cache and accounting for its
> extra pin.
> 
> shmem and guest_memfd already report MF_DELAYED from their
> error_remove_folio handlers; hugetlbfs is the remaining one that keeps
> the folio but reports success.
> 
> Fixes: 8625147cafaa ("hugetlbfs: don't delete error page from pagecache")
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>

This only causes action_result() to log inaccurate sysfs memory failure
statistics. So no need to backport.

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


