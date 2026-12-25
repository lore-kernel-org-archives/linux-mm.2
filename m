Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E927E606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 02:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NaQ5UydV
Received: by kanga.kvack.org (Postfix)
	id C9A536B00EF; Thu, 24 Dec 2026 21:45:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C74066B05B0; Thu, 24 Dec 2026 21:45:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B88656B05B2; Thu, 24 Dec 2026 21:45:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8FD636B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 21:45:53 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D87471606E2
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 02:45:52 +0000 (UTC)
X-FDA: 85580965344.27.C6F4565
Received: from out-117.mta0.migadu.com (out-117.mta0.migadu.com [91.218.175.117])
	by imf18.hostedemail.com (Postfix) with ESMTP id 9274B1C0006
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 02:45:50 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=NaQ5UydV;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.117 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798166751;
	b=Ja9uIsEo3cR4lMKGIey4T/vOaPZ7bTRSMg2h5WxkSfX311rj0g4GwhYBNJD8GtvmTQCpOR
	JTid3Z3gqokDk0Xw8Vm9C3e6hHAsv2K9QdgqOQfFByS9istm/3m1lsL3/oMrAoyfF+UtLf
	2lNDCu74E/Zih59xiLR3u5i5xTT+jVQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798166751;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WSzSYStktIO9Q6DVzNON6nGRV2jZ6Y+OvJjomukSsTE=;
	b=14p+i4ba/s6SCWhfG9cem9/e1Of+sCw5a4W37j9xivL/ieEbVsoRka+3z16uDPFskW2SHf
	euED8eztr95rZapqm/7+x1EXSjpITik7wVDolnexvaHqe1BPk6/hNtGwmCudGu3nWSDvut
	g57lU7ETn3Aw1Qz22jRjFam/NYAvTwg=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=NaQ5UydV;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of hui.zhu@linux.dev designates 91.218.175.117 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=+M+MAZqjOPGfBokzlcqUbd3/zUbsYqneCVEBWtYBy5U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798166749; v=1; x=1798771549;
 b=NaQ5UydV2Bcmjiv09Qmao/EcIDtkfsXfLQ44sJeazMVv9T0uhAJ1QfXfUfatDbIxQHKz64le
 fn7ENPnAaiJMLmlzctK/0ZN5k3OFYYdljZEf5gKi/UWNyTzJrQsTbFY53yq5jKwKsL2ak/bHGOP
 h3LpGs18xsYw3OMnc5xtKMWc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7253cce4cd82f54d;
	Fri, 25 Dec 2026 02:45:48 +0000
X-Mizu-Trace-ID: 7253cce4cd82f54d
X-Migadu-Flow: FLOW_OUT
Message-ID: <792eae1f-5b67-457b-83a0-21f1a8a6ae80@linux.dev>
Date: Fri, 25 Dec 2026 10:45:42 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (macOS/Intel)
Subject: Re: [PATCH] mm: vmscan: hardcode MIN_LRU_BATCH in evict_folio_lists()
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Baoquan He
 <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Koichiro Den <koichiro.den@canonical.com>, Yuanchu Xie <yuanchu@google.com>,
 linux-mm@kvack.org, Hui Zhu <zhuhui@kylinos.cn>
References: <20261224082902.65005-1-hui.zhu@linux.dev>
 <CAGsJ_4yfg2pZUPOgrjdfJ2euJAd=5wqFvJZ=vXcY2b92CvvSfQ@mail.gmail.com>
 <CAGsJ_4xCiMg52nw46GabVrjxBsTUP4T92VqEveKWnfvR=YH_EA@mail.gmail.com>
