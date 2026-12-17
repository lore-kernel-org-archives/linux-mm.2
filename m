Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED45C606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 01:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NWyP22dO
Received: by kanga.kvack.org (Postfix)
	id E078D6B05B6; Wed, 16 Dec 2026 20:25:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D694D6B05B7; Wed, 16 Dec 2026 20:25:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C32546B05B8; Wed, 16 Dec 2026 20:25:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 552196B05B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:25:24 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EC06BA7111
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:25:23 +0000 (UTC)
X-FDA: 85551732126.01.69F5DFA
Received: from mta0.migadu.com (out-222.mta0.migadu.com [91.218.175.222])
	by imf07.hostedemail.com (Postfix) with ESMTP id 78B1040014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:25:19 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=NWyP22dO;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of jp.kobryn@linux.dev designates 91.218.175.222 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797470722;
	b=CtlAktQ/sdYRwTP498hAWeoLOtCTlTrRz4XtXdYbF1Ve9Xr8AeRCILpdqBSEcOrlZ3u9aW
	zVavCbToxsY7KkbPA1Wqix269rt2piW09IWlpoZPZGVmMmnU4HsY3gS1iwEKkG1Shjkdb0
	jXFEWwL16UZx1geWb19chgKevJhA4w4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797470722;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aDZLtibfAA6SIh6MT9X/QLLn9rufv8O9XON1ugd2MOc=;
	b=NBue7KKR2wOgSwsElzrKvdgCYP7SPayfxaPZayiPjomPPMX+JvXMreycND8OhZpEPSBARv
	ZIeE3MpeS/vFVkBttR4v22dB0Be9xFaVsB+l/UTIMIYVWcOSpzdnlcwr101BqFKV0l4Q/t
	cCgYmgHktg4pCby/WCzdNfosPNpCLuA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=NWyP22dO;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of jp.kobryn@linux.dev designates 91.218.175.222 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=doKgeDlIwuZfClrBp8n49u6JZWC8D6b3VmH6d6UL8Y0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797470714; v=1; x=1798075514;
 b=NWyP22dO+LivjlL+vTyeFjVondLFH9tO4RPUl0DkuVHlXEYg4QV1PTTyAgiTuNjeoyPOJFf1
 lgAQJRkarBpZC4XvEUFyfCXnOM/ko6YbYm2I823wTvbTno46zVtzbaSJQJRATPBoysdDGEVOXFi
 FvE7aJEWz2RYwB+c7pJpvVYA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 628353227a7281f4;
	Thu, 17 Dec 2026 01:25:11 +0000
X-Mizu-Trace-ID: 628353227a7281f4
X-Migadu-Flow: FLOW_OUT
Message-ID: <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev>
Date: Wed, 16 Dec 2026 17:25:05 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com,
 peterz@infradead.org, ljs@kernel.org, jannh@google.com
Cc: eddyz87@gmail.com, memxor@gmail.com, mhiramat@kernel.org,
 jolsa@kernel.org, akpm@linux-foundation.org, liam@infradead.org,
 surenb@google.com, david@kernel.org, vbabka@kernel.org, hughd@google.com,
 kees@kernel.org, mingo@redhat.com, tglx@kernel.org, x86@kernel.org,
 gourry@gourry.net, martin.kelly@crowdstrike.com,
 andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: y5mgngi1fdr9rgcdc6nh5wbbs3si7iw8
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 78B1040014
X-HE-Tag: 1797470719-696695
X-HE-Meta: U2FsdGVkX18aQV2RSSLm8dgRTDYlzWs3Wdinz0bfID7jK0nrsiQuImPZInDopKBTeA1uyLj5dhwtp2yW+DDtIKh9wY+QRpOHDyeAu6lkn9przqrSEErFolL8aeZ8S2Cc72iO3ibIzb5/CAgSCquJqgvcHAZi+aUWtakxBo7r2OJti64/BYqzlMc7yu0PhDPBwforQizmRH/J6ws2al56hErRR/WpGfJBo55eye1mkvwayNNW8gkGiP44Bpdyuuk/ltmGDbq8IdfVh2la2rjC4uNwGP1KyBzr30iHBratkM1wWuMvhC0hCg/xMtZirJia6IB9ObOX2D+gZ8x6acfKhmptbqKcWEskRKakpdh+lnj4l8UH4eQl5+VBdesWfEWoiwYeyL7orF7vblV/kw81Ub9Bv4AQJh6LQBgcxa5uO39+xwoonvtzYmB+FayHBMEMB0Ia73TNo1Q+rF/87rSU0qdZ8cRoABZbofxXnmaUmVAXnGEGsta8NznxSeFMjaQVPP+FqhAhqqQDzM9+Y1FnnDyUmkxxSvTBR+XPqWXydbduhXDvJHOlQoYgVrSlksyLaMwW/GQkH71GmXGfTV6b5JbDV1nC0yYBAlbPltpil/ITZIPpVir2nkqad4/fKcdYxXGKtW/MWoFelm242K5V6TM4dmgzvYM176Q43ulBSsajXe8ECF7YgaDLF+4l2/mw80U/YMgW8MjsM4VrKgCdYnkMfijtOqwY3WzwQCH1j4oVb3CcgUHZXsg2pQHDKaB436VblAWwp/qt0rTRIl7I311HKmBR1gYu/mxCrdZYg6tF8Q9OtG956OEl+I9WMYqB19vP0NaikAgQDgIr2Frt296emztvMVJxuPu+zT+fS+Jipz3JA2vkCFZPPMZXLkUIbmUPLTAixwFCVh2lGukcjWHkti4R80Wm2K+v0CWAHtiqwy9EDOl0axqDCAruiqAxvV7oANQXeg4lct+jhYT
 ZNSnm9rg
 LRqteLiDTRV7Kzgq/zRa6XtgntnHxeR+JqqpETer7LXwYhm0BiDHaELePj4uvqii4vulIGizX1FZOvaqqXCwMGtXW21lKB/diCa/BtARVx5a9JO7X49Hok1GpYL4WGlDFXPqd1HMLzSK6Kq7Cdo/ppGMa5rv7iFj2xolOH+gSmkBTn5/N1sds5uHlolFztMLyq2bMzYiPm3e1J5r8SKK59IEV0QinzlOIBNbEwLRKmAUjqjIz1dGb5KuvuRMbgpdh0i7Orx7pL4SiWiEja1e/1N+HTY43nrugzsUN35BCQjUQdbgVQ11psL/n8K2CEJ0XzTF7xQHKFApvMBH0SZW3iq6BhfSjgKTqgn78P5Xw8LTPXr3xuPbrrVYMayQj8wWn81Wt0oOt7YeVTiuUzGftAMmbLDqzU0gkEFlsHiXGLpfvwXx80Ufk6HlY9tYbNViUosqlx3R8gxktr1NbDwUlqm1c8RphD6uiDDJDKDFsT6DaSib2prBNHLgcQGQDYGkgdK7DQdcV8LQvrPfAZfRdeHM2WO7rTAqn+uAguEwnV7W0wfIHj277hy6l9BfKLTGFnBgUhAAJYvzVCOIjJsF4F4GDFzZ7fawuZzJiIaCohuQ6Qg4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 2:08 PM, Alexei Starovoitov wrote:
> On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
>> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
>> I can rebase onto another tree if preferred.
> 
> Once you respin the patches 1-3 should probably go via tip tree.
> Later selftest/bpf can be applied via bpf-next.

Ack. Will do.

