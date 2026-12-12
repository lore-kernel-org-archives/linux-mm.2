Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42326606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 14:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=mXePp9tE
Received: by kanga.kvack.org (Postfix)
	id EA0996B00EF; Sat, 12 Dec 2026 09:57:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E52416B05B1; Sat, 12 Dec 2026 09:57:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D67916B05B2; Sat, 12 Dec 2026 09:57:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B45166B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 09:57:24 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A472F140C97
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 14:57:22 +0000 (UTC)
X-FDA: 85535634324.28.61F6564
Received: from out-2z4y-a154.jellyfish.systems (out-2z4y-a154.jellyfish.systems [198.54.127.154])
	by imf31.hostedemail.com (Postfix) with ESMTP id C094B20005
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 14:57:20 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=tychen.cc header.s=spacemail header.b=mXePp9tE;
	dmarc=pass (policy=none) header.from=tychen.cc;
	spf=pass (imf31.hostedemail.com: domain of hi@tychen.cc designates 198.54.127.154 as permitted sender) smtp.mailfrom=hi@tychen.cc
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797087441;
	b=IBGFp4O7FbB1DEbfA0m6GYvnhFg0GdWt4yzjtivtsAyqFzpeFTCk/2pWrzXvu7lPCcZrom
	/RgFzQ+FGw1ndPqcT7FZnh978TWmkCaBvTIRVmfR9fD1yPFnUEJk01vkZUlPjfEM5vPX3+
	vvHQCwkOcW6sH7INjlxMoB7S6F0Iar0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797087441;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G7QCFIh6UduZUAV3EssNOZ2xRJDE76HvRqe6gO8ZAR4=;
	b=NdMuP34K7YcKQC6nGJwEHwpJtLUrAxW3fA5wMWFtjYeJQ4W6KEPl/jDCAacIIeNMsYDYrA
	AQ9d8L/n4UVwRm/eDVvMCFPysMm44z3wZK8f9XYj3rp2wzUw4vqPSSzzQWtEhCB0iSv6Qj
	WKKvX8lmSMOdOY+yoxqznS4iATgFKKI=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=tychen.cc header.s=spacemail header.b=mXePp9tE;
	dmarc=pass (policy=none) header.from=tychen.cc;
	spf=pass (imf31.hostedemail.com: domain of hi@tychen.cc designates 198.54.127.154 as permitted sender) smtp.mailfrom=hi@tychen.cc
