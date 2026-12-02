Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59CF7606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTAUvcvk
Received: by kanga.kvack.org (Postfix)
	id 1C9D26B05EF; Wed,  2 Dec 2026 15:35:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A1A36B0639; Wed,  2 Dec 2026 15:35:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 090966B063D; Wed,  2 Dec 2026 15:35:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8EE976B05EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:35:01 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 31AA81A049A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:35:01 +0000 (UTC)
X-FDA: 85500197202.11.452EC9E
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf09.hostedemail.com (Postfix) with ESMTP id 536E3140003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:34:59 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eTAUvcvk;
	spf=pass (imf09.hostedemail.com: domain of kayracizmeci@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=kayracizmeci@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796243699;
	b=J0Kc/uaZf9mGpqlvyNFTF2AzS0S8VJ2trzsg/csC2KdDddS59ywBL3Jk1z/Om8dLNGcu48
	6J21W79db4FF4UV+0VKk5YMzKBEvhYjIx7h/gHjJSsW92WkQLIU0oisicU/9RGW/qW9+2X
	e1m+Y98V8yl8/h7CWSMPDZ7tXLpPkTU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796243699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o9ALglt4b40bxzS7aeS+zsvQsrvtaEx4CjpYodY+CEQ=;
	b=D24UPAf5rlrsnqEO8vOMbIg/RH4DZ/NfZEb1KvWC4hbtv84Rsi7bXAunzEZUgYLb8Ki5x8
	KNRk886VWa0IYvxz6JRTj4FubCDHUjC30iwPqbKU8wdjkSVuNPh+glCJi1q1LRiSG6au/C
	rgCNzxl1IbTABigRHtse9Oi+TfWNTro=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eTAUvcvk;
	spf=pass (imf09.hostedemail.com: domain of kayracizmeci@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=kayracizmeci@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb66245c51so8511435e9.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 12:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243698; x=1796848498; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o9ALglt4b40bxzS7aeS+zsvQsrvtaEx4CjpYodY+CEQ=;
        b=eTAUvcvklxqBT9AsodsyzC45Zm8WTDZzFw+yr3NJzFkoowVcSGiqN/2PwUIHPuvvj+
         xN4P9MblWLxjQ1Ka8CmLd0OD7H8L/OB0U9mA1BP3OBbTyg6bM/n3I1nB0bd6eNg3thsk
         tVoElkF8CsEkzk6zMGYSYQdbAYArtubm0Eh1Y4I5Q1wO8mwDmS/WQDQ23J+/1lll7C+0
         w1qVxFa/PcLZRc0yoXAUstAXBzSVydayjfzVegG2NgUc7KdRO2VbQjJ0pqP+bJ6Ncqmt
         HOarjD+mr4rb818ralhK40dWXPn5Bkvic36bJFsyHOyiCycB6fhKbvQqyFW8i6g/kHOJ
         DcZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243698; x=1796848498;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9ALglt4b40bxzS7aeS+zsvQsrvtaEx4CjpYodY+CEQ=;
        b=DCmPsOO8IlCo936FFmZze+SmJ0uxYQXEoVcrJHt0LMor+CwB87N0iom8G9XKlBrflK
         OsvkIuzLtVVaK6okxMpFquAFqgG1cYWKXlj8fS1lXAXx3ik4b0WGP7tc8v9rFgHQcqM2
         NWGVUQSCp5FZJ7TznKUuFuRE9ytCHM89nxzdgq+1B6IVIQZu/dBKNPTR1cue9sghqK35
         ddcEMpjkjxepn7MjM8TwVUVKB52ip8tqT0c1oIoMdhT5fNiw2JcSRtrP/pllJJDgbDnw
         u1EluUt8Q/hQZFYDWZ/5BAA2vCjQErILuneFktiloTMfJ0oqJHcTmW+MVmqx8KYj7LqQ
         on3A==
X-Forwarded-Encrypted: i=1; AL+hErFR/ac2MLLq4aYFvyI0VB06BvQhyU9cXSyflJ1t/QB9CSLhqWJpVe+h8kyv8ZXf6dhiy7tMp8lUHg==@kvack.org
X-Gm-Message-State: APuU4Z8eetsGn3mfmLVk+H1NEcvy8OlyoOyz/61y2ptEVhYKb99v/kAD
	HVkLrzsxoSZGuWAsoJlN6oqed2CfJk/sZpI5+6Us5qoP+ofiK17dXo8E
X-Gm-Gg: AZFdTZeM7+fmszOoqlv3Ek3A2WsKZOEWuLldh8SvPtg/db5v2y0SmOsCYXAFMlUyOQm
	0mk657sZHvBoph7lbRq5lvF0PkWbFKpTfM02Lz8OrZQSOIROLBX6sJ2L81is4RiqpOCQKKVd/Lp
	s2V0Wk6Py2pEfQZPbVqtpvy4YmBvVUo5X85oCrzWgWv80HqcmleX3KP/qgyfik+QmXeR7fUv5sO
	/+5RKkLLAaX1O8GqSF2960OX2uCX5anv0Wtu3T7lSh5x8r0LryZrKyJWPBp3wc7tx5ASOCoc79J
	t24f7BB2wO1A6eJMnqhYOBRJZqkL4piU/4SKRlmMFk7tVOvoue6p1sbbdWKGwA9AACf/cqa6xn9
	zpRSW1Ilp5n10PIkc9Qu5epQsC/oVY2gbZEHXHyxtt2Tg2ryu1Y1LXvJ1l1DmBkrWxuyHmMbKfe
	YogI2c5dB69ERwiyq1KjafrytPNmzgPOR2rcoH88Ig02XQnexvsUaLzwEMi+qN7/kI5pjzn9zmW
	FuGeoVBc9IMEUW69WkGkzLUAwOOpsBjqWimEl0OVK/sPzGxe4VTXJQGPMBeGk8uF0fnKICqzvnv
	uO008tu8DHkP4WuUk3MxH0Y5S0ps6Ix2yeDjOcr1XoVaEcPbsxiLYZ4=
X-Received: by 2002:a5d:59c3:0:b0:491:2367:1dca with SMTP id ffacd0b85a97d-4cef750a9femr674620f8f.3.1796243696322;
        Wed, 02 Dec 2026 12:34:56 -0800 (PST)
Received: from scheduler.schedules ([85.100.65.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm46383350f8f.12.2026.12.02.12.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:34:55 -0800 (PST)
Date: Wed, 2 Dec 2026 23:34:52 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v2 0/6] rwsem: priority boost for holders blocking
 high-priority waiters
Message-ID: <axB8mjCnXJpUhJXg@scheduler.schedules>
References: <20261201062738.1047159-1-penghuang@google.com>
 <aw8ixo21YMqkLQe9@scheduler.schedules>
 <20261201211018.41673-1-penghuang@google.com>
 <axA_8qPG-WBr9t0l@scheduler.schedules>
 <20261202174912.648822-1-penghuang@google.com>
 <axBeZylFHcLfAt1u@scheduler.schedules>
 <20261202200435.1156855-1-penghuang@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261202200435.1156855-1-penghuang@google.com>
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-1.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: tx63tebkrgoayuy8z4w7csiqs3b1dajx
X-Rspamd-Queue-Id: 536E3140003
X-HE-Tag: 1796243699-498858
X-HE-Meta: U2FsdGVkX1+f1+z+qCqgmuOyH8iDOLPQKxIom99UuvH4GoIFAQ9zJEr9doBRJmhaqC9TwTZLnzmo2iqhYY6PhBXl3TjmyJCkqNl94Q1V8+1t83Mpm/zsFW/zHUbqLECRMfJzezGBEUdPTf0OP31PvWESjexVHygyx1SxGEJ3XiTqdOTqdehXDhFbNHUrgQskIt2aszKDvt07dG9nC8GJGkrjd/CSY8EtZw59x0CNLfgiQpP4sDFE3qmx0M1kIR7la7ODQRdayv8NtyBQ7pfx+VikXV2bAEkOPavx8luPaCmthDdtB+VxvZQDlgcIgDU/R9wXb3u0T3nlYg1U06kEu4xjcF3DW00Pr2j1FI8VitMotyO0h6xlwNb2nnNmlI8Cw1YAnw12lM8U2sqcKTxdAYmfup5pKQUcK+ew0V9X2OuN3AOs2C4IUxlQ6M0YYUqf2IS4gK7J+2Gc0t1mBVgGexwbgIDh4tHIMQph10RC579XFFvxnwMtNhLhqOhs7CaeEe6nYuj0qH4ODlOTGXj51/clVxWARL18emwKPvK2oj1UINz0012u+RCQPhCM7s7DhVjbr6d2OvKmXYkghEp9czYO9o/FuBDkcRYNOurQYvkbOW3/l6jZkORBC8u3b91aZRPjrvUe74jAJB2LPVcHxn23F0bE5qhAN7jA0yBL+GkKywR0a5RxnzS3NRKwjaQCVhL3OZJdvxeeR8vmcy4a48iWmOjZ+LhiPmx8ZxadCCVz5tOsJ2r51RODlsxRvXaq7ShbUkuuueND7fqaXQYvNBUocNDvTMdPHPT4nlnTPpy9pdbA5yZuDou24Y9pUL+bQc/Nir6megq7+OYGeY1miAGaabcYYEYw2Qrrhb+yYfgXkbfsI1FPBrEfRdPA+6hMj3jKXkp9m7IDmdq3dhA7Bhr9qVNNII+Z48pLVM0xEkeHpi+H6w0VniDrDnUmRRHNwNe08KjjbAflr9W5f5e
 TQLTboXU
 mBFCTo83FVS82zBPwe6+h0zDE0nRwBfxIxznqCqTEnx/Rj1bIbBo5a3uWbKKLNr6g5AnV/S98JtjJGvLpFVpZ1+T1zKhwDXunFFZg9Ej8fmmEgAA6GCfWgR4A/z7N24lhQQsHc2UOU09VL+1t4zgNrpL6mhdNvKyfApEr1eOGE3JGj52poQQfctr74cJFFDU5yMWE41QaaF83lHfe915JEs7eIV5zfIZlIVqOo1pXXQTgnPS7679A57/RfthRGEiZBBa0nbTcl3yBQo0LzG0btrwq3b7oG9FTdhDJx2hAL+nJYFkQAtdrLQYc4NbE/E8hh4ESt0WapGr5bcH3PWnuMxcu0zeR3KxiRNV5HuDhLUky6CVhOi2wADN+MSKRyChM8jGJZS5df2ALhhZjWAi37qXP+xB7GoXa9Stux/3mvUyF98m1VbRYCGAWsXGLHer74eqVq4g9Cxh9CoQ0vcG7UKhxxZLhtA2D6PF5yOL3fPGbaGZzbD02ZLb3k4j7ECa9z2qSsbxMAhk7jaciyLlDgCC+PS8H74WRWQqr7nxqwjbrh/2xfOCaDzFu30Lq2wPmxMllml++VWsEEKhGd/B9oBKFwpuj//wiuqgSKwk9t4Kcjw6KxIICc9Rivw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 12:04:35PM -0800, Peng Huang wrote:
> On Wed, Dec 02, 2026 at 10:18:20PM +0300, Kayra Cizmeci wrote:
> > TB runs on TA's donation (weight) but TA doesn't pay anything
> > to make the donation. Normally on Proxy Exec, TA would pay the bill.
> > While here, TB does. TB is running early because TA wanted to run early,
> > and TA was waiting for it. If TA didn't waited TB there is no reason for
> > TB to run early. IMO, it doesn't makes sense that TA is the only one
> > demanding this, and TB is the one paying the bill.
> 
> Fair point, that's the main accounting difference from PE.
> 
> One way to look at it: in the kernel, rwsems protect shared metadata
> (mmap_lock, i_rwsem, etc.) rather than RPCs, so the work inside the
> critical section is almost always TB's own work (like a background
> MADV_COLD or /proc read), not work done for TA.  For short holds

Yeah, but the urgency of the work is coming from TA. It doesn't matter
whose work it is when we are doing the work early for TA. And we are not
demanding to do the work early, TA does.

> (within a slice), TB runs its own critical section early and pays back
> the lag when rescale_entity() restores its weight, much like rt_mutex
> PI bills the holder.  For longer holds, TB actually gets the higher
> share during the hold and only pays back up to its residual lag on
> unlock (bounded within its cgroup share under FAIR_GROUP_SCHED).
> 
> So TB isn't really penalized unfairly; the real trade-off is the flip
> side, that TA doesn't pay anything for bumping TB ahead of other
> runnable tasks.  If you have any ideas on how to account this back to TA
> (or bound it better) without hurting down_read()/up_read(), I'd love to
> hear them!

Well accounting it for TA would be similar to reimplementing Proxy Exec,
that is why I wanted to try to do this with Proxy Exec.

I'm gonna try to sleep now. (Not a big possibility tho, I drank more coffee and
tea than I should at this point)

Anyways...

Cheers,

Kayra

