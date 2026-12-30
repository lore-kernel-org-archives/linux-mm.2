Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10003606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 00:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mj8wKp0j
Received: by kanga.kvack.org (Postfix)
	id 8C3E76B00EF; Tue, 29 Dec 2026 19:57:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86D296B05B0; Tue, 29 Dec 2026 19:57:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75C3C6B05B1; Tue, 29 Dec 2026 19:57:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 441E56B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 19:57:45 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0DFAE14066C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 00:57:43 +0000 (UTC)
X-FDA: 85598836806.06.BDE410E
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id 222244000C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 00:57:41 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mj8wKp0j;
	spf=pass (imf01.hostedemail.com: domain of moha.bekh.pro@gmail.com designates 209.85.167.172 as permitted sender) smtp.mailfrom=moha.bekh.pro@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798592261;
	b=Lhhqizsm80HCa0YI5xO8a3ajLID94/n78A5SZnRFTBCfszuA/WLYvFIuzdWMh03w1RHN2E
	SSGS5v/ww04vj8fsghSW2eb420Lk17sGKwwbnpnUX9Vfup827NPepH+/npf+W6GAeTGaVd
	5Pa63lQkHNdseVcE8OWI0CWZu9rNvow=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798592261;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
	b=b7XisHKGCYjPv7NzFvIAyhVhBQR67JC7mlDU/WzDzLknH+zb6YFPCvE9sDN+eLnUSoKdHX
	TDCc89zHWA1PyY3uFVVjAW22kFTzPzvp0DQ+VL+Lstvc3Tp+P65e67h5b5nGR0NgsSLAAD
	NRjPFYAZckYmYVVbi+iViIUgdqzSNdc=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mj8wKp0j;
	spf=pass (imf01.hostedemail.com: domain of moha.bekh.pro@gmail.com designates 209.85.167.172 as permitted sender) smtp.mailfrom=moha.bekh.pro@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-5876ee16bb9so3505359b6e.3
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:57:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798592260; cv=none;
        d=google.com; s=arc-20260327;
        b=TjGnMHKS/6riapEE5a8RDZSaWezpsvrFc3ry4a+oK+urA0AgWU3UoX8rtjaWIIC+Tt
         akELG7awSXKkxyhnuVP9GeOCswiHBSE80cZI5zlNbNiln/4Wm1JgL6cQ7BsHtAqKYBnw
         KQPlWTl9dVo8+wR9R8AnuUS0oUDKAmoRUX0t0PIjZgsiGx4zqII4R0NP102gJHJFmGzl
         ZVqJXQFU2ad/4+LJraZpIXjVWhexVT04TTIAM0nTOjMfLJJGj8cefnqUMRMsPnOFawtJ
         RcbVhpnnQJt/SnmMKPjKe8lY2LmuxnI0DZUyCfIsXAhUwmCY5i2WfVMjCWj6C0RGMog7
         mMeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
        fh=1PbqrIDHHi9/kKkAIQjxnoK5P+IJwsKZfpi7M2ygOGE=;
        b=MuYloR5S/C9rAFqx4FUGA125SUd3VerD/D1onUVPXvKL1AgajrJ9ij22Gqy/TuY2n8
         IT+y2UPJwFnp0AIo7GY20meIDiMmzINxk8BRMfTGE8asqN6WZzy2RTAgKPQBa0Svn7D7
         CVe6TcyYp+dZpo/d29c0rOT0QAFk+dHggxI6M/32nk9OUJRrgb5hkyZ1Oj7Je7IwepBe
         uumBgvx06QZVsixqfcJzc1y6KncXcPkh0ciFEzfGw6sbJZlhIncTv6KYUg7f4/wKn/8b
         19pKLnXsTu7X8XnP9VIgDy9GKK+V42l7LQ+e7BxZyI6l6dnCWhzL6JyZNXc39dChCGf/
         yrqA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798592260; x=1799197060; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
        b=mj8wKp0jhZNhV/SXuA8S7yj1PI5wLM1w85dsrVvLsDddhsZ8rnf/pHYdM5VYH42ZYH
         OsKEaAm6ggTNZ4rt81uKxK831nAQ4F3Sw/pP18WYNWWs58uifsf/QbZzhtJxuJHhZkGa
         xYwm+faR2n2dC8IKq1ozhElvqVKNGvYiqigZKeyULKRikLM8WXUkWT82Bn/jKGLrz5vn
         aNqF/qDssLbmXw/+3YljpbUJTcwtqm/bmzurILNyr+E3CIoEpu6k0ZpZKRj0pUybwTf9
         j3XFZlZ7G8PD2VQ4ZksypAIBIaDM6ETMUFq/EW9uO6LIzW7xxU/hdwnDsKhHvDve8pXZ
         vHnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798592260; x=1799197060;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T2rKhiKhBvu0B5CSAjY2+gk30vATqAgmKWCdAEylOF0=;
        b=l/A8+CeC3HRUNAfoEVWmD7PniWL8PivooL9nlJszD1SqUL8c9HIod2+FmfH+z1faFi
         MYfYRY5REUuEm15Qa8tw2wE8HVVijpSDVLV8WIIDYiIq5Gu3BbUAwHaj83v0CedAzRr5
         9dkE1hM/5f3RO5FqVK0bbK2neMsgFKKVTLFBMsX6mvooT5O6rRzxT8YPmCfmeA749EAb
         1s5iMBXFgib68CGouWWfqbBRAq2frhb6HpKTH1bM+El2bslu5ygMZ92+Ur0ElnzhNkns
         eS5KknvSvebOpIES+EJzBDilx6t2WoSB+h7ixSAgn3MiazlCJ5ny5Tzv4DmkUXpqIOyg
         zgsw==
