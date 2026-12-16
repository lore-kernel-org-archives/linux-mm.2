Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E034D606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 00:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mbXRvais
Received: by kanga.kvack.org (Postfix)
	id C9A8A6B05B2; Tue, 15 Dec 2026 19:00:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4B7B6B05B3; Tue, 15 Dec 2026 19:00:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B39B46B05B4; Tue, 15 Dec 2026 19:00:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8E9486B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:00:34 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 17C33120861
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:00:34 +0000 (UTC)
X-FDA: 85547889588.30.E43E7AB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 3264D80012
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:00:32 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=mbXRvais;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797379232;
	b=i8sJMNCagbRii/6rbvqMy/1w7LMfznPR51zAG5YEFfSRAaSGGkiwP4I5GhLa0nOwhqbIlx
	HIRRIWYmGLZBX5elsZ9ZmkJottlrm6SOkebqdksr7b8X15Zf1xZxIhuh66WCXCnP1immOQ
	oNNSIK3YUaV4iwS2eP64TE8wIjbQYW0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797379232;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VV7bdMvLqrOsehYTD5iW8LvoI+GVWpfTaWNBh07dFFU=;
	b=3jibHpXz+/WJMuNki23VVhjDICphwFEthbcpLT28UxNqxHspsOKpuxDPlPVvEJJRSAG+2Y
	/GgUE2VvodeSAjXTkeUC8oHEH84HG36Z7iB1/goY+wvO2oWPs/t5l/A0fiTwxSwyOuzxAF
	37LZDa1wJllPLYxf4h1odiJXLNPHGVE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=mbXRvais;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 540A240B64;
	Wed, 16 Dec 2026 00:00:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64A5D1F00936;
	Wed, 16 Dec 2026 00:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797379231;
	bh=VV7bdMvLqrOsehYTD5iW8LvoI+GVWpfTaWNBh07dFFU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mbXRvaistLH//QrF8XJKT0Q2DB5ccURIP4jtcewbVMNfDESpYIZGgVN3r7XgEkmt2
	 Dt63OhlSfKPCjloSCBtVyg6VgvzgH4yHNipQ39pHCFD1BB8W/BoOTOPKi3zo5W/MIO
	 sLHGHUEVCrUNZVhZJVUY7McaWX2FEzwNXFZ7hpz4=
Date: Tue, 15 Dec 2026 16:00:29 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Barry Song <baohua@kernel.org>
Cc: Baoquan He <baoquan.he@linux.dev>, Ridong Chen <ridong.chen@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Dave Chinner <david@fromorbit.com>, David
 Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng
 <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo
 Stoakes <ljs@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Muchun Song <muchun.song@linux.dev>,
 Kairui Song <kasong@tencent.com>, Axel Rasmussen
 <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu
 <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-trace-kernel@vger.kernel.org,
 "open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)"
 <cgroups@vger.kernel.org>, "open list:BPF [MISC]:Keyword:(?:b|_)bpf(?:b|_)"
 <bpf@vger.kernel.org>, Ridong Chen <chenridong@xiaomi.com>
Subject: Re: [PATCH v7 7/7] mm/mglru: add tracepoint for aging
Message-Id: <20261215160029.d50f620308ca5e3dc4e14ede@linux-foundation.org>
In-Reply-To: <CAGsJ_4zVwLMRKOOGycVfnGEjxwy3wO8azyWD4YX6+d7DpAypzQ@mail.gmail.com>
References: <20261104130817.849089-1-ridong.chen@linux.dev>
	<20261104130817.849089-8-ridong.chen@linux.dev>
	<CAGsJ_4y_Ay0mYO3ic72oepjtW6KYf2sKRXEHb3Ff8uwKrOJZjQ@mail.gmail.com>
	<4f830c30-f99c-4f75-851b-1a3f6d1342b1@linux.dev>
	<auvisj8NeTJ8FunG@MiWiFi-R3L-srv>
	<CAGsJ_4zVwLMRKOOGycVfnGEjxwy3wO8azyWD4YX6+d7DpAypzQ@mail.gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3264D80012
