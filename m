Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ECD61606A684
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 19:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Bt1uwpyt
Received: by kanga.kvack.org (Postfix)
	id 7AE186B05B1; Tue, 22 Dec 2026 14:02:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75F706B05B3; Tue, 22 Dec 2026 14:02:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B1A06B05B4; Tue, 22 Dec 2026 14:02:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3A39A6B05B1
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:02:20 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9BB704038B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:02:19 +0000 (UTC)
X-FDA: 85572539598.07.C252221
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf28.hostedemail.com (Postfix) with ESMTP id 9A33DC0029
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:02:17 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Bt1uwpyt;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797966137;
	b=jhzz7Qn06vnuu3nclDRkXGw2m51QwmjPdNYsm8gjjiBYfZmyIzpFcNiJfK+8Q2WAOqLAyW
	7Q9W2e2KH45B+wFDJJeMhse+cE1uIttXOwcG5n/whCR+onfrgSoA9WY+Wog0VynKI2uGsk
	ZpQAOPLVWgtAUFP9PM7pbby+hREPdsE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797966137;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=edofoGdBf7z6db1YQUaFwFQEPM8TfbubHzQJUMn6wS0=;
	b=7De7Kche2JuNp1VDj9+YDD4BD71A9fuTxCJtbdSUlrBr+hlC4oKKRR/gJZLg7dne/Wof4t
	ZWoQaFosaP/JjOoAf2GXgEgn6CO1fdwdY0TxI5/AL4O6GEmB9BN4cvAXpPr5AWsUlva07h
	01bT6/+0wJ/WKnam4SsomirJ3d5uGAY=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Bt1uwpyt;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd84544573so8495425e9.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966136; x=1798570936; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=edofoGdBf7z6db1YQUaFwFQEPM8TfbubHzQJUMn6wS0=;
        b=Bt1uwpytuZY6+5O+X2EWI68y/ittEM6c3r2cVvpUmDyUUiST9gXZ3xPdkA+VIkEc28
         AGMTHuXVm7ejbJeRIoHCQcWJ0HicqmdIl417bExwr/gGti/y1aZqVXnveBmqWQq1MQnG
         zSVvigwoIBCSiUw9LHibb8uiPgCWPtoerQn8o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966136; x=1798570936;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edofoGdBf7z6db1YQUaFwFQEPM8TfbubHzQJUMn6wS0=;
        b=QGq3EMyyIVceF/wuiA2MaiwzQhE4ab91SHZjTwtH9sxmQbPMkH7Nytx0na653GczW1
         WMZmygU009B0TLRj2BXt8FayHTeu+BtcAmz5/MKSs57WNDr4S2R2LjjxDeYPLnaIguqP
         ohGTFJQJnj2mZQlDYoKqXe/u8OKDdw53e4bSeIZgRklVW9Wlyucxv15CDODXLKE8gFWH
         BhJEghOzgcXIsRKEZ3OOBMVNDA9lVVkhbdL2sI0zxR8Hmcyy4Z8MmwKTIzE0s53MLrhd
         SOLymcmm5sz9YrjC8Ge+wRG3wjpHiGhSNnZHjMVfUMlGuhtT3aDVub7OI2fTMD2CQiiT
         iZdQ==
X-Forwarded-Encrypted: i=1; AL+hErEzoBC67215EDbJT8BvMPKmqATb8529HQc7H0SgxY1sct20+qy+1XEkLcDLk26UXd6FTH2qqXdMZA==@kvack.org
X-Gm-Message-State: AB4q+uEmegIi9Mn3j+Q9jv04zZhWUDXYs3Dm/ow+zVUAoM4aUs4fnQhb
	9C9TXgtoYHIxShrZ9W6b7oK5COSgBpGUvHa83DnQTSV2HAOmqo1EH0CVGCCZgeB5x2w=
X-Gm-Gg: AZFdTZd/SQDw2JfCP1bUzzQhRdo9ihuGyLy4Y2fTAiU/GypMMEkzwp/W0vr5ZUrdgJt
	GZN6i2A/YtVOC+pmPqpcW6JkByZM49egnl4Pp+BKvmUGAyxU++gUjVs6AZoiRg1j+hti9QuqBXf
	Z3fv6PzeC4XQltlS0/vAlrvR6QIcJyjA194z3i/vaiQrdZYFhI8NM0FppbvbO3bxjjsVaZR4l5S
	9rW39pHMfwIKRORC292o8NIu3dk3ATzo7RMv7AzgcwnRdxtCWK4W6bOtD2tTuI81eYmDQsZlmXK
	AMpWXYEghMbgA9bq+NO5c2CpthM1qBLDPkIAJSImGO988tFB+X0rrQGgtwsaNoxo374+kntMohz
	KMdx9EKAQcfydMuFRzXPEpgkmeJK2awehEXyQLbl/pT+WSldykoERYImtPdCx90r1kgsLzgSr6p
	4ePrVeohkQzFRRuKYkNEztQUN4g+XliD7ESKOxpRaMulonNEE7bEVHF643aE4Fujj3ADOyquYUO
	RZ2okYEdUML0Bfn0JUFUY58wwBaexs2fRsy54OGI5QEh+9XtvHOWLaOCTK35Y5Cq9qKXZKPYY98
	HX/oLfmZlt5PPmN1tmSBhCdGwdYM6iIi/hK4EcFdy6OomW+WRgX1zc1ECqn4bUAd7anCy6DYsxn
	t4tdb63DcHmN2S8hXZ9Pp/+IO43NxHmupOQjOgGGHlD0Cm7fOw45LMBDFkY0h8tPGFYtkTDUbbi
	uah9GK3McuSoTAY+1h9BdLM9gQYvb6fIPmMIxm9W2QuKE04zJspxu3FzqmJml+fl4qUot0PdfcT
	KqJsXiP1RZU
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr62272235e9.24.1797966136016;
        Tue, 22 Dec 2026 11:02:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm20843028f8f.58.2026.12.22.11.02.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:15 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/8] liveupdate: add sysfs counters for incoming
 sessions and files
