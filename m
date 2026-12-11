Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 231CB606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=EbykwHi3
Received: by kanga.kvack.org (Postfix)
	id 061DF6B05E5; Fri, 11 Dec 2026 14:29:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 03A4A6B05E7; Fri, 11 Dec 2026 14:29:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB9446B05E8; Fri, 11 Dec 2026 14:29:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C71EC6B05E5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:29:24 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5146680B65
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:29:24 +0000 (UTC)
X-FDA: 85532691048.07.A19A29F
Received: from mail-200170.simplelogin.co (mail-200170.simplelogin.co [176.119.200.170])
	by imf20.hostedemail.com (Postfix) with ESMTP id 6909B1C0002
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:29:22 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=EbykwHi3;
	spf=pass (imf20.hostedemail.com: domain of sl.lmysyibrha2tgobwgaytamrmeazdmmbqgm3dsxi.m6y2nrskr6who@8alias.com designates 176.119.200.170 as permitted sender) smtp.mailfrom=sl.lmysyibrha2tgobwgaytamrmeazdmmbqgm3dsxi.m6y2nrskr6who@8alias.com;
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797017362;
	b=eI5K1v5YepegNMv2WJH3nQhkDqRQdOzkfvbIeCiV/a/L1UQ7CKBmokTFQKbafZA4Jlrp6L
	m/SL7tCs75tAdvAs8jxiYVqyaXr+mwFPjGc2+zJkw6/GaaikUG8XqKVodfMbQZwHZa0LiC
	bwsYgQqe7w/FYqnehr2vquAF4+MToG4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797017362;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o+FIYh9kEX5oLfn0Oe1hi/VPceO42yiP+E3pqV2l978=;
	b=L5hwBtZR4iqLR9Ap/HDX3PpJSdLZg+8FDWKDdecvdlrf/CS3CXgiHmiYqFFtT8URudZvst
	mZUumEzlSZMTRApJec3qTxs00+l1NzeTsqoCjyM8lJsSde/Dk6LSLpxN58b0rCHPSiN/Uh
	S0vh7hKfxdDqjq6wLnKDRdxdTSO0TXk=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=8alias.com header.s=dkim header.b=EbykwHi3;
	spf=pass (imf20.hostedemail.com: domain of sl.lmysyibrha2tgobwgaytamrmeazdmmbqgm3dsxi.m6y2nrskr6who@8alias.com designates 176.119.200.170 as permitted sender) smtp.mailfrom=sl.lmysyibrha2tgobwgaytamrmeazdmmbqgm3dsxi.m6y2nrskr6who@8alias.com;
	dmarc=pass (policy=quarantine) header.from=8alias.com;
	arc=pass ("simplelogin.co:s=arc-20230626:i=1")
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797017361;
	cv=none; b=X2JfkEGSyqOf80q813c1fngTEowCGHFUBiUqNP8o98UixPQEbYFRXfEt0jVgk/iaoKUYaDeSxBcUfBtBB0HfvR0i98s9meSfjUKFn62i3C/DfAyC3rFIEuIIpO5jOqXBpfvme+9cU20ieQDCC7UY5BrwhVMf4U5YO51n1zKwhj8v3Di8+bglLt58pXzc4M80ypwl7s91+jP46RItlnqr1ePl9KAcZF5O6zOhU03zC7FC4WEIKpC4kCe+tZt9moD+t+zOyPyyXG6Kr6bftPxJT8MfbFe92sAFoAsb/4IxWXcS7BY3kMVQvfk48EI42nYfko2rsYb1y6eSDYgh5b1W8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797017361; c=relaxed/simple;
	bh=o+FIYh9kEX5oLfn0Oe1hi/VPceO42yiP+E3pqV2l978=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=HffE6A1quQGD9nG7q0ZUuZfc1hnITjFiIwl343/1BriPT6XHccJ7zrD+KYZt5wcWyhHltqa2x/bs9AIJqwXfn7SeIiXufQNXjriQpiasA4C17MY/z7ba2d4/nGdAVWbytWZsHcdFFvA4nugRhcJj7lrRj2Zw+20ZpoC8eQA3z4jWtL0x2U8v7HrewyJdXmDOmvnb81VRSIlCwnQ8swItQof9rR7kYDoq7wICSvMzT1tX3uJ0+N/4O4qwXKxuupBb9udTzH4kNALrZXu6Oe6yQTQHeIPPo2Maz63nMfnrf4VRVzgc3SLfac7+pSrpmcXZbFQgNLPhGuY37r8pHZJLeA==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1797017360;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=o+FIYh9kEX5oLfn0Oe1hi/VPceO42yiP+E3pqV2l978=;
	b=EbykwHi3RqvctM2X2vGdA3sG/yAdzjY8IvY1ESNcI0KGEJ80d62JaEsa+1VHbmTEvoQ44B
	vzDwvoqzIIRedlWU+BRrVTzeztHIz4qLC/ReNDdrDeS1CFKB8YvkMZ9WtwN6aFz3QYtzPx
	y/+g0yEOJXoW2dt3LlKghBWhymIbpOA=
