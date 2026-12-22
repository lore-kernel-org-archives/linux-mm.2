Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABA7B606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 14:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EKIaSK22
Received: by kanga.kvack.org (Postfix)
	id 41A1F6B05B0; Tue, 22 Dec 2026 09:17:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CB266B05B1; Tue, 22 Dec 2026 09:17:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E0416B05B2; Tue, 22 Dec 2026 09:17:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BA01B6B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 09:17:04 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 37AEB802E4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:17:04 +0000 (UTC)
X-FDA: 85571820768.17.B7432DD
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf07.hostedemail.com (Postfix) with ESMTP id 072394001E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:17:01 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=EKIaSK22;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf07.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797949022;
	b=yDJjbxxlp3whOyJZ9a/scRpyX/DAXNjLi7oX9IZEflytVTZ507kk9MqOA76YOqY+7StQnK
	y6ldFXR0IRp69J5W3lKJcihsgryMtbOix2Jij/jZw7MbK3gu0Tij67vSO7maRtECHX5kEa
	oDiYJtroya+ieRnYlwJ5IHbUUkq8WQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797949022;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5rI8jQccNLpIRLGzRSlRTNbbTre3AM4r9FIG4Mz+KOI=;
	b=M8YipE6B94KhdGilz8uBX46CwI2yFdv3fgN2qzSJpx5I2VY4OtziO6DehgjRifWxh6pd5l
	IKMMDwfXhtIltgD0Q5DDvyQt7OgWyy9KXSVURKrhix7/XPNtF0aAKkzOnkYwedlzKDNi+H
	rNBtdEOcBkh3hs++IASpIGfHHapeJsk=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=EKIaSK22;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf07.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=5rI8jQccNLpIRLGzRSlRTNbbTre3AM4r9FIG4Mz+KOI=; b=EKIaSK226iIZDOIi0KvaaKBQX+
	u2iLYjSTqWuzmeEVJxCQxIymT/0xtwKajVOVqyvVDbfOQlLTWCos4sT13Eii5NSqLEIF8P+ZGyIoM
	rhGQztUREO0C+kUgYhkKbFX9s2KFW8huXrIlx8TZfF/ZDvRu8YkI5XtX6fZm2wWL21d1fo2wYmWlA
	SvQYb3Dzqt5RhJP1Zje9LYqdj0rWURS34i/Zg6gHTbQNnZr3y8deb9pMWDtD1nJR/fAnPEMZdUGAe
	tWvmJSVO6CnfQrFCPgn89hZ8Aar2cE+e+mayKJGneZKHCIBLic4Ppw5zpHcIesUZmvJuP2laSNr7z
	oAgNaR7w==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0fj-0000000AqA2-3ul6;
	Tue, 22 Dec 2026 14:17:00 +0000
Date: Tue, 22 Dec 2026 09:16:52 -0500
From: "Liam R . Howlett" <liam@infradead.org>
To: Alexander Potapenko <glider@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Alice Ryhl <aliceryhl@google.com>, Andrew Ballance <andrewjballance@gmail.com>, 
	maple-tree@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] maple_tree: fix out-of-bounds read in node_finalise()
Message-ID: <fv3ethbtzofpzjjj53irztzfs3y5zbtiuuxohkr5fgxl3x5fvz@z7flirmwwmld>
References: <20261220134402.1021531-1-glider@google.com>
 <oftmq5smv5qvrypgpuwquhlaatiomsl4qyhmfmsrimhqcvfphl@patxtuwrpep2>
 <CAG_fn=W6tFYVY_MJjDf6MYU8ZQJ1XsgBgm1Uqg4Gu8n+TKNGnA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAG_fn=W6tFYVY_MJjDf6MYU8ZQJ1XsgBgm1Uqg4Gu8n+TKNGnA@mail.gmail.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 8mrz191zkfcagapnyjt5swo7npebimkj
