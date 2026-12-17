Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17212606A338
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 17:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I4JkKFf0
Received: by kanga.kvack.org (Postfix)
	id CD6D66B05B2; Thu, 17 Dec 2026 12:22:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C80436B05C2; Thu, 17 Dec 2026 12:22:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBD5E6B05C6; Thu, 17 Dec 2026 12:22:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 96BCF6B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:22:42 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2EAD6A7EDC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:22:42 +0000 (UTC)
X-FDA: 85554144564.02.057D184
Received: from mta0.migadu.com (out-238.mta0.migadu.com [91.218.175.238])
	by imf26.hostedemail.com (Postfix) with ESMTP id EA081140012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:22:39 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=I4JkKFf0;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.238 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797528160;
	b=gIyNDUjdGPPKeAE9ceaPR2grXYIsvnJGogIK1qut6tW4wyGsOzlzOSWjVek/XeKN9D3WhN
	xLWj3+Luyo/wOVUj1dvNCNZEccLE33obMLMoFe/BfceuBcUPXaJDkO+8ZwbSiF+wnf5Noq
	AD8lkJKQb1X3lvHbytXVaAeGcJDhcd8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797528160;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qn55dsP3vGNhrnRXjlnmPLzY2rmw0gs9ycKttnxmuuo=;
	b=NZaZCQiCPOw0VIIGrPYdA5kuskfnTtB6JBhAo1zNSI0CzliUeZbYiGZ2VVPISbsRv6RD19
	hmyN7aWWZLl8qMLhz9qMahvPt/W9gB59tKp2vmVaqWh3xRycSPjox+Dlqm6Wu/Ew+ILPkX
	mrgtWucaYtKhuM/MZSw+eJtJvRP9bF0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=I4JkKFf0;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.238 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=xG088Bg+f55YJBSg5Y4mQY5eXUdS+F4cfSnRQbJufkA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797528157; v=1; x=1798132957;
 b=I4JkKFf0OmPUYdgyO2yeJIh2vsk6juMAMfZ/4bkJY0Ae7/2IAdkuw8xcjy1PgAYS/BS8f120
 4lJYYKibWfMYvr0ya5JuhEe7WOW/roP6NYfC3jpRW684JYMoEyqEl+jOwj639UhGjBxss2SGpBK
 kIri8RZTI7JKJV3N3LLBJRe8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 89f13267f0f0affe;
	Thu, 17 Dec 2026 17:22:37 +0000
X-Mizu-Trace-ID: 89f13267f0f0affe
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 09:22:32 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Michal Hocko <mhocko@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, David Rientjes <rientjes@google.com>, linux-mm@kvack.org, 
	LKML <linux-kernel@vger.kernel.org>, Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH] oom: oom patches will be routed through a git tree
Message-ID: <ayQaHTWYG0j9oAkR@linux.dev>
References: <20261217153404.454039-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217153404.454039-1-mhocko@kernel.org>
X-Stat-Signature: zh8zj5mjo6z45bkuci6cben67u8mhe5o
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: EA081140012
X-HE-Tag: 1797528159-631876
X-HE-Meta: U2FsdGVkX195ZZ19LfQaaMJfTT17Bu185Kb0sO/UfmFPK8zrMjKUoVbamhDCeIYQXubHb6NIW64IhPOkX53S6yjcCMW2lyq7wfmHqk3NMDF27gi0jjIzlRUxQ/BCUKqjVYikVr5rutJvlfC5bC/IWWdw5pb84Ynv786gKRQafK9Cc8nSZlSfiUO2uLyMo10CppBtO1ZqZeRjUQL5775gxKa4/pJrbZ3mWC1tuO5exSYnkplgKNrkDx/+zc7/0JE/4f8G1SlRPWRFNOE/QEkiAj4F+iYrmA08wmMs79ZoHFFL2EuENZ7gqAYN8y74zdUUJ60p1mGmSG0PHkH/4Lr23XOrJ/VKOpBTCxYngTKBCifpzM8t3rTxxEznNKBxrykYNxnWzyVb917W2emBAqGQsbqeVqFi+6PA6oX4yeam3XEv1MhIM6aguPxd4YnqEBx0zJk73YTGzHHPhXiE6G77dBPaniObAv+x/e04A74joXWs3SaO/LqofMPkaBhIWY3rJMYvYK96uqr4kPJPy1NowiA9XETdLlclFjY1NboRL00LJJV66IRsrj7aENGmnVsj4KblCPrstJe11QcAmKGwjOiuE9nHk4a7CT1MYT/pb4HnI+KELG1rB/8jeTzKTRpjSfKTnAgajO/x1yYf2KHozhVP/zk1oHmqhT0peyheA82LaYe5CI3sigLBvnqcJBPo7e5uEG5t/G2j/mRf49d8487fSJHSADrL+j18Yi27e1RSe052vTrpLuJ5Z48v8rLKMfJoKGKOZWZOOrANTZJQH3K9FqvNw7h/ZvX3cv0/zFrWnujJecDmse7B1r4fBaLW7E4awi+SYGJswnYOH45MBf4T9++Bzkl9IoNY6GBD0VlfFIBtYryx114c+eeRGXjM5BEsemnyolkf2Xl2fsv+31Me2MKbXxMZlAdnUVWywZOkUlF6gtSlt1OFFZS3wfiCJGDAHcQwOo/fk62fkXH
 7Z8D0Y3Q
 QZGAmuPCOVooEbSY5Kfpi+2kGms16cNBml5vfwT1b7k5Jkvl8gk1K2uyOPXnoF2ycfx5S4gdz4aOn0mkt6U0sTG8o39dmv9KSeVp83Xo4/kX8FE1/tLxGQx1mdT/zdgeg2JLwVWjS/mPF6QAd99wFPlTOLFCifD57/z1kb/iOiSvkd/nZ4wN9OAFgj8yUm9rjyNSyuXE8zcNr492VF5ZmbP2xywjIGKsi7jxP3j910Iv/q54k16CusdlKvK29kQH9TPP8KNBnNkk1koIm9bfm0vYhXDP/CURSM4qwDFGRf5QnqXaG0b0bWuykfXedsNwtoEcn83s+tip5fSUo6FYDkGskmVsKu4jvPqnwAAuCnmE4btbmUu4pLGuGSdUU/x8TQkV9kndJ0oWaLUwHZiQHxz/7ybcyg41crpnbw/mbH+wQKjfWi09kS43TFP0NbQxCpYPdmocIEwxPriNYMflY0sHRm5iFGb/Bmn6x5X69To0nsvG6swZB3z6CWdwCSDLl7FyfB7GG1oD/Sp1/fYNtdWZOviEFQ1GpAublANXAQoW9/Xgnlmke+tsv98B2B1nX9LQ86T5aXy+BfHXGMS+uG4LOFQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 04:34:04PM +0100, Michal Hocko wrote:
> From: Michal Hocko <mhocko@suse.com>
> 
> related changes (those that are covered by "MEMORY MANAGEMENT - OOM KILLER"
> entries) are maintained through a dedicated git branch in the memch git
> tree (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git oom/for-next)
> PRs will then be routed through David's mm tree.
> 
> There are not that many changes to warrant a dedicated tree so this will
> piggy back on the memcg tree I have access to already.
> 
> This is effective since 7.4 release cycle concludes.
> 
> Signed-off-by: Michal Hocko <mhocko@suse.com>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

