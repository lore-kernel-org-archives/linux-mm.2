Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A61E606A33A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 15:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHGXiC9X
Received: by kanga.kvack.org (Postfix)
	id D2E166B05B6; Wed, 23 Dec 2026 10:33:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D04406B05B7; Wed, 23 Dec 2026 10:33:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C41CE6B05B8; Wed, 23 Dec 2026 10:33:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A34A36B05B6
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:33:23 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DE3D9160789
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:33:22 +0000 (UTC)
X-FDA: 85575641844.08.B395308
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id AD4911C0005
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:33:20 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IHGXiC9X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798040000;
	b=4IQmlSKyrIpZK4BL2JtG11I8EhX5DoSBa8qivrg/jqRrjiiKTW9vpfjUJ7/fDsGqBH685Q
	/Vz2L8g47mawx45dzz2eY0RaRVi3qSRbXqaaW24wm2q6o74ZPSzNsd290Rb9swlf9+SaTu
	182JvQBj2kcRh5ueg6wv1wfXqeFLR6M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798040000;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vwXqZsjKKYriX5kAWCNxXNDGXUQswZjTvw8VC3+Dgdo=;
	b=bhXyIYNol9fljysXiWJNOo8LPIGHrsQnpvsb6ucWglVJ8QF7UwOzvY1D9a0yFFLBhsLb2Y
	GYVrNfwHEE7dNZZGGgRtrWPlGA/xsJIAsXlrG2CHgX9FofzHkLotc9yQwFM6D+EA5/NDrK
	uZp3uyinXGPu7tCGfmm7poiW/yhB2o4=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IHGXiC9X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C10534220B;
	Wed, 23 Dec 2026 15:33:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92D821F000D9;
	Wed, 23 Dec 2026 15:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039999;
	bh=vwXqZsjKKYriX5kAWCNxXNDGXUQswZjTvw8VC3+Dgdo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IHGXiC9XKpryM/7J2wYBtJjEilSvbFJdTPjpH6SPDSYysGYEsrvGICNRis8jEitTL
	 M+QmMS4NXuhVyBHEnLxJTWCEtCvmp2dA+N/Rwtn3snGRmJUy0DGnKWK3Q8dCBrAFhJ
	 T2SXQ/uVwlP00qkvA/v1gzhyCP1RYW5wV8o1qol+hOpdr029xI4YhicdTZAnua9yzT
	 n+p2DlD46NMy5lX5AYE8xOrOuy/WkIbnG2i2FQC6YSDJ1Xm/CxKOc1YgdyaROuTQ2z
	 yw7+AOYGvCpCYXfqyI1uYLnPlCdMv0RQ0jSVIInsM+kEwwT/Lx+ugF9VMojYDX35W8
	 a9rVhTVugf+4w==
Date: Wed, 23 Dec 2026 15:33:10 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com, peterz@infradead.org, 
	jannh@google.com, eddyz87@gmail.com, memxor@gmail.com, mhiramat@kernel.org, 
	jolsa@kernel.org, akpm@linux-foundation.org, liam@infradead.org, surenb@google.com, 
	david@kernel.org, vbabka@kernel.org, hughd@google.com, kees@kernel.org, 
	mingo@redhat.com, tglx@kernel.org, x86@kernel.org, gourry@gourry.net, 
	martin.kelly@crowdstrike.com, andrey.grodzovsky@crowdstrike.com, 
	linux-open-source@crowdstrike.com, linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
Message-ID: <ayvpoqhS0PES-hDM@gremlin>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
 <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev>
 <ayVQdeotgdsx7ZI9@gremlin>
 <1e514b3b-1661-4913-9cb9-d8d32ff5b534@linux.dev>
 <ayV0ZGOfSrMpPRdE@gremlin>
 <ayV13vZnYfP-M4NO@gremlin>
 <8a28bfcb-8404-459b-8ccb-c145b13b754c@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8a28bfcb-8404-459b-8ccb-c145b13b754c@linux.dev>