Content-Language: en-US
From: Hui Zhu <hui.zhu@linux.dev>
In-Reply-To: <CAGsJ_4xCiMg52nw46GabVrjxBsTUP4T92VqEveKWnfvR=YH_EA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: q3ss7zd9okp3x4no7uy8us6ukq7b4qf1
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9274B1C0006
X-Rspamd-Server: rspam07
X-HE-Tag: 1798166750-490205
X-HE-Meta: U2FsdGVkX19yWnDO6aZkrQ6L9433Gd+mHAtTGnunJPHL0Qc3aNJ5KbhqBW3Fks3nPPiIFViV0JlWZVPFgMioMHheLLxdBhtRtv76vefWuB91TgrYaLLi9K/bGF/ly3k+SY275x0lXJVTtS8soSuv91umSG8T+Jf0E1d0Xk7cl1EJiptPVfrBJ6ZLVdmLzIsDS70zF/w0dpSvh6nI5DQgdFhL2arzuxUnChQ38erUIhYyjxmmb2olwKaDCT1W6Drh+I6QcMRNYMEEuMZXp79GpoNFD+uIvOArxVNd6ksUYwFN5meXncfp1++eED1oQb7bVJK+GJpn/YHXquIShkYwhUS+PipxWa4jmnTv/lvBrkHO63iROToy0W6BSFIktwHrTl/Slg21SeFlwNFC1r7Q90Yk0XBfTu2QVzCah6xK8ssm5ptvPW62rSPbSByC6YK2hbi/y33eAtqVmCk4OVlJ9+2ceAUdwpYcwid4fKfI7S35tEyCevkLEaf2pLQC2rd63uzSfmCoqANrhnvZinx1UsuHRF1Ax4PXDg7nx4cWRwozakd1s87Ib1rGtNgaLL/xGsNC2O17V5Oy5QXrIMyXR5rsv35lwQP2/AM1VR7JXWCxY4NMIHdWMScAoUuinquSGG/zBLKz5GiS5wyUBNAji7HghNi8pJo4CegW4yT/yyOt5bs9AbH3SJdgvm6hLWqTAy0ptZo+whyA6MEvCTO6u+OsfEO6nkitP+KrtvXamUe9xwcl/FNL+6LwSd93gqS1zg23CjcmYyHvAhA7poI/ytZyBmdNcRTTNB+krvWDPckqoWp/4NISa2EreMzDPWY9FL1l3BgYdoJP/tTETCfu/HKBe797J98sgAcWO6AyQy8O0wqgl3xLeSAdlBP7HacJsRkim9+jz+7JpU0lHdaorGRTdwmkRqzvE5O44aPBbWb78NILgGBeDikQr4F5cQ0QAByp7cagDTG99aDE43J
 gsstPItc
 M2dhEEZd4pw7vY9mvtYvfW/a4s09QTHr1xEuE7CksDPGxLoJlZoJ5H9AR86s2/3MiS6E6tIcS0lFIRk0w4e0y6Z9hD5iweObNn/SNACzuCfqFJ4OgWl0+mu8l7ahZttmQ+vDA9plGTmjSfcTr13zcp4ms49gJfKSVdz8JzGYIZcGmbw6QPprOeAzevj/K3pioOKfeEqFd/HQ44a7PWFRBE4QSVpbq5e0Tx93LeXpG+QZSfbQXmmYCec9aZPj4s2bwatZ6Zimjig5jgvLN7W3Szs4uozxeIrbajnpTDmzntBDg3Ur1iJL0VOnXFiwLKT2b4e+FH09Kvyo96N2ZEoHXHRF7EXY8U8Iwj09VJFxict8GrnpKuxB0fMahJzamHsMYXdT0r/UD8R1epzjswz/CCmCD1fm8KO8bw4+5wixZ5dIBrnl4aQ3V5OWJl2c1IZCurPpd0VXUi+DHyHZuNJ7wDqGPxfoW+nceKeNlDE9M4NFREYpWoCDvvtkg//LU218uieS3na+HrbGLSr5FmviLtJlj4g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

2026/12/24 18:38, Barry Song:
> On Thu, Dec 24, 2026 at 4:52 PM Barry Song <baohua@kernel.org> wrote:
> [...]
>> So I'm fine with the current implementation, but can we change
>> the title to something like:
>>
>> mm/mglru: fix over-reclaim in the debugfs eviction path
>>
>> Also, over-reclaim mainly occurs with large folios. It would be
>> worth highlighting this in the changelog, as you did in v1.
> Sorry, looking at scan_folios() again, I'm not sure reducing the
> scan batch size actually addresses over-reclaim.
>
> Regardless of whether we pass MAX_LRU_BATCH or MIN_LRU_BATCH,
> the number of isolated pages in scan_folios() is already limited
> by:
>
> if (!--remaining || max(isolated, skipped_zone) >= MIN_LRU_BATCH)
>        break;
>
>
> We can still exceed the isolation budget by isolating a large
> folio in either case, but I think that's acceptable. We can't
> strictly limit the number of isolated pages based on nr_to_reclaim,
> as shrink_folio_list() doesn't guarantee that all isolated folios
> will be reclaimed.
>
> What we can do is isolate pages in small batches, such as
> MIN_LRU_BATCH, attempt to reclaim them, and check our progress
> against nr_to_reclaim after shrink_folio_list(). There is no
> guarantee that we will reclaim exactly nr_to_reclaim pages.
>
> Reducing the scan batch size mainly limits the amount of scanning
> under the LRU lock, rather than changing the upper bound on the
> number of pages isolated by scan_folios().
>
> So perhaps a more accurate title would be:
>
> mm/mglru: reduce the scan batch size in the debugfs eviction path
>
> or
>
> mm/mglru: unify scan batch sizes across eviction paths
>
> I think we should also remove the discussion of over-reclaim from
> the changelog. The Fixes tag doesn't seem necessary either.
>
> Thanks,
> Barry

Thanks for the careful re-examination. You're right — scan_folios()
already caps isolation at MIN_LRU_BATCH internally, so reducing the
batch size doesn't change the over-reclaim upper bound. The actual
benefit is limiting the scanning phase under lruvec_lock_irq() when
most folios end up in sort_folio(), which with MAX_LRU_BATCH could
keep interrupts disabled for up to 4096 iterations instead of 64.

That said, this is a minor latency improvement for a rarely-used
debugfs interface, not a critical fix. Removing the now-redundant
max_batch parameter from evict_folio_lists() is a small cleanup
benefit on top.

I'll send a v4 with the title changed to "mm/mglru: unify scan batch
sizes across eviction paths", drop the over-reclaim discussion and
the Fixes tag as you suggested.

Best,
Hui