Date: Fri, 11 Dec 2026 19:29:10 +0000
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
In-Reply-To: <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: =?utf-8?q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>
To: Dave Hansen <dave.hansen@intel.com>,Sasha Levin
 <sashal@kernel.org>,stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,Ingo Molnar <mingo@redhat.com>,Borislav
 Petkov <bp@alien8.de>,Dave Hansen
 <dave.hansen@linux.intel.com>,x86@kernel.org,Andrew Morton
 <akpm@linux-foundation.org>,David Hildenbrand
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179701735704.6.3040549551865701971.1853860078@8alias.com>
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
 <2026-12-11-1-daily-reply-0022@kernel.org>
 <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1853860102
X-SimpleLogin-Want-Signing: yes
X-Stat-Signature: n1scg4wtkqserotawrf4rcy6guyqb66h
X-Rspam-User:
X-Rspamd-Queue-Id: 6909B1C0002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797017362-789101
X-HE-Meta: U2FsdGVkX1+NinpznTK6b6ND5LNcwC6S2bLlb96cXrPxCRDxdZpKvZIyiMLy9bDN7b7xc7ndYe/5eM6YWM4nVhvaZ57kRVZBKx/8CMLpZDyw047UoJokgOhLTcbBlvvq9q8EJ0J/011oMPjs/RihLzbq1yuMD3YZrrA0l2xZ9GYfmFZs7ij9V7XlCUOJ8SMWIlNF460jsUwPRIbp5LDMqxpPefxqPfgwya+cbFVM/TGIMNPUmpmOW/fZRVcTZKF88ht7QNIgrOf6dr1JnXOMutB2G8HJe5RNmE2M+l/KwC/4ynlgPmZahm5E7wl1QCfiPggoOO1gZiDnWUu71kmdWmbsAstgVypH1d/1aRhMnAKGhrN0yGkCFsFf3ZMqNqR+PrkqORmQVi1L7UqqWHBDJp9lcqEi7Uxh+57MPpWcOMNbkIss+ZX/dfkTQyG9CWvJD7/5AlGfikRzpEe/HOeoFj5S6YqHYFRs4c7iOkM2Ld+N5Ge7iSQ+irgWBKkx2g4kqcdgx9qipoPiV7mUy8xQqF1FxyeIZe60/qauxvxHIcQOs6e5AIIL4WbTD3za/htMqCrH2pDVjfNw4l5OVjN211DliMMV5o96KW4jgXRkAUyBVJELPoIvhmz/pO5LhD+KRuwJLY4ZPawrsqFGpjcqqT8DGX1dWOzyOACNsxLLjDygFoF2Oi8l5z34vCAxx8ME17TFJ1TfaPMPMxQhtam13caKigl1ExyNxmkWSxFONYUMkojXHehVO1V5SqDg0LFqr2c4rhQq9Evlu4Jk86zAcwV0PjMLUa2sohnM8g0NR3rX/RoXz6TQ42pagbzIyiUWlD4l20MUf48pyJl6jchNldbI834IFEoZPpTC2iOfT3Uet5o4oVjki4aHjQkmSlcI0dpokkbi0O35OrjnPbIeGSEwy2iX7fxnCX31ue+aj5lc4sdWUHHJ6zWwc0IYzdh8o5+e5Ckur58JFO0dr+e
 FQVF6rV4
 FtjKMRBN+MQ1k89+FR0SciCmLw5ZRjlMujU+0Juk9CujnN8P4A0hiK1QVhIMCidS1kk+JudY08VRI89lpjuGunTXQ6sxf/AxJ7CqljJXpiu0hI43i7mLhH4Yf3B6brZ6lhCSE2nidLfG4uFSlhj5CragBq9pzHd1uRva5/x4AdYtSxlznrYtZ/ansZMXZNmkp4+XyBRviJcv10DempqCHiBFXInErqiRu37gD/n9/eg2VV/e2s3Tz8PztQc7Vazs4Gh5YUqhQU895j7iP7O4K5nBX+Zgrsw670RNaguWu7dX9JCWJo7D/f1bYtD+T3K6r/nMdfrvALfIoWjVerD2PSYKVrrtiwg/ueDihlDd4hpCQnOMc+FlAohRMCVr7vvkjvrjhU6ASpRGSqkdz3qlPjN2oXZ482giuMoZB+ILsRxsP0c/76er1MzRXYCTSg+AIdi2rGQ/ZnyoxZ1VVmHoZ7oGB8lkL1+W4PBNz2yOs+H2CyJESkp7dVKOwm3tTv85fsGpEu9GyAxIdQhhZHC6dGI1PI/qtPbMjUR7dZ8WXRgKZXuePQb3DVCwQYXKl6IbCHoJgvpooDiYcaRHgbhtpV4HRqDgRNcITbzGj3mew4Hjy6Op0U8JZVrcPGVTT0OkDOZPK8z6p6FjWj46GsBaI7tkTK+9dEr1q3vnHwmvgEfmNRLBWir2bcfR83VL+9yI08Lp5XUfUkjmIVAnO5w1smtdqnZUu3904DUknV8p1AlZbDro=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> This looks like a purely theoretical problem that can only be
> triggered in _highly_ contrived environments. I don't want to ack it
> because then I'm on the hook if it regresses something _real_.

Incus VMs hit this and won't boot correctly with a standard 32-bit
Debian image and 4GB of RAM. That's how I found the problem in the
first place.

Only the second commit is theoretical, but it was the same fix, so I
included it.