X-Forwarded-Encrypted: i=1; AL+hErEac2CK56bB7hW4bNIPi01UxkmW/8RfOnL2vdaeArS/Z4dQkANTnilGq+wztEImkFEZUo0ifokpvA==@kvack.org
X-Gm-Message-State: AB4q+uGF1hHHldzbp41Sn2T5fRmWGZQgeGBxjwEXoqanWmyvXYg2g7k8
	JdcEAfz3uTGA6oI6sxmZnFTn28m+q4sBNKX1tq6rKSJ5l0FffYYMNuwc2fok6XJk+Hmu5TskjL8
	KCKtCaSIG66Lqjxz12vnY1HWQqfjnc1E=
X-Gm-Gg: AZFdTZe1lVeBW/7Djyj/D9KMYHcmOxdR9EWYKylNlabg1Nw2xJOLC79ll/Vb91UNOEI
	3FU8UTiBl4Ni3YAOWH1uvXVr5kEqFkmwC5iazTR4xuMOytIsGH+msLklDQpE+rsmIlAPPZLXyaO
	tDwRy8pSUANPFetYbpnTYFQ3rBXTt/O3FKDuvKtoRT5notTMVcLCQKdDDXXKYrZqMTyno3QtjGP
	Uf6QZiOwZHQH6LINujfKNNg98HdLRUdFXJ2/NGoBn2bqlhu3Bib+XWVou2r74tI2f8Fuxit1mLa
	YIK47RTwtuxavB25NTroOj5TymgC0bM7V+vC0y83B/3zejdcsUHwEXNL6oSimamn/LTRPdLQYzi
	n9mJI75JoRMsI/FQFLSB29iktwoWHshs9ouKtrgop7d4j0AMtyxoNu0oshW0RGKhhd0bEETYAJz
	Mgm86TnRrRzzvj2J35LcmG3Aj0C5iO8M0aVnSziG8G8Ixi
X-Received: by 2002:a05:6808:2205:b0:587:8ac9:675e with SMTP id
 5614622812f47-589a3ea3300mr19093230b6e.23.1798592260131; Tue, 29 Dec 2026
 16:57:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229154955.141199-2-moha.bekh.pro@gmail.com> <5a1a937245dd036e9d9fc51242fef9349b2be1dd9c8602f36faa9593bb1c5d28@mail.kernel.org>
In-Reply-To: <5a1a937245dd036e9d9fc51242fef9349b2be1dd9c8602f36faa9593bb1c5d28@mail.kernel.org>
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Date: Wed, 30 Dec 2026 01:57:29 +0100
X-Gm-Features: Aa3M54qU7ZCe6phZU1cG7Lcv8WpRCkMTo9lDJGVWvKwyED_vcQVOosHWJk9NFKM
Message-ID: <CA+TGQ+p-9ZkCNgXCCCaf4+6_Q17KMtSTCfFGNJDSX_p4rU2o_Q@mail.gmail.com>
Subject: Re: [PATCH 1/1] mm: memcg: do not drop stock references from kmalloc_nolock()
To: bot+bpf-ci@kernel.org
Cc: hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, akpm@linux-foundation.org, muchun.song@linux.dev, 
	vbabka@kernel.org, harry@kernel.org, hao.li@linux.dev, ast@kernel.org, 
	tj@kernel.org, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	bpf@vger.kernel.org, sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
	andrii@kernel.org, daniel@iogearbox.net, martin.lau@kernel.org, 
	eddyz87@gmail.com, yonghong.song@linux.dev, mason@kernel.org, 
	ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: 7u6zypujeyaf141d1torwhpaooitj3rh
