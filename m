Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD770606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=H+DA4qDP
Received: by kanga.kvack.org (Postfix)
	id E5DC06B05B2; Wed,  2 Dec 2026 20:22:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E35E26B05B5; Wed,  2 Dec 2026 20:22:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D72E66B05BC; Wed,  2 Dec 2026 20:22:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B60BD6B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:22:15 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 88EE2120557
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:14 +0000 (UTC)
X-FDA: 85500920988.23.2C907BA
Received: from mta1.migadu.com (out-212.mta1.migadu.com [95.215.58.212])
	by imf20.hostedemail.com (Postfix) with ESMTP id F1DF41C0007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:22:10 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=H+DA4qDP;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.212 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796260933;
	b=J9OzAQBzkFlns9axvastQAtB4EbajYxQd5D0Mh0EiVVGZIE13FDYeZzoKc8Lmgmmw66RiZ
	gQCGO2agFtrRS18hMQH1C4BCQQlLwrQ7nIEqa69HWtwg9/2BWzB3NE8p8KpRyTjcfIETKD
	RhnyjSka9zgMqYZmG1fNm2jVbriE+kI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260933;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KXe8A3yGnK4TBNxfUBG10F625s+DLn6LoC9M6/kokwk=;
	b=Gah+V7++LCBWw03MnzcRyGU0TPjxCQSYSQFd0Mb2Ps5+zDMoWrUiwr1oaRzWC5CglchBA3
	BuzZBQsVwGGNUTDE6hyHISQZU2iPHQYUyO9vfEiNgoYZvWF0vWp3ReF5iKI5h/lTVwEch0
	VcKFeGFdq/z0FNoc/Ao5aN/Cl7+LV8o=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=H+DA4qDP;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf20.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.212 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=cWfBWqvxy8F5VFMchIO6Hixe/cZ1105vcf4Jg421464=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796260927; v=1; x=1796865727;
 b=H+DA4qDPZdOvOPQQkM4VlONAiDahtBk4B6Amq2X+LX2MtVywpbqmpf5UpLRSDRzvhJBtR42Y
 SfsgIJI8k2eJVvlVoPH1GoFXqHN8HS5PDsGnF0Pnu7hNmNOiCFEJSOm2LmgKSlQbZ/mgmZFoXcq
 ZbZiHWZ7eBfDK5dyne1/QW+Y=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id de539cb6039270e0;
	Thu, 03 Dec 2026 01:22:06 +0000
X-Mizu-Trace-ID: de539cb6039270e0
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 09:22:00 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Barry Song <baohua@kernel.org>, linux-mm@kvack.org, kasong@tencent.com,
	qi.zheng@linux.dev, shakeel.butt@linux.dev,
	baolin.wang@linux.alibaba.com, hannes@cmpxchg.org,
	mhocko@kernel.org, Baoquan He <hebaoquan@kylinos.cn>
Subject: Re: [PATCH 1/4] mm/mglru: use a common helper to check evictable type
Message-ID: <axDEOM72wKmvcPt7@fedora>
References: <20261202061720.284064-1-baoquan.he@linux.dev>
 <20261202061720.284064-2-baoquan.he@linux.dev>
 <CAGsJ_4wSsE0iEJOA5sN_K2F18cGDA4yKZwhYzm0dy4ae3j28qw@mail.gmail.com>
 <aw_aJ9wp4Nri-lzl@fedora>
 <20261202134936.066527d5f530eb43f91fdeb1@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202134936.066527d5f530eb43f91fdeb1@linux-foundation.org>
