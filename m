Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84582606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8KcjXKJ
Received: by kanga.kvack.org (Postfix)
	id 7DDD66B084E; Thu, 10 Dec 2026 09:00:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 78E506B084F; Thu, 10 Dec 2026 09:00:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 67CE26B0850; Thu, 10 Dec 2026 09:00:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 417046B084E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:00:47 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AF034A8349
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:00:46 +0000 (UTC)
X-FDA: 85528234092.01.62CED36
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id B263240025
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:00:44 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j8KcjXKJ;
	spf=pass (imf12.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796911245;
	b=ONh1DaX5lVcKT4Zmo7UtjyD+iwsbBQfTx5n5K7mVQ2ofUoi0quB3jANoIY7NxuWeiy3djm
	fU9Mg+230NRfSLbaSHFKk/nAUja3Zk86ko8NzGs2P6DNbPR3iNcSJN0aytU04bEIj1Yftj
	cI/IU2cTKkcndzAJCsfZyqad2IQYFug=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796911245;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2zU3CewdbO475t829acyseJWtcVafI3DX2BAYcrEf+I=;
	b=d8YPBuHHqXh8NPqGZRCZjSwjJ7uXi6zKU2V3QCA6vhx/P/7wFEu8inilzrtUECVSmOp7Hu
	3DbMkzH/4gB4oDTMoq1lZ1Wke+dFssci4VueSLViw6Nb0q+i3MYuM2w/z9vZ5j2wZnzn+R
	gF7E2+A6YoFevfb9kxx2q1Kbqszmwag=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j8KcjXKJ;
	spf=pass (imf12.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D64F42D97;
	Thu, 10 Dec 2026 14:00:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90AE1F00A04;
	Thu, 10 Dec 2026 14:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911243;
	bh=2zU3CewdbO475t829acyseJWtcVafI3DX2BAYcrEf+I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=j8KcjXKJy7DPZ6lnVA0jRyW/3e0srGzsYqZSebmPEXjyA2qLpPKv/EyhgZ5arKADy
	 6xQrkVeHEcmjoBPihoeKL6zfp5oP6ak/zc7JWHOAlrEGGA4+0TeSYvFETCW+vmWOwY
	 uPnfuA9qSymvFYxk1DjI3/CGGLDJzR4hekMgBCDJd4xVteAD0j4zn0Th9yGRqTib5u
	 teEVc/nUbF7xPBYox7JrfjsUtl8cRJZcW1oRZ45jwRMlVYIcPbeyB4YqWFE6I/W3j/
	 xo20Njy42UuZUl6cOBss7o7cie3XCZfMJOgJInBImcsXH1tmZcSHLzAQf4pQvAZhms
	 F5FhiiPQujuuQ==
Message-ID: <7c53269d-c576-45d6-a43e-2ce489bf9c30@kernel.org>
Date: Thu, 10 Dec 2026 15:00:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v1 1/4] bpf: Add call for selecting kmalloc or
 kmalloc_nolock at call time
Content-Language: en-US
To: Emil Tsalapatis <emil@etsalapatis.com>,
 Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Harry Yoo <harry@kernel.org>,
 bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 daniel@iogearbox.net, Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 linux-rt-devel@lists.linux.dev, Hao Li <hao.li@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org, Ingo Molnar <mingo@redhat.com>,
 Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Waiman Long <longman@redhat.com>, linux-kernel@vger.kernel.org
References: <20261124060357.11700-1-emil@etsalapatis.com>
 <20261124060357.11700-2-emil@etsalapatis.com>
 <DN38HGVL8JHQ.2ZVZQCKFXVA9T@gmail.com> <awWRZ9xCzWLnj_R6@thinkstation>
 <20261125140902.GE2668804@noisy.programming.kicks-ass.net>
 <DN4QLI2XAGO1.2DDIFJ49PNRPS@gmail.com>
 <20261126094403.GA49833@noisy.programming.kicks-ass.net>
 <aecebb39-47c9-4b0f-a076-ac0ddc7724d9@kernel.org>
 <DN5FM9P3X2P0.2IFD5DFBRELP1@gmail.com>
 <3a44dbfb-265f-4749-b411-9491a0bcf8c0@kernel.org>
 <DN5G409Y1VV6.FWWRMP1I8IB1@gmail.com>
 <CABFh=a5qr40EZaUrkdAVohffRebTEJfzTX-1PB=OBSv9csJDUg@mail.gmail.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 xsFNBFZdmxYBEADsw/SiUSjB0dM+vSh95UkgcHjzEVBlby/Fg+g42O7LAEkCYXi/vvq31JTB
 KxRWDHX0R2tgpFDXHnzZcQywawu8eSq0LxzxFNYMvtB7sV1pxYwej2qx9B75qW2plBs+7+YB
 87tMFA+u+L4Z5xAzIimfLD5EKC56kJ1CsXlM8S/LHcmdD9Ctkn3trYDNnat0eoAcfPIP2OZ+
 9oe9IF/R28zmh0ifLXyJQQz5ofdj4bPf8ecEW0rhcqHfTD8k4yK0xxt3xW+6Exqp9n9bydiy
 tcSAw/TahjW6yrA+6JhSBv1v2tIm+itQc073zjSX8OFL51qQVzRFr7H2UQG33lw2QrvHRXqD
 Ot7ViKam7v0Ho9wEWiQOOZlHItOOXFphWb2yq3nzrKe45oWoSgkxKb97MVsQ+q2SYjJRBBH4
 8qKhphADYxkIP6yut/eaj9ImvRUZZRi0DTc8xfnvHGTjKbJzC2xpFcY0DQbZzuwsIZ8OPJCc
 LM4S7mT25NE5kUTG/TKQCk922vRdGVMoLA7dIQrgXnRXtyT61sg8PG4wcfOnuWf8577aXP1x
 6mzw3/jh3F+oSBHb/GcLC7mvWreJifUL2gEdssGfXhGWBo6zLS3qhgtwjay0Jl+kza1lo+Cv
 BB2T79D4WGdDuVa4eOrQ02TxqGN7G0Biz5ZLRSFzQSQwLn8fbwARAQABzSNWbGFzdGltaWwg
 QmFia2EgPHZiYWJrYUBrZXJuZWwub3JnPsLBsAQTAQoAWhYhBKlA1DSZLC6OmRA9UCJPp+fM
 gqZkBQJqFFy6GxSAAAAAAAQADm1hbnUyLDIuNSsxLjEyLDIsMgIbAwUJGtCBUAULCQgHAwUV
 CgkICwUWAgMBAAIeBQIXgAAKCRAiT6fnzIKmZJIUEADFx/tREzUImHrEwVHeSvDFmA7tJysI
 UVrlvrM09E7GIuzphzv7jYmo8n3ANpCczLEVr4G0syYQdTigaZgv3+FQDIIzhKih1IHhu1Ei
 XHlywNWKnQxxQEUNi5Mwx43wQz5XVw9F1A7gtKBKNtfogO511hAbrzagrYajyQacEJ/+sfhZ
 9Da8ltHIXD8pcYaHUfQgEusCgmEd9+KrUwrTbckFKmYq5chuE6yJ4J0EmWknL096jIE6CnzF
 FRslQ3B1UKDjxVsm1ZHfir5NeWszLkTvGFsddFaWTgh8UycESG6VQzKXjjewXu2pG7YQYRpj
 QKm1W5X2TkwWkXRBZTmfmbhxIUMh3+zf5wQ463rSmDN/8v81tdqBtAW6rH/kzg1GvkaTHXn0
 507yEHFzBksk2viAuIxxr7km8+/KARYLIdGtx30EG8cKzAUZOK6WqxtNCsXUJNrVE8CWrCaD
 icoNu7Fs1c5hmPHdSTnU48ce67449DdnO4neLSNhRiGlMHJgfJUmgrxu/hcYeOZ3haWmEQ2w
 uW1Mh01OHi8QZHCEyAbABrPs9GUgccc/4eYXX9hIgxfSkYzn8f+8NuIFPWl/0uTvjgqU29FQ
 SbzOLxHq9439Ox40G5mS5eZXRGxITYR+6TXvRGI6P/264jvflnr/pDGUttaikU+0W+1uxgKH
 cmYbEc7ATQRbGTU1AQgAn0H6UrFiWcovkh6EXVcl+SeqyO6JHOPm+e9Wu0Vw+VIUvXZVUVVQ
 La1PQDUi6j00ChlcR66g9/V0sPIcSutacPKfdKYOBvzd4rlhL8rfrdEsQw5ApZxrA8kYZVMh
 FmBRKAa6wos25moTlMKpCWzTH84+WO5+ziCTsTUZASAToz3RdunTD+vQcHj0GqNTPAHK63sf
 bAB2I0BslZkXkY1RLb/YhuA6E7JyEd2pilZOrIuBGl/5q2qSakgnAVFWFBR/DO27JuAksYnq
 +aH8vI0xGvwn75KqSk4UzAkDzWSmO4ZHuahKtQgZNsMYV+PGayRBX9b9zbldzopoLBdqHc4n
 jQARAQABwsF8BBgBCgAmAhsMFiEEqUDUNJksLo6ZED1QIk+n58yCpmQFAmfIHFQFCRYU6J8A
 CgkQIk+n58yCpmS2PA//bqN1LfcotmArgElsa+0EGZSQlYgK48pm8WAeTXTngudP9IJ4SuKY
 HR5RNjHcBeqN+Me0zxRqYzRb8nGanHEkDyf4Im8DQM8d6vbyU+FcPmG4skud4kgS1zMHnlVd
 SXfSIwKC/hKgdHG8aBV7545Lz9X6Iohea+94wneD0aw/hqF+QWewGZhWJriWAZtvEkzNjQOi
 4U9F/trLten/x7bpphDSnDMKJtITbtzATT1Dq7o7VpIUK1nCTQALMuMjKCdi8OdU/+V+R3O4
 0PXWvX8qrvqYapVbZ+9KqT74FsuB0Ya9uXwgBF2Q6cRuETZk5vqaqKxzqoQZCO8AOz/58j6O
 2RHNy/mZEN+7tJ5Tsq42zVJ4jxsT8b9YplavCMsnBgDeRWhcbYhCyttoL7nYISyWg4kQYZ/P
 wIV3OuNv2f8iKYsxNsRuClOAF82+gvqOy1/1pprFjy8uo2pkoOrb63aOP3vO5VHnRKgra6dq
 NcaZ+c6J4H+nEJGi2SkHAUJz5oBzuThvPudLvPA/SK8sKoM01IRxSihev/S/5WLazXB1PGem
 OCbvzC1IjWJJraxiDJ5IygokapUa2RP7+WBR22skQ3SSl6G107QgWKSyTOGWEaRmV53vxQLV
 jXuCmzSSasTL60zq5yGrT4/DYQVSNEUiUbG4pYekxJujNeEDkUlky0Y=
In-Reply-To: <CABFh=a5qr40EZaUrkdAVohffRebTEJfzTX-1PB=OBSv9csJDUg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B263240025
X-Stat-Signature: i44zj1dqe5met7bg3d8fkjckk5ng8w6e
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796911244-145915
X-HE-Meta: U2FsdGVkX19SEDc38Xn3T8JsTELKmLOcoYlw6nuWDOQ4br6hW42CS0QcUKJEquWt6yMgzz7qWgfRKwJa/sr3mWWIDoDCYfGEyCAA0zBWabGjV4YbK8gvn5Um0SpJkehzZJpmis1zfJQnfn6GBVzN2GAl9D0UI17BvEujr7bs+PKPiuxFKHpacWJyODTkiW7ernogZRWlZggi22D0NbzbSRLUERppNalTz45Z0Ltc3ODhlrjL27QHWhV7t9ZnuHF9EJhgD8Y8Aqw569ZVmeSSJWsJuOb68b/OthfJPoYuopJj4+BDFarHtNlZGEBcYhLEkiSz/e3jJI7tN+jQliXBlZ+rBnKeHgHsS5+UNxk/2ZaGW3NOmWL+2excQJM3sbTzu0uK68b4WMvzF82D6gZ6zCkPTHhCOo/KAUbj4eRhwQmCQbGV3ZVi8Eal7qC0G3CvYRey6jehSjKiKSQnzDFOu3GH7orD3DGFlykHo4ZlzI5mhozPmphP0nX8ATkkly9gxp1hbzCjmEPoLTAJMGG3jRhj2b/25d/BmwLK+gq8m/PZsw59CYX0YGvZ1mucoFr1SZD8B3fXdfi3xezOVf4ls5hHC1TFhCwgpNr7OJy/t3I4wo9pbjccNStXIeZ3HkY4VqjP67wGW70mhhT/Vm3yl+pQyDEuK/Bh9MjdYNQighTJuI6BmpuCW1mkdqz6MRdI39yofd86+IKISu472+MIZ82kCGiV96cqYH6XAzBqOtohUhEjOy4ag+hQzBnKtG6wuHtLmQBsmXdquql6uuRz/iX+EBRj3LvhQJhnrH15BklUsxFuxG7NZepkFnT54tp4dl1wbYfUUcudjOEjTK7fc1wCx+n0UKv3HRQf6x+TH+CrpX64EbqI8gElKhf7f/RhLEBN0XWJAuXCXFh8JNzgeXm3OdHKqzvG/kH+19p571BlPI/VP3mp0EK/pZSJ3Cot9JOlrwM2odLloY0LH8L
 LOAZ28o+
 SH91K3VcskqfJLWJzNDXGFQj5IHOfiHz4U/uLVa7ujBhrmaHw7zw2b+SUv/fZG99xtf131Zf+t2rqy/xPXGc7GOnh2D4WKwCSETpv7z36zl8Z3SYpTs9xftedvpb1cAyeg3VtRdD77Lg9b/ZWW/YxBRghpJi5cDUhfsnuYIFK+Q2loJ2LaQ65/XvdiqQ3PZMJP6/mWuw2myX4xDMNmOnap+EQNVwePEH2yo7/Q613wGjuzgdzkdIE+efqWMDja5f8g6tOlt32H7C47Uq/5Poe7jLcr2x1CFIHJIBN1CPqhkaBGdJPAunOAwMzwh5wQ9563FNVkn0Jpwk73IubEg25rwa1KLajw1qtP9z8r5ly3UHXLfz2F/99ggQnS0pEHvJxpgi9FV2k+hp63YQjP0w/wc8WW5KBgPa1uaoPSG5Vt9Fa96R/+kTswgbsBjpHBsVap/HS5S24MCXUxn4obp67SqxgdibC3Q0FLRTkWyiScYrpofcGXpdG0n0Y2Tvtb0X68Y51DMYXR3F0+ZYSu88+vEfP1rDDNNYbPLWNWVepeLzST+5+y7PoBiRr8OkR8cC20NZ0bKsOTVJAI51kxJh6Kq8yzfaanO2/kGrJA1KXpC9DHzFC0fia1ixXxhoNtve0AzhrPBtSBpzGju81FxPrtF1KrTcpGQeo7sgb92NFzpt2lBWJp4aTyMPiVw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 21:30, Emil Tsalapatis wrote:
> On Thu, Nov 26, 2026 at 9:04 PM Alexei Starovoitov
> <alexei.starovoitov@gmail.com> wrote:
>>
>> On Thu, Nov 26, 2026 at 12:45 PM David Hildenbrand (Arm) <david@kernel.org> wrote:
>> >> Which part?
>> >
>> > kmalloc_nolock :)
>>
>> lol. Agree. I guess it is in some ways :)
>>
>> >> I don't see any new concepts of failure modes vs existing code.
>> >
>> > I hope we can sort out the rough edges.
>>
>> 100%
>> That's the goal of this diff. It removes one of this rough edges
>> for user's of kmalloc_nolock().
>> Today it can return NULL when another CPU holds zone->lock
>> or n->list_lock. It took long time to debug in production,
>> since it didn't look like lock contention at all.
>> With this short diff that rouge edge/corner case goes away
>> and spurious NULL returns disappear.
> 
> Following up on this, should we take in the initial BPF-side
> adjustments and look into modifying
> kmalloc_nolock later? Avoiding kmalloc_nolock calls whenever possible

Are these BPF-side adjustments as in the original patch here, or different?

While tracking the context (including being under raw_spin_lock or pi->lock)
would be expensive by the kernel code, could bpf figure that out depending
on where the given hook is attached, and provide that information from
there? Or would that still require annotating all kinds of stuff in the code
and risk missing something?

> and making kmalloc_nolock
> more robust are orthogonal. It makes sense to use the least demanding
> alloc call possible for a
> given BPF call site imo.


