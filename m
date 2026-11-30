Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20A91606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 02:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=Dhh69QTj
Received: by kanga.kvack.org (Postfix)
	id 31EF26B05B1; Sun, 29 Nov 2026 21:45:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F6296B05B2; Sun, 29 Nov 2026 21:45:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 20CB46B05B6; Sun, 29 Nov 2026 21:45:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B01876B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:45:27 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 32BB0A0593
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:45:27 +0000 (UTC)
X-FDA: 85490244294.01.6ABC7AF
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	by imf23.hostedemail.com (Postfix) with ESMTP id 822D4140006
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:45:24 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gondor.apana.org.au header.s=h01 header.b=Dhh69QTj;
	dmarc=pass (policy=quarantine) header.from=apana.org.au;
	spf=pass (imf23.hostedemail.com: domain of herbert@gondor.apana.org.au designates 180.181.231.80 as permitted sender) smtp.mailfrom=herbert@gondor.apana.org.au
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796006725;
	b=lBrN8QZQPuGPbGHgGKWGNSXUBOpVQZItRvEh0LHijp5OkNKao9+KGaRTbqPdx43CTTawvD
	9yjiaeG3NGwhSHM1dIU4x0XTsC/MD5xezY38gFSWqMcFLX2doJoR5BZmZ/NKsjGmk/+XM+
	PpUvU0xmBKUncESDKoDCskirjxdEi6M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796006725;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LSYm5n8LZcSDnr8V3iI+UT4Xi0GlvYqmOCH0awYboqk=;
	b=PAehPbIAwUxn7JlAzCDkVyZg0mgHhTti2Tyg6WR99tDRPHh8BNs7y0QBDa5JWqnNxg8Q/7
	7sU5Anl/chuWx8VPQsdyQ9nao4XsJAYDn3sfqkt9z775E2CY27chQdIOS9UoNxVXcyqZ4D
	2GhBiMu5NO84obdNx14V+UUO0BQT6s0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gondor.apana.org.au header.s=h01 header.b=Dhh69QTj;
	dmarc=pass (policy=quarantine) header.from=apana.org.au;
	spf=pass (imf23.hostedemail.com: domain of herbert@gondor.apana.org.au designates 180.181.231.80 as permitted sender) smtp.mailfrom=herbert@gondor.apana.org.au
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=LSYm5n8LZcSDnr8V3iI+UT4Xi0GlvYqmOCH0awYboqk=; 
	b=Dhh69QTjUnMFpvNRtOljcfYSD2hl8fkmtMiSrpd3e1Yw9XybeAJcFVjbj8XMuTxhEL4iwmD8+Dq
	5D0gz+fNn3sQYFpgCTono74YGYu8fA+06heHO4nzi9u1Pe1DPL/UsFg0YEVOfjK1UCbq4AOOMcx81
	u5Ejd2X3izyS4zh1Qen/ZqkVjRZJfifWir4ZtK2dBFB7u1jPYz3RBWHbX6FOf33U/uUBG6zEXoXl6
	+rzP59YlwdzG3n4kYxU12tzMX42t4Em13KDJior1Ne494xPtigy9E6K+p5yYG8QERtqkbCXH3d80T
	W1jmKzu9biwUi7my/7tV17xg8985kcqWnSrw==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xXrOC-00000003Lxz-2Y0U;
	Mon, 30 Nov 2026 10:45:13 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Mon, 30 Nov 2026 10:45:12 +0800
Date: Mon, 30 Nov 2026 10:45:12 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, hannes@cmpxchg.org, yosry@kernel.org,
	nphamcs@gmail.com, chengming.zhou@linux.dev,
	akpm@linux-foundation.org, linux-mm@kvack.org, davem@davemloft.net,
	linux-crypto@vger.kernel.org, rientjes@google.com,
	willy@infradead.org, senozhatsky@chromium.org
Subject: Re: [PATCH v3 3/8] crypto: acomp - Add trivial segmentation wrapper.
Message-ID: <awzjOAKZ1-6w4Hdk@gondor.apana.org.au>
References: <20261106072412.7909-1-kanchanapsridhar2026@gmail.com>
 <20261106072412.7909-4-kanchanapsridhar2026@gmail.com>
 <sashiko-outbox-202709@kernel.org>
 <CACpmpodxjJ3ZQt4xOsWfWQNjgMtPzKx0oGMy+mJTU1wxVWdMUw@mail.gmail.com>
 <awQCFZSSng2LLGnX@gondor.apana.org.au>
 <CACpmpocCqenTNv62dGoeSLP2zs-AXJYhXM-tj2cytm4zQTj1cA@mail.gmail.com>
 <awafBxDtUoIQW9iR@gondor.apana.org.au>
 <CACpmpocWW7pWGYiF==DupmZDB0-jETu32C3-9NYY8nssKcDm-g@mail.gmail.com>
 <awfGfqMK8FfrMNvz@gondor.apana.org.au>
 <CACpmpod012iO48=dMSKOBXACwYVgiWw4A+2pjARG1qYSz=7ZJA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CACpmpod012iO48=dMSKOBXACwYVgiWw4A+2pjARG1qYSz=7ZJA@mail.gmail.com>
