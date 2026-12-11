Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1EB11606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrUmnWKf
Received: by kanga.kvack.org (Postfix)
	id DC98E6B05D3; Fri, 11 Dec 2026 10:58:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7A0D6B05D5; Fri, 11 Dec 2026 10:58:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C90286B05D6; Fri, 11 Dec 2026 10:58:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 970A36B05D3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:58:17 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 96BAC120A86
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:58:16 +0000 (UTC)
X-FDA: 85532158992.25.C6D9C23
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id F2AF0C000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:58:14 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SrUmnWKf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797004695;
	b=iFa7k6/ZO2nJtxxUp1APhH57Z36Xg8I3gIMVIktG4vDXTtCD7TPw2B9uyU/M5TrCdvw0uk
	RrMWtc1BcdG2hwZsTlPiWontW+yvwBWVqeKRsxTHzgJNMxsju/0tZs0uLQYEOKivRGK6Tl
	xF6tBqrfghcD1jg/Yhx+tAvKBMDixsY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797004695;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wK8z+qOFXGbs54TtV9si4rcv4LMuTXphmxjJX9jesQQ=;
	b=lRYwNaglLVDiFgxo5kokUobQEaf9hHQC8HqJ1swkIHT89acx+n8LccqXRzEEhSvL6UzKY4
	5F5NN4xvM28StiSoPLIaxqRNg5cvk9n+NhkmfmHZErltXYvtKCdLlV4DCHRI7r/hJcVWKB
	q0UzsJW/Or7BBVXNQeeqLc9LzMk3AOY=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SrUmnWKf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 37549443D1;
	Fri, 11 Dec 2026 15:58:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9B051F01563;
	Fri, 11 Dec 2026 15:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004694;
	bh=wK8z+qOFXGbs54TtV9si4rcv4LMuTXphmxjJX9jesQQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SrUmnWKf9sYDsgwoiGPFz36yLn1+rVNiVYKJy8QGxe4lFPSXlIYdIjKUYJZderncW
	 +mR54i55Bdta3n51o3L6H8jWgFmGUdiZPQCU+ttqNgePvXkORhXNLtmhMKqeL+hLLT
	 wAUUKTC3rnphIFk/utTTfCsw2f15cAX36ChOWSgOiwYvF1EXAdWyceO1oB3imsdab7
	 dle6nG13Zo0EWnOq0odiOvB9svxy8juhWNa99e366DMLjKGWGHPmFFjoCSsMoVTYPP
	 ZacTKgSvBrMecFRnYnVciVvadtHNwi32uJ9tKN5t9c+D0DL4fhTXJugeWdp0IGmhch
	 mwmrlKW2x91Iw==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v3 3/5] mm/damon/core: fix 32-bit overflow in nr_accesses weighted average
Date: Fri, 11 Dec 2026 07:58:06 -0800
Message-ID: <20261211155807.94580-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211030914.2026084-4-liujinlong176@163.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6fnowjdu4f6f7qibm8joy84ebmreob54
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: F2AF0C000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797004694-32996
X-HE-Meta: U2FsdGVkX1+icFEW1ujL3JObl8IgN7rPUeFw799RkedUhf5xcyk1FzAnSSjN0QYRWb/7BhEyhhelWd8jGi/UUAyikLseKA8JbhNqOteAMvu8r8Jfb4eTwXdBvfwMTO1FcKEfMTmpnBssba5qlyOvlNSCc6oGcqgFZPri+Z30msnX5w7Ok3tzIAidtBHXCF3CwAZj/SW/pqHuapFCJ7oYuyBL4Io3uhUrCigGv/hECeBH/NXXAAsG/OWlVTJIoPYLBHpS3sPQ4WEjsURd+59Kc8Snwr2hS2yYthikNO6wQpUVVK0bO1M5GHYQFvmrT+2Z8ZV2Hg5rA32iSWQbj6iCkjkBjdRMJyQ+HKhve0fL8Uka6Y2+4Mez00wnUz2qDkeKt/NYMMLVWDPuvE/9+NgcLbOqqOqDi92qy/axvyLteuykJhXGcQEuppbFFZHDPnYIyJCS1uU9Wc892uSoZWmad87310KD5LbQEPGVaQVFKNo6zSPgR7ukoCNkYAyFt/eVRtqA+GXAekXVhIXg9BJHAuby6M7TNdWtWW/4QfnFLIZIBRf1jRHf9wI2CeEG5xbkTpgoNtCGTKEGDXWi3GpLspYoLMPDliYciiKvbAesDCH9Vl6PEcbrLK6i+tWMKjUjH9TI5TUeStGLDwBnk604iBcYa0bydoL27mzxQsr97HevA2vH0WyTPGBbHP+nm/aDLkhuKLeo0lVf1TlVbBV2WNz9mz47hUB5MYA7nFZh8vKBh5OQHb3lpzgcm7HOWz3GAdcom9yaH9rXXTb69I/kABt+Gf/EGyYgZcSO9yoKryBcYbJMyINh41lE/u0jxF8DyHwjPCcxu++mQn2PE6WorqQrkrED4T6uN27SRg8Ir32cD6DQxvjNNhCwunaAf05zmaQqh9xsKDp9tlZuisdh9HC4aHb6Y6TBj0DFpUbDmgLy/Je6IKmmuYRRZRJo/8xbNmnubfEbtgnOsN15BJI
 EpKiRl90
 Kp1X5L6KJT5eIFFng/jQ7cqTPkUWLaDo1tA/PRvtqY+YA1xW17ZBOCJYt9ii/vmy6vRSG9z5KqBlc+XU50Yp5ClBl10jLcez6RtYgo9zmoWncHLfPR3WVAOLmWFLuVclZnK6JxXqA/L+sjuUpQcNsb0POKi7EsGr26HyJOimbA0iyvphZrxg7PxV/9oU2QsqovHHODWKefzWVq5rXh5me/NJJJtSl65v9F/mf5p1MH1czfO1carQ8UkeqNrcyj5AcPwIpaG5ROyKXsg3gUCtU4kR9X6BO1xFf8D7EAXY//xUmRTgebBTDK2yoNHBlcNZaPq/q4vlWcatYDoV1y9lLhCwlOR+lZSnZld5+mkNx4O1Xk5RxxQgMiL8diBmJQIZAiMcwRzonKJhO7fd+GYgMUhcYS1xfvvOBT8HTyFfkiondnxlYABaAAsqUoe1fgnGUaAj5lTA+imFqpAIskrnrkaJMu4nqib5j0zR/7/oXxzGfcVepW/PXOgE7BUVxAn86wOpJHQKWP6lkkQQCntTqG1mfJ15RkwyxSpmNCFNo5/3XxAw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 11:09:12 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> damon_merge_two_regions() merges two adjacent regions and computes the
> size-weighted average of their nr_accesses.  The multiplication is done
> in unsigned long, which is 32 bits on 32-bit architectures, so the
> product overflows once a region is larger than about 215 MB with the
> default 20 samples per aggregation interval.
> 
> The wrapped sum gives the merged region a wrong access frequency, which
> DAMOS schemes then use to decide which regions to target.
> 
> Use div64_u64() with u64 intermediates for the calculation.

Looks good to me.

> 
> Fixes: b9a6ac4e4ede ("mm/damon: adaptively adjust regions")
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

