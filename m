Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDD9E606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSr77sST
Received: by kanga.kvack.org (Postfix)
	id D6A9D6B00EF; Mon, 14 Dec 2026 11:27:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D1B676B05B1; Mon, 14 Dec 2026 11:27:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE1F66B05B2; Mon, 14 Dec 2026 11:27:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9885A6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:27:54 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 22393803BE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:27:54 +0000 (UTC)
X-FDA: 85543120068.25.C856171
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 43139C0002
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:27:52 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YSr77sST;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797265672;
	b=TqEnlbtQbgfcBPZR5batN9A+c0ymdNbo0ps4PBUwc5RNTgnyyDnOD0OSGP0ugWL3tYGwL5
	wQVou0RT51f1yAUhQ6P+NLqcy9Z2IF0Zc5+kJbw6U8gpZdOa1IuWgdAVo6fURc/4ccjr6e
	deBAYWWDhKAFSTsLfB/k5Rf0RRvRTgY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797265672;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BAZ00hkyXxy/dweG0xz49lG1mhu9rjnZTS1j1jd2TmA=;
	b=WE4mLK4YRaeFnTE3OElWC09I1eZm1C3SZgM/kt2mhPypNx0cvgAbhwRREVyLsq+n46P42x
	inOqly3yKL+CEbQeKgZd7V8Zwf11esSfmxaH1e/K/dXKlfEqrZc4zE3bp/Ed5J4pfdI1NL
	RGBJj3Ky6QWVnqD3btRVkN3fyLGPKKk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YSr77sST;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 655BD41F95;
	Mon, 14 Dec 2026 16:27:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 521181F00936;
	Mon, 14 Dec 2026 16:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797265671;
	bh=BAZ00hkyXxy/dweG0xz49lG1mhu9rjnZTS1j1jd2TmA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YSr77sSTZNPt6dT93TLML010LyBfdcTFHDQxEa9R6UKov1YDpQ1FqMS96h0vykZYF
	 YYbMMWRWHNSsW3eP9Oi9D/b9WNG/IBlvU3vM6e/Jw+HZ/LYyhEeIOKIzs1+YKGFhhp
	 RJId9g6h/wxz98DcZ6vbpLnr0W9V4K0X64IiWmp5XBKtBzGgHFaS4zuaosthNQRLbh
	 SfYThwOp7fWVVkIPnb4PihWINe2tWobuIorbiLuPv/E9vw7DW2VgCKLkJm7s+u6s1F
	 v5R0JuhDgQmOeopFeYj2RDsK6L4If/vCKy0EdFMlnAMm/X7FgQQR/lMAzmkcpA4fgX
	 YPLs3Mqqp4w+w==
Message-ID: <6745666e-0015-4e97-a3f1-b68b60278450@kernel.org>
Date: Mon, 14 Dec 2026 17:27:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/gup: don't return -EAGAIN to a killed task
To: Matthew Wilcox <willy@infradead.org>, Chris Mason <mason@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 John Hubbard <jhubbard@nvidia.com>, Jason Gunthorpe <jgg@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Mike Rapoport <rppt@kernel.org>,
 Christoph Hellwig <hch@lst.de>, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