X-Rspamd-Queue-Id: 072394001E
X-HE-Tag: 1797949021-308413
X-HE-Meta: U2FsdGVkX19mPjlGKvfNL8PrKGm4X0EZAbYesGHe2BvNkAgj6wI8IdligfRYofdGj8tC/2hXK4VTQPRGB7KHuZfTl9FJGLkvovPBiZz+G2PlklGvrY9GE6lG2lIrmnwOO5E9+ZD3e8mV3QfKTpIbKxUZhirdyR2ThT9OG+XXpxG3QJjgNIF9e+zMbvII7cDn3E0yDGURj+yHG4nLf9UkVKH0H2e30/RD9Q+wzM7Sf9fOb2BA54o3wHOluPa7CO8UIwOBIRWnH3LXo3Ia6muArGtW1sf3lCARKDWoU848ZGKVCaUAl3Xk/9BodXFHf4+Ed8hcIAl1WEjUh45svqPaMPevIWjKiCNuhQtBcPmx7qr3J8/czlMXsFT1jBxf7W1+epDYaneDisuXinZQnibylHXT+pJU5rqBjZ51ROHXd+z1nsw36COd3Y6MIkWowIUfsAIJl7fBeUB4JkcIB10ma1XOXvJcUg15Bd/QEkix9vryKxJtlgge4R+F/QcyDaP40YoPoFTjpwUOI/kjuk90qwL8BeZCa6k5KtIz9IZQvaJ6Clzd+pQ78jsSd5SqM5nZ9F/CRbxHv5+eOZek8GaIylp/2Hh2JRpr+qPcZnU0HUYxv9R8kWqgslYBRlPUMw73ASp8vS/1sxyeyvRu4HfoS4sqLaOBRlrC0ufW5qPaLbTRiqIIqUZEcxPnjkedxxqBkPAsOBZDSlogm2NT1Yukh+DFxJR6iMdrO3F1bWQij2glB/cFlSIWdd+rEmqpX5SCvZOp6/xN6fmjdKgEWds5eWqb5EKg3HFGHYNH7ZRHceKFtGGOhk+hPT2c651aN2HnXNXUJQsdy7LCumwHuxlZiayikRNg8skfLmBS3CcBmAVzU3fU+Ql60WoT1SEVW5oj+nj/IFekkb4kdbkjcEdfLdsTK8+3IrDEJc7sAbZdp0rbPLYXelzZ4i4rUyfHZjTqSQPFkpCJ4pJ8LHFdi21
 MjsWZg8/
 ujQty1hAcT9/Q7sPQIckVrDzu1TshTvZtb2HZomDocrsAbqmn2gZCzGbFW8FiCi7aS3vSoxF8heotJpoyl49jJUVT+SzDkpImtO8v4dL/xa7+EMIUfDV3gWNKV6EhyymW+9QiYUe809DlUzRVJ1Xv7dVkAe2GqN9O5wXyFfXBY1wKoPAJLjo2DZi+hy1wEYCk0FwIhu3AypDTGe97mvtjxcNdSYDhksCgfvPIjY7H6cdgbyKyOmT7yZlmryh7wV+rcumrV+TSw0FhsaOcc086uA5fzuSD5bG72YzmwSxBvm1Fwe/xFVriudU6FEHbfoo+T5hJmg6BWVpMuXFdOlpUkxYPHiHA1ScxdSQibNXhr66ugaqqUUU8L5jP7BlICkz6MdZ8vyqW0jMJzjumKJPBY8Awq9C0Jh2ET1vjcmtgPMfWoYxBQu1l/7+DOsBTcGxV5YNPaurwkWaTHuSNbDZHm5bp9ywDP6MY+vE9jZ1wlAcOIBJz1AdIRXQD3WMmCYDB3bjd6t4l0iKK9R835iTO2lK1wyCaEjd8x8HqBl/5B3acYis=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/22 09:57AM, Alexander Potapenko wrote:
> > I have the same fix in my branch.
> >
> > This does not affect any user - it is benign, as you stated in your
> > description.  So we shouldn't be sending it to stable.
> >
> > My patch also changes the kernel doc to make it clean what end
> > represents.
> >
> > I've been holding off sending out unnecessary fixes until after the
> > holidays but this is the second one of my fixes that has been sent out
> > recently.
> 
> Cool, thanks for taking care of it!
> 

Thanks for reporting it.  I added you to the patch I sent as a reporter.

Cheers,
Liam

