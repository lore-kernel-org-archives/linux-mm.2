Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3EE8606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 23:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nims8XcC
Received: by kanga.kvack.org (Postfix)
	id CB0706B00EF; Mon,  7 Dec 2026 18:43:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C8AB36B05B0; Mon,  7 Dec 2026 18:43:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B774A6B05B9; Mon,  7 Dec 2026 18:43:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8E31F6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:43:32 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5474F40B5B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:43:31 +0000 (UTC)
X-FDA: 85518816222.27.7EE0E05
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7067C4000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:43:29 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nims8XcC;
	spf=pass (imf07.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796687009;
	b=isBLlJj/5djJGOSpfOkz0t/4Kb4wSkdRcJiiZUjjneBnOydl73rxWs0KUwE8o6KQD+p3Td
	ChGuB7xwHqNOBbqn1gKPPFYzfa3uEJH3fXgwummkPUlYASoumGqISjnOsvi8DuUuNXg1Ys
	/1dyOTEAQDu0s0Wijk5mces9CwPZrbE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796687009;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=elb02EyrFznqTviYGYrlUgV9WMmhKqCushrmd/d26ZA=;
	b=YYwOy7/tSoZi790UflyYrP7+1l8Vx3Lxmo030aCcQNNrUjpZPrtL6RDg5wg8zpIuKBJkVW
	tQaKkmE/z7ntrPGa018KAkkhRvZz7KDZpUt2EngIn6QJ4+FK3lmyRs6YPif1d1j6mW5aZR
	9qFpq/Ba8b1Hl/iFdx1OHiJ0TtSlMq8=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nims8XcC;
	spf=pass (imf07.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A3629453FB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:43:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 873A71F0093B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796687008;
	bh=elb02EyrFznqTviYGYrlUgV9WMmhKqCushrmd/d26ZA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nims8XcCVJr2zUDvN0WSHJD2KvEH/N0el61wgs0Z+kVrCCuirm1p6BleHVfVlfag0
	 BfxdH6sqHgh2BOGOirGEnK9EwIsY3KJMjMf9QZoICyX0KvdRR9XY+6TOQFgSsIIhlj
	 yrUiZMORGmWtLYBz04CnE3Zj54HmYUbXSFfEyRrVwxOo6nnrA1uGyZB0YkN93Zfxoy
	 UCHKURXb4pre64DzxJq16/mwWn4p45t2fPa1JMRnE1I+ZsiYVnlPr1bveDoP5hy7aX
	 zOQDbMirm3Yf8qMsPor0C+7FqErM3FMHWMcuKfzTmIMqbKG1v7Q+6eoLs+nCODY3Pr
	 o5lWKH9CqfIBQ==
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9213f004a14so56114466d6.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 15:43:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG7+nZ14AHTYB9DTwyv0cMJMvxXP8LX43ueLdILi66BIoYLBRjQs/BUEEgXY0AfUOoNAt538cc4pw==@kvack.org
X-Gm-Message-State: AB4q+uFU9BrAXVeRrwHgbBoGQZvXhDEuW2NYL4BN/lD3jBsrnHYDKljK
	OLRMY6EY48DVCGspGSxQIks1e/sDEVitgXDiu0rLXhyfAFwSMML8N73vVAVCBOC0LYKr8HnUJca
	v/k4ZPOt7HxlUr9S6WDyklKoIyxfRZaA=
X-Received: by 2002:a05:6214:3006:b0:921:c671:adf3 with SMTP id
 6a1803df08f44-921e2463f9amr179060406d6.22.1796687007977; Mon, 07 Dec 2026
 15:43:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <f3525ca5-1037-43a1-8291-70675826d635@linux.dev>
 <20261203084013.13396-1-baohua@kernel.org> <61b3e09b-4b60-4654-b612-c8cf24b2574d@linux.dev>
In-Reply-To: <61b3e09b-4b60-4654-b612-c8cf24b2574d@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Tue, 8 Dec 2026 07:43:16 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wd+OB69qOnqozDzk8uBUPUk+15Sxw9VeqN97QJ4VSgnQ@mail.gmail.com>
X-Gm-Features: Aa3M54r3PVlNHd6hOrsbmpUPziSS1ScmuO-w4C3h-yydkNOT8bJByJWiSg6STcs
Message-ID: <CAGsJ_4wd+OB69qOnqozDzk8uBUPUk+15Sxw9VeqN97QJ4VSgnQ@mail.gmail.com>
Subject: Re: [PATCH v2] mm/mglru: fix the outdated can_swap field of the aging command
To: Qi Zheng <qi.zheng@linux.dev>
Cc: akpm@linux-foundation.org, axelrasmussen@google.com, 
	baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, corbet@lwn.net, 
	david@kernel.org, hanchuanhua802@gmail.com, hanchuanhua@xiaomi.com, 
	kasong@tencent.com, liam@infradead.org, linux-doc@vger.kernel.org, 
	linux-mm@kvack.org, mhocko@suse.com, rdunlap@infradead.org, rppt@kernel.org, 
	shakeel.butt@linux.dev, skhan@linuxfoundation.org, vbabka@kernel.org, 
	weixugc@google.com, yuanchu@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: f9akh8nj811x44zpkqhy5qy1gg9pabpe
X-Rspam-User:
X-Rspamd-Queue-Id: 7067C4000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796687009-619500
X-HE-Meta: U2FsdGVkX1+095r35L/SlJn0ki7S9yGAe09QeGH66X8aEmnZm63Ap1BS4vvmHvFQthl9tv7n5kppMKZis4jboqz62WSmPKz4re12UzT0npZVUhPnYVbvGUFERXrRKARfeI+mRborZuB+3HZW8eY/Wx2cD4twxtuN7jM8l4V1Z9cKRlCeEcmhXlxkyXtdPYFfelx8gKIEnuMDUNrbxg2DAxN97UHm/vF4Y68wGhpy1OJW11v6RGj8uGmjc/dVVnDJX/RIxi3KgSksiOfW24h2ZqzOATW0J4jg/PkiSaKm0tPRCF1TvwLPIHf1NePt3nSKpfhMBcIFv7tsZVktSXB34MsATkgabqdEoROEwVmUFoSxynWe1uHnF2bXidvQqxlpux7RSyI+kzd1zpT0ma4uX4H//0jVf6ICA9ICy271qa+KYi4th122hZm58grh0vASZl8OhEU2RjdMAoVKhM3iOZQTu/7pjoDZmdx5wHmulbj8mj2BYk4n9BOrXx/i3QCUO5K8KOKCGyY6+UdGJ9PSxWfh+zYkMylO8ClBBUz6Eto91kYhSxzSvFO6RueQ/OmoX8m6RMAtX0VxEbuWn0c765Jn3kLiXGuO8PXZKmk/68aaZLxn8wrmlxAj3Uuj1szgVCpUhrxwauZi46r9brroTKlJeJ6HXq3+6xKzGjKLu8Q+BLr0jKIzgxUAZDjGzqBySnUOLEgdZLOHBA4sVWARWhe+pS0WRnmET7OZbX40ugV8/M4vgDkIv+ekccF33IowUzXVVRdeD5mY2m4Lm/juNw+i0xB3pS2nciZ4NoepmPb1PMGgB1GnnkccXtVxn8rIqBSQmv14U35OFBTYKxaEtzfm9eKMqQE7rJGZFUPz1U2os2OctWBpbsVtm/gB3a2Phv4EmBIVE8mQaQbi4AzCZCba6/SlLIEqJtiMaY9VY6n0XlZCEOY1CIvZ9WEv/ZvmbyBsqrY6Fyq7G8NHPPq
 8NY70LU/
 jk79TCF5oIg+RG9LH9B05UkatDDUqHcMbz0bTXHN8iC1NYTULBp+dHAqg1FFVHFbv88x+ufnyo2oA/YTLTKPc43bi++++kWAwl3n1BsCuu9wAx53IzmWttN8LoeC74Dji/M44s4FGVPH9LnfJmyo9rJJNzw85uNc5ZyCW4znO2zGWMCyHLRySIJQWKsZ6VmHXRGz8P/YeOArsSoGlE2+pLRQkjz2z5uRoESL/g+QAd3u/uh0VtUMtQw3U8xk+vMr+Ch9cKgo32vayE7y4gZLzrXVLrx3BTVl5y9GYKSjO4HJtQOwNnc7X3/1L/SAGNytd7SrcnwPf6QnKeBrxc3qrqiaKuuDAPJX4VMuqPdmBuqlzk9gAvaQQy+cluP79ZLLSbZ15gNFzJg0jSZVXR24Wzw6ilsddfy5eaUKQ2cylTmKoQKN0GVXIwiF9Evjkh945PDedSot+40kUphY/iq0Y6tOrFvbOqTCXjcrRR7W/1v94fVkLsiDTA5VsuiFOQCBaXIM1RsgIkIDlN5yFpXsEZZjEZtN4IBPoqK+hnHyrNFT78rFVR6xR+RK1z+IGQu/vSmMHVg6qlGBGJSwrI4JOuz+JEoQYCFuDRVvlE6dXZiybOLQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 5:08=E2=80=AFPM Qi Zheng <qi.zheng@linux.dev> wrote:
>
[...]

> > I guess we can put some words for both "Proactive reclaim" and "aging" =
path
> > with the below incremental changes?
>
> LGTM!

Thanks!

Hi Andrew,

Could you squash the incremental change [1] addressing Qi's comment
into the original patch?

[1] https://lore.kernel.org/all/20261203084013.13396-1-baohua@kernel.org/

Thanks,
Barry

