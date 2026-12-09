Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 771A6606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKRloF3R
Received: by kanga.kvack.org (Postfix)
	id 401926B05BA; Wed,  9 Dec 2026 04:15:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B0126B05BB; Wed,  9 Dec 2026 04:15:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A0826B05BC; Wed,  9 Dec 2026 04:15:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B462D6B05BA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:15:19 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3478A140359
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:15:19 +0000 (UTC)
X-FDA: 85523885958.27.0796E11
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 5D6E420003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:15:17 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hKRloF3R;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796807717;
	b=nlUkhIqx09Mgv+eub0FVmV6b+0GCXElam5P+8RAxO0wgDbH269MMCBoBx8CBfc8Lr00rWo
	otxYXSVaZENIaVuWLEPUXAO33CBqP59HO6otkoLQxn04cxSpsb5cQ+ZHbw74HrRi02VVu1
	DVIglafYQcTdCW5RMA7nPTBmck4Zsro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796807717;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BXjDzvPBEmFIvuRdUq+6tsBnUBEopTG1Cu7Lktv/Tw8=;
	b=MiferlD2IyNk9G6bwPtJxEHMqJ9qg89MyqBSLWwsUGe3wshhAVUT5kFQiZb3oa7OCceQIX
	tgYKZYCVvWk+koVXcXtteXGEj2d3wwct2c/Sfrqy6lTzyeaBMZmFKMrVwRvk4ZtjSlB1ja
	ACgp0IjhWa2Wm4Mn5H7wbFunkFLSNjY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hKRloF3R;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 97AEA43687;
	Wed,  9 Dec 2026 09:15:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 899641F0092B;
	Wed,  9 Dec 2026 09:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807716;
	bh=BXjDzvPBEmFIvuRdUq+6tsBnUBEopTG1Cu7Lktv/Tw8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hKRloF3R2HFgjee5L3bA7Evx0b51oou1hv8Vz0WDvcUGcDLlwlqwbZkE+tYTULYRA
	 tEwpWWwg74NvcvKdCsLjlqz+RZi/Qk3h15lHy9jAVfKq1GX585iNGuh7c1vcXjN6rC
	 jf7mXhK2bL0xdYCzwlZq1Sar46ICWGLveECeb0MRoDz2llicyhDULC9bMrxvWJ3TNN
	 IrBCYQYx25nkrR2QSH7A5k1roF/XzjnY5KVZfODh7tCVYEloPAxgd5u9NuIZB3Wbtr
	 mDSIcHQ8e6Pp0Reim3Ugdt6udn6YnEba+W27TWtclXRyxYRsAsxHaeHAzX8clrtCfk
	 WpyRB+acoRCVw==
Message-ID: <5463906d-07ac-45c7-9732-52009ed88e41@kernel.org>
Date: Wed, 9 Dec 2026 10:15:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] selftests/mm: check mprotect return values in soft-dirty
 test
To: Warren Xiong <warren.xiong@ugreen.com>, akpm@linux-foundation.org
Cc: liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 shuah@kernel.org, linux-mm@kvack.org, linux-kselftest@vger.kernel.org
References: <28A603EA0DDD56D6+20261208061340.3146-1-warren.xiong@ugreen.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <28A603EA0DDD56D6+20261208061340.3146-1-warren.xiong@ugreen.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: wbhhg35iysx3nznawxt7iodjjqwd49qh
X-Rspam-User:
X-Rspamd-Queue-Id: 5D6E420003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796807717-145950
X-HE-Meta: U2FsdGVkX181GIWPMp+OUzavK/XqUIGr91lLnUvrhluzLB8gX2bF51Qk6aWbPoCzGHUsSHzuDuhiaUnOfnz7XqNkfOOsu9ZXQIEgHRqQBFnAqqmn5Nil2NwIeVvN0tD1L35/4HsE6Jwyf4NIEXfW4zTBhCrXVH7+K+AHgnK1++xj9ATYGMfkjeC4yn3Z04lEZjfYM3jvYapqd4/jtCs06O/vX7Wy4v9yygbqAK0Jt6CGc3seB7SezTus3lmi4zG1D0xL2pVsGsTrEbqv291UzSs/OaWYnrLEUwKW445GoSgCyUSZdutPsnuMZj5Y6om9w1j6JhoeEWvqaekZQg4GpfdjitMf71shaI1tF8Kk/BkdcBpzlYZvQA2pwXfe5j6Oy4qjTmlZXwRjSzCInOCLVhggPcGi9p9EbB7yMHnWIT49yTTwcpC1XbhRinl6oYU6uje1aH3s7PY43G/HEHn5dELexOLmAPp1tsS5FtOfcGG/dzPONfIYzl6MRQh6m7YJZ2uUeJGxNrZFuzKoOm+G84KdECVMuaKfg7Rc90v6tpHuWCBdcS2k1kOCAZWR8ki1Gua7s861xuK7iKJWXDEaweKeWjAPlAFJTsPHBEIqZJqaQ8Rg0cM8oNI1ogBt0vjDd6dYHIto/i9I+jCK7d+45mDVF0bRf47zBzV7YWvIiNOqQ6YFGa23IJh/U5CEzlFQ4GTfZ3ldDw5NhzgLD8+qSjQ3vR3M4QgzpmOiUQxzAm3xLBBHZHc7oYSoTIgJX8QHoK9WWBpRCfm7w4l+PbGrVaidwToonzHadLhooRiz7FEjBcSOHmFF7XOzzjVYu4p0tSmyi1ecbmdOdJdUpMoIFe+2WWyGaP2eLTV8HLk2dWoL5WcE1+XbRYyRQo+1v5znxHtWUZqIgTzSd9LUWTzW6GNfmBEheDjVKJtR8fZMELf0sQenoq+CW7pC/WR8/DMv9wK18pLZ5MiujayOHiQ
 0ltCo3BH
 e97YpbhQZ+rv1T2ihw2xlKGedyB7tW1QqokeQDqDUnAQdgUsbskZk8maJefNFpgJC4gYcD+zuPmKd3Ch96CF6j8LqSl0iRh9laKlrxOyiMGhv3SkXLKGQ2wZVaXyBtylcsQFUh4b4EbWVhQeBRtWErPxYHayD8mDEoy9Cc+9UIMhHTq4JlyWWFHAkcmOja2/Bq1IVH+DaJZ9YWEE2C1wxGdbG6BwtsRSdDuS62nMS9KoBlznIESUMoqPO9JLJoJsyfQriOSWetmSzwFqtNuuIsKyccqy6FhLr+8rSKK/TwFV52arU+yMh7D1CBHBluDRTWS6qlhno0wCzfF3AC7mN9Wr/7vAg8sYF0VOS9ix1Tj0SmRqQITaMPBuGQyLkcEmofosFynAI8Tx97THeoCHehPNe+KbuVQz8kUTjNl5mckUZ8rYSjxWtDeIh2rP35jxDWmcqxqwy/vTjiTyfVg4eqDBxaKs4QvWbB76Ip0Xw4pTfj4o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 07:13, Warren Xiong wrote:
> test_mprotect() does not check the return values of mprotect()
> when changing a mapping to read-only and back to read-write.
> 
> If the first mprotect() fails, the mapping remains writable
> and the subsequent soft-dirty checks can still pass without
> exercising the intended protection change.
> 
> Check both return values and abort the test if either call fails,
> matching the existing error handling in test_merge().

Why should this ever fail in any reasonable setup?

Not a good use of reviewer's time.

-- 
Cheers,

David

