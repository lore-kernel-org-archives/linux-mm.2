Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03992606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 05:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uOGK8b5m
Received: by kanga.kvack.org (Postfix)
	id E79C36B05B2; Mon, 14 Dec 2026 00:59:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E04996B05B3; Mon, 14 Dec 2026 00:59:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCCB66B05B5; Mon, 14 Dec 2026 00:59:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A654B6B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:59:56 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 043E1120266
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:59:55 +0000 (UTC)
X-FDA: 85541537592.06.659FA57
Received: from mta1.migadu.com (out-132.mta1.migadu.com [95.215.58.132])
	by imf26.hostedemail.com (Postfix) with ESMTP id CF3A5140004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:59:53 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uOGK8b5m;
	spf=pass (imf26.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.132 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797227994;
	b=F/QKZzLGkjvCBtajMH1BjexPGEoEbIGJTv+dzLKtNL+Hz3OH9qwIvYVfoD2ywkp2kTV+hB
	xLWYJ7f6ox4tmj3dAlS5OSbqdQxR8TZnxgIDmMW/QlWegKVLWPf6pSVRyoeP/uX1pntNfS
	N9n7MrrUzHghlph/MK+Z7L7X5CJVdDs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797227994;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mOnRUmZrHaAbA2mV94QIBnpMaUTqNo9Rlysv9UTGFvU=;
	b=xPXs7t187gpxZ1E9NuyyOLafL27lHsw6+YNQr6yK1lCj3z53JLySshXriWsKv2NxF1XKIf
	q6SY/SK/HILlAgHWmUu8pZe5e5sYC3NAKTv/7uYoRWkOIvY1mUfsYdK/rNvwTf2rpiY+IY
	1FVqt64VfN2aZp/KyBGP3fZmsn7xV/A=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uOGK8b5m;
	spf=pass (imf26.hostedemail.com: domain of baoquan.he@linux.dev designates 95.215.58.132 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=PmJHC92CUVsD8GmI8J3myQs94yjKT9R9+uGAlBR/vvI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797227992; v=1; x=1797832792;
 b=uOGK8b5meS9VXYNFwC3YyXZzR7ctimzyuvDfaGlPLFFGDWdDAptIjpf22s6CGL7R7AJqyvXy
 LyLZTy5xtFg/HNY81VoYI74gfBByGpRvMbfgTEN510/f+SYw2djU/+qJb8qzjHOvnBP82aRNxKL
 dRHhku+m5z7sop7R6w90pp98=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id f334ad6c1333dad0;
	Mon, 14 Dec 2026 05:59:52 +0000
X-Mizu-Trace-ID: f334ad6c1333dad0
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 13:59:48 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, david@kernel.org,
	kasong@tencent.com, ljs@kernel.org, qi.zheng@linux.dev,
	shakeel.butt@linux.dev, axelrasmussen@google.com,
	yuanchu@google.com, weixugc@google.com,
	baolin.wang@linux.alibaba.com, liam@infradead.org,
	vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
	riel@surriel.com, harry@kernel.org, jannh@google.com,
	lance.yang@linux.dev, hannes@cmpxchg.org,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: Re: [PATCH v6 2/4] mm/mglru: add PUD-level Bloom filter state and
 generic helpers
Message-ID: <ax-F1AVZuPpxMVLY@fedora>
References: <20261127061630.11290-1-baoquan.he@linux.dev>
 <20261127061630.11290-3-baoquan.he@linux.dev>
 <CAGsJ_4y1QkHph7MqgDLbfrrdkZkNiC79_U0hc8W8qMZABuCLTw@mail.gmail.com>
 <axoIR6qmK_2id9J1@fedora>
 <CAGsJ_4zXADN8h36DUeXt0VLh_X1DhYUAXMcN-oPquiaEfYQcQw@mail.gmail.com>
 <axo47ArjbHA9Yt-c@fedora>
 <CAGsJ_4y+bh3H9jOTH9G6ChSLRffS+zqdo9bg9-Ovu1wd=52yhg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4y+bh3H9jOTH9G6ChSLRffS+zqdo9bg9-Ovu1wd=52yhg@mail.gmail.com>
X-Stat-Signature: fz4i6orsayeximebxworio8ti1rckmb7
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CF3A5140004
X-Rspamd-Server: rspam01
X-HE-Tag: 1797227993-774621
X-HE-Meta: U2FsdGVkX19A3T+Lue4fP8liW9LEkma3Itob6oHfbvxo8tqj1bb81yRXvnXgIshZ9Dp4fc1jIS+SWatuPEfExuhryM2Al3riKxCaAOiVWicf4SLu16WhkIwzlAcQl/hQLRQmWnetSsj5Fjh2YxUhv/8L+e88gjRcdoyRipUWPDMTIEJhCm7lNlGS+69wm9kO8meDSw62IOAf9Y6WwR3OIZsv7ZQudKB7ekF34MvHf4CplmSuProofnfiXkWCe0jwZxFZaoie+aJjdc7sTOjDIKYRBXEwGJMUzQIrEM2ZtwPQtZ9ZI/2xD3FFVC0MC7rHPm108Vg/zkjTcZg8IKENQzteIREjiCHj+4updoIn+WmFbf3WJCeeO8mFgdCXJaHNpmbMQENL8r6cHj8D/LPUCblxiQSvuHcsfS52GLnywxhuGvE4fCul72JP1tv66j4fwgC5SsAF1VB0sRy6QOf0Wtfi7B+XW06YhYFBdWbDNSntZG+pXhD8kVBd2Yh+qBGUM+CHju7pzWAgnjmPtzZYT1vAF+NS7914R46B0+cAv4QvrejsCUrmKoS+bOun+s6h6yDXALlnG0LgsGYKqWouv6bCuOcerbs86T02j8enO58pqxNhdxlZhQ+01YKqzKgl5Q3kPxBro+2kT49tKB5cFjA+UzOYSddfPCMlDYMJDVMZ5sfp9CbK7ck+P2/4wMznY7GSrj9V+xLu87GeHtBg9FiCVADstkLOW1sNLhj9XsYNMH1YDfQYS5m1IMZVQZAh69q+JHCsg6+jPLUhHGJ8Aiw1yaFJS2/fqA8LE6LWUhfIuNs5LF8GwnC+qPueRvuM+8ToZZXL5scDZBGgHiZ2YKPUUoCh15OsK+NSepRd6EjvePVI+9z4T5e9R3kbg2at8OWw30y8PKThuRXkuiZRXbtByfJqtdiF5GPagsJS/wpweJhEfF9dSRBkljDmkxRkp8C5XbAT8AgdIVFvgNC
 3QtxYoAD
 DZnj7nZR+0+P6KdFJH//TBULFWAeoBb7N9dAQyCrej+4nsuZkSUVxVdQFheZn33Q4pFPbJoQCzkDBa39CA4B9mLNx0i16yYnX5z4Riiqrt+JqjRuxPC3U4D2suZP+cgOrIfz31E9A5S+np9ob0tAhuNQL3p/9UUVpDnxykhx9sIlKw7p2lRzq+kLK5nczjk3p4NOR8MaE9O3iEOwEXIrHg4/KnN5mPiIbR3MbOSLBcSwRngCnDDQTs5cSQZF5nzmvGvXMNZMf3tC3OFU66bRk9AYTKObfdpfU38NzcNo6EprnjGRxkNaLRs89izjJRdOh2fF5QhjZ99ssmc14gmXgDVbhvkYPZdNYR6q5zRqRyvhtZkhzvyLOMcfAsEl4xjIaGreF4EyBJNM6/dfsJ5r5geRiO8Y4nvs8PdGoTeV7wWuY4PSv7Cqnaf56IqWxljQU8B3fMTtac2AWFGE1SzB0kAyeH1UyzUo3mTwgQQ9saX/fB7t4M77w09Qq5dsqi5bjRglO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 at 04:34pm, Barry Song wrote:
> On Thu, Dec 10, 2026 at 1:32 PM Baoquan He <baoquan.he@linux.dev> wrote:
> [...]
> 
> > > >
> > > > 512 B is still twice the 256 B you suggested. If that matters, a shift 11
> > > > rung (256 B) is a one line change to the tier table. But I would suggest
> > > > keeping it as is because PUD false positive is more expensive then PMD,
> > > > it will cost 512 PMD walks.
> > >
> > > Sounds good to me. Perhaps we could start by hardcoding the PUD
> > > Bloom filter shift to 12 in this patchset and revisit your
> > > follow-up proposal once this series has landed?
> >
> > Unless you are only interested in this patchset, but exclude that
> > scaling Bloom filter size patch, I suppose both of them can be posted
> > and picked after 7.5 merge window. If it's that case, I can hard code it
> > to 12. I have no strong preference in both way though, just need write
> > down the reason in commit log and change log.
> 
> I'm interested in both patchsets. I just think it would be good
> to make sure the first patchset can stand on its own in a kernel
> release with minimal memory and CPU overhead, regardless of when
> the second patchset lands.

Makes sense to me, I will change it to 12 as you suggested in v7,
thanks.

> 
> Since the second patchset is a bit more involved (dynamic sizing,
> Jenkins hashing, etc.), I guess it would make our lives easier if
> the first one could land without relying on the optimizations in
> the second.
> 
> Thanks,
> Barry

