Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C95D606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 16:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlJADRMM
Received: by kanga.kvack.org (Postfix)
	id 210786B00EF; Thu, 24 Dec 2026 11:35:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C1216B05B3; Thu, 24 Dec 2026 11:35:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0D8486B05B4; Thu, 24 Dec 2026 11:35:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D85DB6B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 11:35:34 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3FAE21A0ABA
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 16:35:34 +0000 (UTC)
X-FDA: 85579427388.10.7434F04
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 7931418000A
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 16:35:32 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nlJADRMM;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798130132;
	b=Rd5J5tHSAXQjcPX5e/7cMXTo1uR6qsjw83WYupaNS1/lsgY2LjEY37klFv7YSNh3+WNX+j
	LWPhioiRmY3STtyxO/7giCS7rTD/sSkpxOF9HmDVjp+2aBiGIP/stXDZ35dqU1HZtK2lZu
	PURbfBT57l8Xm3b9yWWjRSREvXlx03E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798130132;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9xVR4Y/sEhggtZKH5jj31YJt2Jv0+dgua3NKwv71syA=;
	b=KeFJTWTDLRNSgH5XJzOQebG9gK7FHtp22ZSLDcDYd+1CscvEoNKQzTmFrRybmDEFnFn5NN
	er61jsbb4n9luHKLwXobuDQPQFV3Ykz+Gt/7DwMeeXVSoEbvAHPOkEGfT4oytbmMGXlS38
	lpOXoJw+52/eQI7VyjR0WPTm8pKt1fs=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nlJADRMM;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8CA5542DF2;
	Thu, 24 Dec 2026 16:35:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 127E01F000D9;
	Thu, 24 Dec 2026 16:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798130131;
	bh=9xVR4Y/sEhggtZKH5jj31YJt2Jv0+dgua3NKwv71syA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nlJADRMMUHo+WLYSHVTjjB8YjirfGmAXqY0bPRw6BFYN002r3qnU9FJ9xsACF/Lwj
	 dWN2BYBN48vi/H1Heze9CmBeAtLWbVCdXwiA1EA3KsnpvqLQKUMusRRArfDz4AyYT3
	 U5rp2Sg9tEXfr++LsIqYYs1EPl9/+8VyYAtT8mfCjyZYT9dp/Mg058ihwOE94u9dII
	 ZEhUQN51MuYs8tqUK9ZHycV1mgFHGg98eKEAnL8iEmPReDhkbCubhkH9tfHv2nBq/l
	 R85DN+QKCVge6v9ZuTbYjYqAqoPt5rUU27wF+DZP2xXszOEbgclXmy6jJNw5XgM6cl
	 IiiOzHsCG0udQ==
Message-ID: <sashiko-outbox-287510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dma-buf: heaps: system: zero pages after
 set_memory_decrypted()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ying Xiao" <eagleshaw@google.com>, "Sumit Semwal" <sumit.semwal@linaro.org>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Philipp
 Stanner" <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-mm@kvack.org, "T . J . Mercier" <tjmercier@google.com>, "John
 Stultz" <jstultz@google.com>, "Benjamin Gaignard" <benjamin.gaignard@collabora.com>, "Brian
 Starkey" <Brian.Starkey@arm.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Jiri
 Pirko" <jiri@nvidia.com>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jacob Moroni" <jmoroni@google.com>, "Xuehao
 Hu" <xuehaohu@google.com>, media-ci@linuxtv.org
In-Reply-To: <20261223163412.2131173-1-eagleshaw@google.com>
References: <20261117155431.1654298-1-eagleshaw@google.com>
 <20261223163412.2131173-1-eagleshaw@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 16:35:20 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7931418000A
