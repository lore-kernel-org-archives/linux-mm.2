Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB12D606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 12:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BxSpID7o
Received: by kanga.kvack.org (Postfix)
	id 7A4176B05BD; Mon, 30 Nov 2026 07:31:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 77AE96B05BE; Mon, 30 Nov 2026 07:31:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6926A6B05BF; Mon, 30 Nov 2026 07:31:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 476A86B05BD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:31:50 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B8C40A86BD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:31:48 +0000 (UTC)
X-FDA: 85491721896.09.9FBDF0E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id E69331C0013
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:31:46 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BxSpID7o;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796041907;
	b=a9ulOxRn4Lvqf57Vp2utBkjFj1KIXmiIPFcvsAkKxSFmZ4UgRUtdFVbbME+op8rxkJzRJL
	b+Hh/U/y4/grRQ4ksTeQEim1N9JaimZnSJYVJix3t/wwI3zGd/XKMoChDFWtgZRArvhZTw
	ybOKf+9h8wA4T4TAA69SdMv1lcVEoco=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796041907;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GKTj1jQtnyDpszPG7ZS2RyeKsn1mkTgqj4p/uxcr2q4=;
	b=zvTNZIhZUb2USsWWeBcONNrNjYisfwvXye4+4Sj5GADPNjnB1x8fHdkO3OCR0VRQ/zdH/Q
	eOE+20OhMrdzZ4gicoIlXXiYhPIIXMGF2WGtitfBwjeq1tPbiE8dVhDaZO+4bGq5zzesB5
	5rB2VbsbMvtObk1GNmeqz+hGW2s8SlA=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BxSpID7o;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3237241074;
	Mon, 30 Nov 2026 12:31:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69FD1F00899;
	Mon, 30 Nov 2026 12:31:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041906;
	bh=GKTj1jQtnyDpszPG7ZS2RyeKsn1mkTgqj4p/uxcr2q4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BxSpID7oeEnYMX7cfuMBSu400X5AKVYUGEngZO9CnfJCeWiRVzfrS5BqNDBImpqit
	 o2UhmbxqL802JLFgLn+WgSmWTpj90xMOUD1mns2sDK828eiK35OmAKt0BkNQ0YFnBR
	 F4MzXqTwfQlNmC725CHO34x+XdtwbSt1SsYhRSjx3XciCjOeyN+9nKlEjOWXHMDdzU
	 671qH/i1yS0mce3w8Eu2CRvAoQsCr8ngqfkzYN3r6pKKrjtlwIKIL3fIj5rsi8E50n
	 TxyUsaS4N6y50d5/rt0kPUdqhs6DgP2dKdP53iimiESpOgZG0b5ulNK2NQubSqUIn8
	 lDhvgd0LwWVjQ==
Message-ID: <1c61044c-233f-4e89-8dc8-357be561b45b@kernel.org>
Date: Mon, 30 Nov 2026 13:31:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] docs: Name the memory hotplug online type configs that
 exist
To: TAKANO Mitsuhiro <takano32@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 linux-doc@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Jonathan Cameron <jic23@kernel.org>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127190207.245175-1-takano32@gmail.com>
 <20261127201428.293257-1-takano32@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127201428.293257-1-takano32@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: E69331C0013
