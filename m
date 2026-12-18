Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26D80606A332
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 17:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgC4YbXt
Received: by kanga.kvack.org (Postfix)
	id E216A6B05B0; Fri, 18 Dec 2026 12:36:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD0CE6B05B1; Fri, 18 Dec 2026 12:36:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CBF726B05BE; Fri, 18 Dec 2026 12:36:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A90A26B05B0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:36:25 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 30A9E12078E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:36:25 +0000 (UTC)
X-FDA: 85557807930.06.BA4F9A1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 789211C001A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:36:23 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YgC4YbXt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797615383;
	b=fw/dgAp2RvNwtHDWNkMOMMKZPkWuBkAlkAnB/98VHfzXhW1zl7SgFEwC0cKzw91NoqBaVv
	SLAFCB9dbIhm30GisqUz6ZfJcx096AkzfY8iv5P1SlFshk4wVh7K+FAm0Pzu2XtyFP1yzX
	GG6W9d9ykx3Ldo7cQfP8gDLFhFdGz3k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797615383;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IB7gV1gG5YfkXgwMSgT9tvz6uVjZDaZNCw29XiwvIgY=;
	b=Yv0DRddPD1+O8SffFV8oB/VSJ0TM7hjII8du2SHt838pNDI5rdQ8YuMYlI0jI2tPxCtTw/
	hGdDtiXw3+bz06Oy5iMYGC7XPqXNKmJbp4mGHboQhmCtGv0CVC1lPSzBeE0iq0taN9UQoc
	yo2B18+12lJ4Iz2qfiG1DY1JqUEoGvo=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YgC4YbXt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9B3724031E;
	Fri, 18 Dec 2026 17:36:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57721F000DA;
	Fri, 18 Dec 2026 17:36:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615382;
	bh=IB7gV1gG5YfkXgwMSgT9tvz6uVjZDaZNCw29XiwvIgY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YgC4YbXtUKmfmORiD9X8LMiwQ20nQZ3RvoxVicOsevOiqJYxZwXQ3SflePzhBvKL9
	 b8bJ53PNnAkhrgVM6OyuLefDVJy+27ifLzNsfojq5cmBjsdr7gYLP46G5H4T5WerxB
	 Cu9v5ebZ8vvpU1RJSG1HjoK+Lgj5natwBwPGPE8ZMiNFpcBZjyB4X0l07lVnI193BD
	 bJPGV/kRmNiz/Q+rGfVTOnhiNN6//nd8vI5u41KhP+1+gaUd1q74Gl3rMJy6C5X63a
	 BpdbL/56UKERQpPwWJM0wCDei+e9T37124tdO9X8YegZdWmxT+JpomCDlrwQ3Ioz2y
	 +QaaePEPW9Zww==
Date: Fri, 18 Dec 2026 17:36:09 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	rppt@kernel.org, mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev, 
	emil@etsalapatis.com, brauner@kernel.org, jack@suse.cz, adobriyan@gmail.com, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-mm@kvack.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH v2 3/5] mm/vma: handle !CONFIG_MMU consistently in VMA
 locking APIs
Message-ID: <ayVu9RAJBr1pJBN5@gremlin>
References: <20261217155756.3506853-1-surenb@google.com>
 <20261217155756.3506853-4-surenb@google.com>
 <ayVHNPdWoUnB2ebI@gremlin>
 <CAJuCfpGdHkiNt3upOcmverxfAx6-W3sjk3NbgqUEjfg1Obw_gg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJuCfpGdHkiNt3upOcmverxfAx6-W3sjk3NbgqUEjfg1Obw_gg@mail.gmail.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: yadcsh47penjt5811msb6dczfxaesxsy
