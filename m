Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A76CC606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HzwSc5sj
Received: by kanga.kvack.org (Postfix)
	id ACB2A6B05B3; Thu,  3 Dec 2026 22:32:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA2D26B05B4; Thu,  3 Dec 2026 22:32:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B8C76B05B8; Thu,  3 Dec 2026 22:32:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3E4726B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:32:54 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BC40A801D4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:32:53 +0000 (UTC)
X-FDA: 85504879026.03.5CA94D1
Received: from mta0.migadu.com (out-98.mta0.migadu.com [91.218.175.98])
	by imf27.hostedemail.com (Postfix) with ESMTP id CB52B40004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:32:51 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HzwSc5sj;
	spf=pass (imf27.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.98 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796355172;
	b=ej+SbBs4jwUWau3aMjrpzLlGAhVB/zX/DhJJLAHL+8rNMKMdIjllpp4/ILX/xb6fDqQxvh
	MCmPx1fAQZhs6rHv/2UWHMMguW2+ed1lAr/morWl4NCJfk6iEAyOLX0Ed3PSPKTZcK1g0O
	y9t58bVI35JVkyO1vvUKYaDbDYQ7xdg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796355172;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HNbWH29JXyW1fBqdqBDhTKWg50JFFP4fVvEA7qKPNEk=;
	b=RSH1y/UaHqYtlUikHAIdRpi7Y68cbl4+1wjjkdQ9xkK0lVBcW2OI/xgt8lt3wKNxWe/yrY
	qkJGmRHhO0P9JsFv2MtkFUBXnaB+ZXdngE97K2ShAjbHikZ0h6UL/GbA/V8ylKuzsrIG4W
	EuV7ViFuve54c+KZpg83iJraiwB/nPA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HzwSc5sj;
	spf=pass (imf27.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.98 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=MrrZOe/vZK3HalLnaU4he88AqnsmRfkyeUcoM5h/d5s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796355170; v=1; x=1796959970;
 b=HzwSc5sj1LUteRHCuVDpL3YMYmjoTCl1LA4HmZUGngZkzQBrytCTLBW3lBpnd0HHsYy82VcO
 Fmukdob0noEwjRRJhCNrf1puOfpWsGNws7PtXzrfv8FMb50NeSjeR4XHaON9nLInnsqTGl1y52O
 X83OSk4BLEFzTxtGjQTGkzPI=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id 51e9aa9b31f0f9b4;
	Fri, 04 Dec 2026 03:32:50 +0000
X-Mizu-Trace-ID: 51e9aa9b31f0f9b4
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 11:32:43 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, kasong@tencent.com,
	qi.zheng@linux.dev, shakeel.butt@linux.dev,
	baolin.wang@linux.alibaba.com, hannes@cmpxchg.org,
	mhocko@kernel.org, Baoquan He <hebaoquan@kylinos.cn>
Subject: Re: [PATCH 4/4] mm/mglru: stop counting isolation races as
 PGSCAN_SKIP in scan_folios()
Message-ID: <axI0W0eD-ShobAEP@fedora>
References: <20261202061720.284064-1-baoquan.he@linux.dev>
 <20261202062040.284330-1-baoquan.he@linux.dev>
 <CAGsJ_4yLoRA8LFfiA+rtH7TSMUSNcE6cz9t7ZayPcWUitmU6Fg@mail.gmail.com>
 <axEmxxavftIJfmyw@fedora>
 <CAGsJ_4ycfFgwMPpKA+YrRrbddR4SRqPZByp_sYpubhf_Jb5apQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4ycfFgwMPpKA+YrRrbddR4SRqPZByp_sYpubhf_Jb5apQ@mail.gmail.com>
X-Stat-Signature: kp3op7wk449146qkm7yh6ro4rx149fzu
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CB52B40004
X-Rspamd-Server: rspam01
X-HE-Tag: 1796355171-714747
X-HE-Meta: U2FsdGVkX18iWcLEBDHEP9dfSidTHwk7hvXou0EqdRD3ymTFqHuAv8kbKxdiuIvbw7IewBbOLLEoaeCFUB6bjmyZgUj8s2mRrMdNRmwQgnuMTjTtLVQ5gxL/mlIyONS29vT2SQzO1vBTvHjf4wX9eb3Js8waFpD2KNS5vTbSL4fBgRNaqot/2Betmrlec9RHssmjq6p2svI8ouhXZOHX8cGbCxZb4ok7GfW/W6pTiAtsPx/ZjGxbcwiKARzYZ81a9UVSTGibFNLP3+btAWTAdnsI/97Qoelzt2Rh6bpbq1dkp51JhaT21gxzqU1FfwR3Dee1DsDsTrFgDnliNhCqnDjFsVbK7EU6xNSHsy4f20p9XIf/mQsdO88ygVr+n+KYHJkvXv5Npwq5zeE2/hVmgRbjQVWaonYt/LKL2hPodHlRhQYfDbpSnN/ChcccZJCfVGBDxt8xyl3YIP/A2WGhNwgmfExJi08RuIjTHuIV+pMDyzLdTPJ5CwJLONbykgPfL8EzY7HafcjfL+l2gwKFLhI5nEqVKr6FHZgZ8KFjJuvcFXt7kcKFA1yuMv/w7qgChJ0mELfllxg9LbHCcCeU6coxTpphAuTB8ObhbT73n7ryRu0K7GjVa2CwPiYMlqunvlTFTlAhdIvInLE3FXdX9ZhZ6oDVuVhkTk8YwyjNHqJIuGKL1CCyNCFyU5YKLjivTnH7WMr35ehPAUJXVvvKbH5I151O6P+LJR+lWlunQyg/FNfQtZijno+NmNR8g0bdrHvW+Jf2OF+dBangJNwdT55fOdmQud1tJlqrdOo7VNZIabPcOw4JcLroSlCw5RklSDpdRpXJbGDUCOef56HObe165DOgP8VPmonyfa+uQo0DLWL9LeEyN+M4odYZIiVuFEL0RHqce++SC8C6nwnMJd0+lJruxPt7Cwa7ftDqLRWa8trLyAzzkjsVIh8IGb8dWcADT3Z7oxPfVMxkO/R
 rvysVkGO
 Vjjkk1+J1gZkCSqWhnv+IYRXxaCWIEP37Etq9qGSwwbsNiqfk0YWwNLJtFkjWixXQ8+SlXcUqQtj0hO8fUcTQLXu3XMQJ8FvjwitW/QUz5Qx9JmEhwqfCcanzJO0adobmvWG3s/Bj03Tdsvx4Vqb4ggl1Avtdnva6To4AjM7h0w8p8RTc+SsNwNSQ1qqjSg3mmuPYfVhlC3C1PMqpptu65EYxFpcdEhKlYJjOp9rqyXSBgzsOLMQgRpBMUwm8Cgvndbh2/kQOGT1BEThCM1pzkVkP55oO/KLLWb9/I0Z5/j/hisnxMHjdFgKSp5hFxEvICmZxLGIuYtOUTUQ0Gts309ZdI0JjqPtnooQZvSBLkul7Bwmjqtw4fk16Fk/sT+xecWrPLJ/psu8a9fJp7Mx1uL9TuZy/itWl3pQL7PPD5Wtf3R/sGqqtDTH8xPdkRtbglgyq2X+hbekpzpkQ55RJEjEuPUCvDd+7I4o1EH12LsCvVwAA9nOk/NIsB/ZFcbzFGOc2BwALXJ9YzcI8UVKssSg3hhjsfPu33TUHP6bR3UvfdXj8U+d9b0rZvw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/04/26 at 04:37am, Barry Song wrote:
> On Thu, Dec 3, 2026 at 4:22 PM Baoquan He <baoquan.he@linux.dev> wrote:
> [...]
> >
> > By the way, could you help check if this series is OK when it's
> > convenient to you? I believe it can bring efficiency improvement on
> > multi-NUMA nodes server, and even benefit small RAM system of one NUMA
> > node.
> >
> > [PATCH v6 0/4] skip empty PUD subtrees during aging with a PUD-level Bloom filter
> 
> Yes, this series is still on my radar. Sorry for the long delay.
> I've been traveling for the past two weeks and only got back
> on Wednesday night.
> 
> We're already at -rc5, though, so I'm not sure we can still get
> this series in for the upcoming merge window.

Understood, just take at the normal pace when convenient, no need
to rush. Thanks.

