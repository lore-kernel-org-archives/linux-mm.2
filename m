Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69AED606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cmtWl3t5
Received: by kanga.kvack.org (Postfix)
	id 524746B0754; Thu, 17 Dec 2026 19:49:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D4B56B0755; Thu, 17 Dec 2026 19:49:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C66D6B0756; Thu, 17 Dec 2026 19:49:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 178906B0754
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:49:42 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 120EA1604BA
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:49:40 +0000 (UTC)
X-FDA: 85555270920.08.0EC1770
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 3D02E8000D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:49:38 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=cmtWl3t5;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797554978;
	b=KaqcJTGinAhY2fa5DUq3597x/kTqU7vHB31zC1/ke4BwVGoVWkAmaBCjzuSb4Sj34LWDw1
	S7+9r+rfk/H5QWRpn9nTBbXZTHOfKhK2+sX90gysQPcLJpFWUISueWnlP7qDKyCnMkV+cl
	bEzR4Znuk3A7B9Wg3szI3d6scTWGepU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797554978;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YAb1fy7l5J7YY+7jOnB6azrfnqbNsm5Fuak305VlSuk=;
	b=3sYci2VUkkudKXqhFrlIQ77MXdUzOpyeUbj3Yjp9j8GWMPp+Ozxqmas1OW6cFTfhXXIDQO
	c9uDGhCH77TmCjZWY5MvwGG1giwHo2NXb1hF7xri23L/LdFcV1Ih6ZsDBIR7VHHlzJUCoN
	L8Mjs5CfOnEYSr1eJuOOB5Do/H6RhGw=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=cmtWl3t5;
	dmarc=none;
	spf=pass (imf30.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0FD814092B;
	Fri, 18 Dec 2026 00:49:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B977F1F000E7;
	Fri, 18 Dec 2026 00:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797554976;
	bh=YAb1fy7l5J7YY+7jOnB6azrfnqbNsm5Fuak305VlSuk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cmtWl3t5mUFn4TX7CEug1uK3PEtOfP69Jxb6uVT+zJvIoTjL3WhDBLkpDnxW0FEGP
	 266sD3kQP/ND4tsVZ0X15Oi8x73C6Nhb0fia1EjpgdUkSS00l6GpP6OkA6kby7Os32
	 9xXAHYNKHVsL29ex7Yvhk9OSuuSKDHQn2CEXxfI8=
Date: Thu, 17 Dec 2026 16:49:36 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Qian Xiao <heyheyco@gmail.com>
Cc: Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, Krystian Kaniewski
 <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in
 xas_find_marked()
Message-Id: <20261217164936.674822be2fc3d63fff4d1979@linux-foundation.org>
In-Reply-To: <20261218002134.2529324-1-heyheyco@gmail.com>
References: <20261124213424.2224554-1-heyheyco@gmail.com>
	<20261126190847.3064508-1-heyheyco@gmail.com>
	<20261127222110.3755894-1-heyheyco@gmail.com>
	<20261128191203.6d8a42b8a55809048367f903@linux-foundation.org>
	<20261129235255.848478-1-heyheyco@gmail.com>
	<20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org>
	<20261217181132.2249852-1-heyheyco@gmail.com>
	<20261217112009.145e83b7afae607c5fd862e7@linux-foundation.org>
	<20261218002134.2529324-1-heyheyco@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: tmgo3ekibeoingtipw4sbpq713bmz4ia
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3D02E8000D
X-HE-Tag: 1797554978-669804
X-HE-Meta: U2FsdGVkX1+GDqEiD5O3iCvqpHLAvlirx8q7l9tcVxGjnLMbze6ww/MVy6TUW5WKJuRH395HYp7+FfqdxXzkbeOSPUrse0E/cA7RJDmRvzoGNCFM/AOaXPmMAuHYorIBJsZjB+bcoPzOWRUYdnhcmN1xd1X5HKKvODURwbOp/1NGAff96dB7EId/1Z6BThhfxMGjVgX7zEAjQfNXfchCdRUv0pwXMfUmH3I4N5DCHds5akHHXMEI5IXBYk/vRoS/pLfaHPkjOkUDMf0tvKJRiidkyOB75dcIbrpdNup7ObIOcFG9agRPx7YP5oO7PKyEV2/WRT49dmtGYS9HMwg2cjOF5rkoLSkSUJ7q88QQonw3x6/cOf1OTavFe8/8QwlwjORoBANuvRJlbLJvIOhg70whBx++t7lMerJjNBop9jPyGVQJi27La3BiVHKRXmLUyZ/dGc0xJ20GMyK2WUwosDEQ+GXxlJBfYeZA3UNr8Fzoz7hZz8VRDRD9aKCKm9dIm38dbzA1VDN8Z1R8Bwp+6MIclbc4g2djrgYVTtdftDVmpmfOxk18RPOwVwJbsfFe5pjVO/UhlawaxDJuCOQA8BOxWWAM0VC+5I2eKUwIqHnkdG5Ywy1il0O0bOyhFeAP6EK4Wpkpmdxp18ETViXo1PZZFgqpZxOirphv71cDxfzpl0o5QM3K1Jm0Ph4XjOoAzbvPIhaLUii5NYSowU+nHRHHjqVeH+YAgl30Y/a7OFLLgVekMm178xZnWUdKUzSaDuKYJRr27l/DCMgyrooh6gNDaE3tois1hEVLySchsSuVrBiK+Uo5ekrsa6kLTCPrpMIbuVeg2/8/YB+uuzGxEXyEeDPfGMNu1hBdW1epnk14uepebhp4+E7dWLxysLsKP09VmpAmB22CYHtwxevmpLraOf/fre7/89Xds8bC1WX0tR46KM4TAcZlV3TfAqiGwtO7CflIwTFHD9OorKr
 9jH9qGuY
 OperecADW244AtCniDxbtbYAZs8VStdx2Y4JEHyqY35LDCp6mWk/JU+sVjhzqgxEMDFemB2VZu0WaX9DXfvPkk9VHTJ1Jcnqb03PKzmDUpVt1MDrL6tyKklsYOUnz4gOEuziKdTy9dw+dlFRKZWp06cRiInUuTm3aMrhf5MO7riDMz63qKghvqouD4JxCVeBuC8Wc9+kg1A1xoVh/Y50TKqY4nUF31LTbmxgy951KMGCwnXKeu1nX35Ki+fkRtPJe+157zye6cmdjV4DSZvJJ4a0txqVJ1C4tGtrgXcALqiBmYHirC1gLRttiSsN05hQX5qq8XpsBYI3S3A8dxMvAJ6N3eV0V3XCzJ0jV+b0swlBSjAH/YZnEfDKLwf1ZgWInu4xHSxD81FykrUvNBEietH/krBVkZZeQEGtamLgoz4kK12lIgG1Wuuyb0j91H6S24lowSQlLocib+2QAO2BvcVzy8Z6HskGgHuOLD4neWRul5eVrbwi5c2F5yQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 16:21:34 -0800 Qian Xiao <heyheyco@gmail.com> wrote:

> On Thu, 17 Dec 2026 11:20:09 -0800 Andrew Morton wrote:
> > The xarray.c change is very large for something which nobody presently
> > cares about!  So top priority should be getting this change down to a
> > more appropriate size.
> 
> Most of the size in lib/xarray.c (+35/-1 out of +57/-7) is
> xas_was_split() and smp_rmb(). As noted in the changelog, no in-tree
> caller is affected and xas_descend() (xas_load() / xas_find()) has the
> same RCU behavior, leaving verification to callers (xas_reload() or
> xa_lock, per Documentation/core-api/xarray.rst).
> 
> If we drop xas_was_split() and check the canonical slot directly in the
> !advance sibling path instead of rewinding xa_offset before
> xas_find_chunk(), lib/xarray.c comes down to +22/-7 while keeping the
> xas_pause(), xas_next_marked(), advance = true, and xa_find_after()
> fixes.
> 
> Does that scope sound reasonable for a v4?

Sounds great, thanks!  Please prepare that as a 2-patch series - I like
to see the selftest separated out.

There's no hurry on this - mm development has fallen asleep so any time
in January would suit :)

