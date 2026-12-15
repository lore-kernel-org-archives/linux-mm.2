Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16948606A32D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIYoyMvE
Received: by kanga.kvack.org (Postfix)
	id 181EA6B05B6; Tue, 15 Dec 2026 14:38:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1526B6B05B7; Tue, 15 Dec 2026 14:38:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 019E76B05B8; Tue, 15 Dec 2026 14:38:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CF87D6B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:38:48 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id EBE07A0704
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:38:47 +0000 (UTC)
X-FDA: 85547229894.20.1E63534
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id CB136140016
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:38:45 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lIYoyMvE;
	spf=pass (imf26.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797363526;
	b=nw9awn+U0yD62COOsrdohfdpcX7rxqFca7iajBO661oQk1/MH1r1eKPAYtfvkLBP46SGfT
	g7uU6D7u/ZNwGkM4PkH0w2LAGwvjIIQn9ygHlEWdeLzvMZK9xUQdXSsjvXG/Cz7YD1xCCn
	ybGtAEuQ3VUcoLgOZxjRe23GdFsQR2I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797363526;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NrgrvYp/hscXK5TZBDi0skvf7SElrFIHBAET4jLsgeo=;
	b=UtkLpYCINjgz9mpxsn37iZ/6i0oSAq4IGM8TMPF3cJoXr+ir1QGVer3mNh1nzZq4K8ZXe1
	hZpVsnVXfniqRkv+TKzHVcoXa97Xj1X0NiMLuSPL8DVQTlKcAKP2ylQ0ROxfJmYskMxO3w
	lBzC2LPcRQQ4/+Jt6+XimDsLT/6vaPk=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lIYoyMvE;
	spf=pass (imf26.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E5962447CC;
	Tue, 15 Dec 2026 19:38:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EE031F01565;
	Tue, 15 Dec 2026 19:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363524;
	bh=NrgrvYp/hscXK5TZBDi0skvf7SElrFIHBAET4jLsgeo=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=lIYoyMvELQTgyuyFyEoc+L0EzVvBKXSZKvxGpuNZjUleLLL11eGh7LKvNt34tM1Pp
	 s45PZgfDuUHK2HoeU+1OhaWfrIwacy6BF1lzQ73eJaK3X6sLyZaPsFMk4edklJrDvq
	 yuMbGQ6HZrswBXeeW7CtRXzF1e7mokOACOA/R5jf0a31uxhR62sbOx8zOfGp69ViR+
	 5uDOk6tpsbMjD06WzPv1ZD/eq6jQEug/I3VxxMU4QLRq6qfjHk08HCAL7i+265s3Nn
	 H16HNhFZXzoKnFgZebOpRUDSLNzYFYehZaRBhZtgP9Smmmhny35SzxtMq/68BKBhUL
	 u6de8zoftfL1w==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id B95E8780043;
	Tue, 15 Dec 2026 14:38:43 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 14:38:43 -0500
X-ME-Sender: <xms:Q5cha8ki5iUl9hZ8h-Wtk2ctG37yLb3XMsWiUMFTQLqdVJONOB9ACA>
    <xme:Q5cha2o5GCF3Lr2XF5Ec3CczCYRSZNgfsoe8py-XKOEiUpXxaJamEZER0qWSK-_kZ
    uGX-1f3wex1R1OdKSIusExXdWa-nZNHSaoEQejKSR8e2BZpC1PdzwM>
X-ME-Proxy-Cause: dmFkZTF2y8seismmTazwSSOAGEX1UxAqagF7rF2lq8pX7H40GDxmd3HZuw06GszKCddoZl
    Gi/sYjJuyAz786KEuPexkFOvq+BPRy+Wof6/v9fGsvmEhMJNfi8DLO1cGsoFciYnHLzB3i
    Pn8/O5ODG72514hhB7P49wbsQdOjNQKCgSXnjWVhLM01P71CB3AuAXJKhxlNN+CylPz5q4
    P5TOu5/t3whLg++kYJyMf77lSRRyGsWjfNKWsKkd/CI1WWNk5BNpxcP29Gfj5ML6pcvRrp
    LQgQTjY3S0K4c67kxj+BQ8SnLSCF1EJcjrZwFtGNs4qPX9zPh+hau0oHwcR+86dkn1F4ZD
    WbEit4lOBE094ETSlzLga6eFB+GRkLtZbta9B/bYdMM+4Me4SE6ogHYZtJFY+7JzTDl6Gw
    HBwgTw+NQf3SP5cZpTWOFp9yLskb3/NlaPckIMYpcNUiaDjDdC1FHTnxDKNS75+9aWRO6c
    /mSgCdiIjgyyJ7pWc5bs5vTbdjPXo1WhFAqFj2S/koiObcL072c8GO1GMkhTPM3Y/0TVZg
    +7bltPlUjuVMesvkUpIFSXzbnth7nPK7M6nqZJtTyBOQHvCCyYmGnXitUWFeb5GpGXRQRm
    Y1tjVc5niO/uF2ba21ISHYg6SiLl9ulGp73Z7YpjO6HkXQeAWClokmI3p6pQ
X-ME-Proxy: <xmx:Q5cha6bpLpl9nhlXqCP1TNtJvHTObg2zP7-2nqUuo5yQ2_ZlJO-NXA>
    <xmx:Q5cha6HrlsXo1TFrPrkARgMST9zsIQtTxLJvBI680I-duL0pQkWKCw>
    <xmx:Q5cha43cTgl0JLjhJ1Rqw0Bonrf158Zp15PhXJ-4DPFemJtIWKe9uw>
    <xmx:Q5cha2yJfAbtQEKLmokKnPOy5dmxMArxglnLlv1Gcofy_3nyzHoKTw>
    <xmx:Q5cha5jYhMU0ACLLbYq8J0gplskcCWHwV9kdH8oAyThN71_aI0aWH6kw>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 63F60F6008E; Tue, 15 Dec 2026 14:38:43 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A59Lru3cptsw
Date: Tue, 15 Dec 2026 14:38:23 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Zi Yan" <ziy@nvidia.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
 "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org,
 "Kairui Song" <kasong@tencent.com>, "Yeoreum Yun" <yeoreum.yun@arm.com>,
 "Matthew Brost" <matthew.brost@intel.com>,
 "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul Park" <byungchul@sk.com>,
 "Gregory Price" <gourry@gourry.net>,
 "Ying Huang" <ying.huang@linux.alibaba.com>,
 "Alistair Popple" <apopple@nvidia.com>, linux-kernel@vger.kernel.org
Message-Id: <1797362899.1.41994.0@kernel.org>
In-Reply-To: <DNLJMN2IQUJY.YZ0WJGJ504VY@nvidia.com>
References: <20261215141331.35341-1-mason@kernel.org>
 <C1EEB0AA-4A31-45E2-87AE-8819DD5C0A3B@nvidia.com>
 <fbad0e1e-3e9f-40a2-b5ce-0fd8eb253984@kernel.org>
 <DNLJMN2IQUJY.YZ0WJGJ504VY@nvidia.com>
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 6ts7bo7y6zeznixjhu9ybzajuzhrb53t
X-Rspam-User:
X-Rspamd-Queue-Id: CB136140016
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797363525-193156
X-HE-Meta: U2FsdGVkX19YPADgPAOtdG048JkJ8z+b3kNjtHD9A8OVH+JdWacC30cDfCxkTIL5bFCHtyHc0oDoMMvuIQ7/PKhTEqnzB0dq7d+2d9iM6iHc6GHGPKWRyEXb1tucYER9I7bYo6yQ3lvIEXeOpUReFfnMDcxBKmLby3ETlwvN/8OLoXfSmck/v4i47hXSzfzSoJI20CaxsfuTgZcAaOdq5IoDXu+E7aIWHYDgzMv5ACwPrqgU9p0tR32M1r2z56RGagYII/q+LSggn2V7HhgX7cr6Ys/IDiqdvNqVn8vpqC81M9Eq6epsfGSMk6irztYBmKlB+NeUY7Cuvf+hzpwJVXRnJn1AcjhKFwpoIQwpd+aNJ8lUYZF9wrGoywNn8xmpeJy7moqpOERrHqZK67iZMK1b5QFYGCSaZpOMkyWCwWzfV+JtwsGSynSsqn6ogWr+Xdfk0jgfspnPRKhscNM9NNFUt8FTlwAmvgyNhwjsmOY3ocbAEVSIoa7h7pgQiTIrLODsdUZOGogXhGfTIgyMV4lQB65oQdH1BmnEg0/50cS5EJtHwpjNxsDtbW+teuVmCiHgYAqbmltl6XmFE8Jrm2CMpuTM0EoeoXhJ9PVGtuiU7Ag6Bs2nzAZ0yuHabXwbtwwqCEOW8DhGHMpRHpc0UEiXTKCLUIwEyRMZ9VMZQC/C5fkTH1gaVIJdASss+h1KpYZRC3y0dePxsLyog7HpbFUaJNhYc4kHtXLFKdwjH7tPgaxmFa1F95oR5jdfLkJpTjjGTf75xmp3GHS5L0kTxAzzO85uK2FjWKCSnrxeST+PdueqPg0N8JL0/2GtDp2BdpOlBVOVnljJi6rryA2lrBMbOablvozyBO/3ng4YrRpu8pxP4JxHvUOkKQFPSNTBDMj7jo9wowrSChxN6AlMbAUssP9Nj1qJCWL0fYWznRPo32wtqRtmBXUNptTMnZiiA1lPDqap7CTIe/OS5Ij
 iFJbA5Gk
 Zl6mAl+APluFBRog00TdIkzK8Nmh8aQNhvDjjdf7inWcZBYJoFj8UXbMHTVpT58utPm91AnaTs/08nYGhQeheRlNjWBVjFTXWUbpJnmNT0NdeBPmCCg8vxAXQ/xPczutGl4nx6p2va9KPnU/L4J9OEnyZjIqI94o3qt02Wgs/03Jymbl7WXlak4+r+X+YhqTA8VHQN6ohLEepepE60LZfVFaL6Jg3svNAlY/7VcE3KDciBHsiCW0K6Te+FOYHD4GlkvRGVqxUaFao6UlaSezhyA4zVHrpa8ViNbuPoCdL2Ys+xk5la+tpo7mf8Q/HwxOrbwL9ZEq0KHHGOmfYeKCtGMQnhwCSP8LtDDOkW7laVh2wwQbTXPntVVfm0hW7uiIpwWl/i1CzN3tmY1BqeKP0Zy8weDr2EF81322xpMh7FvZiMEyyzLEmhkG/EvvybwhJaA6gR+oZMkp2f+xlRt7QwBZwGwWCP/ohZGmw1sclDnAw5rTXKUxqrxcpujPgwIs4f/7do1LXDxRGPZrKbuK3nvU/eSKPjihEuGIQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026, at 2:12 PM, Zi Yan wrote:
> On Tue Dec 15, 2026 at 2:00 PM EST, David Hildenbrand (Arm) wrote:
>> On 12/15/26 19:58, Zi Yan wrote:

[ ... ]

>>> This freeze -> unfreeze -> folio_put() sequence still allows
>>> speculative-gets after unfreeze, right?

Good point,  my first patch did miss those.

[ ... ]

> This is what I come up with after several rounds of disucssion with
> LLMs. It keeps MR_MEMORY_FAILURE handling within migrate_folio_done().

Thanks, the repro passes with your patch on top.  The bots also raced soft
offline against an unmap to cover MR_MEMORY_FAILURE, and didn't
find problems.

David's second diff, with the -EBUSY in __folio_freeze_split_anon(),
passes too.

Sorry for the late send on this one, my new runs are finally sorted,
and so I got some new bugs just last night.

-chris

