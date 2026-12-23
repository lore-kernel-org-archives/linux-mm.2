Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53F1F606A33E
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 01:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fOb15r4B
Received: by kanga.kvack.org (Postfix)
	id 4BABE6B05B2; Tue, 22 Dec 2026 20:49:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 46B8D6B05B3; Tue, 22 Dec 2026 20:49:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 380BF6B05B4; Tue, 22 Dec 2026 20:49:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 17BA26B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:49:33 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8B79A1204D2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:49:32 +0000 (UTC)
X-FDA: 85573565784.10.23EBDC9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id F19BC80005
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:49:30 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fOb15r4B;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of snitzer@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=snitzer@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797990571;
	b=4rFm7KjjsRw+GrlLmaGKEjG+yM3h0NhvHeDNYfxV2AH6j9swKcTG0QQtG4+pqqR68H04UN
	6Cz7HWCKnCw9x7TknYp/M/gVpvgkcwlF6/NiCHLoSR0QIS/I9VzEyIknAWaWjIgU8wtnrN
	pASLCLrlDQgO1/Ms79YlmVtOqhIPoY0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797990571;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CnDD8iCUrBqyUA3AQrnSrGKCT6rPmVc/WyAWyGXKRM0=;
	b=3kOj6eegKn0g4rRqa/BoJc5++bag+q/RW8XjNENfya4JgIYsDv8xme6j4+pFSemj1tT/wD
	Oo3t5nROrXnrOm8R2fPuzKWvpJN03PrR0mtyyhU2/yEIX6RAto3BYwSNSo9WXvcTzeaR3o
	v7W4jPxOmOHP4CivbRdyrqd3BbX4nnc=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fOb15r4B;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of snitzer@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=snitzer@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 20D1644130;
	Wed, 23 Dec 2026 01:49:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C06F51F000D9;
	Wed, 23 Dec 2026 01:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797990570;
	bh=CnDD8iCUrBqyUA3AQrnSrGKCT6rPmVc/WyAWyGXKRM0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fOb15r4Br3fSVJD1kQyBv8GLc0uOAWNAIXxMtM9GuSeIKoKfKuOnfPt1RV3Bg6Rf6
	 vu/5CN9vqkGS5ItmPJH795tIa2dOVZqcrY1PNsEW4eRtE1N6gvVBBoPJ3fcFai17Bp
	 JXHkTSX8fpLbdzYuJYLmSiMIT7mL7Bc1yKoiPTwh03NOpo3rgyO5MTTZ/u8nDEcgY2
	 juHoswJ95idZZBxLS6CWslDmd+A3Pp7rMGw6qQRtYgSWRsVtRjIpctm6tn9ykPy4a/
	 Wbq4M+C/PEas4Nc3JMYIUAu3YetqhnB9p3fh8i9AlgYBMFcLVxcMBSYw+JPo79Ds6t
	 cTdz/1NohhOaw==
Date: Tue, 22 Dec 2026 20:49:28 -0500
From: Mike Snitzer <snitzer@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org, Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org
Subject: Re: [PATCH 0/5] mm, NFSD: fix WB_DONTCACHE_DIRTY drift, skip
 redundant DONTCACHE kicks
Message-ID: <aysoqBx4PhOMeHXx@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <aybV-VcjXdxKfNNf@kernel.org>
 <20261222070233.GA7845@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222070233.GA7845@lst.de>