X-Rspam-User:
X-Rspamd-Queue-Id: 222244000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798592260-699548
X-HE-Meta: U2FsdGVkX18TlyXBeQJZGcu2bkK5gaazY5vepa8+uqxz7vrXT1jgLTj6FoTBEcx6Ehqn35bS3EYxGP/BjbRwf0u42yrLThhoMpLnAQtNyXcqIIxr53NmWSoTUDgeZ4nl/BeCCOmhMagogTD7SKjY7YezUzlCIknD8veXvFNctLlN5WsMUVYTMx+WhZ0xFxFzKWvS6eHGaCzNu893XRcGT7g8ILA/XPvM0Mx/ZuZH0bZkyJSrR2dHxep6uSl1p95h2ia12KmYFae+cWn+ySrk2LmJwDHTEq9V/bWmI4QfN881gCvfKvyzNhP8JO9nmoDaZ2urEQ862Ivf4neXYJisgrsCNhBubqbuyEdvUtuebc8o46eCOd/SC0PqoHKOpIsHG2uZYfgz9oWqfleI5h+4t6/6r5U8Ha+QOX8KxSQ/ioQq6HznMzXs4rJwf8zVWEQrK5rYi8ayLWGC6s/oYLgXc14y9L0JfWZ7eEC740j4MEzSLJJK04SsKXpxYj4C/bp5wO4pUIISB25e95+K/7N8E+6E6bMubfOUgWth3oAwoq8L1lUlzfsq9+/V1rPFafFSuWjx0w1RifQrFXeqEnz7/Z/gb4XLeEP4XzI9mtQRRhrCa47az5DtqgR4WMqIyQT7AFXYg/yhPk2MnL50M8llbSvvBySNmD42b4+JfsYPSEb/vpEOzgXs8pox4vLaozrwsXixro6gUv6W5u4Q8TJsHFZAMY75ekguGf65xjatweSUE55xc1LQHR149B8MVAYsLnWI50skqzXBmqKECgFaxOCpHurpTMxTA27kSyAlaDY9TTPGzRX2d2peMYpehdLe806poQ2xyQuZsuShCFejRStmeuEWO+m0qxT9k6N95c8XKVu6B36flTvyF1mWQafuP35zgIkK2Edo1RMWAz5/nrO1VuyYVkCFF8/gxlcmgPZgOLzHXT/BGLxxNuCD/s2CGZudPJ94pXgYW5y9O9/
 mg4xbjqI
 YU3PUQZ5cRGORit5LiigDtHRMxB3UXwdpYYPWN48nuKFL7h7FYQTU6sxcEXPSfOytHIrMeYBFtCe50bahOkp5qisFDnAB2XoRGsfd2+tAeOZXFTTjQprkviGdrPwz5o9ZymRFJSdjB4cxrtHuRwaWirnsUqh2ttZFPuB0UTmo1LO1d+hr0hEhVLzujzrtUZ/X68wkSTbpXdgF567FC/Lb3qtxZwem6h6t9c6QcnNGDWMmFP5l6aU12mnqZjcJ72lMaD6fu54HwK/sYdAU//7kUvc0S8X9GbOhhDCBDjUYzNAJwm9XZvl0dOd1zvg6IWgIgOJRPVXqAymxS4fbRa3aBjrVYcHBYmBXBBEiQqfhn+eZ2mann59xc33eOWjynZ/z/RgnPoEszOhx0ul+t+lR9i6IocrWgRm6/1CWtf3MkbuJrIFv9fuBQm7LYdCoxFDRrlRUbNz85wA4sTyE8qVbEZS3Qib+tromzaOg2AOSyr3eXPavBrKGXOAv0NDvK9a4JGa0Df12xBlPf8R6MEi9o9fkQMHpVfZ5lPdtdM0HglzlrVe0POVS0M8nOOqvA5BqOmCwhmNF1nD5NOf1jBca0eLH7DZrusBe5Bokhu6PKvVUex6R/70Hgudd475R0sj56zbVmQ3h2ck4fPP50M6xPQ8QlWJG6sXuVMG0zeEZuupgLOXj0AMT7j43WswqTOsylB+w29EM0QmUK5bIiST1W/zxOEvtVtMBE0JHjsfv6WBTus9v+OVJw2l8SBmjB9R2aGsIT9Lxlu6afj4qxF+lThBuCnTULmARyqBEjPcwzTTssmNW7TxSh1HeYKsJA1m69cwTLQXUKQcYR6A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026, bot+bpf-ci@kernel.org wrote:
> Possible remaining css_put()/wakeup under runqueue lock via
> free_pages_nolock(), since page uncharge hardcodes true

Right, v1 did not cover that path. v2 takes the approach Roman
suggested instead and defers the css_release() work to irq_work, so a
last css_put() from free_pages_nolock() is covered as well:

https://lore.kernel.org/all/20261229214205.389094-1-moha.bekh.pro@gmail.com/

> Would deferring the css_release() work to irq_work, as obj_cgroup_release()
> does, be preferable to plumbing allow_spinning through the uncharge and
> stock paths?

Yes, that is what v2 does; v1 is superseded.

Thanks,
Mohamed

