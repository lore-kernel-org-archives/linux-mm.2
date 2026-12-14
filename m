Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3288606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ow1VnGbf
Received: by kanga.kvack.org (Postfix)
	id C95036B05BB; Mon, 14 Dec 2026 03:31:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C6D516B05BC; Mon, 14 Dec 2026 03:31:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B830E6B05BD; Mon, 14 Dec 2026 03:31:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A07676B05BB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:31:54 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A7C8C1C4291
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:31:53 +0000 (UTC)
X-FDA: 85541920506.24.D95F753
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id D0BCDA0007
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:31:51 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=Ow1VnGbf;
	spf=pass (imf15.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797237112;
	b=1F+9C2VxGy2BDWKGqO0Qz2tBaQLwq2Woc60uzuoCm1d5HoTZxbmSnrAh5rJ9VbkxGeDxT+
	7QzojStXae1VxtU6xbVSNk72uVTrZ5QQj+VPUUSGkfyKKZEA6xtk6rj0NvIGKahQzGYiRU
	Zvv9td8Yav4/GbUtfBQP66fmkUzFKzs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797237112;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qDczyYUMqXCs8jM0KgcRM7ANwEr0CmH4qRv7xxFC45A=;
	b=ukDpI4j3IBp2cVIWfrVCwjHxrWFHeEbwwdKivZn9GGBfRYxTB+JMH2G+Ug9gRwuT6apQOR
	wSItmI7dvnAN89hFiVd6b41iZ4/Q+sULeBlxPlupimChgoFbEVuzsInDE0kn/4ge1rZmZE
	TPIG71K5P0VBo2es2d9j9Jl/DIMV8mM=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linuxfoundation.org header.s=korg header.b=Ow1VnGbf;
	spf=pass (imf15.hostedemail.com: domain of gregkh@linuxfoundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=gregkh@linuxfoundation.org;
	dmarc=pass (policy=quarantine) header.from=linuxfoundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EE28E41242;
	Mon, 14 Dec 2026 08:31:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56B5F1F01566;
	Mon, 14 Dec 2026 08:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797237110;
	bh=qDczyYUMqXCs8jM0KgcRM7ANwEr0CmH4qRv7xxFC45A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ow1VnGbfnz/g5a8UDXz9v5T+DL7Kv1EPp/srHwILcodxtghGKgmDQ8L/LVtYdr0Ba
	 5s8eqJ6RHu5fKwGmDWSE17POVlamSaCU5JP4ygp8314twZkA/sDTwm+EULMUju1zcU
	 VUPHrC0mjshwb9JN/BmM+SW3F940F2MWMTGUFtr8=
Date: Mon, 14 Dec 2026 09:29:27 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: SJ Park <sj@kernel.org>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH 6.18.y v2] mm/internal: define mmdrop_async() out of
 CONFIG_MMU guard
Message-ID: <2026121412-degraded-substance-228a@gregkh>
References: <20261212202418.664587-1-sj@kernel.org>
 <20261213220142.7760-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213220142.7760-1-sj@kernel.org>
X-Stat-Signature: kwbbpphw1o5qab74o31k3dfmjcdrra3h
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D0BCDA0007
X-Rspamd-Server: rspam01
X-HE-Tag: 1797237111-867932
X-HE-Meta: U2FsdGVkX1/++0n1Ykvjh0wENL8/o8HMszqY583U8nb19IFFTOVwyjNLw1A10INfv/uYtOyg+1TTOY+jtpVA3IXjaYYdRQ4OtWrFLlYdK52bD0XDpT5dOvFo68Z75OvYTfMCAqXqHDYCKX8GGgv9U6I0NaxhaARjB6BN4gs3ZnxFGTQFThItF47KeoUVaISLYqTSodT/QgT0bL67qnPd5O8RjUut5TnWYsd03y4TBUe++utpXDIcDZhrf4QJjmk3bkPJGvrsR6TNyH+yg3IHrzgNHsxu/Rm4SXdwrmkfzjKv2/d7xEKpKrYK8pvSjmSj8QQgZ/N+Op8EaUdXdJxnovE+hDeaHXgcpSHPT9/00ep26+7w1MITZg+CCACcyp91RZtptnYvpo/zLC4CBphV4YXJ+mm9z5HRho8bcxREAZHetyR5oghY0d2mcIM/vKScUq29XvPVDJ41AbSwG6vqEaadNW34aL3Io/EiZkWuAzq/uWZ6cFEod4IMateVJb18EkaEkGUMqTgqTGWZpcbxI50pNBS4vJjJLUapR3M1c7ahNBuiRVQFvqbjHRA7nNd1ypv7zurrZ82T0FuQE6cCZnsTAJMjZ0sxfO2IBVKYb0vDN0qz1y2VgHAO7dYc2dlFpgNoMVHpcq5Rsv7/XeDsDEUvTky6lhTx/ROFvrQswSus0YzVC8i8roZZYEN+gImZoKU3NUj8fsR60pQRkjqU0ftuAv+iJ0GPptw4pIvyC329YH0yYQWLTFKSn27/H3FzAWJdvInbDR+dFilbVDvDi0j+3AU5RUsSLfaggJojL55mR5Lfmi4Oc4DPkZM+cJXM5iPlPWFOwLUTvIPSAPlQYRT/uMfWNOpCHUlf/xCCn8Ln1WmUV5o0aeDbyn6840BTr6VI/EnLRVetg3c8TWN+GDfvHresve0j7z7Py9xuOHb9QwyUNajzTeBo1bXMRSGN37fjXf3uUy6PMlhXUWm
 I285m0CI
 SpMA86qnvdxS2Sijt5qcByianSxB7qwZQLaf9htYuC3CtlGn/WHt4RzrS9IlHsRWDNFFIRAKADVo0jKzIqg/zaBSj9L2CtOmDcSFcoufXXHSSOFoaEDvtReiOwe+ZwWH8q4G4gzouoJgJKTsTHSLL0aTBuXX/j1k+J3T69GSg3XaRSD5yk4Q8LMOa1dRACytoKfbfCAV93ED8D13DP8zZfvM8mskIATwcUvf70Xa41f0jcLj3TfCh+yMbTKKRaRdGLFLo7Edk1K7OeAuhd9HWCLv6OXw4IOtaEOrGTjKu9+vVKh29tRw70MeswDIkox7G05M6SX27vc6k/NtXG/RiKjRzgo1ydGB7hiL8cZApP6Mi30GBtkUuEhA+6waAPG38NERhHDPlkZNfJZeIHzwzkofxFJtmvTq9sq6VKvFEi3va6DTYYR2JwEXa0dN0Dey076LmVVgcakwfQgxXAC8mUp9x45dpEFWl6yKtYXXoA8Z15FfwHkvdOoOh6PXxhikNC+Dx34g+EjFjf+Z0b/AESWskJdznf/QvzyPmxFXwLL30cvHZPJVfjBjE83bkH9RzQ01kKY+fKAr3p9c8ZeReXbwmHQb+/LWtM/jmtvai3VUc6Jw8ohFglMAfRA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 02:01:41PM -0800, SJ Park wrote:
> Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
> vma_start_read()") on linux-stable-rc.git fails build when CONFIG_MMU is
> unset, like below:
> 
>     kernel/fork.o: In function `__put_task_struct':
>     fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'
> 
> Fix by putting the definition out of the CONFIG_MMU ifdef scope.
> 
> Signed-off-by: SJ Park <sj@kernel.org>
> ---
>  mm/mmap_lock.c | 2 ++
>  1 file changed, 2 insertions(+)

Thanks, I've reworked the commit log text a bit and applied this now.

greg k-h