X-Stat-Signature: jnz96jt3mfnh7nb39zfgskqh9bn1gziq
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: F19BC80005
X-Rspamd-Server: rspam07
X-HE-Tag: 1797990570-629008
X-HE-Meta: U2FsdGVkX19S2UR+qMn2y7OfM0jap6/poIbUmjMLHn01tiiIVQQgpjf4pOvg7XrqqbAJ6NbZ93QInLQoVh5oH4U4Sp+e7UxttxEIwjnUprlBXOgzxDnTG97nVGhrNXO5rrp0fgYlJj5yfiTkWP4gQ/w80fGG/ExYqV498VXpCIzcayamSOjRsOM+illR/XL0GiwmIuCaStOKT0yCYMXjs3sUP6dNmsH//1UBwfkV4PI0s1RGz/y5igTn2jGALjvMLHuWCGpvufenzIAzBzLVvYu91jw9W7sfZEEXVHBaxs6IXNlNghs0507qiTCDU4K03uQJrcLk4yQKI7SP/WAeRTqfgf+emW2F5/CO0Q5Tdo4rbg+ad24bLMbLuzr8BQ+mNNDauFMvo2H2T12bQ3rvcx5kHh+b9e+0vb6OspyRU0j+4UAB8sloHk6qMoy7unutYjQPJgqY6vYnpQ0f53Oxpn9Gox+VSgyAdcMlkdQks8s3SWrEzy8gsGtbhztjLEJAaUK+V5dLj6h/63XGhLS8BFlMwbrmJfcIDgaBUTHY1NBJtLtWiRk73Al3i6mQyLQ3NGALmOzenxnAGCH+DSAIui9U/ZXPbSj2Sf8mpo5AbQJoH4JPB5fxo8S2AOMhOwJzK5aTE/dizSJpgQjIPJcoee3cJJLDdpt7M0KiUsHXUHuXG4ZC9KMp5+dH21vJoUZhXVqUyVnJMABVslGWHD1pB4c3DVKVoCuKgHM4DWP5CVLB0koSEPRtIdbKn5HANZqIdaSn6ZbLX7mlVso2eZ5oDFlGNeNK3uIHfdzwYOj6wtq5RM2aNMVzdZQLJXSj+Q+IdBDz2rNOKxECVmGQcRgDUMvUFj8DYtIR0e1tdAKT8XL1aXsXl3ZvK+mNjT6zD5VGVeiqa64K9C1MdWiCfvuOhxJwkTEG/XjE1MzicbG/6wQ7EG0LvKjPV0fjK42qxVrT6rMHlr1qxNUUlZxuQqI
 46nxeo7t
 4fu76r3rvotKbgzTv9AMLjXmz5Qebx48NAjEqn+o4mklXMokUGb6L/CoIUqZN6KxaPDDoY/65CDBxgL2KETPobx7ZOxsnh5qdiSJ543aX3lsHH3NOor7tkeNK4VFMwbDQrxw4ZTKEY4zOgqWMQsgSFOGd3y0wvKA7CExLJcK9h2PrN+mp/P8W15skqQgpEp2thxTXABtLGwfkFVeGoFvc4shgl0T2HhP7qcxT1G3OuoAcReBinx1Dm/MsT+PwaihJEKjfu9K2CXUryq/OyTyTfpsUA9LnIBFrfWNZ0D9eJkKSfOg2OVf7t7eVcMjAkuR1FYIoUgl574lDDuQqSKWG2v30+x389eyGjYCppWa58cTDH7XVlsh9c3lkX23yjII7Lbd67yqTgr0X1YaW3MNmG9u8ThoOElKxvraIR5ZkyhUowDMEGeEXv0hHk8U8f+arCqKVBtplli1Jm7vHsPT/TTth55hlpuHLHLoys7Fdg/hBAwSbe9zNm7VU0VRwoslKX7qYXSFu5BtQ1mgzei8frJl3UZJxyrZ9GHkWUNs4pR1rWs0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 08:02:33AM +0100, Christoph Hellwig wrote:
> On Sat, Dec 19, 2026 at 02:07:37PM -0500, Mike Snitzer wrote:
> > Can a maintainer please pick these fixes up for the 7.5 merge?
> 
> Only 1 and 2 qualify as fixes, the rest is still as controversial
> as ever.

Christoph,

Sorry, what?  You don't get to cheaply assert that without backing it up
with _any_ substance.  WTF is controversial about patch 3 or 4+5?
Explain yourself.  Drive-by tainting of my or others' work isn't OK.
You being this overtly petty _and_ wrong is unacceptable.

I dropped the commits you campaigned to taint as "controversial". (every
change you cannot be bothered to properly review isn't "controversial")

Others,

From the cover letter [0]:

"These five patches are the fixes from the DONTCACHE series: v13 1/7,
2/7, 3/7, 6/7 and 7/7.  They stand alone.  The rest of the series, which
keeps partially written folios for subsequent writes, is held back for
more work."

FACT: _all 5 patches in this series fix DONTCACHE_, all with Reviewed-by
from people who kindly cared to look properly.

Christian and/or Matthew, please pick these _FIXES_ up.  I would
appreciate anyone backing me up that this series isn't controversial.
(That I even need to ask for that is sad in and of itself).

Mike

[0]: https://lore.kernel.org/linux-nfs/20261208040551.94273-1-snitzer@kernel.org/

