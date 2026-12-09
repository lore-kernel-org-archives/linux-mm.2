Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E620606A320
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aIwVqTQT
Received: by kanga.kvack.org (Postfix)
	id 0A07B6B05B6; Tue,  8 Dec 2026 23:21:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0522F6B05B7; Tue,  8 Dec 2026 23:21:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA95B6B05B8; Tue,  8 Dec 2026 23:21:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C76096B05B6
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:21:08 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9BB33160291
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:21:07 +0000 (UTC)
X-FDA: 85523144574.04.927FA60
Received: from mta0.migadu.com (out-253.mta0.migadu.com [91.218.175.253])
	by imf22.hostedemail.com (Postfix) with ESMTP id 67C00C0009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:21:05 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aIwVqTQT;
	spf=pass (imf22.hostedemail.com: domain of jp.kobryn@linux.dev designates 91.218.175.253 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796790065;
	b=h/MyRPvpFpZEpljwxuVyugW9NNnGutjQERkznuKbS9kVXkI0xBIZFJPzrEn3Tasum6n241
	d1VtAutz/IkZrzWOuaSV4i1L7QrPdnkq1+YT4PaF0qM6vE9xwWHIeTa8f73DtDMMSVAjr5
	RcCXSHN5ZANHxPuIuxJO3deAl3S8rh4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796790065;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Be3fMqztwXO360nLlwjmZ4AQ2D1ARHqVCFU4JV+jUvo=;
	b=fYnSEHthlthBMUnqjSwQqoTYS2qmKLVr9398612gxrsRNq9z1DQuP+XqA0dKGDlGrnhXyP
	Dt3DEQxlONAINWDuKWS4v6VSB4m8Gg9MQv4o1k+gyTnvXgvvZ8BMOfmSQslaYMQd1H1mKx
	aVm9MPBDryFS73PMUXFXe9h6Sof8UfM=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=aIwVqTQT;
	spf=pass (imf22.hostedemail.com: domain of jp.kobryn@linux.dev designates 91.218.175.253 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=7eAKWsBPR7mErhBtKivU6DHmXvS+bVca5MNkAYMVrJw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796790064; v=1; x=1797394864;
 b=aIwVqTQTlFftcmZWr4cdfQ5X0AB/JpZN4/W5oEVwGLxBjvwxkZIxblkMhKWKL2yLhQe/WmDB
 SJ+bK9yIXbTHUXrteSWzlLANd13ur9QO7381PScbb+YSi8imOn8bfYQKX18Y6yaVYeTYUGTCWdb
 YjPWXbFUpCc5uy3VQt34zkh0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id e46513e83d5ce964;
	Wed, 09 Dec 2026 04:21:03 +0000
X-Mizu-Trace-ID: e46513e83d5ce964
X-Migadu-Flow: FLOW_OUT
Message-ID: <21a583c3-2c82-456f-88a1-96b890ec8ef7@linux.dev>
Date: Tue, 8 Dec 2026 20:20:56 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next 0/9] uprobes: Don't stall fork() when mmap_lock
 is busy
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, oleg@redhat.com, peterz@infradead.org,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org,
 jannh@google.com, hughd@google.com, kees@kernel.org, mingo@redhat.com,
 tglx@kernel.org, x86@kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-mm@kvack.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Kelly <martin.kelly@crowdstrike.com>,
 Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com>
 <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
 <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
 <71356bbd-62fa-4bb5-a8ae-9f311f92317b@linux.dev> <axfUOhvGOyDMDWlW@gremlin>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <axfUOhvGOyDMDWlW@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 67C00C0009
X-Rspam-User:
X-Stat-Signature: zmfum1mayy4bzcswskz14x35otkpeoo7
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796790065-741571
X-HE-Meta: U2FsdGVkX1+ypHdoAdWMqsOuixoDaONHIlNV029F07MHHck1pnXHlUnx3HEVfVXOFseV5dgV5fIFSYTmavOsMQ7pSIt2lQUkaNjwXLAKgTfOBaR5U7mev6ihIrL7ULB802O4Udej/n1PfA+Gty3KUruEM4AEELng7+HAfL//sPUvU/2FcjUXKVoMgBWqtMfqbYCZTs715/yKerq+zQiZWJcarffMyVm3YW5EWmNe79dxXnCNXArTwNCjUSxAetYKnebb7DY4DrQABnL3nct/vRI/Zzr3vy7rW7z9hzJVwsE4QXglul6ZycbNZNifddetyoMfDTreLRE4zXulxD6/Q7er8UdCiqGZxwO33wfyzzse301SRphgjF4e3G50/jLHJwp9ACqxiSObparhv/NEclt1wO+Hq3WzEXswx043gzpsJLSBWHJoBpO8Sd49eW1vkmjimn/4/VIl9x1876NmWYVw4Cf1GCfz1ZEWjtSjT6uEwgrdRuPtlSFH/wV8ucZOAi8DF6wgHsx9iSUnmGpaWvLuuYpvJJP3sJkdfWzn1DbWqZhwb6g2QlvsjHsHLTuPi2MH8MaBmIeLo7J3fDhutu+IH9A+HyL2QcQMtKk3u/kzzFkttJBOKzAD0lbc9T9tPSmS7rizObyMNlRWWaqmBJJggF/rbedqo4CXLW2iDhYG9LZQloMz4lZtCSohqCL9Fvv3WkZCI3Q5ZDf2IV4ZPxJfVJKJilb1yvNB9h9HcAr1FtTiqkM44kDioZCCzI3F2SLQItzd0K6sqibixg9kWy2TRQ2z6ELVDa0auSBgXu0+iRNJEJomeKXXQzpHgudjuc3b8qq6nZvcR9i9jSmtoOwHcO6CrAikmJEuV6I7F3qXgfO81k4lPw7gtgjuz1r6dn64WYTI9K97AWrTfZc8JC+e7SmRsnKhFxARt3wZEjqlmBg3IKwv1wdpLWS0h+4nO6c9Puh8/QWOedpTlzo
 ZRwvZU34
 4nhIlYifROztpeYNnyrI7hNC5Ub3VMToP/hdoeU1SR2kMoJxIHxQ0TdCzzg6LOPhGiuXnbqk+kLZqdQSjcDxJIru9/qUkC5Bxf/SeNpgVIaEkOnD3VrB25i03y31VbcYSZL4NXGJzJVcz9WL995rGXT73XB0sk7qEp26uoRwMolDPpmoudCHL/NFR5rtvQCDIyXtTMlpifez1k4ohAHZGYwnmUK2KHCB01l2xxY3wJtBB9e75x2hQrFPhUr4wWTOXZmladinFOZii2TwuqQQLdVqikkdgddBvzyNTs4fFdHC2KJk6TM+yzFFZvK64NK1o6XMbsy3rumYq/q7KT33tiRapDMmZitBOsGgiv39KzNZmPllsC9eyQlX3sc8/SJZYe41ltliZNCjCQ7BINm6IS9W/mER2lgx5fm7lFGs1WRJgjZzK9ct7iHvfz5O3gjb5jJA1vWgcnGiUWsVDJroxHHvW9w7DyCW+IL25dxDynLbbVVjv/T9pqUGb4IS89Su4j82ZHsSs0Bdwi+4Y8p6yXuU2QiyVGoDAGGsYfCt3iPHGutg4q62AN4jZLOU9tvB9XnmQwd2X3SN34v7nUUNW0/m0lEs65A/mmgktCHu7M2kxBm/8NuHIuGR7z6xxLdwz+F+w
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 1:56 AM, Lorenzo Stoakes (ARM) wrote:
> On Mon, Dec 07, 2026 at 10:34:31PM -0800, JP Kobryn (CrowdStrike) wrote:
>> Sounds good. I'll pick this up.
> 
> Please make sure to address the unaddressed feedback from mm people when you do
> though, thanks.
> 
> In general the mm bits don't look to be the right approach for this problem.
> 
Ack. I've been taking the mm feedback into account as I iterate on this.

