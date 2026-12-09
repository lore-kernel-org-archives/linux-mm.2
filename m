Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4D7F606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 12:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJ9AbfMr
Received: by kanga.kvack.org (Postfix)
	id E9D676B05B3; Wed,  9 Dec 2026 07:35:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E4DE96B05B4; Wed,  9 Dec 2026 07:35:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D8B186B05B5; Wed,  9 Dec 2026 07:35:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B9E126B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:35:04 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C24A5A03A7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:35:02 +0000 (UTC)
X-FDA: 85524389244.23.39A9AFF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 39A1020009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:35:01 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GJ9AbfMr;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796819701;
	b=XPp/T6BeqSj9samQBoXOx32CGeZFYJ4VdphXHNiraSBP5GzHyDXqrE19/s0FIV9uRwzEyD
	WQ4JgSXVEZFIwOqIjO7Lu1e0EV68uVlghM0aG0S08AEaQ8aLfK7LTtb4yVbf0kfU2UCkKZ
	Q7c57rOD9k2oz7s7nkX/EuXT5DpQRIg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796819701;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WiL7I2v3FvNp9YFkIYxeF5Fs03UCQkduW51QGLhc8uI=;
	b=RJV8ds2byIiN5zqxgb4wssS7QfMCIrB0CVlsrKPqHVdR8aDlkSt8hLges1C39c9biFjKMH
	Gtc1Cxv8BwqxtI7KDMHubaPMT0p+bIKoCTLB248P9837nU+2vgAZAm6dDV/kLSbMBTFcDZ
	BWwLHJPOiEC3ghHdXkOBVLzVpdJof/k=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GJ9AbfMr;
	spf=pass (imf13.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5B9CC621CD;
	Wed,  9 Dec 2026 12:35:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B234B1F0092B;
	Wed,  9 Dec 2026 12:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819700;
	bh=WiL7I2v3FvNp9YFkIYxeF5Fs03UCQkduW51QGLhc8uI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GJ9AbfMrgA+Po758neVoN1N1fixfblRcetiw+Lkc1Ntmj+xGu8uxeresejvO/bM+I
	 fxAoHuRFG9Vv9e5J8LcTHqy418klDoTZKwLqsRTWuiLakwfWYSJp1Ks3stmuhIIBrT
	 wfN+8Yi0npdrdn4S61SKomILaMN+NOKCfJEskg3c18GSZ11AVAeCnQYgFrfRyBHhuc
	 e/Ecky7FwKTK6HKMVmmGn44F5kMbfAV27qrMy0znl6IbXc+ggf59evc14koK/539nu
	 e1xd10UN5b8DAQCeWh5208MHOnbR7YnqUFJJLzbSFugmidr+gHzmrI+GpNoZpkTi3a
	 UnO/9e1Q+2Ahw==
Date: Wed, 9 Dec 2026 12:34:51 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	oleg@redhat.com, peterz@infradead.org, mhiramat@kernel.org, jolsa@kernel.org, 
	akpm@linux-foundation.org, liam@infradead.org, surenb@google.com, david@kernel.org, 
	vbabka@kernel.org, jannh@google.com, hughd@google.com, kees@kernel.org, 
	mingo@redhat.com, tglx@kernel.org, x86@kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Martin Kelly <martin.kelly@crowdstrike.com>, 
	Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Subject: Re: [PATCH bpf-next 0/9] uprobes: Don't stall fork() when mmap_lock
 is busy
Message-ID: <axlK5HVMeZCXZ7i8@gremlin>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com>
 <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
 <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
 <71356bbd-62fa-4bb5-a8ae-9f311f92317b@linux.dev>
 <axfUOhvGOyDMDWlW@gremlin>
 <21a583c3-2c82-456f-88a1-96b890ec8ef7@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <21a583c3-2c82-456f-88a1-96b890ec8ef7@linux.dev>
X-Stat-Signature: tzuodkrfedfyi13rojt7ra76w3qsyedz
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 39A1020009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796819700-931902
X-HE-Meta: U2FsdGVkX18DpifbWY1qTHVt9qbSaX9n3JAQUp24PnlMYIr/IrYMyHX4JKEEbb+9Xepg5uUsmFbVzo41y+CdadYVs9wdq0RvyXVMjckulIGzOrf2yAhSwRIfGMy4fX3Ta/HnaXNNhXquyTuDSItdY5dmnISeDGA1HBqqYKwlyxbmm9JMARdc/3r1dOGKKjA2XhOg8aJInSFZc8uYta7UCOafh2Gwf5359iZz+S1jNNgRx+Z+ieQt5zgOAjr4rLKLv1jaFx3IFQ4VvGX/Ay2MO3jy7RLzSKgvVmXFa7pdOMOAgUvuzUXXjsEM57c0CQ0Hjw+KHDDi1eJ7nsFVTg0UPTr6StLF4b3C0OMLoN3ERB2Cp6mkNXRbxiWJ/EdlPq4spZwh8j5bsQEN8cVP4ohd/hHDW/5ApwVSoroL3MWrDMo4MZJv1Ys/TK/eo22Yb7OxWEiYexMKCWCjZkcKo+fiSU5GOhYlpY4xf3NugYHai9mclZBWDUbADOm1Ip01V2RvrJnbFbGDkcCvVnc8coAQGjWK76KtwLOoqyinppPXW8xjPp9TGHc/mK81hDfpJ+11futL7+D1yCbj8YJYTzmZIGl3KyeL7U6hMlN30h1jG4DNQ92whTBEhcRKKgsBNMli5+YiETlASQcLF2VXU/TNrIqHR3qbw8Pg9Z3ei+Gr/e1YeVIfrrYIlYVEnRNC2wb1bDREmKfET238vUxWIdHM4+Mf7C1B7BBuSE9yn0py+C/2uwCHMXEseiBSHv3Q7Xddk2D944wIw2BZyulOehA54ZkqVBBYneYTghykn5ZtxvQKcVhEP1rP402pY0X3lcETxkYhDvGvl/vL2gjsVdARE9db16oKoCxZ/QjnbNCv7su6kf3Nh9HiAsPX3/a1+O467KdrTV3Nytz5ZJX93scLX5osn85QyNpCqfF1rWbNnY0si8YV94VIu9v+Rqj66ewIdodJBxZ1WtzaAyUfvUq
 1B8rA3V+
 s60ZIXMCMCv2rM7CjhYLx7swAzW+GNFnm6yRywpK/YpmH4Jkv6Mdh3Ll5Ivv4skxrn1Z4RdDGI55fTARn0Vf8PaOh/eseRY8Yu84McwSADShw9LsVSaWjVNg265Z5W/FlE0NxoBJiTeGo1NHT1sGFHCKOAO5RXRe/or2VnXHf9w/vLWzKqGRHGEtIOZQCF1LTIQiBgEq6ON3VrX6ewxcVCzGLcy9cUDuPebmsN4dhU28vI4R/pOBhHmWjBNBdfQUZ+KFcGtscsxhQT7fVJcc/s8LM8b1mBieosGwpjOs0sSVryf7VRwAsrqJbH8e12dADTrMPfgXH7whwOVaH9P5C8FhTRmQ/KS0hI5jdauOOsUiXxAqha+Pjy4hg7NT8bd40s4KReVlZT4ZI9Xuk6YJvhYHXjUvUo8hE+YcFLXHQoo1Qvk0e1GfYyGXpB26TwByOqzdFdD2YJcdchCVVFEm0VpZZS2c9ylWyos1WAt5jzYu1chsQVwfmQCFhhZRaWYcsVRNVs5ZZLzG4fG67mV80jsUzAbcnhQ9QK/gvhCi16PqPGIF/QrG4OCpMYLEN7O1ns4jWFSQ5RJCyEeFTWXrIKuGtwcpM5gVoCt7qBED6zO0pfMuuD5f0Zscafg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 08:20:56PM -0800, JP Kobryn (CrowdStrike) wrote:
> On 12/8/26 1:56 AM, Lorenzo Stoakes (ARM) wrote:
> > On Mon, Dec 07, 2026 at 10:34:31PM -0800, JP Kobryn (CrowdStrike) wrote:
> >> Sounds good. I'll pick this up.
> >
> > Please make sure to address the unaddressed feedback from mm people when you do
> > though, thanks.
> >
> > In general the mm bits don't look to be the right approach for this problem.
> >
> Ack. I've been taking the mm feedback into account as I iterate on this.

Thanks, appreciate it! :)

--
Cheers, Lorenzo