Received: from [10.18.116.108] (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmqKQ2XBHz2x9C;
	Sat, 12 Dec 2026 14:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797087419;
	bh=G7QCFIh6UduZUAV3EssNOZ2xRJDE76HvRqe6gO8ZAR4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=mXePp9tExJRmZBpcnTo+7HUudxw/y0zD2I4/GFuHBSyfgdK05ZIW5o+1+oOkUjLYs
	 hbnCkyLJYR6fotsW0doQ3TzSyhvDYzyM+9slyk6rr6svPHR6s4vpJzOm2MKdWiu7ZN
	 NDEShhztvcp+JKtxaXJeJgUYUanUaOnKJl+Ujpgi29EaAO6tpNqt2rio+HlA9tVQ70
	 IXBh+KGa4IQ6Sx61OVgZZxWk6jidEv7F8Dqwke5Jd0OnY5UGcxcqt2OZWffdHYF9go
	 4+ZPNG00Baa0PYMbjxJLxug+pxl/hhPwD7jdjIy7kF9OaRdRXpaaAJfEh+q8q4cQ8y
	 dAy17A8BhpoEw==
From: Tianyi Chen <hi@tychen.cc>
To: UYeol Jo <jouyeol8739@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>,
 Karolina Drobnik <karolinadrobnik@gmail.com>, linux-mm@kvack.org
Subject: Re: [PATCH] memblock tests: fix reserved region capacity check
In-Reply-To: <20261212140459.119096-1-jouyeol8739@gmail.com>
References: <20261212140459.119096-1-jouyeol8739@gmail.com>
Date: Sat, 12 Dec 2026 23:56:56 +0900
Message-ID: <179708741642.743448.6255768656737487270@tychen.cc>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Envelope-From: hi@tychen.cc
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qdt9eozs41uedhnxi16jcrdp8kekbdae
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C094B20005
X-HE-Tag: 1797087440-48446
X-HE-Meta: U2FsdGVkX1+DqRFodpysrMXzzQR2YLfdtMDr4AkMUpQq4iMRjIG/1fr7J8Vup5sTBy0CwomKFPS9CHRpgKnyIy9b0aZ2vBgG0480eBdBsTkiIu1FIMmYXcuHo48UxjhvfQUk5yzCtEl/0h86Yo+bgWmqoXc1pISFOKnQFuC7Wkf+vWtKAOGyQj+lhn+lT+qJFU/kuMVpfOqXb6PlO4rqHXR512RAqLU/xwqiz0dU6nIOBadZOcpEQ4GKVi3Io6LvXCj7zo5wXpjdDgQKBfAsOyDBd8nc09rd0gDQzYQvRx4vSIy1ubT1r3z5AvgVdHlVrivB4By9zL883ixXkzCr6Br865f1Bw0NQ/XAZVT7DU+DRgN/Wx85GVppq9Xl0+yMhSNeG0VgMeXDBG5wtdPimjpNk36SBHwYqnKV3AKK43vN9211RwfukguHFT67t/0xGeqdfMyw3LzH2dHKzGxijZbWLsz1apvzn0pJpKXlKrENol8AY58tZMEdSf0rAaPDLGqy7dxdcQM0+awNAI4Luc3g9pdxUK0bQ81EMG4WOeUjIpntEh1udFRIgqKay4SXHv3PzJ0IVaVD/+aN8m7pw5v2PekFUsb8hpYwtVYjWz8mBxAZjBnG5CmH91VnbxrTtF/CW9x5cJw8n4axZTnoA42lw+sDv0jPgZcUvF84jyBdFLyR7IJtJ9PTf6GY0WbkpCl4DtA//NiM3Am6/OLAc+XWDokN3DTLu5lp42+gwxX8VTSbZcBuyxXhjmplBXL4IukRcsVGMTPtcaKlVz4i4xmVwqHuNl9f4nlyc65dD8ac5Gbuv4L/y/w9h2qiTCe+QiUpm05V0JJ5EhZsN1NkoNGdsYKZi1S6chuAjOU4z4NvmkoGp0yRqoSE7jsAqmqwgyLDGguVtmfV6yO2I0ydUK+oQIkOZPaXqccsZLjbA7US5Mv9xM9zU5hi2aOmIU3zur1DTJtDaGENNQnz+KH
 o668maZJ
 skZ1KQMHOx1B//+VCJLg09L+lYW/R5tRsgTRYcQ5jTe89VcnAdDz6Kbk4RSotaKjXijNhPL0vHO1Ti+QZXWrTqZOOUdPHy2x0TJke4LAV5m7i+ysMlJ5JqoNI/tiEg+QxMccxnzEwCs77s8NiXOFg8UTHvAjigGh7u3YTjvw//4D5mDLnqfwKyMS8I73itNCihfp+bB5yNFHeNJ0EFd8Z9Kxort+swZN7CH4zyzzpqUjHPvrBmttwW5pmqtczpmZ1saIJxslUNE29eWeSvg71zS5bsp68Fe+svF6ZPYzuqOoZle47ZmtoSG+ND5id9jQKfvxWGjoQm3XyUtvGl2SHk/inPJCTDkcjo7AWDe888vV/U/zuhYiOPVNT/PJ0NEoolCVD+2g+9VfAI0y2E7HtHXSEffRXat/pOYE7khqiN+JYv6gso21FdG6oyz/fK0l0QeAhWQOvbwixfxwPNVQBfbBHIjTS7qbuHQPFgyY54gzcLztjQUxhiYf6/FAYoXm+JSmGNXv3JpyYYPgpQDCoqZkTVKGTKFxNVBn4nWDGs9d57WuqBwoTVGxSZKH+TH1h81HR69yhreQ/yfLHLbV4aoKV0NHGw4ExqpzDDE+zMn5YWqKh7i7NxQmbGnEFZc2Xyxp151++ptQiY3w/xBNfAE/z/nuUy1QHKqWv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> -	ASSERT_EQ(memblock.memory.max, EXPECTED_MEMBLOCK_REGIONS);
> +	ASSERT_EQ(memblock.reserved.max, EXPECTED_MEMBLOCK_REGIONS);

Nice catch! I touched this very file back in September and
missed it too. :)

Reviewed-by: Tianyi Chen <hi@tychen.cc>

Thanks,
Tianyi

