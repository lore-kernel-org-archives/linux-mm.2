Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA6A7606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0Bi+eWX
Received: by kanga.kvack.org (Postfix)
	id EC36D6B05B5; Fri, 11 Dec 2026 10:48:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E4D0E6B05B7; Fri, 11 Dec 2026 10:48:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3C986B05B8; Fri, 11 Dec 2026 10:48:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id ABC1B6B05B5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:48:35 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3A3E4120A90
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:48:35 +0000 (UTC)
X-FDA: 85532134590.15.78CD3CE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 86D7EC0019
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:48:33 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C0Bi+eWX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797004113;
	b=RN6PoaZ4ClmBHQCIuhA6itn4w8w9gOjgRdArBh/WWCtzlK6NrMETfrZvKv6EljyiTJ1X1B
	XzpTurzJNWhgU9kla5T8eyMGsAhc65ppuPt1ZLoUA9S4NcWqnnBKerucI7xpvSUKhYQj8i
	44trBIiQr076Z+c3Djg9kieW3Snk468=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797004113;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GKcLRL5AmbOULSRiiRe69oN1tbuNlnN5ORnYXwcQcHA=;
	b=ksU4j4279Ox0iCyKucy0sM4v1YHxppfUIWipK0sXgrK2jJdCH3Mfv6dQs2Lidks4vJuAso
	gW1ejwYQo7/vRxjd6dSY/6MMBwpHTj1gXHc8rljwQpB7acG+/AqES4oZh+H7Qx/IUYLNwr
	PxEHNdQQUvX3IGwrHcVz3RTsu0rLZ9o=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C0Bi+eWX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C0F516146B;
	Fri, 11 Dec 2026 15:48:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43FE81F01562;
	Fri, 11 Dec 2026 15:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004112;
	bh=GKcLRL5AmbOULSRiiRe69oN1tbuNlnN5ORnYXwcQcHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C0Bi+eWXxKMM+5lFP8L73XQAwy46rbE+A4PG3Ah0i2mBe+8RftV+fJREBKs1A2dgp
	 LCwh4UF2/pkqAwMGC7JtYCRnFG0ZXPTchVDSA6UBuGkhKHEQb7O/0hMi/nKpqVxBU8
	 xZcdeQVYoRIIe++xGP5xnj7DoJ+syI363/tnY/pQBtKereDew0OJwZdvOHtNKv9D0A
	 u+HT3To/LN8t9RpceMknP6MG0On3+lXWkmohZo8v11R5d+lqOgnxPLB1mVdI9Rxmyy
	 Zt10EwfObWjxu2g2wAhgS8OW9kWb4NVNIvuKqFQw3J6BP8aUualgiuFvHa/ASGOIiV
	 vvzgWri6OL5WA==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v3 1/5] mm/damon/core: fix 32-bit overflow in age conversion
Date: Fri, 11 Dec 2026 07:48:19 -0800
Message-ID: <20261211154820.54652-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211030914.2026084-2-liujinlong176@163.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 86D7EC0019
X-Stat-Signature: ym6qho1ymee7anqatme6d8or75n6qmrm
X-Rspam-User:
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797004113-388872
X-HE-Meta: U2FsdGVkX198ifJFdKR88+9k7bAOUU5QCB8X2hrqroybV3/aImDUdyLn6De6cP//XNDw88l+mWkAOi86xbHWENiV9DeD87GhVGCcToivIBzmQWfviVwwVGyRGMxxZIzxiNlSiRC9t8jKTQ/N2pwmghAoGT5PC/hG5O8Bxv3Khh3VuvPjOQ+g+BKBuHwlThc1DuK/AT1Y+/PTadrQdDHvh81T6mLKhBrltXeQBG4Gz9m+LTotqd3wTCYZKDG98JvQBlGFO+HIBWi5yKA8drF/z4EiRpkJfSKRyTpaU7NnkWjhfnwKzDfh+K1PzR5d2rHXPkhrYqJtiVz/vCra2j6ul1a9GEPs5cin7g8+V2bYqR3X+oPjf5mGJi7G03kg+nJ9sgU8fSfrzukL+3UE+dhft08A4c9rUE3SKBWJPJdvr0f+WN643a5fMcY753Gg/Z1fn99jSC5sLtauMMJjMx4vL2aQqYxot0y8WIusb3WGpL0OabbeIK0ESwQ04ICf0vFBQIqlgspivL2XwUCqVu33fnrbtwuTtUdeEAhiPSUHNT5f/t0XJujkZqm42ne63Ul/qJ5uZiljTxzMiFjLuDcyif6wtqs54dsedYVvSlgUXLsGocrX39BEc6q2oHT/XLLKSvpNPuah2eMcxu0W4YOXK+KuKKZFYc9L/D2kyixy0UVlsJwRXCmWsJVN62P4R72KlpyJBeoD12NLNjz4m2/B7DwL+KGIBZs3tljnlCzUjVhHah9+TSTcUvP5oxdT/VEvWAkuALYNzCVJnT881QO7LUju2wPWccB5UBpMDv1fQe7lh3OIieAHcnUWMFbIQjEYiUbTfc6TA/Xpw/6HQdj78kg36hzZ6lpg0hryjTnUFESEBRaWCZd5Ap/WgEDmn3XADoLmLi1px288tDlPaP1wVwYskqFMCzMRb8ilg+9jI8Ow4SY9UkVV9cclvX+QWhooXFp8W8Uahc3S9aX8X68
 4O3sHHpw
 s4l7E+jv9HNz+xLGOE6uTuoHJz/n7tsZhiNutqfUuvxOrLOtZR1c47IARD9cLqCq497+DQ8gxcYbxn0oaMt4G/q6bDyUrSasKwazKXhPM1j7VFyU64U2/Xym5F7VQR892Zwf77/JTtf1f+L1FhLdbOhg6hpxVaELA6lrBQzJRbKyuxeQSpM5qfcNlVmAiF3AqJ7GmE3J3kov/Kjf6yF9pO/a7qkHCSFyU8mw5dMmohoJx0EPQG+MsSUJDyl2wS4K1iM699/thkf+lp3+Ty0isKbTdhGMR11+YB7W/mLhwbDTwUofLFr171oF4GpLhxB4Ucg+AZyO1A4P7dJ55encJF2g7TscKLhHyoNjIKdLFxAeT7306/GzUMp7jYdiv6PiLiEC/GDb2feQsB8QlVkoPZXTDNQkG0FwPJYKtNoNDJn13pu64GQZpPsc85b6kmK3V1tAElONwTAcFKXC7Bqp0rxu/AxhuhJnyUbwi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 11:09:10 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> damon_age_for_new_attrs() converts a region age from the old aggregation
> interval to the new one.  The multiplication is done in unsigned long,
> which is 32 bits wide on 32-bit systems, so it overflows once age times
> the old aggregation interval exceeds 2^32.  With the default 100 ms
> aggregation interval this happens after about 72 minutes of monitoring.
> 
> The converted age wraps, so region merging after an attributes change
> works on wrong ages.
> 
> Multiply in u64 and use div64_u64() for the division, which avoids the
> 32-bit __udivdi3 helper.
> 
> Fixes: 2f5bef5a590b ("mm/damon/core: update monitoring results for new monitoring attributes")
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

