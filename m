Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 764C4606A69E
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XaXweGmt
Received: by kanga.kvack.org (Postfix)
	id 7F7CB6B05B8; Wed, 16 Dec 2026 15:34:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75A136B05B9; Wed, 16 Dec 2026 15:34:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 620D66B05BB; Wed, 16 Dec 2026 15:34:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 38BDC6B05B8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:34:56 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C165E120ABD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:34:55 +0000 (UTC)
X-FDA: 85551000150.19.6106DA0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id A6901180004
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:34:53 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XaXweGmt;
	spf=pass (imf16.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797453293;
	b=SCEP0Qb6LBOZs5CtEcI0yqFSyfD0Jpyj3SFg6PQM3xyGMSqFYI+//O2dAzJ3boP5DH9F6G
	73monbrK2yJOuIqSAuR5CfafnJZfWIgAo9YPIFHQhJc2BwN4vvpyG/O8MTzK5r8r17vU+d
	pBhbMH2sqTAeaFVx7rB02FbuHSMwAtE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797453293;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SZE2QQh9DPd044epMhWcp5GK09jH/WTZ/FglmMEQ5s8=;
	b=7ooYs3ld9Zy0wXyDLGxp1QlmJmEC4ZhDSUTsf9hmTAPGY7ZoP9TX3KedxEJXuvUlgpCPsJ
	e/N7MJZ0iJO/KK4oC/ryd5VjbAhXm36lB1syUr44lCp9/c1Bs2+hJ65fypLT68GmG6AnMm
	JU8PPEV3EYJWlo5aVNfhpAcbABG5OP4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XaXweGmt;
	spf=pass (imf16.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D4F33406B0;
	Wed, 16 Dec 2026 20:34:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F8741F01562;
	Wed, 16 Dec 2026 20:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453292;
	bh=SZE2QQh9DPd044epMhWcp5GK09jH/WTZ/FglmMEQ5s8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=XaXweGmtRNAARTWS5fY3RS1yN3AflUM7bzBAd89nwi0IWoMCyrK1jSZKNZwbCjBGO
	 DXGqWDwje5BSeUxDlgc+Y8HP9O9Hd0orkVU4NxPqh3N1rOvY/Ehtq5IBNpgnjgUOAy
	 IJeIXJ7eUNgzctZXhZB1KMrceGrJM9jTgq4Bjvfcc4oRwGcQjxKM9UUh0lGYra14Nh
	 6HljhF21Wv46ucOMmMrqEiL9BwXJcRxgQ7AH/mzYl/tSq3LfL8WbAqAMXe9Sj9aoYz
	 NEO6gdZ2nlv1Zy8ph5xyqUQHQaIkcC4n/sz1IJLqR2ke6TbRP4e7uhlDqrj11qBXGK
	 mKzy6vWL9bZLA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 02DC0780043;
	Wed, 16 Dec 2026 15:34:51 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 15:34:52 -0500
X-ME-Sender: <xms:6_Uia18h4y-idJfejdKXfYmzub_o2V9Vh0Y96Hp7NGQSy8MtlacjMw>
    <xme:6_Uia0hj03T044mKVRtcU88t5v2FY7-a_455Jo6aqVRCab1vhyabFpPqBsbpvIyIv
    69QjzZyub1yvxfAchX7nZwAQ_hz1vZxFAD4NHpakIGXKehDayu7D0k>
X-ME-Proxy-Cause: dmFkZTFI5pqv/jNsdD0dQc57M8xCM4ILEq/kacy1DFG4zbWWqkqWQtnKdPF7fd0QUqr7w9
    6qSoXR5nteu2qN1E5auTyzpA2T7ATGah7G7TniYj5EdqixMwoLf41dLsjnu+9/coASoxay
    lrh51yLR9YYV3qtvlyHE2hFZxhUPDVO/VpaHCVXU7PzTmnaN+NKv66jmSp1koBmA56Ve1r
    Jo8mqB9xZBZXW42NzieZZaJKmSDQMVRcvlSPq97oCGBozLtU5PZu7LytAhkBkGyb17Jjl+
    HohBREs9rCS0I4H1cQY4GatTod8VYLz4rTRyD35BrwKW1DtaP3CjGblUaWL0fknC2NcFOj
    +URwVJvkhuz34L5OaHbrxVtq36QyR0jmdrV/TY7oJcUjAzzkQRmW7TlN01IDPjGtRBLL79
    ykrmL4yTNlHsRz2m2roon7Eov1MyeSeAQseH6sNgdpZPr5x9H7xZb7LytVPx1NkTasJ2m2
    nnXBQsw4trdVpvOW+ZsmTHsf+e1TE93hYhwU8/kSgjGE1AOoqHNKNx4387btzOU9rmxCV/
    p5zFvi0RlPt47UZaLzkhnmCNnXBDhixFe5rvniJoXUleGszTmzMwcHGWTzF5afRTHcQGpt
    Vp/k7d95+Kw8P7y5pz6X0j5mqSQpQhTTQ3a6bGwPXDQ8cmvFc+bYzWmf7qoA
X-ME-Proxy: <xmx:6_UiayX3lIfpjVXyg0oucSQMHMsx4MZ-5VAT4IpAMPEwoSxf2zyqPQ>
    <xmx:6_Uia2tKk6eAdO08Nc45zKyEC2uNWcgtePPq_xpanPYMd5kNJKdt0Q>
    <xmx:6_Uia17fz9yGx1znLqf6yx9WSIWVJdde-nc2dByRubzTLcG54835xw>
    <xmx:6_Uia5QNQ4h_3vABEEQQfN-rERy4CcW817_UMqnczLZKpidFIA5fNw>
    <xmx:6_Uia4vhH5whH_NIWN1OdymlB0dcgPqr5yCbT51dDsKY7cb2Hrr5fpWV>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id B8D17F6008E; Wed, 16 Dec 2026 15:34:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: ASwDAVbeNHj7
Date: Wed, 16 Dec 2026 15:34:31 -0500
From: "Chris Mason" <mason@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 "John Hubbard" <jhubbard@nvidia.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>,
 "Matthew Wilcox" <willy@infradead.org>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Peter Xu" <peterx@redhat.com>, "Mike Rapoport" <rppt@kernel.org>,
 "Christoph Hellwig" <hch@lst.de>, "Carlos Maiolino" <cem@kernel.org>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Message-Id: <1797453046.1.2.0@kernel.org>
In-Reply-To: <b2427dbc-1fdb-423c-9da0-215983a0942c@kernel.org>
References: <20261216185153.1391-1-mason@kernel.org>
 <b2427dbc-1fdb-423c-9da0-215983a0942c@kernel.org>
Subject: Re: [PATCH v2] mm/gup: don't return -EAGAIN to a killed task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A6901180004
X-Rspam-User:
X-Stat-Signature: pdrb1mnhqwin37cfsr4owqe58iwog8nu
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797453293-343993
X-HE-Meta: U2FsdGVkX1+11jjub94Zp1uGHITC5640sqsFgAbF4yMQ8YAJWvGuIo1hmdTl+c8rnvhOapYxujjFwAQ1qn0d9RfQNUsPNj6DrYo0fdiMKb4dXE9d2bqSxDrB3j9PpI3rB1aupnFODRtWscVJ0sVM7qU+c8udIpUQP/C7A7JpsFHRNsAmtA7hQd1FGpOFj88PJFBsU/hD8ig4HIsBDpPcma9KPP913G4cuxQRGr+D3fKPTckrvX3cjp+4yPb35Cy/iJcUk3CP2/7KO5tY9LFQxcf7iTUwKnNcGrWwBoDBHxa6cfKwH31BwaFvHxu2LMslc8UHjpWvc98dQl4tOElMzSwbsFHGudqZWO6EcoQFihSNdhFJub7/mVwqO+R/0IdnGK+3Ot1Ln5mBQVBhRhviSgHTIDyp7yXIUPmV15DoKcBSQFAuOCITCCy0hfntxBxVGDrO4AdKBFeUjacDVoZ92MYkLmEPw12UB+iiDiIbckxy2Tm1vZEhDiP5S89R6tNQNHzLC8lc/IM5cLTC9zDq3qKovJ9NwVQzb4EqVRxKdiiSPU7UYvqbQ96gQBZm9fCCOJlxw9RC6OYW1SKOWmj3Spf7yTJCv+qzQxEg0nOLSABGy+b9K9NXD1vm9k7B5SCy8ztY7TTMZ9YRNhZoT0ykgMrt/dDrLa5xE1m4JY4G0QZe5vtqAaMZ/KG1FQ4WS9l391F4LJnAKEGExFOAgO4jS8oNvU6aQDVQpZeU539RTv3ikO7djLnHuIbS2nZKstTSqeT8Aur+dCTlAuHm/RNRjUH+Ed7G73EZiY+VeKiKAtI3UG+rN3qcnGpgH/Ps/f6juB8oz22Z0xdW1OFGRgLTj8ZMuM4aDjTs7W/2dvv2N4lwaDdObBseBOyhAnpccLryqU6jBhSeVKMEoREqH96SAQvWZkOTIEJo66bFG82/nDSOc150rDQA10cSgY9TZhXQdsSWIbfVg0RWuZb4cO9
 kzUzdpyV
 c/0ALz2EnKTiNYApDICeyPyIOA+YXGLIismgOmznakXkaO4Z8ii8SFeUHrzduP0j+n5825qGgs9EM9bUk8Mf2ESHXtw9nbNaSOucqqaJRTR+NxPeovULuV6bXPFmq/266PRYJzUGc+3CK+eWcMP6ket0S2kTDTKvpseJAh88MYREYehnmvhlUD+PDQu6HGTQDrJRi+bX9aX4L7Hoc7jlnlTtzshg3JoTetjJTxnl/wdj8DaidKrm6+jPHDnCnw3Wf7Rk4sjZtJlxOsfkjbpvC9RT+Z/2DJwTOfzmsb+ak0jsa/X1FUMZPo2Yx2lKLgx0i/UGNsqr5fNoMxq5cPm+H0POUB06/D/hRLPDehtAC8GEf8ELB2cAB1DA19dgxAZWwRgm9rCbeFZxrcocsbf8Y6U9DmUfd26eREn773zijXhetcnHP7IrlJC6FErb9QKedrEg6Xzw/Hwi/5XWEENpr0BPPB/PE6TudTZk9bOc7YvmjSXqw0+6IE+h0JGn5yqkUt3rX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026, at 3:02 PM, David Hildenbrand (Arm) wrote:
> On 12/16/26 20:13, Chris Mason wrote:
>> XFS writes data to the wrong offset or spins a CPU if a task is killed
>> while its direct write waits for the mmap_lock.
>> 
>> __get_user_pages_locked() returns -EAGAIN if a fatal signal interrupts
>> its initial wait for the lock. XFS retries a blocking write on -EAGAIN, and
>> if part of the buffer was already written, the retry may land the rest in the
>> wrong place (the original file offset).
>> 
>> The fix used here is to pass on the lock's own error. Today that's
>> always -EINTR, which GUP already returns elsewhere for a fatal signal.
>> 
>> Without "iomap: don't report -EINTR from direct I/O to fserror", iomap
>> reports this -EINTR to fanotify, as it already does with GUP's others.
>> 
>> Fixes: b2a72dff85fa ("mm/gup: have internal functions get the mmap_read_lock()")
>> Suggested-by: John Hubbard <jhubbard@nvidia.com>
>> Link: https://lore.kernel.org/all/9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com/
>> Signed-off-by: Chris Mason <mason@kernel.org>
>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
>
> I'm trying to figure out how urgent that is for 7.4, as the interaction with the
> other commits below confuse me.
>
> The commit it fixes is 3 years old and you didn't cc stable. That's the
> confusing bit if this actually belongs with another fix.
>
> So how urgent is this?

Strictly speaking 3779fe1637ab made it possible for XFS to hit this in
the more common aligned case, and that's a 7.4-rc regression I added.

I really don't like slipping in changes late, so I personally would wait
for 7.5. I'll defer to the xfs crew on cc:stable vs trying to put this
in now.

-chris

