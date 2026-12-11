Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36A2F606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 22:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aD5G77co
Received: by kanga.kvack.org (Postfix)
	id 5016B6B05B1; Fri, 11 Dec 2026 17:09:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D8476B05B2; Fri, 11 Dec 2026 17:09:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3EEC06B05B3; Fri, 11 Dec 2026 17:09:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1BC8F6B05B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:09:46 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A90A01C41BE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 22:09:45 +0000 (UTC)
X-FDA: 85533095130.30.7153000
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 1A8F88000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 22:09:43 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aD5G77co;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797026984;
	b=nLJxbGTkiSIL6SDk4lOEAnUWfCdZpY0yryZHR4VUrbITwtL4PTXE4TQz8PJCa6Yf9+UTPg
	svImlkDDtWVSGjt/GNUfDXOPRYYBGaYcT/sjez7lN4+lHDeo8RC2qfKbZvebz2VWy6XrU7
	UE6b5v1+CHpERxvpsbrPYVPxLyRsgvw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797026984;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wApa8h75ZYW9jfJqvvAG7YV6XAQ5tzCcsnYkFpj1Egc=;
	b=gsCVZxYgwZDj/mIbQPqpHO7TTYjj3Y0xLAbPA+UP0gzswnoBYxzO0lgwWYSDgUWlzH57mc
	4InU5e1I48wV5xk3Y+qlb/jFddPDVcq1BLfBtmMmzRj7aMyMty/9LzhXpWOTI9iaS9eIpC
	j+VzyfOSmg2kcHLVBkNU2vGY8CL2PGk=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aD5G77co;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 81F7644DDB;
	Fri, 11 Dec 2026 22:09:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 051841F01562;
	Fri, 11 Dec 2026 22:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026982;
	bh=wApa8h75ZYW9jfJqvvAG7YV6XAQ5tzCcsnYkFpj1Egc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aD5G77coODSh8v4A/yI2nB+P/Bedgi+6F30u+V/OavuHcljvaQf6Mp3yj3KCAO7bn
	 l2fGnKMXUy6lE+cBBsD1CUmJJxD3CuZzfQ2rdbJhHeTMJBAl1Ve1GT9KxZcPiBekH7
	 pJchh7lPvXYsfE5Il7R/Q40sAPoWQkFHc21Dukbe+ODDOEBUbaBXMQP85daFfoUyAQ
	 EfPt0/+uPgVR3ZUsn2B6iEVsbA5wYov0L3t7/QqENRjUIa16H5NMnKmGA3heExboqP
	 2qF0fO3K/uTFF1ubN5MaJ+DsF/rTePd4GQPW6B10HSFKM/3HToEgxgcbEDJoxV4uuq
	 Blnmj5aS5kskw==
Date: Fri, 11 Dec 2026 22:09:40 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Mike Rapoport <rppt@kernel.org>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, Wu Fengguang <fengguang.wu@intel.com>, 
	Haicheng Li <haicheng.li@linux.intel.com>, Andi Kleen <andi.kleen@intel.com>, 
	Christoph Lameter <cl@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, linux-cxl@vger.kernel.org, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH 2/2] mm/page_alloc: handle zone pageset allocation failure
