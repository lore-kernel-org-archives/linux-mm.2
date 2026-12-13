Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B54B6606A327
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 19:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qsJo64rJ
Received: by kanga.kvack.org (Postfix)
	id B9B236B00EF; Sun, 13 Dec 2026 14:52:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B431C6B05B1; Sun, 13 Dec 2026 14:52:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A32596B05B2; Sun, 13 Dec 2026 14:52:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 393C16B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 14:52:51 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4622A4013D
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:52:49 +0000 (UTC)
X-FDA: 85540007658.03.A2D3CBD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 7C7DB180010
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:52:47 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=qsJo64rJ;
	spf=pass (imf24.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797191567;
	b=iLTAKvDC73Tr99xkxP0I4xA+al1bd/dP0ByfReBBSUmG9UscXVsvBBGYXzt59zyVI8gYtu
	VrTzVlPipXAKFGQMJmlOBzjTNoNh56EfPaowlCiqvuEVh95rSOiLvIX8nLMFq4KXKfRu3P
	UOKxyVZolJ5VlmdUM2OH0ws1Z4LupIE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797191567;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QKTGxwZMSD5E+VNWlJFi+EoxJufvWodapOEwGHwnles=;
	b=h5sypaXyIKEvK+kKb6rl3IIfJS1rtbFmi5tLC0d9mRku/uKxwk238vGHBctmQfY/SqmP6b
	gshKGKHmhEBt1yflPqW/5IOSdQa/njWRep1ro5wsAA5u+jUirT4yj8IlD78oLPqX9/Ejcq
	GoSWVUcGgZLCQjUEfeQtqK5iYC5aGRE=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=qsJo64rJ;
	spf=pass (imf24.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 86213601FB;
	Sun, 13 Dec 2026 19:52:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AFD21F00936;
	Sun, 13 Dec 2026 19:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797191566;
	bh=QKTGxwZMSD5E+VNWlJFi+EoxJufvWodapOEwGHwnles=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=qsJo64rJdUO1NS20WEVeHqzIGb7eXC9jNuqBooMMTAMlet2/sEr0py+O+fPyJ0x8f
	 +BBifO81kpu9JN+hbuoa1G+5NGbjbYqTeJdPCyNMcyJ5Immb9ZTP3ot6RpHedrVWNX
	 iV4dVHOiu369QPJsLFZieXfArgpom8Sksc4QIZUQ=
Date: Sun, 13 Dec 2026 11:52:45 -0800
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
Message-Id: <20261213115245.20c142ab563fcf258b116f2f@linux-foundation.org>
In-Reply-To: <20261213174504.10198Ac4-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
	<51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
	<1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
	<20261211193500.17564Bed-hca@linux.ibm.com>
	<DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
	<20261213174504.10198Ac4-hca@linux.ibm.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: g3jkom1bikcywhszqer3jfs5rnbmmhu6
X-Rspam-User:
X-Rspamd-Queue-Id: 7C7DB180010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797191567-242940
X-HE-Meta: U2FsdGVkX18BAaaPf6v3BiRs863cummsyIulUBdiZwR44LmgBVs2AFQGfm+takFYS52O9p1SEXnrNTf8ht/LpXfNIaBDLUlGY1h+fFTvHtGBSGqn4pL1ceEiKJGgFj1zHYRjwvpEmq3ws+VM3lRnGylOnI/vR1yhRg4VIqDXX8qTlqwWoylte1JUsGgxhdoWxM9Z9Is5GAmvaI8BJJhXk39ufb0Cb1k8PF5+CVcQLlAsTMuNb/Nu1mXhCEZJwd8B1E9WYUNUhShY4KyqGvL3Xb2ilmFKTobtBbhrE8LkTeUNZ1ZH1NhfW5w5jcj51DAwVY9kyq08vClRDzBtfQEuBziDykMfh304CfGdKRdkx/gTRLwOggPXyULvRAYg+hDBtUGNSnSnjm2sniqrGm9b1hobpaBBMedDMEN2dPNzf1YoCAKHt/K1aT6MbIulFoPHAouuNaLMkxIMf1I9ybStSZNTUaZyfHr3VwtrSdAVMdgHvokR7UzpFJvoXvSVTAGv8072RKikpvxTwU8gOIbaHMr5upq2wItHkjKWHY9+usAc+xWqyrV3td51fNkuHLNWsy7yvh37NMF9UA0jEHas4L7X1L0JJ+yKajCSBogu/1K47OK0XIbULEINwzt8BN0bLKJTgsO4SafvoIcFm/8/azNSmUK7poo1is1AtL3ApE9Qj3vw4BCnM+dXzM/HjC1Hk4L2VFeecWygJL1S2Qv6K2gLRLNBNUCTtVRg9OVKxXkAele78nopZCujFxGMlse6cvx9VEv6G4HrTwxBp6TO/KDs26NHEkaBFu7JDywIAMEXv/wEslf+VTPb8RCDIxPoVA5eDwVCdrj9yZhQ1VpVQ9rm9BTQCyPDiTjAmdA7hfg7P74woFXwh1wjkitRK6zgTaMoGXzpavTN225E/CxZpPmZXdWRKatdO4aDKfe/i/yS/KGMxZSC3fRbhF5TsKDFPApq/48j/JICrSOrzzw
 hlEnPdvz
 OfgMkheV7YyGiDooTzTRrTGQOUj9LGIUevonL+QyexS9v7dhRo5F8oN0YAV+B4xTG0888MMpNfD1ox6WOei5MCa4hwl0pFOx9jF91orqmfV1DggqSSAYQJQF3K1cW1u3zpxCCdTj743En2chOcd5M8lDvb8Ut1xrhxYegVV/DoMPtsylcEznGfNWO7KC3TWMNqCkRTabeXkoMHcOByz1RY/i86c7wXO1Q4gdzz4Vy1ldoqFOWksWBhd9JlLx5MonREr2TQMtaUqQ54GTz2p1Yxph2tOiJer8oGLHy2nwgVOcdegbpAKYQL9VZc0kbWGxNmZ0kYtftlRwrJayE6slitxGS40n+Q/XribLYdNSgxXV29AhztH0sHcm6iOQcJNd6dgIR+m7JhGt/u989CX/Bdfftet2c/LnCiWSvFkH+v8658M96dvuc2CP0SgEKUrRObIoYUSJB2hnOkg8lycd/p5GSRPNXTu/cnuNa
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > >> This keeps populate and free in sync and restores the previous
> > >> behavior (the out-of-range chunk is rejected at memremap time).
> > >> 
> > >> Please note that this will still trigger a warning, now at memremap
> > >> time instead of memunmap time.
> 
> Andrew picked the series already up,

Well, not officially ;).  That's why I suppressed the added-to-mm email
storm.  I added it to mm-new then forgot to comment the series out when
rebuilding and pushing.

It's super late in the cycle but this series seems important.

I'm planning on getting all of mm.git's MM material over to David in
the next few days.

It's presently looking like I'll have to accumulate a little pile of MM
material for the second week of the merge window so we can squeeze this
material into that, if you feel it's important?

> I don't want to cause more curn

Churn is a way of life ;)

I do think a v2 series is needed, please - something which does oops at boot!

