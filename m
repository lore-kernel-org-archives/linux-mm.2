Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5335606A338
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 22:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xDawojFK
Received: by kanga.kvack.org (Postfix)
	id A37A56B05B2; Sun, 13 Dec 2026 17:12:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E9456B05B3; Sun, 13 Dec 2026 17:12:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8FF7D6B05B4; Sun, 13 Dec 2026 17:12:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5F4196B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:12:15 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C1260A8660
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:12:14 +0000 (UTC)
X-FDA: 85540358988.28.A504000
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id F082A120006
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:12:12 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=xDawojFK;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797199933;
	b=KFnI+CEkMbz/i6TPLTw5XpoolDB1uywPU0Gfq/A9PaDiBjQ6+bUuwxyKxxcHiBHsbJD/Pw
	nkJHoFuaqbOvSchPg/HkQsrKGSuBLGhywqdDq4aHZw5cUdAsPaVNm6q9qsjbdlI15eXVOp
	XY1nMwjoFEdr4npJHu0MXQhvEO5xTIM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797199933;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hL8wFy29VEd2mQuUHUU/XKLtClr8kuHsbtDnZPBOx/o=;
	b=TITEIkeS+SVMyGHAOOe/eEbT+rV9pheh3+IknxrNPt/CjjSCCgQW7PeZLN8r5x0dtylA54
	FJxRkmGEh5R0XLRjABdIRKth+1NVbU+QJ+tIcXYVOSsuKLuhjop3dFo5GyYmh41qxEyy+t
	MPUa07uHrw42j2ILv0gYYrqcI300I2Q=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=xDawojFK;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E946C61753;
	Sun, 13 Dec 2026 22:12:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A13F1F00936;
	Sun, 13 Dec 2026 22:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797199931;
	bh=hL8wFy29VEd2mQuUHUU/XKLtClr8kuHsbtDnZPBOx/o=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=xDawojFKkc8zcpcoiow4lhnovuL/ffHC0llk0rWlFv6UIX1O1/IbfZggzyHr/6f0O
	 0AvnM396NSBoFw9Xf8ezyHeeFlXk/Afo6CGcizzP/+Q7+NqdwafrqjvXLtaTm73ifp
	 T/+UMUZ1ehniHoHbA3SxXlhRWVQefV4kfC8ismUs=
Date: Sun, 13 Dec 2026 14:12:10 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, "Luiz Capitulino (Red Hat)"
 <luiz.capitulino@linux.dev>, Oscar Salvador <osalvador@suse.de>, David
 Hildenbrand <david@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger
 <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, Gerald
 Schaefer <gerald.schaefer@linux.ibm.com>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Arnd Bergmann
 <arnd@arndb.de>, kasan-dev@googlegroups.com, linux-mm@kvack.org,
 linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/7] mm/hugetlb_vmemmap: Add page table update hooks
 and re-enable HVO on s390