X-Stat-Signature: 5fasygb1495rrod6ho3jyzzygmcffwns
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: AD4911C0005
X-HE-Tag: 1798040000-684295
X-HE-Meta: U2FsdGVkX1/R15UutiAQLPcl41IAXO1w6WpDHhNA9aaFTx0b+RG+XHL8AOSPdGVsvBgvIcH/yZDcEgu9QQqrDRO+x66/wX+emMbmKTe7puajRmLe5v1SYy9PuMyc3u+EyIrQEBVqyrvMnHXZhuf+QkAOH1ndhDqnTs4fW9TxAwmoKuTib4mJ/i4LZkOLNg30pEmg+opgCbxQasLigDPaWq2qKvbgTgT0YDIvogbKZv10yL/QUkmklwuxkIXtXBT7s1ggItvRCWiXCLPBtqxhIBRIFdzguvkDJKHCD8ISpfAQGni+x0QTpJAMZgtgS+8Uv1F+mjBTL+A43bTCw98+LgCH/qfZt7y3bQJClPAawnw4nqhqtd3tA9x4jichx6dRi6cWxEvYsS7Qi9UgD8y0D/bdWGzt30NEf0JUU/VXJldim7MiieH9FmBThA0a1/yAOebvXqIy1CJqP4We3iL7anfpmPEH6fijOAFtzq54tryjjW/TrSL7siiiBr1gzv0x54+C4cgA9SNU0BvTZgY+i4+vtvUx4vgHzL/tqyYVOmXfZNYxnvv/mdybadQwdrfLpFvmzxnPN/+iVWuoFZqlOAyqXLMw0DqdbMEcv9aPCBIJr7H7d0RFeezLM8LhWmls/EmOdR/1FgrpMuStBLw3+mEVoqeNVJqMnDnD5pK6NDqajMexKFUsLG3XIGMkkF3ryBspZnm78JMZQRim0dkHqT4h1L6grE+rauKd7AT+GAM2tx9wx70SI4/m2jm1mm4v/Dl/5CKam/XKd5YNgs7ds50QpdVR1Jutj7PxMqk6HRAaT+aYR4vDQ3QTJNR1AtZL1utV/lkcf4V0eEsnyFc+cT0dXy9HoSJMUJMjSpC/Wg4f9DClS8CC1AhLPSlwD+IdfOc6lKbaIGpfIzi4IhwMsChGYERhMmEvqj29gTK8fK2Wy5yxujJR2hh7P1mpBjy7CMRQW+xrXgizKn3rb4E
 8HMc7+27
 T2oYSA3bP8bnE5+B9xlIGeqo4N+C+rI3PVdFP+0WKvJx10ecJf/aNAihlOsWaWtvFZFUz3KoOwYT7vi/GB8vZoPLZ3c3aYF6iTI2u8U1rsiWsyLoizNIWBB2W9cj6Uap4jdkTCCGjPvkHXVUW2OR97i4CT3v3FQK/9MMsa+rav2Cehq/HaFaCY+eK+7PEI/mvfkru2zJ80odr7C0PuuSEY26D3sJmP2P4SJHSLNTtuL8V4mRQLC4yV9zfnIj/DItRu1MW87nfVsB+AWtovoWQdD1PngIwZCLeX+y17sbaronlCwqgDHqbNzgaJmmonJTUP624w5zanS2CnKPMnZoAhd+pINxbSgSadWv7VT5IZaSP2hZS/Kj+7E0bDDTDvsD2+LBuFRepncNEj7bB+YFOhwMAfBD/I8j4gu7zZT42jOaqb2x0OGVKv7+qEmXzgmmqm03P0mBzrLunERmZdRy7UaA98n+R3eziAevratz8wAEeBVwiPKKyy3xTyqfBMLcZGwV0cg4ouysyMD9G725XfUgqDtxMp4vp7nk+iSzVSHSbhD/rZKcnA8Vme8ZNzgocYIGCeUzjZMQsZ5pYwffWR1SczNr8KqwRfH59
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 10:51:21AM -0800, JP Kobryn (CrowdStrike) wrote:
> On 12/18/26 10:05 AM, Lorenzo Stoakes (ARM) wrote:
> > On Fri, Dec 18, 2026 at 06:01:09PM +0000, Lorenzo Stoakes (ARM) wrote:
> >> Hmm but we're talking about quite a big redesign in v3? It's last working day of
> >> -rc7 and you're talking about a respin right?
> >>
> >> You're also putting a bunch of work in the fork path too potentially here in
> >> dup_mmap().
> >>
> >> I don't want any of that merged until VMA maintainers have had a chance to
> >> review it, and Linus said to send early and not later.
> >>
> >> So can this wait until 7.6?
> >>
>
> v3 might not be the final revision anyway so I think that would be ok.
>
> >> I am also on holiday from, well now at least in theory :)
>
> Enjoy. I'm going to explore the SRCU approach in parallel and I'll just respond
> to this thread letting you and others know how it goes. I'll wait though for
> your input before a v3.
>
> >
> > I have no issue with you sending patches 1 + 2 separately for 7.5 obviously.
> >
>
> Let me go ahead and split those off.

Thanks for all and happy holidays :)

--
Cheers, Lorenzo

