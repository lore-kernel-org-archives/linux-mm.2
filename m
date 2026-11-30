Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7453E606A334
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vyqd9s6m
Received: by kanga.kvack.org (Postfix)
	id 4A0A06B05B3; Mon, 30 Nov 2026 08:27:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 429A76B05B4; Mon, 30 Nov 2026 08:27:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 341356B05B5; Mon, 30 Nov 2026 08:27:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 131206B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:27:51 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AA7F61609A1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:27:50 +0000 (UTC)
X-FDA: 85491863100.22.B6026A1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id D5BED18000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:27:48 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vyqd9s6m;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796045269;
	b=3W+kCeU3tWjwqfrTYm0174M7Bvk4WwDj+ZMiGMnzyxnm56a6qTYr2JhsGO+tFWFM+Y7FBH
	5q0DZLVIdLduM4iIl9hhc9V3Abs91ob4SD6OXlFB4O+j+CA2SF1Ql+EvvCZYmhuQAyouhB
	IJ0OjjRasfIZgrv+abpdb3eCrFj5lrM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796045269;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vOMyoBk0+Zy4c1b33BL55sKyRUX1R+NcvbpYsBi39Fk=;
	b=zsHtvJ2RnlAS4zJYJyxehh9+5tKnnb89JPLrVSBByUP5qRCH5424dn5ShhYHVFjFxO4BwX
	KTcdpZ5/7WYXshD3V32jhbN6dHVti4w5Az3S55cmheD/yiICXtZaGvEo10SmuRkKSbjZSv
	LEdOQyIft/dV3C5VZr4YRmmmuuF2Lmc=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Vyqd9s6m;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C413F435D9;
	Mon, 30 Nov 2026 13:27:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0A711F00927;
	Mon, 30 Nov 2026 13:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796045267;
	bh=vOMyoBk0+Zy4c1b33BL55sKyRUX1R+NcvbpYsBi39Fk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Vyqd9s6mYdFqT5AXAKL9WRKl0fCX15d49vfnEekcorWOfZP09cBOokrr6MPz4Bb9f
	 1Av2Dbk0aNwn8gmOFQ+d5/shzMCHyzaFdrUTz5MNkQuOVjtpOf3KOqbzfHsCOamHxg
	 ye4wxpIklT0+J2+3WPhHfUQbQjtedCAOVUuojZxvv7zGTg5Xxyv9gDX7ZjX6Uv+rhy
	 uYTWc+uNjQr5f1tQOYRfnyIF2abenLw8n1+F2nuwv3AWOzxFKtUD3/UtBwR66zQXpw
	 Xo/O09ZQuBe8BkSIwV2aFwwwg9B8Cd1PiWi5XhCj2qlVtO/Vc5fUER/lvh9ol07Wko
	 DaKHeOCaxuwMA==
Message-ID: <279a9a88-91ba-41d7-8ac7-d5efec3561a0@kernel.org>
Date: Mon, 30 Nov 2026 14:27:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iov_iter: Fix direct I/O across compatible device pgmaps
To: Christoph Hellwig <hch@lst.de>
Cc: Naman Jain <namjain@linux.microsoft.com>, Jens Axboe <axboe@kernel.dk>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Oscar Salvador
 <osalvador@suse.de>, Logan Gunthorpe <logang@deltatee.com>,
 Leon Romanovsky <leon@kernel.org>, Keith Busch <kbusch@kernel.org>,
 linux-block@vger.kernel.org, linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261126053433.88531-1-namjain@linux.microsoft.com>
 <5cc60faa-002c-4c96-97e3-46d3002718c9@kernel.org>
 <74edd490-26bd-41a4-81ee-cd18b9f28154@linux.microsoft.com>
 <06ea7db8-51d1-49e0-8592-300d084ea5fd@kernel.org>
 <20261130131814.GD29203@lst.de>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261130131814.GD29203@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: D5BED18000D
