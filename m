Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D65F3606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 07:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oM8IS+aF
Received: by kanga.kvack.org (Postfix)
	id B41EB6B00EF; Thu,  3 Dec 2026 02:13:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF19E6B05B1; Thu,  3 Dec 2026 02:13:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E01F6B05B2; Thu,  3 Dec 2026 02:13:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 797666B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:13:42 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CCCC31205E4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:13:41 +0000 (UTC)
X-FDA: 85501806642.07.763A51B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 08688140006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:13:38 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=oM8IS+aF;
	dmarc=none;
	spf=pass (imf23.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796282019;
	b=nvla3x5jR5ALUrnLGby17NTsZooAvNyx3gdO9ZKVSAJd3RwustRiRhwtufj6hBNcQzO5Qu
	OnivkepMWKSCOi7fK/EDMkSBKB0D30ix2+6qWFxC6LHkODB0GRmmWChlwnE0lokY0rK0o8
	+mkiytIavuGpg5pmUHR4//N6MAMsy0k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796282019;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q2q/lJ/8MrVH2m/mlIkzjIjVgsgU79m2pRKG00giEYs=;
	b=Gl7kYWLJTCZeEa6FJTYbeQZTpB+0Ukc1gcUq0nWiA6diFbfZlqxRXCbIxLzoBbz5encpuH
	w+UMwGUXFrq+pbS/wr37c1xBn41on3uelcUuZh1xwVUYjpUFgKL7QsVHncHG4tiIF04W2p
	fr6T6b2sfBqPx+6wDO8NEHHtqxN/jh0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=oM8IS+aF;
	dmarc=none;
	spf=pass (imf23.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7036B61F52;
	Thu,  3 Dec 2026 07:13:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D08CC1F00893;
	Thu,  3 Dec 2026 07:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796282018;
	bh=Q2q/lJ/8MrVH2m/mlIkzjIjVgsgU79m2pRKG00giEYs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oM8IS+aFf5jjhP6hUtDyeogIQsByRX7dHEwiT+QvigPAyrZZMHPAxLiumgFHpTfTH
	 2xk7ToTihJc1kaandMZ4Mzv+0QDG+u6XZGJshgf026/ZsypMU8sRtGFN9KLPXGXN1d
	 Dcelay628yvODJsFD6XWOuAckyYOeOAI3nQEy/xU=
Date: Wed, 2 Dec 2026 23:13:37 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: syzbot ci <syzbot+cif1b1747c51179b79@syzkaller.appspotmail.com>
Cc: heyheyco@gmail.com, krystianmkaniewski@gmail.com,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, willy@infradead.org, syzbot@lists.linux.dev,
 syzkaller-bugs@googlegroups.com
Subject: Re: [syzbot ci] Re: xarray: fix index jumping backwards in
 xas_find_marked()
Message-Id: <20261202231337.8f42468a1d8d73f14a35af46@linux-foundation.org>
In-Reply-To: <6b111373.3ba11d86.1c9c77.0048.GAE@google.com>
References: <20261126190847.3064508-1-heyheyco@gmail.com>
	<6b111373.3ba11d86.1c9c77.0048.GAE@google.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 9n1e3frubc74e5ummer73xrhbs485o7h
X-Rspamd-Queue-Id: 08688140006
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796282018-900295
X-HE-Meta: U2FsdGVkX1+USarMBh7/LLZ1c3iKynvYxAg5H/eci9Mr88cF4fZZBMOjZPD3TGEeW/VgdGMH9SGqAERX18tp/53ZQvBZGQBIIuE8APSS1+WIXqf5yGcu10VvsScnMQuhAWOGlBJ1OjDawG+kGVnic/1J/RAQfrFRnpG3fEIT4JPoMPUE/Ug0DXIgSxdWqgTq2RqDxfMZbO1mxfkx9o67TDSN8o/AGb9HmxcDfjgGlzLroOR9XR40lol+mfBAgPEVysTSK0c6CH1vllpA8N7Ywd4lSuI1R+6sPJDK80VfKqDPX1crDcRUW6uqnzdlCdea1uxYqYkA/Oh1aFMOg3HyKwC4ROSN5Hgzk1QumtdGckI+xDetCNv7rhjgcBA92f2i0d1IxeY5ZaKsUtg8xH+OsIxLb3whgL7pQU8BtDpdpCUOQpWyyr3/Gu9svj9HrS8Vlh3iIny4+tuLUwKG5JWP1paTlAbN3qCKN5nvmi/u+Ak6N3slFhdc8fzq1UMI4q9ZLkpWPHnw7wF3zPAp8TK5NbQmrc/Fhg20Tlgk7ABvIx0rE/l2xdtFQWrw3XWIwxvExDQsQKu8RhnMlhz/HFDcjOqvIzhlBBRDnB1FoO36RO5XuYOjiqAfBo4QYjsNNz+207rV5hKOcfrsqWWZEg8dcLGJ5yRNOZNDnroFNGTsiyKxXyMiyAYIwVTPI5isRq7lOfMmE+0bZksE5xnRm6UTnYHKizK/ofULdSn48okOlBoLRQDiCtlJlbCcSaDr6jgLadLiQMxmMIiqy7Kxc8GIz0S8dXDlxKg1LDlMUEhHo1ybn350BvB+0VmAKVBEIyBd6t9C28WkGymzM5shi3RddDrCDLBS94/tn8PDhT8NG7tK7All5JOSp5FxLDLZMUCRh+4ev9lUV56UqP/4mIXjszQ7Amf/fkSHAeh1hHN/V9kA8aPaeLKdpwp19mDNGd2JBiWeZUXHwIr1fXVadzO
 N+LkrcC4
 AJJdaIcZ2nDT/MVXdXAd2W9w6ZWjONE0C3W2wKjPvUuHxW4PqtEHj0LCrOt5iNpWeY6UxtKh3rKX60m7I/fdiRMlpyAXh11j4F3QEyNkGu3b3PCmC0ZsBzcEDzPJH6JTJ3Qx458vJG2P1YaDfjMhKQvAaJAnzncqX6FjO34R/oA4pJlFKesiBBRjMg6r0H6Kr4tXorefwa9i/CZCBZRzhWEyGogVhnxFwCdM9TZ+/E3CmB7VGYYdUMtsQ3TtW1DutKg0TZwvl2fXI4m/jcn7XgwtIiEJQBWojw+4upegSNjt4S2DJnQpCyEj6q19uxnBA/F7uhh1A7FbY6Xr+VYEWtrdfekkzWj4WSI4QaNuYnbgJbHybcPw6MBAyu1uMRl7+VyHb0wiZRrtmyu2QjxjwAA7DR8zbtto6ABRUSTZY8yKPC+x3OINbrGXGXmvNvlIoYB4yGdfL2BZ35BtIl3iYq8xirqtuYnnHYZvovGAkY+WAo29MoI+2D9VNNp1OKX0vp1QnTy1SoKSO5DuDR839KFhFkLhZD6eZxBM2nDy3BSHyvAE6pI9nJeyAVj8HoGd1721xKSyvwVamNqryHviPhcnZNGneunU8xfiHg2rXgwPD+3ocXJNojScOWbFoIkU4UvFx+szvpY09HrNQGmH0fukp6kO/WkVqUaWk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 23:00:03 -0800 syzbot ci <syzbot+cif1b1747c51179b79@syzkaller.appspotmail.com> wrote:

> syzbot ci has tested the following series
> 
> [v2] xarray: fix index jumping backwards in xas_find_marked()

That's the v2 patch.  mm-new has v3.



