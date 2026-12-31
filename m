Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6214606A684
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 14:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hi57F6xo
Received: by kanga.kvack.org (Postfix)
	id BF0FF6B05B0; Thu, 31 Dec 2026 09:10:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B9A5C6B05B1; Thu, 31 Dec 2026 09:10:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB05F6B05B2; Thu, 31 Dec 2026 09:10:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9261D6B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 09:10:37 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 16DF3A0C7F
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 14:10:37 +0000 (UTC)
X-FDA: 85604463714.25.A5FE5AD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 6157B10000A
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 14:10:35 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hi57F6xo;
	spf=pass (imf14.hostedemail.com: domain of robh@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=robh@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798726235;
	b=NN5w31f7ekScsTboXe5BCiaMLTkuU9+3745v/yuVL6VGdxnoHFsxt9Ey1WQJ3IWDbwezIT
	wRPwSN1JevBJrm8rc45FrnAShqlTQYDtezVvEewoiptsU9NRSVOoWiJRT0XFUfimFC1De7
	Km3pajawCS862P+9THQzgMNHX/Cdkt8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798726235;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0zEMhi3TWWfrV9Rmtsbc0SotgHNKyKzqJisle4mvUw0=;
	b=HpQM+7ipmjrcsxyBV4X9b9j9t6FfQZ00wmB+Wr9FVCs/CtmDv32fBuswZYcsxURSg9xiX+
	gSDyLs1G0YtNfYsNL21LeIfyMMX2w72F7Cf3lp8lSioKG+4UfAXwuPj+nxJWNT7MQd9Pc0
	sME6Zuy2/zXqz+e2lJaeKdhiQbIPfdY=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hi57F6xo;
	spf=pass (imf14.hostedemail.com: domain of robh@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=robh@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3B6AC43C13;
	Thu, 31 Dec 2026 14:10:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6272A1F000DC;
	Thu, 31 Dec 2026 14:10:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798726234;
	bh=0zEMhi3TWWfrV9Rmtsbc0SotgHNKyKzqJisle4mvUw0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hi57F6xo6HZhbjHx/cnC5JLrDGoQNXOMtI+k1aaAB/CKyw7V3h2i+caGD/GGf8EXB
	 2coU0130MPF6Atc736vvIV14yZODntJmWWtGdfo+in4bcyb2HZwnrBe1SzbvMgTKqr
	 5sU8kKohOYox+GT2LXJqfarDI0zhAZMzxzhXgx/J+Ji315clbN+YZK/yNB9vKNjSp1
	 C5nvv69LPGW2LhA0+yB0M5y5V61EK3ip4HnOsRyiMPA0w5CIaKgD/gpAARCkd5Tfhe
	 qoyOBu9HGGOI8y+t9CDjBfECscTU50bIppPBDC3W2gXZjL9NHoiOeTywWSw1H2xEQH
	 1Bn9eT+Qyd7Ng==
Date: Thu, 31 Dec 2026 08:10:28 -0600
From: Rob Herring <robh@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
	rppt@kernel.org, saravanak@kernel.org, devicetree@vger.kernel.org,
	graf@amazon.com, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: Re: [PATCH v2 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
Message-ID: <20261231141028.GA358042-robh@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-2-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230185325.3308678-2-tatashin@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 6157B10000A
X-Rspamd-Server: rspam03
X-Stat-Signature: zh7iejsbbtetik48rndr58z7iwmfdrc6
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798726235-403211
X-HE-Meta: U2FsdGVkX1+rjJKiulWZlbBLWsm6MfWjzOH0b3nOtLdjVIo+9otembmPEe3HkMD9BA8fe0JLzwAmN716X4EpX9iSdRgnpdSsSoI51OlbRetRFw/YUL++882p3h2cuZ1Uxwl5peFlqf7JSjxH3RWO5V8YU7yMdUELpwnndRAQXoSW5TZ6e4WJswcrHTUCMP2Gh0ghjxDYidin7f/O+xTIgDcT02cJDXdeICPI/q6I4kfU6aGStwasCqVtL8JI0OvuWnJmj2NxP+6RzArl4h4uCPu/wWhUJw6CuhR0h5ZDMPdoxtCFSbClIvY2lwOGGHfshgxxgiDxxaYGQni9OYAAMI4WH64+uV8OEYcQ6L1qW+VeqyZY0fZrgJLvURFLJL/gidhqB6lOdNaC7PB471O3UkTmkxYb7uRlm7uP/dhl3PZH8gEchDalNbEx/ppN8ODTq0msPv+cvlpFJJV3H2TLptBi7j8IyE5ddqI3iMxLdNK2aQALHseSVnSW2x6/3ZADH7YnRC7BDwIYOwAEgwkQaJ4LO5HKNyQAiJMKfqCRO1jZHKrkgA92HxNq4zH5DvWuF1zOB+3l3odoDvaoWsi+9jCIM6w3PFuh7MM9LCnqk20uWt03TzxpNIHPNcBd+l+9Eudx0kYryRhmPBUPJZNgyv30NinJ/0t8Fy+Q9jkWhTJ0TzChU7TbiIzrT5krgFnaR2rf6Mfkin3jZrzrLYdnh8OYNquGlxwB/WIGzesMQ/FyIyoglQfzuRekd/LtmDNmz+YHL41L/zurkEN0EqydpNxrKgkWDLeZv+EThrNn3TNfkNJbpOTqDVEwZsbZS4Nty+LPRj65zKgXKB/gOsnEdqEL5asbEHyOlIcfHy0ZA2ssX80Kik/+gMleMDPtRVXG2bZme2Vwt8ccJcXB2F3M1tLyHRrdcZv6e28s14cEuuNhiCT87oGHwoA6Ldy0oqQFmUem7oqAYk9+3Egr+1u
 M/7ppbvq
 OLIVV2Uv5RKCap6yZQe5VErn9qvas2C/t1XLn2UTxFf82FDvNP5SsDdQb/9mO0OO1qVLdz/IoIFRQD8MUk39LfjKwjRbTMr3Z3tJbaeRyT2VScVQFQlw4zRNykjba88B5RtE2w/mOcz3UX4yXUPbDoFBEGWCgFTkz3JsYKQaD1lslUZ1wWK2JY+Jl7S3dgZU14MZUqwf3+G1w52WPDWkIukh0CTbZYVM8dMBNkpPEgfu3g5ezt8Abbna0nKAuwf+hSwKy8hC1/2kA/7P/WXeCVKldU4+0eS4XHcw/LfE0/7Uz3sD6h8EX3vnM6MwxIE6cJusLHo4bnO2bCfccSOwrlISXdPduuz3JO8Nk3zrrBdqvaOT8lbVt8hf1weNXZw9sB7bZEQ5GSSgKdVBGh3olRmTss5pk5prpmxm4IOde1nkhmgrdOgdjytNH8Zy4H/aAEJnmEUPayRaelaahVKDZibcJTYeOyX2f8iQDLaiAj7S5fsXvFqSQBzzpnbI4fgTeNNCERW0Nn6SX1lkGPfAvnnsMr/T2+atOrp1jzYCkUf+4Q1I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 01:53:23PM -0500, Pasha Tatashin wrote:
> The FDT guarantees only four-byte alignment for property values. The
> preserved-data and blob-size properties each have a 12-byte header
> and an eight-byte value. Their values are 20 bytes apart, so one is
> always misaligned for a u64 load.
> 
> A regular kexec with CONFIG_UBSAN_ALIGNMENT=y reports a misaligned
> load in kho_retrieve_subtree(). The same access can fault on machines
> that require naturally aligned loads.
> 
> Use get_unaligned() to read both properties and to compare the saved
> address in kho_remove_subtree().

Sigh. Perhaps I should have pushed back harder on letting this be LE 
instead of BE like standard DT. Then all the standard access functions 
which deal with alignment and endianness would just work.

Rob