X-Stat-Signature: prtwpd7yb9uacd9o76543hq6ed8q4uwd
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798130132-431796
X-HE-Meta: U2FsdGVkX19lhRTIScu1ehT/GSmKqx3hLc8jlOIfugzfjCIPwMUN3co2y5poKTwhjEpGGMtgZL3su54zXTjbIkfMtgnVuwXKQUO0HrMUe1Auw4xzJJ4PM4y6svuCvUbjoUBfo+XjnAuBugtTyvHAZpuY2y434AU8QbmQF/h0uVuxwyjcGNei1QRSQIDcQ0scS0DqOgQDjxAHgraFQfE4l2pnAL5SSLDEnxtQNEfmeKeOq8BLUmAXz8pIq+z4NigDC+Z4GnUEm88GSoSXkIBC4Qd9rQm+O+visY4q6BH42QgKZRtpD6NVJ+jGyaS31NKKD+Uo4wkDszPeOGkHJ2vkf/MLD7uWETnRxGGEPaE4mCv78DJP+IkJodVetH4PsB4DuCtsYgmjR6bfUhYqIa7Klb7qJ7k8DMLvDVZz6gij2TKe1wrp7+Ql9MB6OFOOSfdX7pMVMtIwsxrPEo7BMqIE/pzxcgtU3Vqre6k916uQFTd98/5UUFjj+1y54YkKpWnVTpSB2MgbXkaoTwOeBN6ydAs2QR3IbGty8q+UOGguC+FuvxRvhWcj73IgtiIo6EVv1tCGKROFAdEPQv9W1oJAJT/X7Ku/xiOEzgnLkkJBYn2jVY9JIJ1yQH06eq/1Xd2BzLn7ET2Ka3hHGai1A/eV6mzyGs3SA/VF3PCZo8ypxWQyZobVcAWZHoXK4E1kIaxbzlJhXNNaJVnuucp7oTXupmcaSzXP6899DewvWlby4Vwf5VVYnnpNAKfEcrDkhhu0TxbmbwvKZB7p/WmHWY5KQXTR/4NSDqOnntABTObRFXt3gC4s9HT8VCXWkr/TC7aMfURbpg1lK51GyHizet9KVJaRNpcXrGxJnmUsPO/SxMj8j2Y/0pQfSGLDRZoE7+eKvCBZMkn/ryxb+F5sK+g2+qbkaQVludx7I+c/qlGGXcm1Ua+bokU6QIl6nsOO1F6w6QNGHtl0MIEbMI3VyRT
 xME3i+HD
 I2oxuqITPJcw+7gqi8aEZIHXEzjW5H4VYbBqtvIJiZs3sI2B4uTBGBOuqlQwH3xRHWQnfdbwJZJN/2Anw2aWd5a2AHB+wX7mJc1aUKgMKgXnKc6fHRjK1+DNolxAJMj9j04Kmfn1KNo8BL684L9ReS6lWsb0OwCF+TY5bRXXjf8arrdVZc6gbnvu4hDe9MTzOQkIbuS9x1fsXyy05aAyICpEKvNlPwDeqCFspkCxSdarPULZ8axJTCEvaiEwbsY7hazyHL916wiXG7zWWoCzVWbgleHMjCjAtt+xlmY1M5GJJO2UogI0epq+GvNzMzhYLbDH+zhpiHMD+EDDnZqHKBCb2DIOWdBeOKacYv0vJLg6Lnlctk4GUVtnrx1fbuF+BX5X7YuaFhw1u/MeWD5efzdhAtIaY+oe7ozMtqPGlcbIufcK4R/qO3ngEF1FZBSswCeusaGg02+hKyOxTBtRJ7gnSs9N0htBRIFMh0qPvz/FOGoCbDsGDq19RSBbnARcrXLCwTXHz3CKF3iZyyDHCB0/goYi4W/gSyLgrlQQVt19yVEgeNNRtMlzrja62onC/r+b441KqYo4WgT/CK5TL9TpR9wcPyJV6MPTFYIePjEuovm/JYz/w6a9UNzmuZ5oGDY+irYSSog5xcRgBLkukoQZG/1J5ZoDO+z/QTiGXZP17ziECo4uf+/ltZ0ZsaEssdwdAA6onloyhm4cQ6HRwTOo+rL5keobnvSZtty5zLQFGr0IWS/t2RWxq0f7OVUHp7Mvt3NWFk967dGH0Fy5r9y+11VEtMEwJkhqlnapfGN4Sis8VVDW//ZaDR/Wn/fIvKehC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dma-buf: missing cond_resched() in system_heap_allocate()
  zeroing loop
--

commit 7ffbb3b4d8d1516ef224f8a3b9bb68ccca6e9bfe
Author: Ying Xiao <eagleshaw@google.com>

dma-buf: heaps: system: zero pages after set_memory_decrypted()

This commit zeros each page in system_heap_set_page_decrypted() after
set_memory_decrypted() succeeds so confidential computing guests do not
leave ciphertext in newly shared buffers.

> diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/=
system_heap.c
> index c8959eadc71d1..08881bf76e748 100644
> --- a/drivers/dma-buf/heaps/system_heap.c
> +++ b/drivers/dma-buf/heaps/system_heap.c
> @@ -72,11 +72,19 @@ static int system_heap_set_page_decrypted(struct page=
 *page)
>  	int ret;
> =20
>  	ret =3D set_memory_decrypted(addr, nr_pages);
> -	if (ret)
> +	if (ret) {
>  		pr_warn_ratelimited("dma-buf system heap: failed to decrypt page at %p=
\n",
>  				    page_address(page));
> +		return ret;
> +	}
> =20
> -	return ret;
> +	/*
> +	 * Clearing the encryption bit does not clear DRAM, leaving ciphertext
> +	 * from when the page was encrypted. Zero it now that it is decrypted.
> +	 */
> +	memset((void *)addr, 0, (size_t)nr_pages << PAGE_SHIFT);

[Severity: Medium]
Can this memset() cause scheduling latency spikes or soft lockups during
large system_cc_shared allocations?

dma_heap_ioctl_allocate() passes userspace-requested sizes directly to
system_heap_allocate() without an upper limit, and system_heap_allocate()
calls system_heap_set_page_decrypted() for every scatterlist entry in a
for_each_sgtable_sg() loop without calling cond_resched().

Under cooperative preemption (CONFIG_PREEMPT_NONE, or
CONFIG_PREEMPT_VOLUNTARY on arm64 pKVM and s390 where set_memory_decrypted()
never yields), decrypting and zeroing a multi-gigabyte buffer can trigger
RCU stalls or soft lockups.

Calling cond_resched() in the loop would avoid monopolizing the CPU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223163412.2131=
173-1-eagleshaw@google.com?part=3D1