X-Stat-Signature: 43usas5x1bpx58kuufx51mq3hoc6uh3p
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797379232-312674
X-HE-Meta: U2FsdGVkX1/1Q9A3Yh5Jr1skgsG6yqu5XKvJam05Eq8wkS/isTGQsOTkgv1mg2YZgC7+vOPcyOrvI4Q9UOr67cm23E90m4b1dRKZ7gPG0FPv2c0z9hV4puz4vA6uEve+a4hkDvxOqudyhWQpwVJwj0KOp9hSQTqHblRUDFCEDYQpi7QmVd2AY3ThdzwkOJ0zqMpIFDWHSLVymSu9U9LtqLH4ZTe1IQN7TbKeX7fOybTMKYRUAk1Uqn0MY6K/rPuv2h+gx3lpn/Npt+r0KCWYDpmlrO91ee639M65sa0nNOrF8E2pAPGGaQqABbm183ylkurx++0vEFh3RV6oAzCe2v++OwROTUfESNJIzODlBs/vC+/GND8/ZfaCIBCIqzghDslOrLKplP/eOiumIde+bbbOyNCgR4+bTAfZ3Oy9JRoR51GbLCI+Oa6tWucJWFoM4mtX3howNxVjjt6jOcm47AwyzbYOsMqiF6WiCh03D44S7aQk2fcdx+PlbNZ7AIWmHwhRiTriacC9ZFDgIp76VOW7mql5kK+rzwGISj0P7V9Lcax4Yx0nR2dExhhMzKXEOvFlGwYPN1dne7NDfoHIkRmjW/i/X448hIRZK0Rcfxwlc+Jx8rrsglnYhElad6t4nITkyqV0dic9VezqNebh+slAJAyoeUJbC11K4cHcln2/8gnoMkSkV7FlDzry5gsjjd1qq94w3Bx27x86BDS8dQRnxCv1zBHOs4Bk4IO8lzYl5+988IEgvUoMnZEN+D3ucio0GetwO1uXQcyOBYBXELDyzNRbgo6HQyRxZYGcrlFjJIyPrKGafm5rM6iI11pfmslV8mbBVbluCAyoYNYUEh3QejlOI2hBIgOaL6sCvuysNrDt34SUooZ6xHy0CPneNrIiKSyHX7OcjvHoaG2HRH/IraDq2AZdjHoBoI4MNxL98eU17uJjY0I83FXExXVjTB4wMaveBHDE7ROv6yw
 PdnRP6lE
 QFjynslAyXJeB2QSCdVYyPaCP/87Sh1/KHUD8nUHbD21+Rg66thPXMbgvB+dsMHKDoP3adAaiBMynf6U37Zd49ebZ/vbfF8U8ZwWVDgWWxF/oFn1ydzVhd/bHQT8/kLZ7EJiz/D3bPEAh3fmakuXXdOkBcN383bSYgt3nTcc2N8SZ4Onw4Q41dy2GvMBWxazIjA+aZHosEaKjz9wZSWK9vp0wJ9t/mwLYl0jI7qHnVmSQ9gdTQau0DfAnShJhaly0M02auX7jzIVVN2ZrAE0isK+7DTbmEE/3kryrcwXqSkvq/ik4ZICHLhPEv/42V+1jiicwRD3O7qqjAa49wbfeiuejYbc5S+4Zw8+Sx7GCpm7gZtQbqvGEYDiNMWQxeF1WSqAO/OALmohtWY9TD8ggTKVFziSFI5owlJKP6SJNpJK/sHskIui3QRtEVWOqllnBJCoK9JLuy3hVNow=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 5 Nov 2026 11:33:50 +0800 Barry Song <baohua@kernel.org> wrote:

> > > Updating it would be fine with me, but I'd slightly prefer the current
> > > output, to keep it consistent with the debugfs lru_gen_full file. It
> > > also prints a fixed window of MAX_NR_GENS generations from the oldest
> > > to the newest, marking the ones below min_seq with 'x'. The event
> > > reports anon_min_seq and file_min_seq in place of the 'x', so the
> > > generations that don't exist can still be told apart, and they always
> > > read 0. Keeping the same window and order makes it easy to compare the
> > > event with debugfs, e.g. when looking at both while debugging.
> > >
> > > That said, if others such as Baolin, Baoquan or Kairui also prefer
> > > printing only the existing generations from the youngest to the
> > > oldest, I'm happy to send another version with that change.
> >
> > I like oldest -> youngest a little better because when I am thinking
> > about MGLRU logic in my mind, I would put min_seq in the left, max_seq
> > in the right, then wrap around from right to left.
> >
> 
> OK. We have both left-handed and right-handed people
> in the world. Somehow, I feel like a right-handed person
> trying to write with my left hand when reading from
> oldest to youngest. But I'm perfectly fine with that!
> 
> Thanks for sharing your thoughts, Ridong and Baoquan!

I don't bekieve anything came of this.  Someone please send a hotfix
against 7.5-rcX in January if we want to alter this presentation in
7.5.

