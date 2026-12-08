Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20C82606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KtSLkoG1
Received: by kanga.kvack.org (Postfix)
	id 489BF6B05B5; Tue,  8 Dec 2026 05:30:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 461676B05B7; Tue,  8 Dec 2026 05:30:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 377766B05B8; Tue,  8 Dec 2026 05:30:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 10BEB6B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:30:44 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A1D1A160BBF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:30:43 +0000 (UTC)
X-FDA: 85520447166.01.3DF54BF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id B0780A000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:30:41 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KtSLkoG1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796725841;
	b=rkoV8maylkoi2fDIkslt/IMtGexcHGFmogwxVQofOr5DViwJMyQvnlplUxiOuWMQmYsywp
	KJK0Ou0RUujFuJH3dedO9IrgseG67v0yeBxXih02f/42ql1ihsLIljAmV0sAD9AKp1vr7l
	sWgg8qLbsdonP+qBYYBdNRSRiiwp85k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796725841;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P6LXc+/TX83753QSM6xlPt5x8/cuB6iCRK1AZRzuL0g=;
	b=IfZiJ/g2rEKQIHHsl7IUCa6U6dJbvqGpckd5v8KqsiIG1n7ZI6N6C+XkbD1p/He3/aQlZQ
	l74kEhLrgVF2ZYh436C/hBjxFXaR6X31veQnr8hNsh5K/fskD0VfXY2x/HHFKO0Dz7sMzq
	dCBebU8p2wTW+XMMICLVPEbVSUH+OkA=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KtSLkoG1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE80D405BB;
	Tue,  8 Dec 2026 10:30:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B9D31F0092B;
	Tue,  8 Dec 2026 10:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725840;
	bh=P6LXc+/TX83753QSM6xlPt5x8/cuB6iCRK1AZRzuL0g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=KtSLkoG1ajjp5uFjK914n6tlay8RUhjAF0ibeSEMspYlhWOYw8+PArKVGbupA5YtG
	 dV3IBRG7myD5P7fMcF/H82612DeKdaWER03pW4vo2EVc9aEbsI+0JyJENpJsQitUfx
	 fekrTOGcu6wC17QlKHhlOegm9j03sj7Bb/LOgtnzzgXDEcuR6sDzXp8PNb3UffmdSE
	 rmlUU3NjD4Z+8hwXdWgrFm2K5uwk7tGar9JP4PqAJGAYT/GrxZiiGejIXup/qmQLIG
	 plCvuT8ZSO1zxVDZXk9pVawktqzQEPEVGdbv1erTlmelxDP6Np8hT7ncEIU/OWYoBb
	 ALsShOKc7kdrQ==
Message-ID: <7ec52db4-20b6-4994-b2d9-b6cf1480f590@kernel.org>
Date: Tue, 8 Dec 2026 11:30:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/shmem: don't allocate the replacement folio with
 the folio locked