References: <20261214091555.2661-1-mason@kernel.org>
 <ayAUTgW7CfRllsxI@casper.infradead.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <ayAUTgW7CfRllsxI@casper.infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ox5ay6d58fmqf49z7fazh9c45w5eygbx
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 43139C0002
X-Rspamd-Server: rspam07
X-HE-Tag: 1797265672-558984
X-HE-Meta: U2FsdGVkX18CVC/E0CxetzI1gdyGtGWD+l1AnrkKC1ID+BvAw9ob+nu7LU398G/Ja6APnIhd0nTESAyVS7b3/tt/YLhpBfKSyTLibEF49iSnVwje/wDlDrSdnh7pLTOb5DF5svo0oi9SmG1CMyuxDCrPeQZI7sp8S1bCRNcza+sQmNk8QOCaEa/erN9s6NR0zeEijgv8bHW5+92fNQ2E8cqPwWG/rf9jtO+jsUfVC6QaoyNcXR5MUjZAmoQGbximyS+b6v4Fd3g7mpjP79bgQgB4ZEnvEifsEdd6m2088Q9vX3BuCtVDtmLlFPIhZ/k75liAxiSbW62BAkyIkJgNHjdPD82R9dfBCUtSGgZyzcjvvg0tJW1B6AeBgN9yLcC/gP2D9l+ZCnU8kwfaufnKO/R5KJQgv5NR2yRoBQYNPMPrX4/j9tA8sWkJPUR71nj93+9B/Q3LhO83GEbjyx6Jw4qOhye3wjHTL2yDT3wyJEhQofre2R4q7CSH4cr5NZ4aQNeOBOTb3vguNzlt8CeSqls3VpDBRfsBdJTfwm/L3UnV7GC1TotWWOTxGOFSmRP0loZQY9HMrR18a31/Toj1V4ysUyinNW8d9BNE4WpEjof+7Jpb9GbOAn8+kd8H3v1alhj6qQQrrZpVeI5CPWM+Wm5OFC0tlTVZOKp5DIHsIdFaU5ZV1uq+dISaVN3XcSqTW0FaZnK0kz68B8zqomslV3GXmud5OVfrmrhyJ/s7j6dHQwuDxnnpJadLmg/OIfhLa8OWJ4wMgQdcVMqLGPIqjVSk2PDcPXn9mDTJsuj+I5uEnz1xlVDJxy+0HQo1zeS9oTD2YugbRgatF7x7n7Ec2lGSENqzpPwPxZRtpLlqEre/0qiB39VXG0vpTSZyxhU7CAOPkofaJD7izzzWTUf2Ywf3B34xfIZI5a0nJBYX22PeV0iq2oARPP1huwOjsf3KGmP1hSk4rEWDxe+4NBu
 DIV126ZP
 FQwsoSdtPQNnQq6yJKpzZh9So4K5j2KGdPoS9+qNkL+gFwDm4+HCVnzdFJt0v/0vtgUyBhGK7pV9ZlMknA0bRFKB5Py8dFwtDfRY4/gC05k9NyD+bD555cf07axAenmIiEMXgI1n/y0YoNW+t538/s+lBfoeYerUR3bUQt3YkoJ/FCi9YpPcfAH5K6LPHXDuxv8TOmcETD4dXIEBFBKuxDRRKFBGhdMWdyxvhV0HLQd6oGiOv0GITGp91K/RaL1xzARIIytZwtUkdQiSF+rxISndz9fg1ELZV1COBBWo6aaJ2mFVARO27JCiHDWA+ba+UQAxoOIuQf9YFbn3vGvWLSHNsNn79a2Upp/XxK4DjVWSPi0ISVKHmD0k2AlLaX+t/zhHJsNmSjpmmoBw94W4eGDEKPiME1grA1qJDQEw6ObDq+dWm2tkoNzmPsGyKILLlh5lAXiFkFp8yhGzESATceC8u68fl/Pu0FpC0U9CITFPw1F3bbsyQ33NGsRrFhrd6zqDG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 17:07, Matthew Wilcox wrote:
> On Mon, Dec 14, 2026 at 09:27:12AM -0500, Chris Mason wrote:
>> @@ -1679,7 +1679,7 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
>>  	 */
>>  	if (!*locked) {
>>  		if (mmap_read_lock_killable(mm))
>> -			return -EAGAIN;
>> +			return -EINTR;
>>  		must_unlock = true;
>>  		*locked = 1;
>>  	}
> 
> This is a perfectly good fix, but it was written this way because we
> return a different errno from EINTR.  It would (I think) be more
> idiomatic to do:
> 
>  	if (!*locked) {
> -		if (mmap_read_lock_killable(mm))
> -			return -EAGAIN;
> +		ret = mmap_read_lock_killable(mm);
> +		if (ret)
> +			return ret;
> 		must_unlock = true;

Ack.

-- 
Cheers,

David

