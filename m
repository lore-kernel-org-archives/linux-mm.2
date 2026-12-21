Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38EC1606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 09:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fDKvidNl
Received: by kanga.kvack.org (Postfix)
	id 043E56B05B2; Mon, 21 Dec 2026 04:12:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01B356B05B3; Mon, 21 Dec 2026 04:12:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E99C16B05B5; Mon, 21 Dec 2026 04:12:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C302D6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 04:12:14 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 19C82A13B6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:12:14 +0000 (UTC)
X-FDA: 85567423788.11.ED36B48
Received: from mta1.migadu.com (out-151.mta1.migadu.com [95.215.58.151])
	by imf30.hostedemail.com (Postfix) with ESMTP id E0DF480003
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:12:11 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fDKvidNl;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf30.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.151 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797844332;
	b=8ctaO4zWLwaA4g0/tJk/Hxo+BtETYuL8B/TcV1TJjh7pWzoyMMlUBCk6/zPbogwpkUTwCa
	2VVgitZeZKkolfFscWcKXal/miaS58BrqeG70MUU4EDSSVFjPhCOAi+oSbEzYOxE7B6JTx
	Tm9uEdNCGukRRrLwK0TyubgweZHxb1I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797844332;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/fgsitIu9I5Eb19ZfY+txdmtAqPCGG8zSCfzW4RQ5Eg=;
	b=A154dqtOI7cS4ELeKifDll2FCQssRRegYd27ywOF+6orr5xKrQhqBKgLJSK1x5SZAGvSp6
	LJMYB8II+pRByTM8X/uAXL8yz3dNXdsdNCfCFiTPzhX6R0hEN+Ftc/+XZJ8X7Z38pSgxO5
	HRHGmbUpbOHprciZaWbkw+5b2l08ti8=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fDKvidNl;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf30.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.151 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=TH/r7fbu+/qXBrXwwTasLhksaaRrh7QsbmUYbGSpKHI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797844330; v=1; x=1798449130;
 b=fDKvidNlzHAGi5BqllPveEI2y+Gzbld2SbHnMnvm/1OYkFx2JTHAd05ScH4tzMIp5rGkTaeQ
 lmjSHuBLJsBw1CqUy5mqRmnuWXvb/2J4O1hMnbmG1qOQa41s1qH4cGo9uNKlCaiobbvskRODool
 u0GTRCPC5yOgQcxv1iCaCSIQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ce2713b81dbeeec9;
	Mon, 21 Dec 2026 09:12:09 +0000
X-Mizu-Trace-ID: ce2713b81dbeeec9
X-Migadu-Flow: FLOW_OUT
Message-ID: <8800fe26-a61b-463b-9397-6ec16c847529@linux.dev>
Date: Mon, 21 Dec 2026 17:12:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/6] mm/mglru: allow cross-memcg aging and look-around
To: Baoquan He <baoquan.he@linux.dev>, "Barry Song (Xiaomi)"
 <baohua@kernel.org>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org, kasong@tencent.com,
 hannes@cmpxchg.org, qi.zheng@linux.dev, shakeel.butt@linux.dev,
 axelrasmussen@google.com, baolin.wang@linux.alibaba.com, mhocko@kernel.org,
 wangzicheng@honor.com, hanchuanhua802@gmail.com
