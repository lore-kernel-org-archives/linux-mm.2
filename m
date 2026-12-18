Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F943606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 22:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nviSEI1i
Received: by kanga.kvack.org (Postfix)
	id A32966B0636; Fri, 18 Dec 2026 17:00:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E3236B0637; Fri, 18 Dec 2026 17:00:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F9996B0639; Fri, 18 Dec 2026 17:00:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 61C906B0636
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:00:22 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id CED38A87E1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:00:21 +0000 (UTC)
X-FDA: 85558473042.07.C599B59
Received: from mta0.migadu.com (out-17.mta0.migadu.com [91.218.175.17])
	by imf14.hostedemail.com (Postfix) with ESMTP id 701D010001C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:00:19 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=nviSEI1i;
	spf=pass (imf14.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.17 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797631220;
	b=nn6TU6idQRSMb91GvBnuoaU6H+xqzTyGT56lHWfe4yxfk/ZUrqlqggfeDP7v9YOtRY2K5A
	n+sI60ruFWUF5aZudqzRuv+BN1TZhpHqdNk1zzH7I5AvwUJZO7i5Td9PF4MZo6N4QAWt7J
	hlAgB6mXPRWJNoUWWlwqZ+7HqhcDbso=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797631220;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cqpk/mzLpDd6JPQ5+p+pq6oN87bBKKJkiORnxEh4lV0=;
	b=UT4EqrJYYeDNgwA91VW+hWqB/bIswN4ysr0JcW0mubdhCWqa7Pj9pGyNjwQs7u62ig6qSE
	65HBLWh/PbyUQ7gpUMPDZYidbX9Vpqld/WMk0zA7fCUjG3E2SSTU3eLo4a1KJkkYhEOHxE
	DkHuPVGX1N8OfQPTJPVuqNf48l+tbok=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=nviSEI1i;
	spf=pass (imf14.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.17 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=3QgXrBfdm6mxhNB/YJFCxGhOw+uCEeibYJw1e5K1oek=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797631213; v=1; x=1798236013;
 b=nviSEI1i8Q2T7FRwSml9NasOeFDCKbbhgWqg94xx8/X727Bk3WK8BWCWnjoaFlgEE6NxlqcB
 0fjUyeD24ovI7mh5gzucNE5RGgh7k7U3IOjmibDwMGKGsM/J0HAs8yW4c2LIxuRRYS3SVzhATpG
 1+fnbYfGlmHg0Lt9CL25fF88=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 2c52fc4992cc7439;
	Fri, 18 Dec 2026 22:00:08 +0000
X-Mizu-Trace-ID: 2c52fc4992cc7439
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 14:00:01 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>
Subject: Re: [PATCH 01/13] sched/signal: Add helpers for using signal_struct
 to refer to a process
Message-ID: <ayWsz7ZLXFtQz3vN@linux.dev>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-2-tj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215205342.1042564-2-tj@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 701D010001C
X-Rspam-User:
X-Stat-Signature: uniaqfzhxdcybcy1xfhzs9qmycaua4ka
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797631219-217122
X-HE-Meta: U2FsdGVkX19yrc1kDH5UHsT3AS14khuMIRpnowsu1lO7BNN0xGZbppcPxYMseQ9InaFXx7g0OyLVstFAWZlP/FuNAH1NItbKcxBI2XHyeozYbzl9rfZP6sUU8ry0c2ej644I88dhQsRS9k2C1n+SoY7ZxN8xh2WxMChZV77DWY4TFAvimWKwS05z6VvsApntoFL267XtBu3QRljZkcFyr/Q67oKmHJRbCCsr++yh4rjWwSl80cvaMX3WqRSQPLLu9LSUYYys1lb5Egm6ZuiZHo92VvB0nWRO6TsriZIeMXiL6WVTHcDF51iMAj9t/tNP604YruOxdf7ycXF1HTlAr+PnTSZZYjxpHVwhW4YixGXtClFcZsdFa5c6QQVdQVylN1KvpeWevpZ2+b/LnqAUW8r16NvxgjdzXmZrly40Sw38a5QxTQt6TzViXaITWF3J8JhLVzr8u4NfRp8PTKPG+y6UkXbTYuQfdRQz79mbuSZCGkQ38y7jNT73umokASBqK7rQ7iovGO8BY/hvegw5C1lJ/7AYEkUhnadwAjVf1IeAwyGttWQVW3EkMyqA7CPYLYTrIYWI7crOJmd4e2KHgmhLUFsuRrTf2tJrK43VNMjXDd4IMi/1LrmE1rQ8qL/i/21n67hP0zEO682cRkco/jnsNyREgWIS9yei45Xb0IC6WN1gbV6S2nvqvBIOB8LcxBov2yGivzXfzvMx3ziADm8/P9usNAY5/AvADdvn68EsGZLqK7AY2zUrAMOdgxzSiIdKfyZ7GhKTXfN2mrpxzkBS6c/B/QkmHKM79uA+LZEhTlc36CjPz6o+Rn2tQeh1llwaEvFQ+K620OeJ2oaItPQKaNFYswWHntw5sHy8T856qu7NIH8yEpu8+zBXs+9peApwpd5HCtZ3NWcyIxRNGO0lMDAsTjRyU4zFczSCW+XNkdJQrHkQ5sg0towIN4fiXjOMuBYl+Qqw+mGcZY+
 utMGA20Z
 /AZMkILJN5znaRP1ipQFYRkUavrEm/FrsqBcRIyfux5+MfynwcRYf3tA2EJ3XWU25Y1zWeyr5oPhS4MYYqvTx3noTyp6lGnGoTY1VXtXJNOa5pc7/fDjB8MiZeU42vj3CA3PrBm0VZfgL45tJzvLfGOUW1/pFuBA9H+Ph8jXyOVlzc+gk8iyjOTt4WbZwB9OBe+avBEb5PvAnINuaLYRcPquvf0EOkdGcc5UZTDz92YknS70EqgDR6JqTt6bEULISjEDK61bgowI2oy1NxN9EVnhD8L0Mulh5J34nqz/p2VYsGenbX5N4NMWOG6LSw4uKvS6k1PECISYjIvkhzKwPaWJQoTEm7EZEusskrESxZUCIuhVCIksxYvx69Bu/qm3gE3L7kmMY8JSCsQk7WCoCPHAcKOSa6VVhJw63yhD2bC+hqJM0/glSeLVfvSqUqu1ftm/di0rD38L+Ee4/ccubCiox8AZy8VYlfKuLsw49Bl2Rfiy8z8OtK67w6o1iG/V9x2MD7Cru8lwa5CbT/NRdB1NDsY/ij37kySH76VOv9bVRrULc6n5U/iLsocWIfRi1aAMmXgYyFgpUiF9htXBXBHTWIaDsfwemDkP/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 10:53:30AM -1000, Tejun Heo wrote:
> signal_struct is shared by all threads of a process and lasts as long as the
> thread group does, but nothing uses it to refer to a process. Only the tasks
> of the thread group hold references on it, put_signal_struct() is static to
> fork.c, and there is no way to get from one to the leader.
> 
> cgroup is going to track which cgroup a process is in through its
> signal_struct and walk the processes of a cgroup through them. Prepare for
> it by adding the helpers it needs.
> 
> - get_signal_struct() and put_signal_struct(), now available outside fork.c,
>   to pin the signal_struct a walk is at.
> 
> - signal_get_leader() for the leader with a reference, or NULL if it was
>   reaped.
> 
> v2: Use get_pid_task() in signal_get_leader() (Oleg).
> 
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Acked-by: Oleg Nesterov <oleg@redhat.com>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>

