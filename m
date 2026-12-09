Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58E74606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=nmE75+kh
Received: by kanga.kvack.org (Postfix)
	id 525BC6B05B0; Tue,  8 Dec 2026 23:14:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D6556B05B2; Tue,  8 Dec 2026 23:14:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 412E36B05B3; Tue,  8 Dec 2026 23:14:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1EF516B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:14:31 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9949AA7B0F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:14:30 +0000 (UTC)
X-FDA: 85523127900.23.E1707B6
Received: from mta0.migadu.com (out-208.mta0.migadu.com [91.218.175.208])
	by imf13.hostedemail.com (Postfix) with ESMTP id 8C95C2000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:14:28 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=wyuan.org header.s=key1 header.b=nmE75+kh;
	dmarc=pass (policy=quarantine) header.from=wyuan.org;
	spf=pass (imf13.hostedemail.com: domain of wy@wyuan.org designates 91.218.175.208 as permitted sender) smtp.mailfrom=wy@wyuan.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796789669;
	b=C9Ie4kArbcGWrbF1+tlsBpDIVY5OO9I+TIVg5PnKRto98qGu+irjv6Lb10sgS8RW9YFB6s
	J85ivxlDKFaTZiv1qS/E5Znj5Aalx1jYhkexaY0aIcVnSAk6USEeQ73+5XL/geA80BiGo+
	IIn80V6F6OFIKnosrV08aVZKyR0/7hA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796789669;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XWvckSiy9IWFz57OzCEg58rGL4ddBFxNOc6ucegzMDo=;
	b=u48fRizlhs+fc9uECkVX5GJbYtWOjcyG3wxSZh/zFm8u5tgl51Ck+tidS1MQDEMBEQ5T3r
	edwj8pdbyWlak1QU9AHClFEdT0wB4Pf3ZrNzwmNQ4UdmW9smOFNzfmf2PdwfmWXILRLdlv
	dhcBaZTw1tVGvLwqJDbp0/RVA4+v6as=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=wyuan.org header.s=key1 header.b=nmE75+kh;
	dmarc=pass (policy=quarantine) header.from=wyuan.org;
	spf=pass (imf13.hostedemail.com: domain of wy@wyuan.org designates 91.218.175.208 as permitted sender) smtp.mailfrom=wy@wyuan.org
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=u6CpcljYWtOg2gDlMlQMwAg+j58tDmjtxz3CAImAqXo=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796789667; v=1; x=1797394467;
 b=nmE75+khz7PPKg016U42KDtlIJ9CkiSaoCabH0h9f9wptqOAkYWp9iRSfzwwalQzCTa6olwk
 UR326kGHI0nt1BQjjSuFJ3NnPTHVyp7i7diPf6l+qlp+rjkKJhVL8paNG2yR7042HY09OTgHO+E
 MMBWXoYVJz1V4JNocI8sUqUVQeTMZ+atIxltw9zPds+GTBtLNRErlVgVvGwQqF19j2tYg3HwIrp
 OHunChp0TIBlvAOiMN2oqzy64HwfBqPb4U4RRPEG28VVfPPeJz9/uvX42pEOXj9p5nP2ig9zObw
 1O2sBJi1YyAWQ0Yclbf5a1tkh9xaUJd9Rj7IF+OX4l1ag==
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 735f90b55a75f695;
	Wed, 09 Dec 2026 04:14:27 +0000
X-Mizu-Trace-ID: 735f90b55a75f695
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 12:14:21 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>, Dongliang Mu <dzm91@hust.edu.cn>,
	linux-doc@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH v2] zh_CN/mm: fix a typo in memory-model.rst