To: Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 Hugh Dickins <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261205165318.114891-1-azpijr@gmail.com>
 <af628b36-422e-4c06-b5af-cc96fb827556@kernel.org>
 <f6ff9bfd-2653-424e-909a-183dc7fa1464@gmail.com>
 <6bfd39b1-83cb-4806-8933-59e619af4f35@linux.alibaba.com>
 <ba1e2772-661c-474d-8db4-f7047b0316ae@gmail.com>
 <d0414210-26e6-4643-aa19-91a7e909a4d5@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <d0414210-26e6-4643-aa19-91a7e909a4d5@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: mt6qt18t5afj7758ffkxnym5rg7p3we5
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: B0780A000A
X-HE-Tag: 1796725841-795671
X-HE-Meta: U2FsdGVkX198e/tuaHkGbz+q+inMNq0PlTkqgOJBqpjq3JKtZcAQ4kWO9LmSELGffXKgQCbLHRtLdPiERFa1xFdfCHeUBvyXk1eeWKICkcLYIVxcvnhdhubd6gUkxKKXzWjzk1FIFMQfa++C6492ErreKyuMuhdwfb2TS86+aPOmoUT1P3epnLDd1brg2l5vqQ3M+f1/1QZ1gKhz7KdF5t6qrUKrR9CCWg2FHhOd5cInUsAit1qbllEdadUvZQq/Xx67Z0dldu23uSkGrH0O9QbaGn2d6Toybp5c4uALwtDUXvfs+jnXVKyg1QeoRcRlvhYxESXajTkOX/TxPjGwwDk4UKrJZh9e2SY5MPYX4/Imd9qEDKdgw+8LWfTHx1Qm/ikm8dwg7NGKeoiLtHbTh2/dGW3oFUlyg+w7fq0oRgt0FElw4IXT/Qt0zDF9ub6ACcZ8qp+52jfexCs2Lr+Fgvfp26PCzpCf/jE5TdWLkn9jjPufW+WBOvsEcbwcOeNiaf9qCrlb7ZCJcJ5DkQ8rZQ6sjLQ4ds4V98HlkyDi5GAJUToSTkDenlY1za1Qq25l3b/80JqJCSpnmb/ThkgvmcVP6/fqA06tbT7dbx6j7B6a0CZgUrlv5A4ue7lAwbHiO2Eqvf6hnhObKWGPoPd2LXqiKiDNSEdq1ypWsamDC5R+4Ikvm4IJaDhFpZPlYN2g6LFc3XrITl9U+RowiCJR69ahzR2piDQ2WrQ5vfTo5nxHYB/2Rh7v2ZDQR/QdEe7fDwt5t2I8yH+6S5BjhyXptAU8XYEncaj2xGJWikAkZSzzudBVEJY6/gcDb3Y0FHzeu2ASw7+IawPxElfxGubVwg+F++oNN6UHeXwlWh1GRFJrh14cbD0X3OiXiDNrrPK7PIKkG8qoFcGG0KRajpXho6d2OP3lsxYfHYkmeA/cdoXWoByXJmBALEFymgCgmM+iNNYrX3YHR+bgvSXVOie
 cpzA3RJL
 h1AbwD93nY+hWNbYIEdjRiuLjJQ9QKHulWY3lzdDG3IH9Bm9hxw+vjrwYnIyRui3UzlrJibMaRseAgjUI+NftTuQ7pySz3GlFU6AymQEO/eX8U9rbUT94TtXocITD+pPTINBJpxp0++GL5fQfG+r3bsHK+gUP2I8ipCSxe9L5sqhg1gZImPgdXqsAfIEgfjBnyZEcbSarPSwiNeOC0APFtWoCsfhIQy2LyE90q66AYzJyBtzx08rgLdQBNIR81m2Ubep7UYr5nOof2hrwD8Whr0FHK0oBxoGatsiy56/O3+lAA9CIGxR7ooBkC4btRGsJDwDkd3pei9B8lBtY7oGnQng/MtYIbqtSQNNzoL7o/RLZJdjPMO432nFn6NA6ogcVxrBfKLkhQ3j7M49ft56FHq3OQ0yYp3bfXJTWU1IaBVl/FVqD0eiJ8uFUohbwcGxfitUmj0VxjkhH9mEMvU0+DLXMBG9mzEx64zqjKtnJS0bmSv4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 02:56, Baolin Wang wrote:
> 
> 
> On 12/7/26 5:57 PM, Jose A. Perez de Azpillaga wrote:
>> On 12/7/26 4:18 AM, Baolin Wang wrote:
>>>
>>>
>>>
>>> As Sashiko suggested, we should add the Fixes tag:
>>>
>>> Fixes: bde05d1ccd51 ("shmem: replace page if mapping excludes its zone")
>>>
>>
>> IMO, I would left it out since I couldn't find a deadlock chain.
>>
>> if you know of a case I missed, I'll add it and describe in the
>> changelog. otherwise, maybe David can add it when applying, if you still
>> want it?
> 
> I haven't hit this potential case either. Anyway, no strong opinion, up 
> to you.

Maybe Sashiko is wrong (it happens :) ), so let's just leave it out.

Jose, you'll send a v4, right?

-- 
Cheers,

David