Message-ID: <ayrJNRpVkxj-yqwS@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <cb8c6c559f619b4d30f9588a0a2e09a4738dc7dc.1797802756.git.chris@chrisdown.name>
 <179788894483.2551658.7543600994601118990.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179788894483.2551658.7543600994601118990.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: tn97ar4kftdzahobgaehr5m7c9r9zhyh
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9A33DC0029
X-HE-Tag: 1797966137-81313
X-HE-Meta: U2FsdGVkX1/9NUPQ9fHgfApMHUgxq39RolaFSzK7hPmjgI9IG/zRMIkdoCOc9RfP2kiqL8FhUOa7/63XLegXwGH1XMDo+ejMviXhjBT5iLY+8POnqiunIVOYgG51R+ONAZyTupIfGDy+VOmYvHxWOgzd4ufDSl113TTLT9J3LRzxkmdevCFSoFKHKJUueHP//2lFfGYFrL5k6ZKl5QyK3VXsMHTf8IoltJRaJ5hScx3dOVxUbaIN2xJ0UEG+Lyk8b++uwLe3ycUAisGvs78zGgm7BWJgC/ru9jY8kzz1iaxRjrD0xyPgeRQOeHfnfipEM+wNWofDwKggjk+KjkGJ2IvIQ3hXS+LnstdbvuyQFJn3WD7FxaKqwz4bhOn8Kxq6YJP4Eb5OsHUtFIGejXn6ukt2tTKW0e2gZZwE0Wkl1RB5v8lbfAVLs1MQnijqHfT4nXhcp+dUdPSE654YCK++4o8M/fwyQ8LaC0iwGw1d4xdW2LZcaqBrkeNhelYQKlQEYQMoF8Lz1rr/8FlblIYfPK56p1IOu/hYaA3z8OvUbpqhTCnXeruUjXl7X91zGAKM8nRxl3F4WQfyUG9x+g0lSEXc+ey8GMwnFnhqGRSFj/uOsekKmtJOajUmt/uOoBMsjjewouboPYBmQb3NlXiWrzBBcPfswAsssUo6ZhwHFB503B8s5+ypA87g7iPYp9rhtnIAMfLvWBD4MAQOVQRJ4UjZsemrh0sOgJMbBxcmdqphxapeJOu+t1SkKIIqwawi4gKfDm7TFb48ltt4aH7bsJLuQjiLtSxYJcFmzcqT4jHuUk8MyiVugsVtjcaGIx8x6vnbiwObhvhjXYX6OvffBbJH/Ha1wXWKjL9T4Ar3HHf+LTFdamU16gUjiAL+Gq3WX6XAwJQ/SHYZgvZ9xvi5hvy3tEiMVW/z4SP5mrUHJ6UlIDhnw9eMF9JM9+val8BjDx+nCPbz3s2XTRmb1zl
 dTBEN792
 HccZWwxwthHKmgJZO1L+PVTYjFssYCLiPxN8WgTr0Kc+fA1+ho78SiSIrJbvca0AXq5N5bFvj2WAiU+1M5Cdb0GYy171GKq0c6ImPOvjMjbAEPKQM3tvHIVs4kRyRy1ShyaECR29oaUAA9i2VMJqVVDFrzgCJoInUouHM2SdihVHYLfbfqgP3Run2POQuCPms2wUzLcNYcRKD/PK1agIzFq/sKOLW5eBkmFBeRAq31VqKIbHG6z0I7N4gQckgMFKaQRLpHoDcCl+8/2UU4Xd45R2dONyQ1EZ5cNNFGf5SdY8wpj7sSI4O/8sQOd7Tw9nLWox+91teGlpVEJeTDZRG8aHVJPuv9JDDmgCUJj87qJhz5oUVTM3u3HR8pzclHNRVEVhe4vnr5zjgisMvq5HwQc2NpQT5j5NGIosi2xb01qwvgytG6BhZthzJAZk4GGdndqB9uqJYfQBskmaLsMmF+YnzBzL5qig191lFi/xWNaa0C42bGX+hOkXDtaglHm/AFRPtdDOyFTsV0k0TGFcQ6jQlhoB9EnDY/nlkRkcgNGKVGfZxsijqgcSh747CzobBm+7uhWWv8vrB1J9wpQoUWzUk7LjSTUO6Ni4stcRby5gN+o7rNXh7BWzZ+cY2jFsptoig/LQPaqOi6GV2GXPEH9oIfDYtXXXlD7ek8XT+ygQToVmytt33XIFswnxjjtmW2w7f
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Pasha Tatashin writes:
>If we populate these in luo_session_setup_incoming() (see below), this
>simplifies to the number of sessions and files handed over by the
>previous kernel (as recorded in the incoming session metadata), with no
>partial-count caveat since both are fixed before sysfs is exposed.

Good idea, that's simpler, and the counts are there before the first
open too. I'll do that in v4.

>Please add: Each file is counted once, when its retrieve outcome is
>recorded or at session finish; lookups of unknown tokens are not
>counted.

Will do, and the includes too.

Thanks!

Chris

