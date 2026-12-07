Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2493E606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXs5Ui0o
Received: by kanga.kvack.org (Postfix)
	id 44FD06B05B9; Mon,  7 Dec 2026 13:11:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 427386B05BA; Mon,  7 Dec 2026 13:11:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 316806B05BB; Mon,  7 Dec 2026 13:11:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0F0036B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:11:47 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 85179806A8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:11:46 +0000 (UTC)
X-FDA: 85517980212.12.FDA02CA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id E32D3140006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:11:44 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PXs5Ui0o;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796667105;
	b=GuJAPyamVl/5Fj3Bx7ml8ZTIEj0yC5BulwFo0GIpPEXVSmA5f1dMJ/kw23oZB0SN8G86Pa
	+LwjoV7sKaJDb1NnSY/CDQAdIgvlcQBA+7w/uFvV8c3eyyOtg8Pg14YnuDv8684x/U8fvd
	9ItFx4xhXR9bfNzUJJLZGX5A9iTmMJQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796667105;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+g8f3ISBEgtUiBdXc1H8B0WNYS3O5U+MQjQDMVl1qt8=;
	b=0c8uKbynmm2l0Q2ect8a67kNTQYKSeFZYsAwwGW/LaJpufWjkwWZHQzgR8Z8ze79zWLwPI
	RNzl6DmfigwWwlmwZBsiFIgY5aINPfHTpBXM8BKTxFeJTGM/yRxsrqkbMAq7m2GUiDlbYw
	c6ogGy3u4SvtFqLJMB2Ik+Vs1GGJOrI=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PXs5Ui0o;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 344D145228;
	Mon,  7 Dec 2026 18:11:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF8711F00A10;
	Mon,  7 Dec 2026 18:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667104;
	bh=+g8f3ISBEgtUiBdXc1H8B0WNYS3O5U+MQjQDMVl1qt8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=PXs5Ui0oipjUjI/1G5TbLi/f8k11q961274/WHwy/ps9wkmKqAXPvTteaZ1bJmp9t
	 GTSfLwu+eo39HSbA1+SMKOGgJXsjjyphCPlgMregxFDACdDb9kKoGj8fZqNjzGgN0U
	 B5u0lY1QjySIdkpBf87p1jq1qapEfwiRDwSA7s5ZBfZAkqIdiSfi6UmPWyDfyVhuKw
	 pypnEBIvjdbFL6lbhCuVONTS0GEQPlOU4WOLpTqTCz9T33GsT8dLz8xE2cf9pN8TgY
	 7HfZmXnyzA0QHTzkCnf84pi5LphsH2DISdrTto9gCmZu+uXRnT/UtfsztZxmxkXZN5
	 oM/QWNvHjXQIA==