Message-Id: <20261213141210.92d30d146f433655d6c4b7fc@linux-foundation.org>
In-Reply-To: <20261213213234.13603Aeb-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
	<51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
	<1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
	<20261211193500.17564Bed-hca@linux.ibm.com>
	<DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
	<20261213174504.10198Ac4-hca@linux.ibm.com>
	<20261213115245.20c142ab563fcf258b116f2f@linux-foundation.org>
	<20261213213234.13603Aeb-hca@linux.ibm.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 38z1ruzu1rt56rtucridthmru45nwkcs
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: F082A120006
X-Rspamd-Server: rspam07
X-HE-Tag: 1797199932-350213
X-HE-Meta: U2FsdGVkX18+6sxd4NgcRNk6lW2mJmRc2ArPEpz5MJticnH4KaEV2AUkHgpZzsSCYeiDTv2gXSpyFEi3G1NLfXUPx7fP3v0y+g6eTYkfPhhP43vgWjeLU6nJCxsfLQ+SP/pGfjbHTcKlVYj9M9RChBjLqot0ZtJKJH2rT+CZGsiiecqX17SCQy4Smr5eDjdj5GV/x5B6frpgmfelHVQHVd1v8wCLeqfql1IZhpDLX3JhrL1j8EowM5aEhzJNOF6JUq7ceLW8mMdAWGbnBG9y4owgCw8T9RIovfuguxCEgBTz/LFqwssLjrPKVhKrqhmsXYT7z2DFwgjBOOS5M6qcNmO6dKD7Hp5SKKCFfwWR5VJHKlXX37O8o/py+2Tccn02DCw3tt8lLy7GWQGWCHTR9UJeH2S5pZGoXq0OVXVXf3mZccB0vdcMnqyDNyfICMYeuEMo+6/IcCcvptXs3BW6VzZ6JZUid7sKE5QrWncYPKyqAn1ZCqNbGSIJBaCLqWH0FspfsXzCpmYm7GB56TlXhWmU495oQwOZKoiUFKyfLYb7r2o4r0PlEJh8c6seyyVLtPyAVpvE0IvulEpOYg4IyDSQ+u7DU4NU0Zk6S4dz45d/SbE42sPq9BVR6vKxMRUJN8CbS9OnqbFL/7m1vVacRNaoDFbqHQ9Kge5aQw3v5wsgK5ty0LpsO0FWVtgdTXizV8R1ToeCRyD9h+yXUN8vAvzWBfCXTGqda6J9xSxi1NPj3BclgtIgBV7EGNyXjuXhkVO8qVtJw0qUbewRvVE6trI4wlW288cNvmAV3iUlCyYBUa8ZPNDPWanmz8D9LmR311FZMRg0bFpQJc/96tX8aUdLo8aDvcXbWeCsgSV6ybF1/U8FIGQgszWQEEmCcDmVTCBF9PzXvbSoIx4L6J0PGGrB4ycwJ5wImSwygZaHrQvRYoD3SsIn4yhoBa+VkqfD3A2NWurj+qU33znf/+3
 /5hWkftw
 PU+CqmGAb3Bu+joX+StnqueBDhGee5aWmW77l0skqJxqEagwyr/Cqs4272is2dU6oDXRGfNMGAM87LvGGXFvWXeYi06lvgU+RDIogg7ZyuNOVGVcPpMbm9ZiUINVkelq+x84f/IlirUrm1sor9eW0gItsJcMxnVY1SLnSaP/W5WLMmIECSWLLPvYEIl5+D/kUD6QEmcddBjn1UpArVofJ02W6YBXcnS5pVz7XnjgjxQq08fBAqYcQrNWbyuz4WCn3KI6W/pS7TYiRGVNFeqZUs31GxjB1dlhIcgp9V2UEAYDqTuu2bnoTZAsp+Lhf1obWCfmwyy+JFEFQYh0slQF72NbHnY+dAXdhrdz0/AUS5y/89Khl3smsYGXsXEZpfgt4eCmHzQK34zOeSSPFqp4wVyd+uPyfZq4CrChzz+0c3W3kks95CTkRs+ha2MUag/7NiLhO1H2A0GI7aMGaAs9RyLjbiJhbhHu3ScoLcab9HBU7mxq1ogTFd54Fjg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 22:32:34 +0100 Heiko Carstens <hca@linux.ibm.com> wrote:

> On Sun, Dec 13, 2026 at 11:52:45AM -0800, Andrew Morton wrote:
> > > > >> This keeps populate and free in sync and restores the previous
> > > > >> behavior (the out-of-range chunk is rejected at memremap time).
> > > > >> 
> > > > >> Please note that this will still trigger a warning, now at memremap
> > > > >> time instead of memunmap time.
> > > 
> > > Andrew picked the series already up,
> > 
> > Well, not officially ;).  That's why I suppressed the added-to-mm email
> > storm.  I added it to mm-new then forgot to comment the series out when
> > rebuilding and pushing.
> 
> Just when I was about to prepare a v3 on top of mm-new :)
> 
> > It's super late in the cycle but this series seems important.
> > 
> > I'm planning on getting all of mm.git's MM material over to David in
> > the next few days.
> > 
> > It's presently looking like I'll have to accumulate a little pile of MM
> > material for the second week of the merge window so we can squeeze this
> > material into that, if you feel it's important?
> 
> This has to wait then. I think there seems to be quite some confusion
> which shouldn't be resolved last minute.

OK.

> The warning (or better: the
> warning from the previous code) should have been there too for Luiz
> and you, but both of you seem to report this as something new.

The hmm_test warning was there prior to this series.  After this series
it became an oops.

> I guess we first need Muchun's DIRECT_MAP_PHYSMEM_END fix, and then
> try again.
> 
> > I do think a v2 series is needed, please - something which does oops at boot!
>                                                              ^^^^^^^^^
> That shouldn't be too hard :)

n't!

> Please drop (or don't pick up) this series then, I will try again next year.

np, thanks.