X-Stat-Signature: kfwdyenwyou9e74kkmkh79mkowmhjw8r
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796041906-340910
X-HE-Meta: U2FsdGVkX19e2kN0Bo5drWVc2yibQigDjxLK/FfLH6W94HkcOWNtC+bs2aPo6fpwqYfrFfuJ9+5MTmUymr4BOXO7hgqfIPzaND43UCn+PLHqGrYg4V1HTsXgigH8pBWmbIbxd/RARReHJq6VPbWdoAwr+bB8qeSvzGG/YUj06FXgzYzfsMC/ZFtm0QXLoEsWYG97nn5wGuzJlz+1WQlIxTDd3HkXmUB2QPsmzXaHozFmkX/oy9plj95yHB7IDM9OyI2p78O7x24W7ax2PRqGnxIlsHYXUJjVDE3p8fxFszGl+zCfQrKIokGfso+mnoDrXcUPBIlqysyDYLCS5e0LQ1BZKdMPllaeChfj6y5MzpMAzZRH4zD4e4FhIzdN6oPMVWEA7KESvgXMa/gOSpyOWwD+wNS0XTcqQuYr/djehlcmnbEptST96r7qTrSeCs3GSPogBE0TfBH9wqa9FwjRB+Cxn7IXFDko7OBj5PJ3fbaZKs8ncd9GQG80JFH2k9B338VXRZR14+xFJNX7gmY4y1Alm/vmnxMpiN5UoIWgO+PEeOddYQzyfp6AkEvWpL+OwuPtZJM6LdLzACHG7Tyxys7GoNUxRnjlTtU1V9JLAW6Nb3ElaNvrB94YOGfq67zjLOjWqn/7u702I4O/MJw1u3k2HcHCi+pcgKNt//MHw6qdNHuJgQK9qnjLGUxRFTtsBetyoASU2MDkMK/U9K2OApZunQR/OrZJCd0T+cF4lyYYn+m6rUVka2+T1zVDsSK8e6uIKvqPT9elIYBBct2yAc3bkxka1dGKE8GUtqcJlSe3m45nYa0zpHQr4dcItm1vbsH5bccbjUedgzED+zVbETdRFxa+fdKpVF97aLYAnlVZagipTJj0iUwOJ0hfW9k7ZsBn0b9S91yQD67al7UF5GpT+7LVr2l0oCufnsxAmhGV4PaTqDLw/YB+kNF2SfnJVgoq6TR1WzD6W+WN6dY
 0koUloBG
 ejWQYXtBbVYu7QvWAfmy427+iaOAvogOFSSCDPO5ptCXnjLVsfiPDb305psSjNyox4T2C+CsK+ka5iJ4JAT63Dq9QMT9y2Me0WpRogwwRjba0+Ysh5NbX0UR9N+ieqpZiVnN7pQWv2mtyrBax0204P5I4sP5rKfV6XAdytNNMNQ+O7UoQoB+rcLyPc/KsYwgfYCy45fYP0Ku8pX72aaqn9POa2TXx9ob1Ujt8XFLBkvUlpd4PnfUkb4D73WcT+bhqGhuLeExmyXIAEEAd6zEzX1WygkorDwQd2U+1xm0fDxQtopT+IemSm3o+e5DaotE8Olhxmj2A2xg35CEy6KOKJV3vcGlCeFsj819lLV3JOpIhqq+cJM1tGwT0TyM51YsYU0jxIJ+cGYFpbNBwRlQJyA9ulFgc19qz4ven7RRt1mSeoVGLNhVsIeSIM6ynWJMXteiWi+t9u1NsfmG8zC843xRhDi3NCHjIWhx5+2x46WlCfLk5o4M0Gj1bEeAQSHoM0aD+gjxBGKeGaDHwgAZII0p3Ec1UXmK5oWOtUIpTvvjAuEBuXfGH0xYscA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 21:14, TAKANO Mitsuhiro wrote:
> The default online type is a Kconfig choice, so the symbols it defines are
> CONFIG_MHP_DEFAULT_ONLINE_TYPE_OFFLINE, _ONLINE_AUTO, _ONLINE_KERNEL and
> _ONLINE_MOVABLE.  There is no CONFIG_MHP_DEFAULT_ONLINE_TYPE symbol, but
> five files name one.
> 
> Where a file lists the config, name the family with a trailing _*.  Where
> it names a choice value, spell the whole symbol out: early-boot.rst gave
> the zone choices as _NORMAL and _MOVABLE, which are not suffixes, and it
> left _ONLINE_AUTO out of the list of values.
> 
> Verification: a build of the tree defines
> CONFIG_MHP_DEFAULT_ONLINE_TYPE_OFFLINE and no bare
> CONFIG_MHP_DEFAULT_ONLINE_TYPE in include/generated/autoconf.h, and grep
> finds no reference to the bare symbol under Documentation/ afterwards.
> 
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
> ---

Yeah, why not:Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

I'll pick this in a sec.

-- 
Cheers,

David