Message-ID: <axjVnXocrIif3i5W@wyuan.org>
References: <78B5A9319679B446+20261209014913.1253574-1-zhaozhengzhuo@uniontech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <78B5A9319679B446+20261209014913.1253574-1-zhaozhengzhuo@uniontech.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 6mu5wmg9x1br4yf7r8khd391miotpz58
X-Rspamd-Queue-Id: 8C95C2000A
X-HE-Tag: 1796789668-240666
X-HE-Meta: U2FsdGVkX19hACxT/tZVDGFKxQV9ym60+f6o/NskmfkhJ3piccBXtchcL41rKddhqaiHzfq9Pp0LaQ9lO9YJy4atUsFlUOr8KTl/12sHEkOHH/hh8w4jIX53z724J2TfrtWhjp21wE8qkW74PFAd8eE7DiEbn04WhYqVchD7cFS/NfMyug10ivftUojN5HUr++3o1hEh9kkX182WFby4d//IutcCJE3MJqPYsbVNVfczJIP3N48c0pE9mRjJ7rS57ozz7GlTTc5Ck8y1bFeFQAeUDkJ0rAeNEDlM7lH+fXJVaYec+hG0vsVWng85MyRYckkK6AczGMfQg1uQhAXOMWSM//AWqMn8xN/MKmYF1utQBqh3F9tVQzo9tEr5/AyBckcV03LmQnSL3R0BXWGHpy4FMbKihtIMjSKCusEDt32unmPFcEKH1QOcpA8W6nyt+SRJtXB6O+Ws2q/lbbRGFZBuGDrucZJfOvnBucjvLnF66cAKpUpyhQm3asRRaL3xnhJ+pvfXZeoh42yLoY6bkhxAqV7+fASmlC/S19aOaB9BBFCsJF34HWu0/+9Y27WuNLjMoy8j7zcwx6jH2vI8WIky8gzCOY6h8/9zByabCKOXbY9kUbeDNYrTH7ORXzXEDt568m2o3jl/RDWUILtidJJoPPO6BvFbh8iWQb4wthlwwW/QL/fG+d/H6gBCb3gaK9CTCwASRFR1VXPD40VT3jyWlCan7X8fwMk/CorG9iO4sBbnvP+KrSZYI5VdxZI10StESqytmlIpHHfzCwpQ4a9SGi0aDY6LCOMNq/WyL/Q+RSglFkp7vzbvz8BNFNjoFQ7j9HMJXoNlAc2RCN29qn45FT4hYcdPYfUamgrFU00EETxGdLf8AQbBOKso6KrbSqKeUAylEQ3JxVumHg6zFuxi2FlfHDiWHKKEnM0NjR3a7UIkPVrUhPVAuNQDYYQx4zntAeDjO5xIVCKOb9v
 nCMYKC0u
 fXwAmkJiTvF80qXJjw6+X0+1e1S9jUkDXln3EmGr3DlM7razwkJxjUL8yP5ZppGHV0OiusXMVk9C/j/ab2frdLe3HXTtmvv+X5YzWnq1s0h4jX5ND80zgdu+t/kUif5AkYdTGVA2zLIQLY+eNL7yy6ZyibDhd4i07X35E71n4xfw7UrsESgObr/43JWis3L5rookwMIFUWSEDGRzg+OXYuKXkaaJ6FLfr7r4Ce0KPHBTOcbIgEEzdSR9QV6HF9U2IOezycm7dJ+at5R+vHEMYbwKLioYw+V5QMAv9WdKOeIeSpS3V5fYTNQUeQh2C8wfNed5yfhRncgcDH+ZgzeU9T8FtGG6GLZ3U3NDN5otFlAzuKvWJG8U4ClolD5VSPdH4ez4wVxmAyXKJI8TD3yTKzzVHOL3O9oicz/zy9J6s3Cac/CwTId9MvpLLIuZLWC5Syr65ngKOjBzPCoxp8kBcNLXzgWLTLeVxf4iDfOymGOsw9DM8ZsY+Qpl3iSnxzA3EysDlHTTFBsqZilaDPVXlSxC2khR4mfSAhkSQZMxRQznPOSTdilTOnRr6coErcKIX+/1IgQFawmkUq2YVLho9A8HG0IoDfFtu6E3yN26hd5db77rWhh/zGgBNgzZO6YHNrqO+aCEvY+268ngm6FcvgTLyGw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 09:49:12AM +0800, Zhao Zhengzhuo wrote:
> The config symbol is CONFIG_SPARSEMEM_EXTREME.  The translation is
> missing "EM" from "SPARSEMEM", so it refers to a nonexistent symbol,
> while the same paragraph already uses the correct spelling below.
> 
> Signed-off-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

> ---
> Changes in v2:
> - Use the full name in From:/Signed-off-by: (Zhao Zhengzhuo).
> - Shorten the subject as suggested.
> 
>  Documentation/translations/zh_CN/mm/memory-model.rst | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