Message-ID: <axxz5WzUCQhhF2Hf@kernel.org>
References: <20261211-pgalloc-ai-hotfixes-pt2-v1-0-37c5a6be380c@kernel.org>
 <20261211-pgalloc-ai-hotfixes-pt2-v1-2-37c5a6be380c@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-pgalloc-ai-hotfixes-pt2-v1-2-37c5a6be380c@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 6ez8bd5fx6j5c8qys6ybq3o4m4sas7qp
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1A8F88000C
X-HE-Tag: 1797026983-865388
X-HE-Meta: U2FsdGVkX18jK836l3fjoDYqTIXmXbuJBGf2qyMoWEFfxEi6iL8iZEcRGImCaHCJWKg+pglSIrjrrMSa9BHrrDaD/JAXQwmMTC7+pVOt2dl9Cd4mJJuvjAwbW5guff5bpysgan/6doc2R1fBoOYNey9dIrxzkF/UR4b9SfltRsckkXpRkQ0u0/1G4WqKRbbzKytpDSx9U9ToyhW+vy8qPIMakKF03qd6xBXuTCeBU1lhaq0h4u8vdUN7SCeg1FOZ9bBuyz4o8Kr3FgeLkL8qkOWWT5B7dA4htcLijh0aWXxhSPswpWy7LmkDjoX7TqMTPpowh+pq+4HqGo71aeLFvVP60QXmlT2q/tS4xljym+D1uI/kZVk52UfBHxYSrh7kMZ7tCEsC7LgkTE6ZBnesfCqOp2waXxwNVz20DL3C65b6gUMxFBGxNItuF6OC81KS6QY91AAt+3bVg/Gb2q49U0UnGrM+g4GxJb+YkfRdq7/XuZyaLiquobO5A6uOApDoShkIdIGQuM0UgyLQO2wnEYHUJ044XfUH2yZes/xrHC8bJQD8Mm2zvk048Bk03Z45EyN7f10tfby1MhhPr1e5IYeOYtU0UCjuJ1JNb6VM6sW32z0k2lPpKWnP6DQ6SxVg0EYsa/4rQxYj3uB8BKoko5eefVimPo5h1DjcykK676vCWlIJHhs1hcOcmyxh9hbhB1TgRfGRemplk1TA6wrGJ0sXGfkeFMjb25aBmA41jhNTWRvTx7wDMtufl5CGzagGuMywy0RvRqJWqu6dog5+QNr4/p+0JzJ+Vp5RUHO5BKtBrY/NDoOboqNVfk5yH/K0zeTrGDx+h71A/GURJB7xvYwr7IgiohASyKLxMg1nLURIMa0tvW5cakkhYXSB8HhlKLYKyJ3rWA3CiJi3trfJ05RzmBg5a8xGfQL/dbBvB2DlJwWLnk6XBSF7ewWml8kieI4/xXiqSf4A797s1t4
 eZPc+rWM
 0RlGVPloyH5wrb7P8KF6BAPmiOsVBs8GBD/xEcILGx+kVz3XsEfY1mL3MrhvalJkqpMyhvw6Uz1CEVm9TC3diIquXX+tD7l7thPM8JCLByjfHjpdjoA221AKGzJboCf4njv4rJcmNYKfPVZGSa1Q4ZXx50FEKo5f+d0Q4mQbyeuUW2aIkHEkyxe7AdsvgllJ/e0mwmjjXbtY42gTgWObqnghldFY67vsy3hBMkCNebcZF4YfBlRHCglX2Lfpu3M8MUlz9QgXLxqrqT4LP5sbpDe7pQlXxwgo4pT+2yP+B72+AqeQpoAUdlGAJ/27hWXdBnGHlHFrWPS6caIwrr/XFfQejcTyNNwW4HzquvpzyHqzrcRpfOc835St9mHKlk4hiIA7BwDav9RT6zhfnR3YiSIZO1j6IFO+M2FadAXT+xH6Rm4LDnYnGUQ7/03qxy1CowAGSiyXeuR7xMtBbBYdX+UfNwukTw3kntVhYFdqQX/8QlgIttJXX7Cy3StxaVU+qkx2yg3IYRq5Or+y3K8K401SORWxJjozGeFn3mjsFi0o8UIAate09n7gtBtB9/T1EpBLiqCYKrn9RcAKK48v2zZvO7w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 06:42:03PM +0100, Vlastimil Babka (SUSE) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Onlining the first memory of a zone can dereference a NULL percpu
> pointer if the onlining task gets a fatal signal.
> 
> setup_zone_pageset() stores the results of its two alloc_percpu() calls
> in the zone and initializes both for each possible CPU without checking
> either. They can be NULL: pcpu_alloc_noprof() gives up when a fatal
> signal interrupts its wait for pcpu_alloc_mutex. And
> setup_zone_pageset() returns void, so online_pages() has no way to fail
> the online.
> 
> The fix used here is to fail the online if either allocation fails. The
> zone stays on the boot pagesets, so a later online tries again. At boot
> the failure is a panic.
> 
> Auto-onlining ignores the error, so the block stays offline.
> 
> Fixes: 1f522509c77a ("mem-hotplug: avoid multiple zones sharing same boot strapping boot_pageset")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

Acked-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