X-Rspamd-Queue-Id: 789211C001A
X-HE-Tag: 1797615383-502286
X-HE-Meta: U2FsdGVkX1/pB35xs9rdt2YyhbPkQkX8cR0jV5GGqzw3hZln2y2Yc2vON/H0RdESJZ2FaRQtNB90fuJONsgsJMcs9r7LPACMJhlbEkcOFTGUPlvnTaaKqyviNkzyiRxh7BvmPtjp+nd2kebCyBzZ38LHnEyC5Wwi/JT9WbzC1Zs2wTEO9LGrEoTbfd3fbmaQ6c9MJPrjLFkLVP9384hN9G2ceGigFDTBzSiEDApScTHNuZiSiPrEjpJPjbmAE7sTlDbY1C/ZepSyRxuq0t0xAU3IkXslXtbsSh0nfteAvn6dV0kVX+e3z5E3k0hzEEAAQlp8h+q9Ow/rXnL/7Nnwg5GuwDtGCwIHbO0b/WHc2OwRotVNqeArrBRk5WImDodFaySTQQoL10ciDFmXUOTkI7MBddjK9xaHU8T5IpkBKm6f6uVLio62uoJ0TM6/1gibbxcRwaItDjGGSShvrzpEcYslE5owPOFU7Pdy/8OLRbte/QCH4IDONEAXRB0j5rs3dw3jQLXazLokabe7JG+rwsLsdu6/Do3jqKRvHoBtD73wwxEQzgLwmFz4UAOF2kZWl7H5woxskBQ0bwLPTXO4Eb93gcr1QBNTe80Wjpp72kcAmfdwk6iS8/Y7JI7EIdM9Yt9/5Yz7KBan7avqn0j0tg/eBwC0DHeJK1DgwySAv8PMlp4lnhBReyy6xZak/dY3V93PapBaPiLy2P+euLyjh1H/q+F1ustbyZRAKi4lgsBeeZ/GGuvqjbjCaZULvvwGcZW6m/K6Bs5bDgbh5c+UQq5FuHrSn2cgCSnb6SKwzL1NnD5SQc6Ng/NGije6wjQr8K2BxmerPqKVf6S4uLmNGu1n1nyjiXwA0eYrFKp2s+YxGszPTSB2YSfd5+Up7ufub0wDmtReV9AxvpIOOrUO4vxqod9UyfuR+/sNS5EPhB+ASiYpUZ6CTJZcOl2xs45p60y17scjvKydG8EilMj
 WP/kvhZc
 sQKPNLqnLupVKaK1mZp3cBBT8zsuWwG9voB1ri9zZTN6mY5d96zusLYhJQRaRHJFA3yVBq4nPJnqwbUQOfhke6HCzWOdn6IHcRZ1FUZN7TDwRzDTUjRnTW9bL1CJfrUuaNQLBE//WAB9nicxIavMPWc24aHQxmsjFY8QxckSOSCy1VcivVK0sC5cVcovPPJ1RRyebfNBvXYwXBYCESku5lFwYJyaB1Sw6KpkbBJBovYe416/6Im2yT+je6zwXOVsqfGDZvvF0tEtFnFGohhbSohpqXOqUBiELnrRn/jbGMVFIVJEYch8AUfDU4uc7eG6W+/Sl9lJE/YuSR6OhwwmWh3+2a0w1oJZ8G9dl/nEMRv12nb0vxJDK52JmiLY3lc1dicYy86hRlRsmvesqq8a9GPOpMcXMJK36uEtxnOlJLj2eLUNEnY8ys1Nn6myBKGCwEfZaelgMWXXchy4W2CcHaRFmjCzntTSUD07EBQT/Xt06HqPLdGRkyqhC5ARw96vba7g4D8YmpO5gACYjEeqg+ROcYs9fHVHQVN+YuofRosfj8g86vNEOb8z8+0hl85ig1Doc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 08:34:13AM -0800, Suren Baghdasaryan wrote:
> If what you mean is eliminatig ERR_PTR return then it's done later in
> the series for this function.

Yeah, that's what I meant, and I saw that obviously only after having said
this :P Thanks!

--
Cheers, Lorenzo

