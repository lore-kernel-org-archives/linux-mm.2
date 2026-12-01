Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C9AE606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XdJcyfOU
Received: by kanga.kvack.org (Postfix)
	id B155F6B0692; Tue,  1 Dec 2026 15:28:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC63F6B0693; Tue,  1 Dec 2026 15:28:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A03566B069A; Tue,  1 Dec 2026 15:28:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7D7FA6B0692
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:28:35 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1E4E91C4B67
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:28:35 +0000 (UTC)
X-FDA: 85496552190.25.C3EC1CA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 4316040010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:28:33 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=XdJcyfOU;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796156913;
	b=C2mGuRbuBuMiuAd3OynU9r/NiohZztNbE5AgQD8DKn6KmdtFszyh9bfTDdMwkFflV4mjcy
	PMSQ6VosuFvAnYLsuhDGeYuRJN2n0l8UNchFch6wyJXDAlVrwF2YX6258mYQTnd0uecp7t
	FqnwJN8oa5pw+0EdauQpOvwm/gBj3hA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156913;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ijt6Yns5jgrTiRgkrNJggj/Me/XslD5EJ6Bjj9MuO9o=;
	b=I7XCMaedJW2ZoWLlM4ZaiOBRLzDROfVxewnmWqB8IRb076eMXy85KgCoUfd5aBV6vcKxXA
	II/iJDlBg1ueJ0/Ds7dCcONjedMxbKfwVd2SUBDR+G8B6wRocdkt+ASR06jyCpujLBne7H
	4FaW7psPltdB82Pkww7X0O8gf9PrY7w=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=XdJcyfOU;
	dmarc=none;
	spf=pass (imf04.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3A9B041997;
	Tue,  1 Dec 2026 20:28:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B23D01F00893;
	Tue,  1 Dec 2026 20:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796156912;
	bh=ijt6Yns5jgrTiRgkrNJggj/Me/XslD5EJ6Bjj9MuO9o=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XdJcyfOUTXav8kIyIZrZ5d3BUd1BmmXwgZITLYNScWn0LHpi5a7RE37XMwLFd7fR8
	 VJJlwyk7ujSWUZ5eJXqXlPRkkyLVr9o1lAD+DKOMmaXH+FYZ3rKXo4UV+ZILq2PKpL
	 QfVbNYe7vhp8SkDb23iI6WCXwDxntgadbyThggJ4=
Date: Tue, 1 Dec 2026 12:28:31 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>, Qi Zheng <qi.zheng@linux.dev>,
 muchun.song@linux.dev, osalvador@suse.de, azpijr@gmail.com,
 lance.yang@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, Qi
 Zheng <zhengqi.arch@bytedance.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/4] mm: gup: allow long-term pins of CMA-allocated
 HugeTLB folios
Message-Id: <20261201122831.7ea6961660bd88cef8994fc6@linux-foundation.org>
In-Reply-To: <3eb941b6-6cca-435b-9ff9-ad5aa044588c@kernel.org>
References: <cover.1793850539.git.zhengqi.arch@bytedance.com>
	<818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com>
	<aw6PjVj1Z78xpqnF@tiehlicka>
	<a62c7f39-3638-4e2f-90ae-a8907c7938ea@kernel.org>
	<aw6jtnFk2fZi99-H@tiehlicka>
	<3eb941b6-6cca-435b-9ff9-ad5aa044588c@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ndhri6ha4e36k9d9tbsxp6r9ym9ck5or
