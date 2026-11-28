Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C785606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RE81LFT4
Received: by kanga.kvack.org (Postfix)
	id 1EB656B05B6; Sat, 28 Nov 2026 18:51:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 19BF76B05B7; Sat, 28 Nov 2026 18:51:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B1F06B05B8; Sat, 28 Nov 2026 18:51:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A21D16B05B6
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:51:23 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1E0C71C40BF
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:51:23 +0000 (UTC)
X-FDA: 85486176846.25.5E5F45D
Received: from mta0.migadu.com (out-95.mta0.migadu.com [91.218.175.95])
	by imf26.hostedemail.com (Postfix) with ESMTP id 09106140004
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:51:20 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=RE81LFT4;
	spf=pass (imf26.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.95 as permitted sender) smtp.mailfrom=enze.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795909881;
	b=wKCOJHsgTTQQBH5ANi8zLOhINzTq909+SGpOPxrPUHiMAtNFAvT3c7IM2TUGvk9Oo/TK2r
	uq/N1ic18y9uWMyhWlmydwuV9aw1UpUOxpriechYhYIAxb+FUMkuKy2bHOB9Ttsv3/E6M5
	VqTmXseZM3JdR6KJW6COAllmaQo7xZQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795909881;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KUxoL1KitZy2kt7LvRsolG+oIIKXJBbI4akFc5nbsY8=;
	b=0CZr+EKNvmeu/fKWpXbF0hGJYiNS9cQJiFppJ3gP9ICPDxRdqDF9IYmAwIajrZ8+ngvNmy
	SXbgvL9L0oOeDshpXjPZfsJAPjP05bR8gcJCoTXw/IjyoZxFvrtsf12fnggFN0o2rfJd+O
	7Mrbirpb7vWmJHw/CBoiocYEDfcW8sU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=RE81LFT4;
	spf=pass (imf26.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.95 as permitted sender) smtp.mailfrom=enze.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=4n5JW6GYgmY5MuplvhkdcROglZrZUn7PDDcUwFoHeSU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795909879; v=1; x=1796514679;
 b=RE81LFT4ybS3zIYGCQu3Sz82J94ryQ4IEzegY88TWCaVzIHHlRONxXde7GJySuBftkDBuQjY
 l1Of4HQCu7OHOM65QCyre/BnNoh7h13uGD/MdB0812EQfzqQ3SAiGZH8TSij3AEjNT7ctUfK7zm
 7E6f2cfMrcbZakrIGw/txIiQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 3dd895a2671f0c4e;
	Sat, 28 Nov 2026 23:51:19 +0000
X-Mizu-Trace-ID: 3dd895a2671f0c4e
X-Migadu-Flow: FLOW_OUT
Message-ID: <a78b5383-6e6c-4324-b6d0-1a615484f927@linux.dev>
Date: Sun, 29 Nov 2026 07:51:17 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 27/27] Docs/ABI/damon: update for user_report report
 support
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-28-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-28-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 09106140004
X-Rspam-User:
X-Stat-Signature: uob73msgwbzaqehwhsbwgb8dbykgw7sx
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795909880-76009
X-HE-Meta: U2FsdGVkX19OHJN/JR3RFXkcCq4LcCrNXvO14qcLcGydnN2rTBNcXaSk9nTJency+JfiLYXY/2KMmRmFRJazEctQkyqLL1efZXjaw/1bRw6Ek62ULWyoVaf70T2awFJ1rlSKJ31sp/jONFBWBZTvU4xnvbRBn12070igbSDAHt4aNUHwxY6NThXRW/4MiuKjGZToOC0hJl0XIDRWpxrZ9iizQfWkLu7MwS0bfkVpRBK9PhlyZAvoxA8nqczmd/MgCjHm9gKsSVC9muKbVMWNUBmEpMGEe4ekwItXNgnE83YWuW6RuxKAyefnbBP8CWT+484ees/EWapJWFeTi/KIPTHVuR/Ud36mZFrhcSw0S7xQq3nSShBBcGS4Dya6Pt6mawF/Dio7Gn+OEw4bajb7QYXbG0MWk1EoIcVMxrBGO5vtHlnEGdEnyYFSEUEO6gyQ0yENKwZSytyIqeRQqZu4nV4OeZUxfb0Da/JN35a23dEGbUR4Mrs9VXTmehmoykkkl6EUwo+rmjETlrTjcyaSHExzcMZzOctMwkkOGp5fl0/MaLr4vp4B5CJMTaOfbpQsDBKm0PW0CYACAoK7ZKNcvQ1owcNWUIPBninKZbsZzqEII0m+GT9USmzldb/agnS/PJQkY1Iomc+EFSYC9T0rTbqTPqxuojlYV5yRuvbITN+wy/GpTNx5j5bYmYMeirRyT0h0psjThChzSB7Ur5xkQMJHDoDX0DcvaKDynUUrMuUNM1t2w8/i5PafN94x+Hj42jZDx1LjzbZrf8iIppcBP3NYFz7NppyS+wjs64ub9HrQGOdB2+bZP6jaOQm+q2thP/irQbyHO4jsT9CTvhIBHoj14YK3sZwVUPFWXMVlqKy71vV6So9tPbgvjqNW8JsL5GCYV6n+Ke8F3jUWl5eIy1lFBwsh81EPsMS1cjf8DsNGNmtEvE2SWH85ctpa/EcpQG82DNnccmB0JvtZwTT
 WyMzQuJZ
 zFG1OAWUbgngEIJdGLYFABxeDb3OB5vo28pl9TzqC25o9qJg1KlUu/QKMp7tW7unwKt12b+enhiGIHzMejET27Of4Ic82exKRvasT7BVTkGPzR1L/G8cUYWlkfbet2YgEzjAy2+RtracTpTsKoYo7950LDR7PYpKCNIQQPG7X8DEfPvH8NSKbLhDLJhSlZA+BpyTJf09nej7u+q2fJfqsSfekVnK0IqfVufJfm4bx1FSjNqQSbY9I6bwtnoOlrIhVtVnZ9DpqHoh/fnkyDx9/gUphi3Jbnm60P+lhnHQwN33E50ff8Q419DDKkK8Z6KbFWGaMvVn54Go+UH7XgxcPGHDImKO9+54H9Is92mnYnlRCNj00lQHkf34ubtVcc/UEdmWAVXb6Gqa64RsvctMvbpF2yaCxnbdXOKapP9rL++BrMFBJUQlXkC5QM7MzejtkbFXwAJaWJR8Nzgn/TY4/qFFkd0cKhIcd81wXQnItW3XcCkrfB6GHb6s+tz+0h7oS/sNx275cZf2svFbcB4nzSEsQGlKULTPouG9RfSLOinJalbe2i+hfQL9T5AAyCu44ZDaOwrsJxLW05udSvYqAAkbyvlQMA0a8tuDztuOu+KiP+CA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/24 23:36, SJ Park wrote:
> Update DAMON ABI document for the newly added user_report type data
> attribute report support.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