References: <20261220060245.11903-1-baohua@kernel.org>
 <ayjTX2b031-ROjJx@MiWiFi-R3L-srv>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <ayjTX2b031-ROjJx@MiWiFi-R3L-srv>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: m4xogo6gnk7uckcyejfiid1sj7nrapor
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E0DF480003
X-Rspamd-Server: rspam07
X-HE-Tag: 1797844331-537862
X-HE-Meta: U2FsdGVkX1+AGZQqnwitVoRpOM9x33HAX2+ZF+RxvEbJ4etqYVWLzMFsb93u+tjaRg7+bef3sZDvcZViI/xOH2EQX0Jk53GO+bH0nPr0pHYF1Q5gp7hCBLxuA+V4hw6RhlsOxAmf9xKvdL2GQ8G9AHaXtrKs8ikVzX9LHRuxbd0k4r7iK2wRPFwqTsPJp2+TKpIZHpDqbpQmwZopJQ4T72jvbHBAj8O/dI7A9Rn0gO6LalsgaWCVt2IAp32uq0dx0DIibuOes3nijxxY/NN9duHFfj0UMUr3kaiyitMcgXXovYweIncZk1bNRqggAx8dvycF/FYk6LwkRV7lA6lG9LrIcKf96S6kfzrtMeztHIetNeDZDvlX+i+8FZ8DcX6J3u/clnGtyJ9topoYT7MhusDMmXtZgcsyhOWtcmhxhKQfa0NFF8CVWCGQUhNU4gHDcNTYh56F3/7xzV4DGfJGhL6U9IRREjIo2+x5a2XftP+kyc4OZKvTlk7I5Zk01ZTXZgDJPlSRJaRDYYOnSQBrbMKYEOf3uYmkOsI3hP/LcZkakz54sKq23BFRVsNuCgtPpUoDqWNKSgtSxK4HvIb9YkF7t7YPrByfXygwGqjHMqknckE6MUZO39ImFnXzh/1IX+SywtVoTGFogiK9OBO4HONenIAJh8oBWe+6aWEbAvzFex+PWBAD0m/g0hqMkh6XETeA9fziSeinlOYvRDvzY2/nnZzy8dw0LibfsGHGjyttu02qoo91PPpq7aCp8sQv6FRU/doVjSbYldmBkRq4PXmxf+3bYDVblY8Lx5CTdS0x3LYnNNg54XW1BWvcZ8emgiAEZFqEPC8bJy5FUieb+fbDOVxhhphMuBjwtOJtZF77hYBrSeQU2J2o4VmkBVpjvtFR0OGod/EGwQTQ4Hjcwn0k41cMC40EdFl0F/C/3wz3mmAN96hXRXgRscII81jjwFbbSeDmENTb/qpMt+6
 9KfPfzHw
 7frpNTc7eRdQ/8w/GW9JdXpz5gfsLR5Um7U8umzdfbZiFTB7//STMrNERQXexvRkZlu8yyEesKPCicwU7bnC/5SXB5h+SqUjGvyNg9Bst23sUsscSM6OL7z+JwxB28YITNBzonp5cFJry/qezWHYppo616UcEHrvt9OFwgsNZEYFoeEfkeKWo92FKH/WME+NsH0vDNfy+Mdx650RA7aJRRBUxFGPGNAEPvckCNVs4F/MQvpB2rtxy55K/R3O2ZV6czxaGgEGqrpbb5kjSRq0s6yvkX9bLum2iBPmWnMWVs3t/NCyZdTkJ39VwEDXsAWo5Se1ek4zaI/2IGBiT3AGkTAs2wBc1QrMpHXRfojpdImdAv1egudniG9ViJG5jrcx/5E0OOIFeibYDVkRS31EvhElpvbQ/EwZb9flipY42oggfSMEDbCzlvJ5l6fNu9OF+d4vhL4DEZ+aeNuKwTBjwOYUEKbsZ6WI9YpaFIegHN4KCJrM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/21/2026 3:21 PM, Baoquan He wrote:
> Hi Barry,
> 
> On 12/20/26 at 02:02pm, Barry Song (Xiaomi) wrote:
>> Shared file folios, such as those backing system libraries, can be
>> mapped by hundreds of processes belonging to different memcgs.
>>
>> Currently, both aging and rmap look-around skip folios that do not
>> belong to the lruvec being scanned. As a result, even heavily accessed
>> shared folios may remain in older generations and eventually become
>> eviction candidates, requiring expensive rmap walks to discover their
>> accesses.
>>
>> Observations on Android show that such folios often reach the rmap
>> path with mapcounts in the hundreds, incurring substantial rmap
>> overhead. In approximately 98%+ of these cases, folio_referenced()
>> finds that the folios have indeed been referenced.
>>
>> This series enables cross-memcg access tracking in both aging and
>> rmap look-around, allowing shared folios to be promoted in their
>> owning lruvec regardless of which memcg is being scanned. This helps
>> avoid expensive rmap walks for heavily mapped folios by discovering
>> their accesses through more efficient page table scanning.
>>
>> Barry Song (Xiaomi) (6):
>>    mm/mglru: simplify folio updates in walk_pte_range()
>>    mm/mglru: simplify folio updates in lru_gen_look_around()
>>    mm/mglru: simplify folio updates in walk_pmd_range_locked()
> Move patch 1, 2, 3 to a separate series and add some testing stat?

Agreed. Patch 5 only makes sense after 1-3, so it could go with them,
and patch 4 doesn't depend on patch 6 either.

If it becomes a cleanup series, maybe a couple of other things could fit in:

- walk_pte_range() updates MM_LEAF_TOTAL and MM_LEAF_YOUNG in lockstep
with total and young, so they could be added once at the end instead
of per PTE.

- After 1-3, the PTE loops in walk_pte_range() and
lru_gen_look_around() do the same thing for each batch: get the
folio, batch the PTEs of a large folio, clear the young bits and
update the folio. A shared helper for one batch would avoid the
duplication, and patch 6 would then only need to change one place
for the PTE paths.

-- 
Best regards
Ridong