X-Rspamd-Queue-Id: 4316040010
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796156913-277205
X-HE-Meta: U2FsdGVkX19defWQsV3bIaomZGPYQY294oXDBvFE9PJjbGM/AqmyDGcgrchhS3oeQAan2zdfKSNQq2aapea6hb8AdiqRNMcp7GXXd+uTy8nRwaMhvml8UE4a8qN/xKa0xlwu7/Zv2y0FzNvEI2pBfRtUl6UG+j03P2OMawu90h2gslInJG4DNIVeaX1UgE2p3zGCw2IjzUmai2Qmd5IQz7mrmbv2okdHcV6xhmYzuMUbWOl8azlhDzjFqu5ju1x1f3fishMZ/wLe+60gmy1Cs+R81PJnnv/75q0rWmJJMZ1RvnqxhjoVgAeSr4JfUOh5Erc+VbUT/X773XCYZMAbxg0KHL3lRhAMJXFN2aXRP7xzNfAYBHJSrG5F6cv0kgxHomfyuoxfhIz9M+3Uc9I5qoUp4aEKAbpfysnWiAaK2kuQlJhUQBQ+NeOGOqqsEv/qoLnozknosiRInTp10f03nXjFaEPfG/P0evg7tWTkbCaw2o06xAyQxuS+Z87dy9S2xqWv4rTHG6v6rtZmO9CI7hQbHb8nsR/w2/JB1ZJYpWprNiHHz0FSSJNGqLJquBZolRQKtolWohx0BDC3pj1QC4n0yJDrsbODPOwRvou2USo5lrpSbGrYjFoASZ09GSj8alIJz9bGViRYO/2Mzq0l6prT0kBKXTcygYE3ra5nBnL3OTF4VJ8X50BakvFcfaPHojsJq5f2yHItjmgY1FMG3OXe+C/kki+DZFNMLkUncOM0lu9WXRfmHfiBznWjMasxRuc0XlBYLf2JOffb0V1h3ygTs0LHZzrBvhibBFFCKGlAX8jbqEtXsXG2OqDNWp253s6fbw031aU/ZGP2tl2TgX+duMCk87mNzRDpRwoyiac3OQnlDXMqcDcVtOluq9gq8FpE4Kmea+40yBJPMR63ftx9j+8bTo6iisW8NvHK+7x0+vdnT6zjlSi90CgSDWjsgF10my46RRPLlAQTtRb
 vKgZuyzW
 gknO8zRWzg3/MY0KaMXx7/TdMQvxoul8vrURmKBnMz/gq7S9VMNe/w0dUUVbFFp9X0w6Sa5JsGSjsHy/ClawGWaQ5pQlpxv2HWdMLA35j5GvZWKyVSz0mm7OYcphkcFcmqoid3tQu0jrb36/NDL+K+wZUVcnnt7WaTPN1jIV3I7C3nXONEgOSHi7iwiKFBVtRUlH6JcOLDaC3SLsiCi10F7QW1qONmZb/R2R0ly8RCgS2GdesiWOLQyOQlStnjqy39f5JVyYMGYg5UwKvZsHqFT89bQKaOE1f0d6AQm/R3PLMwjXDmhtutu60M09Nvkdap0Se0gDEG8ykzM5fYQdmUZuMC7Ehuvxr24Po5WKEG18sn0fBDuSipDMi1x7B9lm6O3UmqfITG0KZjUBvN6rCQ+69KbtNyDmGNBdLq1AfvSmzEsrYpSkuNPm8S0i2oFZ8Hh+Da6w4njDK6X6Jn+zU8uUYklvL1ZYSoyLQY7/GCNmLnulcYwgQIQC+GS/vtVs0987X2UI0Y/bmepM/3HOP3esx9n8BSJH3s9+m/X0FQW8Goa8X24VO0qxkhw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 11:50:01 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:

> On 12/1/26 11:38, Michal Hocko wrote:
> > On Tue 01-12-26 10:26:03, David Hildenbrand wrote:
> >> On 12/1/26 10:12, Michal Hocko wrote:
> >>>
> >>> Sorry to chime in this late but I just learned about this change
> >>> recently. I have to say I am quite surprised that long term pins
> >>> failed on their own cmas. Is there any actual usecase to require those
> >>> to work out there?
> >>>
> >>> I have no objections to the patch but I want to learn about why nobody
> >>> cared until just now.
> >>
> >> I previously had reports from people using hugetlb_cma for backing VMs and just
> >> wanting to use vfio for device-passthrough.
> > 
> > OK, so there is an explicit request behind that. So probably good to
> > have that mentioned in the changelog so that we have that for future
> > reference.
> 
> I remember a discussion at LPC about that, where people also raised the demand
> for PMD allocations from hugetlb areas [2], which apparently in combination
> makes that easier to hit for some workloads.
> 
> Yes, we should highlight that in the commit message.

I did this to the changelog:

--- a/txt/mm-gup-allow-long-term-pins-of-cma-allocated-hugetlb-folios.txt
+++ b/txt/mm-gup-allow-long-term-pins-of-cma-allocated-hugetlb-folios.txt
@@ -12,6 +12,10 @@ through HPG_cma.  Allow them to be pinned even in ZONE_MOVABLE, since
 memory blocks overlapping boot-time CMA areas cannot be offlined. 
 Ordinary movable allocations that borrow CMA memory remain unpinnable.
 
+One use case is VMs backed by hugetlb_cma whose users want VFIO device
+passthrough. VFIO needs long-term pins of guest memory; currently those
+pins can fail or unnecessarily migrate the HugeTLB folios out of CMA.
+
 Link: https://patch.msgid.link/295af6601ce79f2c2b3dc4352a3279f0e6ac513e.1794907279.git.zhengqi.arch@bytedance.com
 Fixes: cf11e85fc08c ("mm: hugetlb: optionally allocate gigantic hugepages using cma")
 Signed-off-by: Qi Zheng <zhengqi.arch@bytedance.com>


> [2] https://lkml.kernel.org/r/cover.1792651104.git.zhengqi.arch@bytedance.com