From: David Hildenbrand <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Hengyu Liang <hengyul@cs.unc.edu>
Cc: Baoquan He <baoquan.he@linux.dev>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261207171526.1621748-1-hengyul@cs.unc.edu>
References: <20261207171526.1621748-1-hengyul@cs.unc.edu>
Subject: Re: [PATCH v2] mm/gup: fault in ranges that start at address 0
Message-Id: <179666710155.4440.11261215664580771482.b4-ty@b4>
Date: Mon, 07 Dec 2026 19:11:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Stat-Signature: enkptcac9chfutg3trck4dnb3m77jr5b
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E32D3140006
X-Rspamd-Server: rspam07
X-HE-Tag: 1796667104-213196
X-HE-Meta: U2FsdGVkX18GC/pG1VQ2C/jg0+kqpIM/3MG9lrrESu0woUFqdo0oQAJ5JYF/VcMCDnQ8WwBbBslBdpwPgOcUBox+y8Gf20eV+3m7Oe62UOF8Z+7NbyiOue3Y/JPE3uya2tpZyEwcO6M/Ikrq8DKrdI0A/bQN6nLpm/NcZC/AZBpq+3Grbo+rcwe3jFJByGlZ61QUxO+tU4z6hulqFsFdQ8iOCa+OFOjnyyxBDCYdHHiw2wKxRxuXlhWiOtKXLLPnOPwwgcTRj52C1K95IPGuNMA4J3dXCo7yhMx1x9KxKjfIaVoqyLAUHXxh73Zqr9JwoHDpmtqlxaJRh1nF0Fpw2wGYLPTV6McT4Z1LcUCoYoRWBZ/5KTnU/96yM1OmjIH3uYtq3wUbY4EjZ8JwsNiG1r4xUI22i9yuzVxz0knU2SWKgpKZkF5eyKtaNjCbh+1tM3UaHwk6ig2HYbQ6dcaPCWSZMVRStc2fwZMY87UTIYQCRQDh4KhqT45VAXJ3ogVV9sGNeTaziUJWNbMcc70XxroiKfw+K1KzHjMa1hSivdJWjZltwZFb9ML7LYm1UwqIRN9tDa8fmj9V4zU0XHRV/vF3lP+z31Iu/iyWhygwlwZDmJDcG0YYq2BS79W26sMg3Dy2ultZlMrxvZ+cbo2/1vBWexMp34L4YJgWe7cLim1bZ8mxRoCdegJ+DHGcTuLbpZDJv3DU8vuQ7UQ2x+WFL8IB2RYy1qdw5c5JjO+Ai/6VSQtxWVb+2fiM8nqWX4qFd+G2baFtTnB4U1G3uGqCLfNU5fQsL7nx+KI68AvffSuejqPvoml6jZL3Rs71yHhKzxNYVI/+dhqa4ZSrvlq47XqyrAYRPvGlXPhzr+TSf2LZVPvVVd3pSwGLvp0XH6IfTG+bYKS1YdIDgFrzgRSKZuLjZ++CRTiiqWoFYMUfjLR1TrZfUBBCm3T8oMnS+54TalIpWlHRy/IySUiutuM
 orot4g7Q
 q1sSz9NIrtfQDyZhrK1pJs0S9naaryNb8djZr1pfOmpvhCkDJFwN3nbN8AiE2WKjngfJC5sy4+fXwRcNPSxefd9hgxUAesv+KoN7eFziKhkp/V+n31ztugm1VIIzN/f6p3IichOqBSE/xDhsdKRNn7X+t5BjoFi/YJrCkOOGcrYwQxdMDatHjp4qM8N1X3XssJXzMeXi6Tg+a3/iRNcCWQx0W1dEMqeNwCcHUoEMdD23vmfF7kM9kalylEXDkIralpfRKsWGHh+9Xagq9AJpSVM7MSmoOS6JolbtS+/VsMtiJt06eeDTq+haz/CeD7JaJZkWVVjfVbOLVrVnU1mVLhlZ9VNlkiRI+Kk332Z4iSzjFgjLzkmbJgNTi9jW9n2CvsOL75XgtdDXuT4trIya+ki3VAZ8A21NU2X5M8XBG+euKwjGGbcb53IpHxT+w4XiIN4A52fZTEj1Fvk1fsOi/X2hiqQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 12:15:26 -0500, Hengyu Liang wrote:
> Commit a7797e74bd39 ("mm/gup: clean up codes in fault_in_xxx()
> functions") made the loops of fault_in_readable(), fault_in_writeable()
> and fault_in_safe_writeable() stop when the current address is 0, to
> detect an overflow.
> 
> However, the loops then do not run at all for a range that starts at
> address 0, and the functions report that nothing was faulted in. As of
> now, a write() from a buffer at address 0 fails with EFAULT when the
> page is mapped but not present yet. Mapping address 0 is uncommon today,
> and usually only root can do it, because of vm.mmap_min_addr.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: gup-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/gup: fault in ranges that start at address 0
      https://git.kernel.org/mm/core/c/af050ef4

-- 
Cheers,

David