X-Rspamd-Queue-Id: 822D4140006
X-Stat-Signature: ecnjphh8oxp7zkspy49awe4413dssdry
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796006724-736638
X-HE-Meta: U2FsdGVkX18ugK8kLsBwdlJ3adGKa+S2gd2PGbYkz9Q2XrsG5v4mzfSfz4MTzhfsHEbHn0SJX5C1kZt/4ybHzBRSySAwW3phi/eebdIjFyJEiyCzFX89XI4FbPxtRKSBKREV+qEc6wLYMqp16uiQd+8bj1+CvXuMMbRb4xb1uuaE6W8ZRWTYDCPZfZRaIJT6v97wMqNor0RkrdYSraBLqCyZiyd7LxLXPD8rxh76Jyfyq7PygjeZoWt1VrPP7QPHz4i8c73VMGcO19am2IE9rqxK/55F6jK4KrCTszZssN88+V6/sQdrxTYIzqpDDDcXxbZcJibD3yCOjPkJ+/GtZKKa62ox2+QzbAeWvWCVRJ5+kjcBCOy2y4EzJ5Upu9qmlpMPhQf3sEGBsfOrdjiQzq3Px9bTgTzr2YYaIfX8//pSofRJArQ33GWk2iJx0exCJpcGl0HQ///tHWXduhvt7dXffMBkPj/IRv2M6CcSFcQcFUcrXHS0Mhu+MGi3lw3AW+7D2c5S2nmv+aJd2GB1v0Cl/XZEaPoD/1jGj7r53YCf/Rsw14S1fIFwTiQeLw+y23gNaMWm9UHLX5nVCg0JF0Bf3qRwoK0FIffL22mi31EY43UCX3ubWfawGm6M2fLAQPamVd/Htiu8zT4HoXjWD2pLamKt8e6ZChsJtYwtraUhInSPHG3h24Hx5yCUDRYwsRpDtgVeKMdEJNFZIvhErwPO8L+riFReb/E21PR8QplvDQ8cL9cXg3DxHIdkbj4gvMtBwrvmPe0WijsS+MmGuupGBpWuye5zawuuyJRWiay/rn+VzAhHRQ4OQ/hVaFAAhX8yaccHRKiK+ORBvhY+fiTRmjCP034YGU9J1RSjJEBXW9EUbEI9HkuExYpvYeLcOEwU3HkX0SG0aYAHVaxKt/g2x/YK+EFuvCk6YDAsrnqj9Ai4pxxH8gxHytD1zOSwaCxsr641uCKSS/FCqU3
 rcyKM8mR
 5OQPZ52UjRKv0Mq3XW3F1pSbOXmpuZiDxoT28cNSeGAxjdqBk2niHKzmRomSKjLxvU+neacEN5f2D8VVbNzds+yEx2ezOWyCsoqFwWtstIAEQJi676CzWQLUPb1J4xFYU2Qh7uvylHjpsDhD6nysZQZpc62fOPxckpurQhxMVSd8DxVBj5JwC9FDMOXzbzx/s/V72P5y1WWsBnkt5eojkvnuOprTnEDjz7baf+Q5yr9/5OKEYaag/+TZ6zv4sy8GMjTMnz5yQpW43eoxJgoIgzzihhUWVNGM1L66FDoav4C2yKZAvr91R8SZ2YeGGTbTWf/oRwxnwIi6v2ztn3/QsyirHtk2VZuQ2qtNW0ona/OdTJByN4hYiu0HhtLFv0zSXv4RpTQtM6GBK2dwuSZ+8cBaxdz5aBXWZRTP/R5c5gu88ojvVWvoCVVAWWw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 28, 2026 at 12:41:17PM -0800, Kanchana P. Sridhar wrote:
>
> > Also how about moving these API guards into the top-level compression
> > and decompression functions instead of in the shared path.
> 
> That is a good question. I think it is a matter of balancing between
> code complexity of the top-level compress/decompress API, and
> encapsulating some of that complexity in acomp_do_req_chain(). Would
> it be Ok to address this after the patch-series is merged?

I think we should do it in the patch rather than as a follow-on
because the same problem will affect the driver-side too.

Either the driver will have to do its own check or it will run
into the same issue if someone decides to call it with an illegal
combination like virtual dst + unit_size != 0.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

