Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96858606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 05:42:50 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id B72EF6B00EF; Tue,  8 Dec 2026 00:42:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B23646B05B0; Tue,  8 Dec 2026 00:42:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A39816B05B1; Tue,  8 Dec 2026 00:42:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 88E886B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:42:49 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 196CF403AD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:42:49 +0000 (UTC)
X-FDA: 85519721658.18.85CEDF0
Received: from lgeamrelo13.lge.com (lgeamrelo13.lge.com [156.147.23.53])
	by imf21.hostedemail.com (Postfix) with ESMTP id 2AD991C000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:42:45 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=none;
	spf=pass (imf21.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.53 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796708567;
	b=QMzK/24ULq71IjVkBlEVtlJkD9UKYKBGbHQUMQ/vTrMpIop4NVz3IEJ+2uxicqB/APcfBa
	q3Wsnx+CbzkyuhhpT1VFkpN/2wqKzzMI7uwNprv3NMhUESp646zeMtu6R2DT8T1nFTmXBB
	7AymJIXMBFYsKfYPQb8chOiNsB8K9Bc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796708567;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JkieLTEbctuhvTXXa20wjfNmy3VYuuAkDLNjpQmlsXk=;
	b=MVwTZmiBaksztpfSuqDtPg77dq0Uhu3+0Fn7ZyHzfoZZL9R5k3z+S4AWexlMPO5LXQSsx9
	gOHpDj4pwYzNpqTBULyZNh6GYaHCDOuYnt6876ibP2XvHzhLEa23f9pJES23L1fl+kjUC0
	tzLiyumz2chD1HQ8/pIbWbqCWrU2k7w=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=none;
	spf=pass (imf21.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.23.53 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
Received: from unknown (HELO lgeamrelo02.lge.com) (156.147.1.126)
	by 156.147.23.53 with ESMTP; 8 Dec 2026 14:42:40 +0900
X-Original-SENDERIP: 156.147.1.126
X-Original-MAILFROM: youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330) (10.177.112.156)
	by 156.147.1.126 with ESMTP; 8 Dec 2026 14:42:40 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
Date: Tue, 8 Dec 2026 14:42:40 +0900
From: Youngjun Park <youngjun.park@lge.com>
To: lianux.mm@gmail.com
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 0/3] mm/swap: swap tier phase 1: priority as tier,
 per-cgroup via debugfs
Message-ID: <axeY0OUHGZzyslSa@yjaykim-PowerEdge-T330>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
 <CAD1ZK4bcNz72oWxpOTp46iNUY-e2c_hjLkBzjDTXtWtTUPkEqw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAD1ZK4bcNz72oWxpOTp46iNUY-e2c_hjLkBzjDTXtWtTUPkEqw@mail.gmail.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2AD991C000B
X-Rspam-User:
X-Stat-Signature: c9w8mczmgren3oxhjzfjqmkw41tqike1
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796708565-609717
X-HE-Meta: U2FsdGVkX18NLKHVp68tC0Aq/eE3ejjN0Z8Rtr09O2Whfm91EppTq2dNORtkQYr8U7XfBh1aRHYD15wFseG6Setd/7eaosgL/1FPZj2okzdh4IG4279hjKdrMGQvbCFP4H6l7Zl9MiSIRuRbwHSPZ/Bgw7MvPfaXu/HOWBOL+2Q7LkbgF0z63FnwcgEVgofSTW0nVnUt57WbVDmXuSXw+97pMaZSpW3mqTIyzAQLGarOcVpfCHePxrXKaw17ABLcpZOi9nP+86AbdB+z4RqaCqCc8GYJHZWs5fA2mhtGU1I+kJ86cPPEmbOYH/iR3bd0dbgHGfuDSRdqs7oKZdsNa4w9hsl3KSXU8rOAQgjANuGxbmCVk3dex9ywbWGEQVcbYV/gLgd6h7Ez6Tf1zjADoCWH8vMxHrwwM5Yq9ACbyXvoM19LKy+UDlB0VKaMSYMJSlw2QRIE/U5bjF3m7AVONdv8JTfAfCqVDTvd9FAJTsXbKeL0uumxMTSGW0lEBekL/8pvjKA3RW39TvozXKk0WirFkiadDxJ5GjJ5d8QNH7iPTwt5JBYF1HaGsGO+nky8T0cZunSzAhTc5RWYmzJC8/cFtgeVH8zROhhJilKLl5kRgYIgIvvu3Sotw2v0nBtl+pMw2FDbv4KWsDHh/stnYfUYqNMIeOA6w5X2lk1RqShKLHic0b+PUHhO4NSO49lsKSEnqdjFNKw9hrb1W1r+/eYeclQqhbg9a/AFhHHWh+eqDTS98329CqCThcmJOqsxK+AIYWr3NX5d/D/k31+WxlOSg5FA6336fpTLXOo0ccpCiBGoH8htDl5X3rkm9AKNYiDnmvyx/uYPK+vsRhEo2yeUkTOAKq4FhX3p0bCExwGTiI7PoEOh/MiItTsuuSbO67ldSl3HAUBEd2cYT67/Xv9XCWAhnSPZ576AWX9xMC+1HSLxYI0THWzeKdv8fNt5XeQiMNNoa5nwL+HiEAr
 hcC+wZhW
 72JGVrldQ57xBctoNzsX8m5Q3w7c9cDhB3gWX8kM0Z4fupWFToN3ivbVEOG2dpHwMHbL4YrjmdKUmEfD34yP3bRfkJiPZFLNV9JhyPhDpuAKYR7P5nuYGIb3XTB52Q0DjqQC9dIQbi55+W3kWcXiunN9xx3PtTe9mhifibOzU464MQoNq5I9qDQ2k3kbSd/LcmTtJPD+DhRuF4VntQmkvK+3ZlwqKA+rjiF6YngRIaxRSWaRhI6dbAeMMErJqd7l4ay/8GAvFIun6c+q+GtYJwpfmZQN+d2zl+mioJlXiB2aIuDsK1WMdvsFodBOwEN1MN+GD6bDfADHTixeerT3And3Azo4vaL1ykwdlyD7AxwXz9QrXb6Gdi9x6Z64MqyYvgjm5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 06:54:05PM -0800, lianux.mm@gmail.com wrote:
> Hi Youngjun,
> 
> On Wed, Dec 02, 2026 at 05:48:23PM +0900, Youngjun Park wrote:
> > The swap queue of the per-priority allocation series [6] is such a
> > per-priority group. I think that concept could become the swap tier, if
> > the discussion goes that way. Kairui, Chris, Lian, what do you think?
> 
> I like the idea of treating devices at the same priority as one swap
> tier.

Hi Lian 

Thanks for the review :)

Yeah IMHO, I think multiple priorities does not need to live in a single tier.

> Chris has put together an initial array implementation. I'll follow up
> with him soon and rework the queue for v6. Chris, Kairui, I'd like to
> hear your thoughts on how the two series fit together.
> > Whichever lands first, I can rebase on the other.
> 
> That works for me. I'll follow your revisions and help with the rebase
> whichever series lands first.

Thanks for consideration also.

Youngjun