X-Stat-Signature: c8tcxdmip4c1ad9xid9yi89f1judced9
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: F1DF41C0007
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796260930-897023
X-HE-Meta: U2FsdGVkX1/34M9oAC9D85bHnH1r1SqRwJq8QN4zSDQqFEcy+s2Jn5y198Ob9y4gmvD5XPrp5UMPb/u0F+hPXUxCqYiC9zbB65qud6xctZ2pwON7qDaR0cq00+nIeuRZ09pPuKg3LNoysIv/JnGo+fxd3MmM4ZP7XtlvQAjVFz99BCL7BMQd+ou6knWGfiZ1p1NvILoaI7RmGml0cwaiMh7vHmSYlRl4SCAh5j3Ijgz0my4qXHkK9Iu7SwsabLzHbjPyf37dUozoQD76mVyE2E8Wm/8PvmpAj3r4SJIWQttcrzhsOTcjlU7YKCjJbDw7e3AvUGRU/JYyU1suv+iEYL5eaZKxmJjZ1hiMT+zaTyLFZ+fvZMn70RhYL7KdfVmEZV27Vei9vYXWWQjlupD5Y5q259kBzB1bgVQFosgGFOtrqsZdhEX8Eg/pOV+y6UKLB5RCny16TdXrvQnICTE5aw1Gd3s7FeBZn686lNweOKJUqUxPhSWuj61Hx+OcipiVeRvy7iw/tvJSziP1IaiSpgsDPBTVbsT/wNlnDZ7nRJQiD8vE7hA8N5A3Hc1zlfH2S2iUyhfiGRJAKxTXlgAvjWU9Ql+bMY8dJuY2+N1o3QMNpbmKR0imHXeiLMBdM7OSyc9CGuX9dBy75xFY307TE+SIsdrsBwlxVdXUm09KJFSkTAitn4jbIHEpILRiZkD10pf9uyWN/V94T9rCOmJnaDD0Nxzv1GhBYLKfgoNZPqU90VLdnNrhocq6lUVVZiZUqXpZxYNuHh60tqEGIUqB+rfc5Fx8TyhamWALtxDrQyq65IbPG7XSSRmstheG4/6s4AocJWUyl17AWjtoIDCXJXbHpVbrYZMsHa+8pN9Tz9/sq3cvgA3m7ytAr+BlukvjYxkqn2EuJeffoTp/t4C9lnt58yg1xad246TFqM89H++yixTmmvISiyGE9Hkq99ejjCxrY5nFTERMQ0z0b8Q
 Z3ggf5k7
 fAVqeZyY99NB7dsUs0vztTo0aa8wj6WCwekH2SGI7njPkaImj8QNoJMywFMDYl+zGfBopDCvwLLoLQdyG1vQiVabELJeW7RtwYWDcNW1SDPw5+U3EVLOkXmfcv/i5A4TTlJ4sZwXvbCeqVwZ1F703lvrvsttENQcBLxoX015zSjeCN+Vs862tNfXLw7oGl3pqIbyl1rpsdqxkPMXt/4/nolltMM+wAuG3vwRsh7YOMeamudDgubEY9wWn4gMbI6H6OqwrEEKqdiEI99suVmfufa5zmWV5AM6oziDMW6VQAKW9smvnflDHSFKBOnhuxZsj3PiYK0IpbP568BE+1uny61ENLCVms70Ptk1duJBM/CgGmqAKser2s/Op4+hYlNdO90cHuS/Lt7YJvGAiInWy7jqFVZ3J/b0IP9W7lJf57VmJ6fxk9JXPQ96iwDf19y+1Dgu4cxgRBoOkqU0RPZ58quOyLk+ljK5L9QwUkMdqubduSugiwnEwPPaSh8Jc7mctmFNQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/02/26 at 01:49pm, Andrew Morton wrote:
> On Wed, 2 Dec 2026 16:43:19 +0800 Baoquan He <baoquan.he@linux.dev> wrote:
> 
> > I will update it as you suggested. 
> 
> Whimper.  mm.git presently has 56 patches which mention mglru in their
> changelogs.  Can I ask that we defer new changes and focus on what we
> have now?

No problem, Andrew. I will hold this series until 7.5 window closes,
then post v2.

Sorry, I haven't been following mglru closely recently. I made these
mglru patches in August, so organized them and sent out while
building and testing on other tasks were running this week. I will
finish discussion with Barry about his reviewing suggestion since he has
spent effort to review.

Thanks
Baoquan