X-Stat-Signature: wt6zwii38yxtfzqs4zgu5ry1tpsx4jha
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796045268-794199
X-HE-Meta: U2FsdGVkX18xH2vL4rk7faaD05l+BWTUsp0V7a45Knuzjt8Q0KjF1kSKY4Jq6+fWWHvcb2DMAwjJAVxZOusebSlqZJxsClix2bAPAPFIVlqE5TPyZb3nUenQh607gsU9V8EM/KbE21W4ab+CI5Ba1XqDOELw8WLhmuPAHtr6s0DEIWoRf+sSocOKKmDS+HWaemhZ8+ojgJlvq08qVFTqlRGbcxRzizeVvP2jCkTS3DORt9RxgzwhmG13lJczlORnRpIzrrexY1h0mkIjE072IrenvoBbN6SH/IHCqgWuh6qGgNpnoNGE7YIUW8htaEg64vaCA3qu7x6n9Rkq3lsqxozGeK7IR2zmXa4GALorokYX0nGcFvi6xVAJ0slhKPuaK2tHT21d5DN/GiOY9XYOlo3P6T5Wj65JvvNss2nc3Uvep+8Zl8ttXnbkxJyxPdjnj4K4a9u+PlNCvw3S8BeuTA7K6+PK3hzwK730rEgrXwc87WjE+rU8podICtlnfdKHiQjlBVhMzAKzJZmWjw8KEMnP2l4+GGo9R24fyFVCToy4Qa93d6qkDiCpUTVAhwgGvOKv3RxX1zTaT6kodJSyx9a2YRg84e4POusw6KcChGBHX/AOiubgYDaK7QEPQpjENvB4l4nLQ+UclSdBoIdEy3+EyK+o+VCrFeIgQ/19Scsw3McYK+tapN/+IyD34Q2CNEBQlWrJPV+5jf0a6tbeZNPxTkfaAsxjIXfqXqmf4cgyENb3m0+PGYUXFa/Nmf8D1Mu5zmoPgtrr6pvXBdk7SQQHR89bFdT130+vVP2NcJMr2vYf8LsFRGcP0c1fGS8F7X2Mk97XjNlREDPfyx5+rJwLAYCxQjnHv9heydNpEo7QTkwFvLFTy81Egw8fdHf8TsPKFlcEwYFIwkfwM0jRDkBfNi759Z92/CkFNDb1PPY9AypdUhMIY90Dsusw78aWNVne8T3EvdxI8+Qdmod
 S1hKxNs5
 PHz1R0d3Lav/MiAHrVX4WISgQFTuyHrhLNpR5pRFC/iFVLpAABux4IXiWeKIusB3tiV9GOwLq30V/h5c79BwvjHVx/vE1uxQSeJVTlnPHlyV/vFnCC4kpbpuMTYNdoOMVdppPMMnrLT6ohByLc1jAG6+oFDF5/ev00FMm4RSZSPWI97EG5sEDoDOR06jepD2udi3TwN7SZi/Gcw6k6PX0f8czKjnSO7/YNlXyAEfGDhkXSpRwd4ma4xbIPZrELW4Q/rGKBzlRa5/vWyvJ/Zs3uSmygJ76oiaJyt3e7rMP9gyveRpqWhaAAZ3NPUDqA43TYjoDjh1YZ39rQB0dIDSDWQ0ixpMElgarPZRwFasW702YBdDa2yW1nkxwMiIkZREf9pDfDYioQliJ38g+mLaVnNsI8Z5yMGx/97sEuyr6+Pu12Fiz9DhdwIDnY1okZsugVFJ0gK74H5cWBAyHBV61TUZVohh+oSUS6IUSPigXsNZokaRBzd57UlPWaL1npX0A/Eq/Z4E2quoiHa8Kpr+ZDbMKtmVHDHf8DJaHf5b0gNGmqyfgrIrs+dNZjg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 14:18, Christoph Hellwig wrote:
> On Sun, Nov 29, 2026 at 11:32:20AM +0100, David Hildenbrand (Arm) wrote:
>> Yeah, can we rename the function while moving it? in bio.h the "bio" context was
>> quite clear. In memremap.h it's a bit weird.
>>
>> If this is all about bios, I'd squeeze that into the filename and make it
>> clearer for *what* they are compatible.
> 
> This is not about bios at all.  And despite the extremely misleading
> subject it also has nothing to do with direct I/O at all.  Fundamentally
> is is about dma mapping, as each incompatible pgmap or pgmap vs non-pgmap
> pages can't be mapped in the same IOMMU transaction.

Okay, then let's capture that in the comment and ideally the the function name.

-- 
Cheers,

David

